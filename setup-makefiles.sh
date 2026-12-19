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
setup_vendor "$DEVICE" "$BOARD_VENDOR" "$ANDROID_ROOT" false false
write_makefile_header() { : > "$1"; }
write_blueprint_header() { : > "$1"; }
write_headers
write_makefiles "$MY_DIR/proprietary-files.txt" true
write_footers
python3 - "$MY_DIR" <<'PY'
from pathlib import Path, PurePosixPath
import posixpath
import re
import subprocess
import sys
root = Path(sys.argv[1])
source_libraries = set((root / 'source-libraries.txt').read_text().splitlines())
needed_re = re.compile(r'Shared library: \[([^]]+)\]')

def source_deps(path):
    dynamic = subprocess.run(['readelf', '-d', str(path)], capture_output=True, text=True, check=True)
    return sorted({name[:-3] for name in needed_re.findall(dynamic.stdout)
                   if name.endswith('.so') and (name.startswith('android.') or name[:-3] in source_libraries)})

def complete_module(match):
    block = match.group(0)
    sources = re.findall(r'srcs: \["([^"]+)"\]', block)
    if match.group(1) == 'binary':
        path = root / sources[0]
        block = block.replace('\n\towner:', f'\n\tstem: "{path.name}",\n\towner:', 1)
        bits = path.read_bytes()[4]
        block = block.replace('\n\towner:', f'\n\tcompile_multilib: "{32 if bits == 1 else 64}",\n\towner:', 1)
        deps = source_deps(path)
        if deps:
            block = block.replace('\n\towner:', '\n\tshared_libs: [' + ', '.join('"' + dep + '"' for dep in deps) + '],\n\towner:', 1)
    else:
        for src in sources:
            deps = source_deps(root / src)
            if deps:
                needle = f'srcs: ["{src}"],'
                block = block.replace(needle, needle + '\n\t\t\tshared_libs: [' + ', '.join('"' + dep + '"' for dep in deps) + '],')
    return block

bp = root / 'Android.bp'
bp.write_text(re.sub(r'^cc_prebuilt_(library_shared|binary) \{.*?^\}', complete_module,
                     bp.read_text(), flags=re.M | re.S))
lines = ['\nifeq ($(TARGET_DEVICE),S681LN)']
for row in (root / 'proprietary-symlinks.txt').read_text().splitlines():
    if not row or row.startswith('#'):
        continue
    alias, target = row.split(':', 1)
    partition, relative = alias.split('/', 1)
    dest = '$(TARGET_OUT_VENDOR)/' + relative
    provider = posixpath.normpath(str(PurePosixPath(alias).parent / target))
    provider = '$(TARGET_OUT_VENDOR)/' + provider.split('/', 1)[1]
    lines += [f'{dest}: {provider}', '\t@mkdir -p $(dir $@)',
              f'\t$(hide) ln -sf {target} $@',
              f'ALL_DEFAULT_INSTALLED_MODULES += {dest}', '']
lines += ['endif', '']
with (root / 'Android.mk').open('a') as stream:
    stream.write('\n'.join(lines))
PY
