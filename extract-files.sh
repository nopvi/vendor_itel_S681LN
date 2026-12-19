#!/bin/bash
set -e
DEVICE=S681LN
BOARD_VENDOR=itel
VENDOR=$BOARD_VENDOR
MY_DIR=$(cd -- "$(dirname -- "$0")" && pwd)
ANDROID_ROOT=${ANDROID_ROOT:-$(cd "$MY_DIR/../../.." && pwd)}
HELPER=${EXTRACT_UTILS_PATH:-$ANDROID_ROOT/tools/extract-utils/extract_utils.sh}
if [ ! -f "$HELPER" ]; then
    echo "missing LineageOS 20 extract-utils: $HELPER" >&2
    exit 1
fi
source "$HELPER"
setup_vendor "$DEVICE" "$BOARD_VENDOR" "$ANDROID_ROOT" false true
extract "$MY_DIR/proprietary-files.txt" "${1:-adb}"
python3 - "$MY_DIR" <<'PY'
from pathlib import Path
import sys
root = Path(sys.argv[1])
missing = []
for line in (root / 'proprietary-files.txt').read_text().splitlines():
    if not line or line.startswith('#'):
        continue
    path = line.lstrip('-').split(';')[0].split('|')[0].split(':')[-1]
    if not (root / 'proprietary' / path).is_file():
        missing.append(path)
if missing:
    raise SystemExit('missing blobs:\n' + '\n'.join(missing))
PY
python3 - "$MY_DIR" <<'PYLINK'
from pathlib import Path
import sys
root = Path(sys.argv[1])
for row in (root / 'proprietary-symlinks.txt').read_text().splitlines():
    if not row or row.startswith('#'):
        continue
    alias, target = row.split(':', 1)
    path = root / 'proprietary' / alias
    path.parent.mkdir(parents=True, exist_ok=True)
    if path.is_symlink() or path.exists():
        path.unlink()
    path.symlink_to(target)
PYLINK
"$MY_DIR/setup-makefiles.sh"
