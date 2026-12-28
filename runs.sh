# Install as a reader would and go through the whole exercise. Fake values only.
P='export DEBIAN_FRONTEND=noninteractive; (apt-get -qq update; apt-get -qq install -y sudo git || dnf -q install -y sudo git util-linux-script util-linux) >/dev/null 2>&1; useradd -m -s /bin/bash maya; echo "maya ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/maya; cp /etc/skel/.bashrc /home/maya/ 2>/dev/null; chown maya /home/maya/.bashrc'
echo "=== $1"; docker run --rm -v $PWD:/x $1 bash -c "$P; cp /x/sec.txt /sec.sh; cp /x/$2.txt /ins.sh; chmod 644 /sec.sh /ins.sh; su - maya -c 'timeout 300 bash /ins.sh'"
