# Tries the Python install manager with the history cleaner.
t(){ echo "\$ $*"; eval "$*" 2>&1 | tail -12; echo "[exit $?]"; }
export PATH=$(echo "$PATH" | tr ':' '\n' | grep -v -i 'hostedtoolcache.*python' | paste -sd:)
t "winget search python --source winget --accept-source-agreements --disable-interactivity | grep -i -E 'Python.Python.3.1[45]|install ?manager'"
t "winget install -e --id Python.PythonInstallManager --accept-source-agreements --accept-package-agreements --disable-interactivity | tail -3"
t "powershell -Command \"[Environment]::GetEnvironmentVariable('Path','User')\" | tr ';' '\n' | grep -i -E 'python|WindowsApps'"
t "type -a python py pymanager"
t "python --version"; t "py install 3.14"; t "python --version"
t "python -m pip install git-filter-repo"; t "git filter-repo --version"; t "python -m git_filter_repo --version"
