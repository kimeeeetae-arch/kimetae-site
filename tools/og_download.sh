#!/bin/bash
# 오픈갤러리 작품 이미지를 홈페이지 i/ 폴더로 내려받습니다.
cd "$(dirname "$0")/../i" || exit 1
for n in 0044 0048 0053 0041 0045 0043 0042 0049 0073 0021 0022 0018 0026 0023 0025 0039 0029 0031 0030 0032 0058 0061 0060 0054 0047 0057 0056 0059 0046; do
  f="og-$n.jpg"
  if [ -s "$f" ]; then echo "이미 있음 $f"; continue; fi
  if curl -fsS -m 60 -o "$f" "https://og-data.s3.amazonaws.com/media/artworks/half/A0930/A0930-$n.jpg"; then echo "OK $f"; else echo "실패 $f"; rm -f "$f"; fi
done
echo "끝. 'OK'가 29개인지 확인하세요."
