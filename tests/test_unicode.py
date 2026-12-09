import os, pathlib, subprocess, tempfile, unicodedata, zipfile, sys
bash = os.environ.get("ZMM_TEST_BASH", "bash")
script = pathlib.Path(__file__).resolve().parent.parent / 'zipmymess'
normalize = lambda s: unicodedata.normalize('NFC', s)
names = ['résumé.md', '日本語.txt', 'análisis estadístico/regresión.R', "日本語 O'Brien.py", 'source files/my script.py', 'price $100.py']
if os.name != 'nt':
    names += ['日本語\nline.py', '日本語\tline.py', '日本語\\line.py', '日本語\x01line.py']
with tempfile.TemporaryDirectory() as d:
    p = pathlib.Path(d)
    for i, name in enumerate(names):
        f = p / name
        f.parent.mkdir(parents=True, exist_ok=True)
        f.write_bytes(str(i).encode())
    subprocess.run([bash, str(script)], cwd=p, check=True)
    with zipfile.ZipFile(p / 'zipmymess.zip') as z:
        assert z.testzip() is None
        for name in ['wd_view.txt', 'ZIPMYMESS_FILE_MAP.txt']:
            data = z.read('zipmymess/' + name).decode('utf-8')
            assert '日本語' in data and 'résumé' in normalize(data)
        lines = z.read('zipmymess/ZIPMYMESS_FILE_MAP.txt').decode().split('\n')[:-1]
        # Only evaluate trusted fixture paths emitted by the script under test.
        # Pass UTF-8 bytes via stdin, not Windows process arguments.
        decoded = subprocess.check_output(
            [bash, '-c', 'while IFS= read -r line; do eval "set -- $line"; printf "%s\\0" "$1"; done'],
            input=('\n'.join(lines) + '\n').encode('utf-8'),
        ).decode('utf-8').split('\0')[:-1]
        assert set(map(normalize, decoded)) == set(map(normalize, names)), decoded
        print('Unicode metadata and escaping: PASS', flush=True)
        actual = {normalize(i.filename.removeprefix('zipmymess/')): z.read(i) for i in z.infolist() if not i.is_dir()}
        assert all(actual.get(normalize(n)) == str(i).encode() for i,n in enumerate(names)), 'ZIP filename encoding or content mismatch'
        print('Unicode archive filenames and content: PASS')
