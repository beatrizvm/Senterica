s=$(which sudo)
if [[ $s == "" ]]; then
    apt update
    apt -y install sudo
fi
h=$(history | tail | grep update)
if [[ $h == "" ]]; then
    sudo apt update
fi
# Add local bin
if [[ ! -d ~/bin ]]; then
    mkdir ~/bin
fi
# Install curl, phylonium, noweb, latexmk, biber
sudo apt install -y curl phylonium noweb latexmk biber
# Install Biobox
git clone https://github.com/evolbioinf/biobox
cd biobox
bash scripts/setup.sh
make
ln -s $(pwd)/bin/* ~/bin
# Install Neighbors
git clone https://github.com/evolbioinf/neighbors
cd neighbors
bash scripts/setup.sh
make
ln -s $(pwd)/bin/* ~/bin
# Install datasets
curl https://ftp.ncbi.nlm.nih.gov/pub/datasets/command-line/v2/linux-amd64/datasets -o ~/bin/datasets
chmod +x ~/bin/datasets
# Install dataformat
curl https://ftp.ncbi.nlm.nih.gov/pub/datasets/command-line/v2/linux-amd64/dataformat -o ~/bin/dataformat
chmod +x ~/bin/dataformat
