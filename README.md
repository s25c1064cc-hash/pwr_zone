# pwr_zone

![test](https://github.com/s25c1064cc-hash/pwr_zone/actions/workflows/test.yml/badge.svg)

標準入力から受け取ったサイクリングのパワー値 (W) を, Cogganのパワーゾーン (Z1〜Z7) に分類して標準出力に出力するコマンドです.

## インストール

```bash
$ git clone https://github.com/s25c1064cc-hash/pwr_zone.git
$ cd pwr_zone

使い方-f (または --ftp) オプションでFTP (W) を指定し, 標準入力から1行に1つずつパワー値 (W) を渡します. -f を省略した場合のデフォルト値は250.0 Wです.Bash$ printf "100\n160\n200\n260\n" | ./pwr_zone -f 200
Z1
Z3
Z4
Z6
他のLinuxコマンドと組み合わせてゾーンごとの件数を集計する例:Bash$ printf "100\n120\n160\n200\n200\n" | ./pwr_zone -f 200 | sort | uniq -c
      1 Z1
      1 Z2
      1 Z3
      2 Z4
オプション-f, --ftp: 基準となるFTPの値 (W, 0より大きい数値)ゾーン基準ゾーンFTP比 (%)Z155未満Z255以上 75未満Z375以上 90未満Z490以上 105未満Z5105以上 120未満Z6120以上 150未満Z7150以上必要なソフトウェアPython 3.12テスト環境Ubuntu 24.04 (GitHub Actions)ライセンスこのソフトウェアパッケージは, 3条項BSDライセンスの下, 再頒布および使用が許可されます.© 2026 Kenma Taniguchi