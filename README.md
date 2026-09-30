# setup
mkdir -p ~/dotfiles/
cd ~/dotfiles/
git clone https://github.com/lukasjehna/dotfiles.git
chmod +x setup.sh
./setup.sh # move dotfiles in the dedicated folder and setup symlink

# usage
Only change the files in  ~/dotfiles. Changes in the ~/.bashrc might get overwritten if the text editor does not use the symbolic link to the source file.
