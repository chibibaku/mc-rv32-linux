import struct
import unittest
from unittest.mock import patch

from mcvm.console import Rcon


def packet(request_id, kind, body):
    data = struct.pack('<ii', request_id, kind) + body.encode() + b'\0\0'
    return struct.pack('<i', len(data)) + data


class FakeSocket:
    def __init__(self, incoming):
        self.incoming = incoming
        self.sent = []
        self.closed = False

    def recv(self, size):
        # Exercise fragmented TCP reads as well as multi-packet responses.
        size = min(size, 7)
        data, self.incoming = self.incoming[:size], self.incoming[size:]
        return data

    def sendall(self, data):
        self.sent.append(data)

    def close(self):
        self.closed = True


class RconTests(unittest.TestCase):
    def test_auth_and_multipart_response(self):
        sock = FakeSocket(packet(1, 2, '') + packet(2, 0, 'first') +
                          packet(2, 0, 'second') + packet(3, 0, 'marker'))
        with patch('mcvm.console.socket.create_connection', return_value=sock) as connect:
            client = Rcon(25575, 'secret')
            self.assertEqual(client.command('data get storage mcvm:uart io.out'), 'firstsecond')
            connect.assert_called_once_with(('127.0.0.1', 25575), timeout=60)
            self.assertEqual(len(sock.sent), 3)
            client.close()
            self.assertTrue(sock.closed)

    def test_rejected_authentication_closes_socket(self):
        sock = FakeSocket(packet(-1, 2, ''))
        with patch('mcvm.console.socket.create_connection', return_value=sock):
            with self.assertRaisesRegex(RuntimeError, 'authentication'):
                Rcon(25575, 'wrong')
        self.assertTrue(sock.closed)


if __name__ == '__main__':
    unittest.main()
