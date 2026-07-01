# garrys-mod-publisher-linux-cli
script for publishing and updating garrys mod addons for linux  

## paths
addons: ~/.local/share/Steam/steamapps/common/GarrysMod/garrysmod/addons  

## install
### for current user
* download the syslbuild release (NOT THE REPOSITORY BRANCH): https://github.com/igorkll/garrys-mod-publisher-linux-cli/releases
* unpack it in a convenient place
* launch install_user.sh
* wait for the installation process to finish
* the unpacked files can now be deleted
### for all users
* download the syslbuild release (NOT THE REPOSITORY BRANCH): https://github.com/igorkll/garrys-mod-publisher-linux-cli/releases
* unpack it in a convenient place
* launch install_root.sh from root
* wait for the installation process to finish
* the unpacked files can now be deleted

## usage
launch steam first before using it!  
publish: gmpublish ADDON_NAME  
update: gmpublish ADDON_NAME WORKSHOP_ID  
