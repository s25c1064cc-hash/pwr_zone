#!/bin/bash -xv
# SPDX-FileCopyrightText: 2026 Kenshin Taniguchi
# SPDX-License-Identifier: BSD-3-Clause

ng () {
    echo "${1}行目が違うよ"
    res=1
}

res=0

### 正常系テスト (FTP=200) ###
out=$(printf "100\n120\n160\n200\n220\n260\n320\n" | ./pwr_zone -f 200)
expected=$(printf "Z1\nZ2\nZ3\nZ4\nZ5\nZ6\nZ7")
[ "${out}" = "${expected}" ] || ng "$LINENO"

### 境界値テスト (FTP=200) ###
out=$(printf "0\n110\n150\n180\n210\n240\n300\n" | ./pwr_zone -f 200)
expected=$(printf "Z1\nZ2\nZ3\nZ4\nZ5\nZ6\nZ7")
[ "${out}" = "${expected}" ] || ng "$LINENO"

### 空行スキップのテスト ###
out=$(printf "\n100\n\n200\n\n" | ./pwr_zone -f 200)
expected=$(printf "Z1\nZ4")
[ "${out}" = "${expected}" ] || ng "$LINENO"

### 異常系テスト ###
out=$(echo "abc" | ./pwr_zone -f 200 2>/dev/null)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(echo "-10" | ./pwr_zone -f 200 2>/dev/null)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(echo "150" | ./pwr_zone -f 0 2>/dev/null)
[ "$?" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

[ "${res}" = 0 ] && echo OK
exit $res
