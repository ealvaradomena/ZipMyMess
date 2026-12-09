import os, pathlib, subprocess, tempfile, zipfile, time, statistics
script=pathlib.Path(__file__).resolve().parent.parent / 'zipmymess'
exts='r rmd rnw py pyw ipynb jl lua rb php pl pm java kt kts scala groovy go rs swift c h cc cpp cxx hpp cs js mjs cjs ts tsx jsx vue svelte css scss sass less html htm xml svg yml yaml json jsonc toml ini cfg conf properties sh bash zsh fish bat cmd ps1 sql graphql gql proto md mdx txt rst qmd tex do ado sas m stan bug jags pyi hs lhs ml mli fs fsx ex exs erl hrl clj cljs cljc lisp scm rkt dart zig nim vb vbs pas f f90 f95 asm s sol tcl hh hxx inl mm mts cts astro wat jinja jinja2 j2 hbs mustache ejs njk liquid tf hcl nix bicep cmake gradle mk bazel bzl bib cls sty bst typ org adoc ttl rdf owl n3 nt trig jsonld sparql rq cypher cql shacl pq dax fx tmdl pbip feature robot dot gv mmd mermaid puml plantuml'.split()
rejected='csv tsv jsonl ndjson log out lock patch diff pdf docx pptx xlsx png jpg webp gif ico woff woff2 ttf otf wasm tfvars'.split()
with tempfile.TemporaryDirectory() as d:
 p=pathlib.Path(d); expected=set()
 for i,e in enumerate(exts):
  for suffix in (e,e.upper()):
   n=f'f{i}.{suffix}'; (p/n).write_text('test'); expected.add(n)
 for e in rejected: (p/f'no.{e}').write_text('test')
 subprocess.run([script],cwd=p,check=True)
 archive=p/'zipmymess.zip'; before=archive.read_bytes()
 with zipfile.ZipFile(archive) as z:
  actual={n.removeprefix('zipmymess/') for n in z.namelist() if not n.endswith('/')}
  assert expected <= actual,expected-actual
  assert not any(f'no.{e}' in actual for e in rejected)
 print(f'Extension checks passed: {len(expected)} included filenames, {len(rejected)} excluded.')
 for cmd in ('bsdtar','cp','mv','find'):
  with tempfile.TemporaryDirectory() as fake:
   f=pathlib.Path(fake)/cmd; f.write_text('#!/bin/sh\nexit 42\n'); f.chmod(0o755)
   r=subprocess.run([script],cwd=p,env={**os.environ,'PATH':fake+':'+os.environ['PATH']},capture_output=True)
   assert r.returncode and archive.read_bytes()==before,cmd
   assert not list(p.glob('.zipmymess-pending.*')),cmd
 print('Injected failure checks passed: bsdtar, cp, mv, find.')
