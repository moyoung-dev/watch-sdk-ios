#!/bin/bash
set -euo pipefail
[[ "$PLATFORM_NAME" == iphoneos ]] || exit 0
directory="$TARGET_BUILD_DIR/$FRAMEWORKS_FOLDER_PATH"
mkdir -p "$directory"
for name in SpeexKit JLLogHelper JLBmpConvertKit RTKOTASDK RTKLEFoundation; do
    source="$SRCROOT/../sdk/$name.framework"
    target="$directory/$name.framework"
    [[ -f "$source/$name" ]] || { echo "error: Missing $source. See sample/README.md."; exit 1; }
    rsync -a --delete --exclude '.DS_Store' "$source/" "$target/"
    rm -rf "$target/Headers" "$target/PrivateHeaders" "$target/Modules" "$target/_CodeSignature"
    if [[ "$CODE_SIGNING_ALLOWED" != NO && -n "${EXPANDED_CODE_SIGN_IDENTITY:-}" ]]; then
        codesign --force --sign "$EXPANDED_CODE_SIGN_IDENTITY" --timestamp=none "$target"
    fi
done
