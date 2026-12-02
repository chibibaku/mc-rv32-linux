# 対応状況

| 対象 | 状況・制限 |
| --- | --- |
| 仮想 CPU・デバイス | RV32IMA、CSR、例外、CLINT、UART を実装 |
| ベアメタル | Vanilla と QEMU で `MCVM BAREMETAL PASS` を確認。QEMU 用ではミスアラインロードの例外アサートを省略 |
| Linux / BusyBox | Vanilla で Linux の起動、BusyBox へのコマンド入力とアプレット実行を確認 |
| チャット / UART | Minecraft チャットからゲストへの入力と UART 応答を確認。ライブクライアント上の UART 転送描画は未確認 |
| バッチ設定 | 範囲外の補正とワールド再読込・サーバー再起動後の設定保持を確認 |

- 検証結果は過去の実行に基づきます。現行構成での再検証は行っていません。
- 操作・再検証の手順は [リファレンス](docs/REFERENCE.md) を参照してください。
