cat > /tmp/run.sh <<'X'
t(){ echo "\$ $*"; eval "$*" 2>&1; echo "[exit $?]"; }
cd ~; export DEBIAN_FRONTEND=noninteractive
echo "-- both installed: packaged first, then pipx"
sudo -E apt-get install -y git-filter-repo pipx >/dev/null 2>&1; dpkg -L git-filter-repo | grep -E 'bin|git-core'
pipx install git-filter-repo >/dev/null 2>&1; t pipx ensurepath; tail -3 ~/.bashrc
echo "-- new terminal window (not a login)"; env -i HOME=$HOME USER=maya TERM=xterm PATH=/usr/local/bin:/usr/bin:/bin script -qc 'bash -ic "command -v git-filter-repo; git filter-repo -h | grep sdr"' /dev/null </dev/null
echo "-- after removing the packaged one"; sudo -E apt-get remove -y git-filter-repo >/dev/null 2>&1
env -i HOME=$HOME USER=maya TERM=xterm PATH=/usr/local/bin:/usr/bin:/bin script -qc 'bash -ic "command -v git-filter-repo; git filter-repo -h | grep sdr"' /dev/null </dev/null
X
for i in ubuntu:24.04 debian:12; do echo "=== RUN $i"; docker run --rm -v /tmp/run.sh:/run.sh $i bash -c 'apt-get -qq update; DEBIAN_FRONTEND=noninteractive apt-get -qq install -y sudo git >/dev/null 2>&1; useradd -m -s /bin/bash maya; echo "maya ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/maya; cp /etc/skel/.bashrc /home/maya/ 2>/dev/null; su - maya -c "timeout 200 bash /run.sh"'; done
echo "=== PPA on 22.04"; docker run --rm ubuntu:22.04 bash -c 'export DEBIAN_FRONTEND=noninteractive; apt-get -qq update; apt-get -qq install -y git software-properties-common >/dev/null 2>&1; git --version; add-apt-repository -y ppa:git-core/ppa >/dev/null 2>&1; echo $?; apt-get -qq update; apt-get -qq install -y git >/dev/null 2>&1; git --version; ssh -V'
for i in debian:12 ubuntu:24.04; do docker run --rm $i bash -c 'apt-get -qq update; for p in openssh-client nano curl gitk; do echo "$p $(apt-cache policy $p | sed -n "s/ *Candidate: //p")"; done'; done
