sw_vers -productVersion; /usr/bin/git --version; ssh -V; python3 --version
for p in git git-filter-repo pipx; do brew info --json=v2 $p 2>/dev/null | python3 -c 'import json,sys; f=json.load(sys.stdin)["formulae"][0]; print(f["name"], f["versions"]["stable"])'; done
brew info --cask --json=v2 git-credential-manager | python3 -c 'import json,sys; f=json.load(sys.stdin)["casks"][0]; print(f["token"], f["version"])'
brew install -q git-filter-repo >/dev/null 2>&1; git filter-repo -h | grep sdr
