sw_vers -productVersion; /usr/bin/git --version; ssh -V; brew update >/dev/null 2>&1
for p in git git-filter-repo; do brew info $p 2>/dev/null | head -1; done; brew info --cask git-credential-manager 2>/dev/null | head -1
python3 --version
