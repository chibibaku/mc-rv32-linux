# リファレンス

- [クイックスタート](../README.md#クイックスタート)
- コマンドは特に記載がなければリポジトリのルートで実行します。
- サーバー設定の内容は [server.properties.example](../server/server.properties.example) を参照してください。

## 機能と実装

| 機能 | 実装 | 主な場所 |
| --- | --- | --- |
| CLI・パック生成 | Python | [`cli.py`](../src/mcvm/cli.py)、[`datapack.py`](../src/mcvm/datapack.py) |
| UART・チャットブリッジ | Python | [`console.py`](../src/mcvm/console.py)、[`chat_bridge.py`](../src/mcvm/chat_bridge.py) |
| CPU・命令・算術 | mcfunction | [`cpu/`](../datapack/cpu/)、[`alu/`](../datapack/alu/)、[`csr/`](../datapack/csr/) |
| メモリ・デバイス・例外 | mcfunction | [`ram/`](../datapack/ram/)、[`bus/`](../datapack/bus/)、[`clint/`](../datapack/clint/)、[`uart/`](../datapack/uart/)、[`machine/`](../datapack/machine/) |
| Linux・BusyBox ビルド | shell / アセンブリ / DTS | [`guest/`](../guest/) |
| ベアメタル検証 | shell / アセンブリ | [`build-baremetal.sh`](../guest/build-baremetal.sh)、[`baremetal.S`](../guest/baremetal.S) |
| Python テスト | Python | [`tests/`](../tests/) |

`datapack.py` はルートの `datapack/` にある固定の mcfunction をコピーし、ゲストイメージ、初期化、命令バッチなどを生成します。

### 仮想ハードウェア

| 項目 | 構成 |
| --- | --- |
| CPU | 1 hart、RV32IMA、Zicsr、Zifencei、M-mode、U-mode |
| RAM | `0x80000000` から 32 MiB、1 KiB 単位の NBT int_array ページ |
| CLINT | `0x02000000`、mtime / mtimecmp / msip |
| UART | `0x10000000`、8250/16550 のポーリング I/O |
| ゲスト配置 | Linux Image は `0x80000000`、DTB は `0x81f00000` |

## パック生成（Python）

```sh
uv run mcvm pack
uv run mcvm pack --help
```

| オプション | 既定値 | 用途 |
| --- | --- | --- |
| `--image` | `build/guest/Image` | ゲストイメージ |
| `--dtb` | `build/guest/mcvm.dtb` | デバイスツリー |
| `--output` | `dist/datapacks/mcvm` | 生成先 |
| `--batch` | `512` | ワールドにバッチ値が未設定の場合の初期値（1〜2048） |

- 更新先に直接生成する場合：`uv run mcvm pack --output server/world/datapacks/mcvm`。
- 稼働中のゲストは反映前に `function mcvm:stop` で停止し、生成後にサーバーコンソールで `reload`、必要に応じて `function mcvm:start` で再開します。
- イメージ自体を更新した場合、新しいイメージの読み込みには `function mcvm:reset` が必要です。リセットはゲスト状態を消去します。
- 再生成しても保存済みの `#batch_limit` は維持されます。

## ゲストの操作（mcfunction）

サーバーコンソールで実行します。

| コマンド | 用途 |
| --- | --- |
| `function mcvm:start` / `function mcvm:stop` | 実行の開始・再開 / 一時停止 |
| `function mcvm:step` | 1 ステップ進める。WFI 待機中などは命令を実行しない場合あり |
| `function mcvm:reset` | ゲスト状態を初期化 |
| `scoreboard players get #run vm` | 実行状態を確認 |
| `scoreboard players set #batch_limit vm <整数>` | 1 tick あたりの命令数の上限を設定 |
| `function mcvm:uart/drain` | UART 出力を読み取りバッファへ移動 |
| `data get storage mcvm:uart io.out` | UART 出力バイトを表示 |

- `#batch_limit` の範囲は 1〜2048。範囲外の値は次のバッチ開始時に補正されます。
- 1 tick の処理量とサーバー負荷はバッチ上限に依存します。function command sequence の上限が低いと、設定した命令数まで実行できない場合があります。
- `stop` はサーバー自体を保存・終了します。`function mcvm:stop` はゲストのみを一時停止します。

## UART・チャットブリッジ（Python）

- サーバー停止中に `server/server.properties` で `enable-rcon=true` と `rcon.password` を設定し、サーバーを起動します。
- `MCVM_RCON_PASSWORD` にサーバーと同じパスワードを設定します。
- サーバーの `latest.log` が存在してから接続します。ブリッジは接続時点以降のログを読みます。

```powershell
$env:MCVM_RCON_PASSWORD = 'local-secret'
uv run mcvm console
```

Linux / WSL では `export MCVM_RCON_PASSWORD='local-secret'` を使います。`Ctrl+C` はブリッジを切断します。

| オプション | 既定値 | 用途 |
| --- | --- | --- |
| `--log` | `server/logs/latest.log` | サーバーログ |
| `--uart-log` | `server/uart.log` | UART の生出力 |
| `--port` | `25575` | ローカル RCON ポート |
| `--noninteractive` | 指定なし | 端末からの入力を無効化 |

| 入力 | 動作 |
| --- | --- |
| 端末または通常チャットの1行 | ゲストへ送信 |
| 端末の `:mc <server command>` | サーバーコマンドを送信 |
| 端末の `::mc...` | 先頭の `:` を1つ除いてゲストへ送信 |

## ゲストイメージのビルド

- Linux / WSL で実行します。
- 必要なツール：Clang/LLVM 18、LLD、GNU make、GCC、flex、bison、bc、Perl、`dtc`、`fdtput`、curl、xz。

```sh
bash guest/build-busybox.sh
bash guest/build.sh
```

| 環境変数 | 用途 |
| --- | --- |
| `MCVM_BUSYBOX` | 組み込む BusyBox。既定は `build/guest/busybox` |
| `MCVM_BUSYBOX_LINKS` | BusyBox のアプレット一覧。既定は BusyBox のパスに `.links` を付加 |
| `MCVM_GUEST_CACHE` | ビルド用キャッシュ。既定は `~/.cache/mcvm` |
| `MCVM_JOBS` | make の並列数 |
| `MCVM_LLVM` | Linux ビルド時の LLVM 指定。既定は `-18` |
| `MCVM_RNG_SEED` | DTB に設定する 64 桁の16進数シード |

- キャッシュにはソース、ダウンロード物、中間物が残り、再利用されます。BusyBox ビルドはキャッシュ内の Buildroot ソースに soft-float の修正を加えます。
- `MCVM_RNG_SEED` を指定しない場合、DTB に新しい乱数シードを設定します。
- 別の BusyBox を使う場合は、それに対応するアプレット一覧も用意します。

## 検証

Python の単体テスト：

```sh
uv run python -m unittest discover -s tests
```

Linux / WSL でベアメタルイメージを生成し、QEMU で実行：

```sh
bash guest/build-baremetal.sh
qemu-system-riscv32 -machine virt -m 32M -smp 1 -bios none -kernel build/baremetal/reference.elf -nographic -monitor none
```

- 成功時の出力：`MCVM BAREMETAL PASS`。
- Vanilla 用は `uv run mcvm pack --image build/baremetal/baremetal.bin --dtb build/guest/mcvm.dtb --output dist/datapacks/mcvm-baremetal` で生成します。
- QEMU 用の検証はミスアラインロードの例外アサートを省略します。

## ローカルの生成先

| 場所 | 内容 |
| --- | --- |
| `build/guest/` | Linux、DTB、BusyBox |
| `build/baremetal/` | ベアメタル検証用イメージ |
| `dist/datapacks/` | 生成したデータパック |
| `server/` | サーバー JAR、ワールド、ログ。設定例のみ Git 管理対象 |
