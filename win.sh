git --version; ssh -V; git credential-manager --version
for p in Git.Git Python.Python.3.14; do winget show -e --id $p --accept-source-agreements 2>/dev/null | tr -d '\r' | grep -E '^(Version|Found)'; done
python --version; python -m pip install -q git-filter-repo 2>&1 | tail -1; python -m pip list 2>/dev/null | grep -i filter; git filter-repo -h | grep sdr; python -m git_filter_repo -h | grep sdr
