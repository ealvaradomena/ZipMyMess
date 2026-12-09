#!/usr/bin/env bash
set -euo pipefail
script=$(cd "$(dirname "$0")/.." && pwd)/zipmymess
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
cd "$work"
mkdir -p old api_runs _patchmymess .ssh .config/gcloud renv/library renv empty drafts .Rproj.user
for f in old/a.py api_runs/a.py _patchmymess/a.py .ssh/a.py .config/gcloud/a.py renv/library/a.py renv/activate.R drafts/a.py .Rproj.user/a.py a.py a.min.js .npmrc .env .env.example x.tfvars x.tfvars.example x.csv x.wasm x.wat README 'a space.py' $'line\nbreak.py'; do printf 'test\n' > "$f"; done
printf '#!/usr/bin/env bash\n' > tool
ln -s a.py link.py
ZIPMYMESS_EXTRA_EXCLUDES=drafts ZIPMYMESS_EXTRA_FILE_EXCLUDES='a space.py' "$script"
python - <<'PY'
import zipfile
with zipfile.ZipFile('zipmymess.zip') as z:
 n=set(z.namelist()); p='zipmymess/'
 for f in ['old/a.py','api_runs/a.py','renv/activate.R','a.py','.env.example','x.tfvars.example','x.wat','README','line\nbreak.py','tool']: assert p+f in n,f
 for f in ['_patchmymess/a.py','.ssh/a.py','.config/gcloud/a.py','renv/library/a.py','drafts/a.py','.Rproj.user/a.py','a.min.js','.npmrc','.env','x.tfvars','x.csv','x.wasm','a space.py','link.py']: assert p+f not in n,f
 inv=z.read(p+'wd_view.txt').decode(); assert '.ssh' not in inv and '.npmrc' not in inv and 'gcloud' not in inv; assert 'empty\tdirectory' in inv and 'link.py\tsymlink' in inv and '_patchmymess\tpruned' in inv
PY
cp zipmymess.zip previous.zip
for limit in ZIPMYMESS_MAX_FILES ZIPMYMESS_MAX_FILE_BYTES ZIPMYMESS_MAX_TOTAL_BYTES; do
 if env "$limit=1" "$script"; then exit 1; fi
 cmp previous.zip zipmymess.zip
done
if ZIPMYMESS_EXTRA_EXCLUDES='a::b' "$script"; then exit 1; fi
if "$script" --version extra; then exit 1; fi
touch wd_view.txt
if "$script"; then exit 1; fi
cmp previous.zip zipmymess.zip
printf 'All regression checks passed.\n'
