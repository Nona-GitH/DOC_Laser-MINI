#!/bin/bash

## Note ##
# This script was designed to be run under Ubuntu OS. If the OS is Debian, sudo command has to be removed from the script or the user has to be in the sudoers file #

uses sudo command, so if the operative system 

# Directory where will be placed the Development Environment
development_dir="${HOME}/developmentEnvironment"
# Directory where the script actually is.
working_dir="`pwd`"
# url of the Qt Creator (32 bits)
qt_download_resource="https://download.qt.io/official_releases/qtcreator/3.0/3.0.1/qt-creator-opensource-linux-x86-3.0.1.run"

echo "--------------------------------------------------"
echo "Setting up the environment Structure..."

if [ -d ${development_dir} ];
then
	echo "ERROR: The directory ${development_dir} exist. Remove it manually before continue."
	exit -1
else
	mkdir ${development_dir}
fi

tar -xzvf EnvironmentFiles.tar.gz -C ${development_dir}

# place user keys for VPN connection inside the Develpment Environment
cp ${working_dir}/keys/ca.crt ${development_dir}/vpnFiles/keys
echo "ca ${working_dir}/keys/ca.crt" >> ${development_dir}/vpnFiles/megabay.ovpn

diff -q ${working_dir}/keys/ ${development_dir}/vpnFiles/keys/ | cut -f2 -d':' | cut -f2 -d' ' | echo "cert ${development_dir}/vpnFiles/keys/"`grep .crt` >> ${development_dir}/vpnFiles/megabay.ovpn

ls keys/  | echo "key  ${development_dir}/vpnFiles/keys/"`grep .key` >>  ${development_dir}/vpnFiles/megabay.ovpn

cp keys/* ${development_dir}/vpnFiles/keys/

echo "Done!"
echo ""

cd ${development_dir}

echo "Configuring Libraries and Toolchain..."
# Display Libs
sudo tar -xhzvf tslib.tar.gz -C /home/
rm tslib.tar.gz

# Qt libs
sudo tar -xhzvf Qt3.tar.gz -C /usr/local/
rm Qt3.tar.gz

# toolchain
sudo cp arm-linux-gcc-4.4.3.tar.gz /tmp/
cd /tmp/
if [ -d ${development_dir} ];
then
	echo "ERROR: The directory `pwd`\linux-friendlyARM exist. Remove it manually before continue."
	exit -1
else
	mkdir linux-friendlyARM
fi
sudo mv arm-linux-gcc-4.4.3.tar.gz linux-friendlyARM/
cd linux-friendlyARM

sudo tar xvzf arm-linux-gcc-4.4.3.tar.gz -C /
#This command will extract arm-linux-gcc to the directory    /opt/FriendlyArm/toolschain/4.4.3

cd /opt/FriendlyARM/toolschain/4.4.3/bin/

sudo echo "PATH=\$PATH:/opt/FriendlyArm/toolschain/4.4.3/bin" >> /root/.bashrc
sudo echo "PATH=\$PATH:/opt/FriendlyArm/toolschain/4.4.3/bin" >> ${HOME}/.bashrc

rm /tmp/linux-friendlyARM/arm-linux-gcc-4.4.3.tar.gz

echo "Done!"

echo "Installing Qt Creator ...."

if [ ! -f qt-creator-opensource-linux-x86-3.0.1.run ];
	then 
		wget ${qt_download_resource};
fi;

sudo ./qt-creator-opensource-linux-x86-3.0.1.run

echo "Done!"
echo ""
echo "--- End of the process ---"
