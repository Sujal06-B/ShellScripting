read -p "Enter package name" package_name

eacho "updating system & Installing $package_name "

sudo apt-get update
sudo apt install $package_name
sudo systemctl start $package_name
sudo systemctl status $package_name


