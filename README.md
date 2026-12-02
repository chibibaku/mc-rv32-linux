# RV32 Linux on Minecraft Datapack

![image](/docs/assets/uart-init.png)


Minecraft Java Edition 26.3 ( バニラ, サーバー ) 上で、データパックのみで実装された RV32IMA 仮想マシンと Linux 6.12, BusyBox を動かします。

> [!NOTE]
> 所要時間 全体で2時間くらいは想定したほうがよさそうです
> 
> 内訳 :
>  - 環境構築とビルドに 1時間
>  - データパック実行からシェルまで 30分
>
> 参考値 :
> - Threadripper 1950X
> - 仮想マシンIPS 12,000 ~ 17,000
> - 命令カウンタ合計値2246万
>
> ※セットアップはRepoをAIに投げればやってくれるはず...

## 必要なもの

- Minecraft Java Edition 26.3 のサーバー JAR
- Java 25
- Python 3.12、uv
- Linux / WSL とゲストビルドに必要なツール（[ビルド手順](docs/REFERENCE.md#ゲストイメージのビルド)）

## クイックスタート

リポジトリのルートで操作します。

1. ゲストイメージのビルド (WSL上)

   ```sh
   bash guest/build-busybox.sh
   bash guest/build.sh
   ```

2. データパックの生成

   ```sh
   uv run mcvm pack
   ```

3. サーバーの準備
   - [server.properties.example](server/server.properties.example) を同じ `server/` 内に `server.properties` としてコピーします。
   - [Minecraft 26.3 サーバー JAR](https://piston-data.mojang.com/v1/objects/33680f5f2ac32864d6d7cf5e56a705fdb3e05f4c/server.jar) を `server/server.jar` として保存します。
   - `server/world/datapacks/` を作成し、`dist/datapacks/mcvm/` をその中にコピーします。

4. サーバーを起動

   ```sh
   cd server
   java -Xms6g -Xmx6g -XX:ActiveProcessorCount=4 -jar server.jar nogui
   ```

   初回起動時は、Minecraft EULA に同意する必要があります。

   ```text
   whitelist add [プレイヤー名]
   op [プレイヤー名]
   gamerule minecraft:max_command_sequence_length 2000000
   scoreboard players set #batch_limit vm 768
   tick rate 40
   function mcvm:reset
   function mcvm:start
   ```

   ゲストへの入力・UART 表示には、 [Python ブリッジ](docs/REFERENCE.md#uartチャットブリッジpython) を使用します。

5. 30分くらい待ちます
   
   (途中15分くらいログが更新されない時間があっても焦らない)

   ![image](/docs/assets/uart-uname.png)

   `/ #`が出たら準備完了 お好きなコマンドをどうぞ

- `function mcvm:stop`：ゲストを一時停止
- `function mcvm:reset`：ゲストの状態を消去して初期化

## ドキュメント

- [リファレンス](docs/REFERENCE.md)：操作、実装構成、ビルド、検証
- [対応状況](PROGRESS.md)：確認済みの機能と制限

## 参照・関連プロジェクト

| 参照先 | 用途 |
| --- | --- |
| [rv32emu](https://github.com/sysprog21/rv32emu)、[mini-rv32ima](https://github.com/cnlohr/mini-rv32ima) | RISC-V エミュレーターの参照 |
| [Buildroot](https://buildroot.org/)、[BusyBox](https://busybox.net/)、[uClibc-ng](https://uclibc-ng.org/) | ゲストのユーザーランドとビルド |
| [mini-rv32ima-images](https://github.com/cnlohr/mini-rv32ima-images) | 初期検証に使用した参照イメージ |

## ライセンス

[MIT](/LICENSE)

Minecraft および一切の先行プロジェクトとは関係の無い非公式です