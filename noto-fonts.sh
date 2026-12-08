cd /sources/noto-temp
for f in \
  "https://raw.githubusercontent.com/notofonts/latin-greek-cyrillic/main/fonts/NotoSans/hinted/ttf/NotoSans-Regular.ttf" \
  "https://raw.githubusercontent.com/notofonts/latin-greek-cyrillic/main/fonts/NotoSans/hinted/ttf/NotoSans-Bold.ttf" \
  "https://raw.githubusercontent.com/notofonts/latin-greek-cyrillic/main/fonts/NotoSans/hinted/ttf/NotoSans-Italic.ttf" \
  "https://raw.githubusercontent.com/notofonts/latin-greek-cyrillic/main/fonts/NotoSerif/hinted/ttf/NotoSerif-Regular.ttf" \
  "https://raw.githubusercontent.com/notofonts/latin-greek-cyrillic/main/fonts/NotoSerif/hinted/ttf/NotoSerif-Bold.ttf" \
  "https://raw.githubusercontent.com/notofonts/latin-greek-cyrillic/main/fonts/NotoSansMono/hinted/ttf/NotoSansMono-Regular.ttf" \
  "https://raw.githubusercontent.com/notofonts/latin-greek-cyrillic/main/fonts/NotoSansMono/hinted/ttf/NotoSansMono-Bold.ttf"
do
  curl -L -O "$f"
done
ls -lh /sources/noto-temp