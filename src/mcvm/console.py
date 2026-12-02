"""Optional UART and player-chat bridge for an already running server."""

from __future__ import annotations

import argparse
import codecs
import os
import queue
import re
import socket
import struct
import sys
import threading
import time
from pathlib import Path

from .chat_bridge import TerminalSanitizer, guest_chat_commands, guest_input_commands, parse_player_chat

_UART_LIST = re.compile(r"Storage mcvm:uart has the following contents: \[((?:\s*-?\d+(?:\s*,\s*-?\d+)*\s*)?)\]")


class Rcon:
    """Sequential Minecraft RCON client, restricted to the local host."""

    def __init__(self, port: int, password: str):
        self.socket = socket.create_connection(("127.0.0.1", port), timeout=60)
        self.next_id = 0
        request = self._send(3, password)
        while True:
            packet_id, kind, _ = self._receive()
            if kind == 2:
                if packet_id != request:
                    self.socket.close()
                    raise RuntimeError("RCON authentication failed")
                break

    def _send(self, kind: int, body: str) -> int:
        self.next_id += 1
        payload = struct.pack('<ii', self.next_id, kind) + body.encode('utf-8') + b'\0\0'
        self.socket.sendall(struct.pack('<i', len(payload)) + payload)
        return self.next_id

    def _read(self, size: int) -> bytes:
        result = b''
        while len(result) < size:
            chunk = self.socket.recv(size - len(result))
            if not chunk:
                raise ConnectionError('RCON connection closed')
            result += chunk
        return result

    def _receive(self) -> tuple[int, int, str]:
        size = struct.unpack('<i', self._read(4))[0]
        if not 10 <= size <= 4 * 1024 * 1024:
            raise RuntimeError('Invalid RCON packet size')
        payload = self._read(size)
        if payload[-2:] != b'\0\0':
            raise RuntimeError('Invalid RCON packet terminator')
        packet_id, kind = struct.unpack('<ii', payload[:8])
        return packet_id, kind, payload[8:-2].decode('utf-8', 'replace')

    def command(self, command: str) -> str:
        request = self._send(2, command)
        # Wait for the first response before sending the marker: vanilla RCON
        # cannot reliably parse two requests coalesced in a single TCP read.
        packet_id, _, body = self._receive()
        if packet_id != request:
            raise RuntimeError('Unexpected RCON response')
        parts = [body]
        marker = self._send(2, '')
        while True:
            packet_id, _, body = self._receive()
            if packet_id == marker:
                return ''.join(parts)
            if packet_id == request:
                parts.append(body)

    def close(self) -> None:
        self.socket.close()


def _read_input(target: queue.Queue[str]) -> None:
    for line in sys.stdin:
        target.put(line.rstrip('\r\n'))


def run_console(args: argparse.Namespace) -> int:
    password = os.environ.get('MCVM_RCON_PASSWORD')
    if not password:
        raise ValueError('Set MCVM_RCON_PASSWORD to the server RCON password')
    if not 1 <= args.port <= 65535:
        raise ValueError('--port must be between 1 and 65535')
    args.uart_log.parent.mkdir(parents=True, exist_ok=True)
    incoming: queue.Queue[str] = queue.Queue()
    decoder = codecs.getincrementaldecoder('utf-8')('replace')
    sanitizer = TerminalSanitizer()
    # Open before connecting so errors never leave an RCON connection behind.
    with args.log.open('r', encoding='utf-8', errors='replace') as log, args.uart_log.open('ab') as uart:
        log.seek(0, 2)  # Ignore historical chat, including commands from previous runs.
        client = Rcon(args.port, password)
        if not args.noninteractive:
            threading.Thread(target=_read_input, args=(incoming,), daemon=True).start()
        print('Connected to local RCON. Type guest input, or :mc <server command>. Ctrl+C detaches.')
        partial = ''
        try:
            while True:
                partial += log.read()
                lines = partial.split('\n')
                partial = lines.pop()
                for line in lines:
                    chat = parse_player_chat(line.rstrip('\r'))
                    if chat:
                        for command in guest_input_commands(chat[1]):
                            client.command(command)
                try:
                    while True:
                        line = incoming.get_nowait()
                        if line == ':mc' or line.startswith(':mc '):
                            command = line[3:].strip()
                            if command:
                                print(client.command(command))
                        else:
                            if line.startswith('::mc'):
                                line = line[1:]
                            for command in guest_input_commands(line):
                                client.command(command)
                except queue.Empty:
                    pass
                client.command('function mcvm:uart/drain')
                output = client.command('data get storage mcvm:uart io.out')
                match = _UART_LIST.search(output)
                if match and match.group(1).strip():
                    raw = bytes(int(value.strip()) & 0xff for value in match.group(1).split(','))
                    uart.write(raw)
                    uart.flush()
                    text = decoder.decode(raw)
                    print(text, end='', flush=True)
                    clean = sanitizer.feed(text)
                    for command in guest_chat_commands(clean, 200):
                        client.command('execute if entity @a run ' + command)
                time.sleep(0.5)
        except KeyboardInterrupt:
            return 130
        finally:
            print(decoder.decode(b'', final=True), end='', flush=True)
            client.close()


def register_commands(subparsers: argparse._SubParsersAction) -> None:
    parser = subparsers.add_parser('console', help='Attach optional UART/chat bridge to a running local server')
    parser.add_argument('--log', type=Path, default=Path('server/logs/latest.log'))
    parser.add_argument('--uart-log', type=Path, default=Path('server/uart.log'))
    parser.add_argument('--port', type=int, default=25575, help='Local RCON port (default: 25575)')
    parser.add_argument('--noninteractive', action='store_true')
    parser.set_defaults(handler=run_console)
