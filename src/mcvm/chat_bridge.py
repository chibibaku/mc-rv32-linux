"""Safe line and UART helpers for the local Minecraft chat bridge."""

from __future__ import annotations

import json
import re

_PLAYER_CHAT = re.compile(
    r"^\[\d{2}:\d{2}:\d{2}\] \[Server thread/INFO\]: (?:\[Not Secure\] )?"
    r"<([A-Za-z0-9_]{1,16})> (.*)$"
)
_CONTROL = re.compile(r"[\x00-\x1f\x7f-\x9f]")


def parse_player_chat(line: str) -> tuple[str, str] | None:
    """Return (username, text) only for vanilla ordinary player chat log lines."""
    match = _PLAYER_CHAT.fullmatch(line)
    if not match:
        return None
    return match.group(1), match.group(2)


def guest_input_commands(text: str) -> list[str]:
    """Encode one player/local input line as numeric UART RX writes."""
    if "\r" in text or "\n" in text or "\0" in text:
        raise ValueError("Expected one guest input line")
    safe = _CONTROL.sub("", text)
    return [
        f"data modify storage mcvm:uart io.rx append value {byte}"
        for byte in (safe + "\n").encode("utf-8")
    ]


class TerminalSanitizer:
    """Remove terminal escape/control sequences across split UART chunks."""

    def __init__(self) -> None:
        self._state = "text"

    def feed(self, text: str) -> str:
        clean: list[str] = []
        for char in text:
            code = ord(char)
            if self._state == "esc":
                self._state = "csi" if char == "[" else "osc" if char == "]" else "text"
            elif self._state == "csi":
                if 0x40 <= code <= 0x7E:
                    self._state = "text"
            elif self._state == "osc":
                if char == "\x07":
                    self._state = "text"
                elif char == "\x1b":
                    self._state = "osc-esc"
            elif self._state == "osc-esc":
                self._state = "text" if char == "\\" else "osc"
            elif char == "\x1b":
                self._state = "esc"
            elif char == "\n" or (code >= 0x20 and not 0x7F <= code <= 0x9F):
                clean.append(char)
        return "".join(clean)


def guest_chat_commands(text: str, max_codepoints: int = 512) -> list[str]:
    """Make bounded JSON tellraw commands; output remains literal text."""
    if max_codepoints < 1:
        raise ValueError("Invalid chat chunk size")
    chars = list(text)
    commands: list[str] = []
    for start in range(0, len(chars), max_codepoints):
        component = {
            "text": "[Linux] " + "".join(chars[start : start + max_codepoints]),
            "color": "gray",
        }
        encoded = json.dumps(component, ensure_ascii=False, separators=(",", ":"))
        commands.append("tellraw @a " + encoded)
    return commands
