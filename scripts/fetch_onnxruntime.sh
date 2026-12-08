#!/usr/bin/env bash
# Downloads Microsoft's prebuilt ONNX Runtime 1.20.0 for iOS from the official NuGet
# package (Microsoft.ML.OnnxRuntime, owner Microsoft), verifies its SHA-256 and unpacks
# onnxruntime.xcframework into Packages/OnnxRuntime/ for the local Swift package.
set -euo pipefail

VERSION="1.20.0"
SHA256="36dbafacb1bc532e92d02371bd70582a61105872561fc9982314854d1c7ebf72"
URL="https://api.nuget.org/v3-flatcontainer/microsoft.ml.onnxruntime/${VERSION}/microsoft.ml.onnxruntime.${VERSION}.nupkg"

cd "$(dirname "$0")/.."
DEST="Packages/OnnxRuntime/onnxruntime.xcframework"
if [ -d "$DEST" ]; then
  echo "$DEST already present"
  exit 0
fi

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
curl -fsSL -o "$tmp/ort.nupkg" "$URL"
echo "${SHA256}  $tmp/ort.nupkg" | shasum -a 256 -c -
unzip -q -o "$tmp/ort.nupkg" "runtimes/ios/native/onnxruntime.xcframework.zip" -d "$tmp"
unzip -q "$tmp/runtimes/ios/native/onnxruntime.xcframework.zip" -d "$tmp/xcf"
mv "$tmp/xcf/onnxruntime.xcframework" "$DEST"
echo "Installed ONNX Runtime ${VERSION} xcframework"
