# Install as a reader would, on one system. Fake values only.
cat > /tmp/run.sh <<'X'
t(){ echo "\$ $*"; eval "$*" 2>&1; echo "[exit $?]"; }
cd ~; git config --global user.name "Maya Torres"; git config --global user.email maya@example.com; git config --global init.defaultBranch main
t git --version; t git filter-repo --version
t "sudo DEBIAN_FRONTEND=noninteractive apt-get install -y pipx >/dev/null 2>&1"; t pipx --version
t pipx install git-filter-repo
echo "-- same window, before ensurepath"; t git filter-repo --version
t pipx ensurepath
echo "-- same window, after ensurepath"; t git filter-repo --version
cat > new.sh <<'Y'
t(){ echo "\$ $*"; eval "$*" 2>&1; echo "[exit $?]"; }
t "command -v git-filter-repo"; t git filter-repo --version; t "git filter-repo -h | grep sensitive-data-removal"
mkdir -p git-lab; cd git-lab; git init -q city-tours; cd city-tours; printf '# City Tours\n' > README.md; git add .; git commit -qm "Add a README"; cd ..
t git clone -q --bare city-tours old.git; t git clone -q old.git spill; cd spill
echo "API_TOKEN=FAKE-TOKEN-DO-NOT-USE-0000" > .env; git add .; git commit -q -m "Publish the prices online"; git tag -a v1.1.0 -m "Prices online"
echo "Key: FAKE-TOKEN-DO-NOT-USE-0000" >> README.md; git commit -q -a -m "Explain the settings"; t git push -q origin main v1.1.0; cd ..
echo "FAKE-TOKEN-DO-NOT-USE-0000==>REMOVED" > secrets.txt
t git clone -q --no-local old.git clean; cd clean
t "git filter-repo --sensitive-data-removal --replace-text ../secrets.txt | tail -4"
t 'git log --all --oneline -S "FAKE-TOKEN"'; t git show v1.1.0:.env; t tail -n 1 README.md; t git push --force --mirror origin; t 'git --git-dir=../old.git log --all --oneline -S "FAKE-TOKEN"'
Y
echo "-- new window"; timeout 120 bash -lic "bash new.sh" </dev/null 2>/dev/null
echo "-- with the packaged version"; rm -rf git-lab; sudo DEBIAN_FRONTEND=noninteractive apt-get install -y git-filter-repo >/dev/null 2>&1; pipx uninstall git-filter-repo; timeout 120 bash -lic "bash new.sh" </dev/null 2>/dev/null
X
chmod 644 /tmp/run.sh
for i in $1; do echo "=== RUN $i"; docker run --rm -v /tmp/run.sh:/run.sh $i bash -c 'apt-get -qq update; DEBIAN_FRONTEND=noninteractive apt-get -qq install -y sudo git >/dev/null 2>&1; useradd -m -s /bin/bash maya; echo "maya ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/maya; su - maya -c "bash /run.sh"'; done
