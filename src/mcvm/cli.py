"""The mcvm command-line entry point."""

import argparse
from pathlib import Path

ROOT = Path.cwd()
GUEST_ROOT = ROOT / "build" / "guest"
DEFAULT_PACK = ROOT / "dist" / "datapacks" / "mcvm"
DEFAULT_BATCH = 512
DTB_ADDRESS = 0x81F00000


def build_pack(args: argparse.Namespace) -> None:
    from .datapack import RAM_BASE, generate

    generate(
        args.output,
        ((RAM_BASE, args.image.read_bytes()), (DTB_ADDRESS, args.dtb.read_bytes())),
        dtb=DTB_ADDRESS,
        batch=args.batch,
    )
    print(f"Datapack: {args.output.resolve()}")


def main() -> int:
    from . import console

    parser = argparse.ArgumentParser(
        prog="mcvm", description="Build and run the Minecraft RV32 Linux datapack."
    )
    commands = parser.add_subparsers(dest="command", required=True)
    pack = commands.add_parser("pack", help="Generate the Linux datapack")
    pack.add_argument("--image", type=Path, default=GUEST_ROOT / "Image")
    pack.add_argument("--dtb", type=Path, default=GUEST_ROOT / "mcvm.dtb")
    pack.add_argument("--output", type=Path, default=DEFAULT_PACK)
    pack.add_argument(
        "--batch", type=int, default=DEFAULT_BATCH,
        help="Initial instructions per tick on new worlds (1-2048; default: %(default)s)",
    )
    pack.set_defaults(handler=build_pack)

    console.register_commands(commands)

    args = parser.parse_args()
    try:
        return args.handler(args) or 0
    except (OSError, ValueError, RuntimeError) as error:
        parser.exit(1, f"mcvm: {error}\n")
    except KeyboardInterrupt:
        return 130
