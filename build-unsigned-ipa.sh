#!/bin/bash
set -euo pipefail

cd "$(dirname "$0")"

if ! command -v xcodegen >/dev/null 2>&1; then
  echo "请先安装 XcodeGen：brew install xcodegen"
  exit 1
fi

xcodegen generate --spec project.yml
xcodebuild \
  -project JapaneseQuiz.xcodeproj \
  -scheme JapaneseQuiz \
  -configuration Release \
  -sdk iphoneos \
  -destination 'generic/platform=iOS' \
  -derivedDataPath build \
  CODE_SIGNING_ALLOWED=NO \
  CODE_SIGNING_REQUIRED=NO \
  CODE_SIGN_IDENTITY="" \
  build

mkdir -p Payload
rm -rf Payload/JapaneseQuiz.app
cp -R build/Build/Products/Release-iphoneos/JapaneseQuiz.app Payload/
rm -f JapaneseQuiz-unsigned.ipa
zip -qry JapaneseQuiz-unsigned.ipa Payload

echo "已生成：$(pwd)/JapaneseQuiz-unsigned.ipa"
