"""Build a Vanilla Minecraft datapack containing the MCVM RV32 machine.

The fixed mcfunction sources are stored in the repository's ``datapack``
directory. This module generates the parts that depend on the guest images
and launch configuration.
"""

import json
from pathlib import Path
import re
from collections.abc import Iterable


RAM_BASE = 0x80000000
RAM_SIZE = 32 * 1024 * 1024
PAGE_WORDS = 256
PACK_FORMAT = (121, 0)
MAX_BATCH = 2048


def _signed32(value: int) -> int:
    value &= 0xFFFFFFFF
    return value if value < 0x80000000 else value - 0x100000000


def _set_score(name: str, value: int) -> str:
    return f"scoreboard players set #{name} vm {_signed32(value)}"


def _write(path: Path, content: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(content, encoding="utf-8", newline="\n")


def _write_json(path: Path, value: object) -> None:
    _write(path, json.dumps(value, indent=2, ensure_ascii=False) + "\n")


def _copy_static(source, destination: Path) -> None:
    for item in source.iterdir():
        target = destination / item.name
        if item.is_dir():
            _copy_static(item, target)
        else:
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_bytes(item.read_bytes())


def _reset_commands(pc: int, dtb: int) -> list[str]:
    commands = [_set_score("run", 0), _set_score("pc", pc), _set_score("next", pc)]
    commands.extend(
        _set_score(f"x{index}", dtb if index == 11 else 0)
        for index in range(32)
    )
    commands.extend([
        "data modify storage mcvm:vm args set value {}",
        "data modify storage mcvm:vm fetch_args set value {}",
        _set_score("fetch_page", -1),
        "data modify storage mcvm:uart io set value {rx:[],tx:[],out:[],loop:[]}",
    ])
    commands.extend(f"data remove storage mcvm:ram/{shard} pages" for shard in range(64))
    commands.extend([
        "function mcvm:image/load",
        "function mcvm:machine/reset",
        "function mcvm:device/reset",
    ])
    constants = [-2, -1, -2147483648, *(1 << index for index in range(31))]
    commands.extend(_set_score(f"c{value}", value) for value in constants)
    return commands


def _image_pages(images: Iterable[tuple[int, bytes]]) -> dict[int, list[int]]:
    pages: dict[int, list[int]] = {}
    ranges: list[tuple[int, int]] = []
    for address, data in images:
        if not isinstance(address, int) or isinstance(address, bool):
            raise ValueError(f"Invalid RAM image address: {address!r}")
        offset = address - RAM_BASE
        end = offset + len(data)
        if offset < 0 or end > RAM_SIZE or any(
            offset < previous_end and end > previous_start
            for previous_start, previous_end in ranges
        ):
            raise ValueError(f"Invalid or overlapping RAM image at {address!r}")
        ranges.append((offset, end))
        for index, byte in enumerate(data):
            if byte:
                position = offset + index
                word = position >> 2
                page, slot = divmod(word, PAGE_WORDS)
                if page not in pages:
                    pages[page] = [0] * PAGE_WORDS
                pages[page][slot] |= byte << ((position & 3) * 8)
    return pages


def _write_images(functions: Path, image_pages: dict[int, list[int]]) -> None:
    shards: dict[int, list[tuple[int, list[int]]]] = {}
    for page, words in image_pages.items():
        shards.setdefault(page >> 9, []).append((page, words))

    image_dir = functions / "image"
    loader = []
    for shard, pages in shards.items():
        name = f"shard_{shard}"
        loader.append(f"function mcvm:image/{name}")
        commands = [f"data modify storage mcvm:ram/{shard} pages set value {{}}"]
        for page, words in pages:
            encoded = ",".join(str(_signed32(word)) for word in words)
            commands.append(
                f"data modify storage mcvm:ram/{shard} pages.p{page} "
                f"set value [I;{encoded}]"
            )
        _write(image_dir / f"{name}.mcfunction", "\n".join(commands) + "\n")
    _write(
        image_dir / "load.mcfunction",
        "\n".join(loader or ["# Empty RAM image"]) + "\n",
    )
    keep = {f"shard_{shard}.mcfunction" for shard in shards}
    for path in image_dir.iterdir():
        if (
            re.fullmatch(r"shard_[0-9]+\.mcfunction", path.name)
            and path.name not in keep
            and not path.is_symlink()
            and path.is_file()
        ):
            path.unlink()


def generate(
    output: Path,
    images: Iterable[tuple[int, bytes]] = (),
    *,
    pc: int = RAM_BASE,
    dtb: int = 0,
    batch: int = 512,
) -> None:
    """Generate a datapack; images is an iterable of (physical address, bytes)."""
    if not isinstance(batch, int) or isinstance(batch, bool) or not 1 <= batch <= MAX_BATCH:
        raise ValueError(f"Batch size must be between 1 and {MAX_BATCH}")
    reset = _reset_commands(pc, dtb)
    image_pages = _image_pages(images)
    output = Path(output)
    functions = output / "data" / "mcvm" / "function"
    if (functions / "image").is_symlink():
        raise ValueError("Image function directory must not be a symlink")
    _copy_static(Path.cwd() / "datapack", functions)
    _write_json(output / "pack.mcmeta", {
        "pack": {
            "min_format": PACK_FORMAT,
            "max_format": PACK_FORMAT,
            "description": "MCVM RV32IMA",
        },
    })
    for tag in ("load", "tick"):
        _write_json(output / "data" / "minecraft" / "tags" / "function" / f"{tag}.json", {
            "values": [f"mcvm:{tag}"],
        })
    _write(functions / "reset.mcfunction", "\n".join(reset) + "\n")
    with (functions / "load.mcfunction").open("a", encoding="utf-8", newline="\n") as load:
        load.write(f"execute unless score #batch_limit vm matches -2147483648..2147483647 run scoreboard players set #batch_limit vm {batch}\n")
    commands = [
        "execute if score #batch_limit vm matches ..0 run scoreboard players set #batch_limit vm 1",
        f"execute if score #batch_limit vm matches {MAX_BATCH + 1}.. run scoreboard players set #batch_limit vm {MAX_BATCH}",
        "scoreboard players operation #batch_remaining vm = #batch_limit vm",
    ]
    for power in range(MAX_BATCH.bit_length() - 1, -1, -1):
        size = 1 << power
        commands.append(f"execute if score #batch_remaining vm matches {size}.. run function mcvm:batch/{size}")
        _write(functions / "batch" / f"{size}.mcfunction", (
            "function mcvm:step\n" * size
            + f"scoreboard players remove #batch_remaining vm {size}\n"
        ))
    _write(functions / "batch.mcfunction", "\n".join(commands) + "\n")
    _write_images(functions, image_pages)
