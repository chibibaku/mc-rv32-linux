import json
import unittest

from mcvm.chat_bridge import (
    TerminalSanitizer,
    guest_chat_commands,
    guest_input_commands,
    parse_player_chat,
)


class ChatBridgeTests(unittest.TestCase):
    def test_parse_ordinary_chat_only(self):
        self.assertEqual(
            parse_player_chat("[01:23:45] [Server thread/INFO]: <Player_1> echo 日本語"),
            ("Player_1", "echo 日本語"),
        )
        self.assertEqual(
            parse_player_chat("[01:23:45] [Server thread/INFO]: [Not Secure] <p> :mc stop"),
            ("p", ":mc stop"),
        )
        for line in (
            "[01:23:45] [Server thread/INFO]: [Not Secure] [Server] <p> stop",
            "[01:23:45] [Server thread/INFO]: System chat: <p> stop",
            "[01:23:45] [Worker/INFO]: <p> stop",
            "[01:23:45] [Server thread/INFO]: <bad-name> stop",
        ):
            self.assertIsNone(parse_player_chat(line))

    def test_player_input_uses_numeric_utf8_bytes(self):
        line = 'printf "日本語😀"; :mc stop'
        commands = guest_input_commands(line)
        self.assertEqual(
            [int(command.rsplit(" ", 1)[1]) for command in commands],
            list((line + "\n").encode("utf-8")),
        )
        self.assertNotIn(";", "\n".join(commands))
        self.assertNotIn("stop", "\n".join(commands))
        control_filtered = guest_input_commands("A\x1bB")
        self.assertEqual(
            [int(command.rsplit(" ", 1)[1]) for command in control_filtered],
            list(b"AB\n"),
        )
        with self.assertRaises(ValueError):
            guest_input_commands("one\ntwo")

    def test_terminal_sanitizer_handles_split_escape_sequences(self):
        sanitize = TerminalSanitizer()
        self.assertEqual(sanitize.feed("A\r\n\x1b[3"), "A\n")
        self.assertEqual(sanitize.feed("1mred\x1b]0;evil"), "red")
        self.assertEqual(sanitize.feed("\x1b\\tail\x07😀"), "tail😀")

    def test_tellraw_is_json_escaped_and_bounded(self):
        commands = guest_chat_commands('x"\\\n😀', 3)
        self.assertEqual(len(commands), 2)
        texts = [json.loads(command[len("tellraw @a ") :])["text"] for command in commands]
        self.assertEqual("".join(texts).replace("[Linux] ", ""), 'x"\\\n😀')
        self.assertEqual(guest_chat_commands(""), [])
        self.assertTrue(all(command.startswith("tellraw @a {") for command in commands))


if __name__ == "__main__":
    unittest.main()
