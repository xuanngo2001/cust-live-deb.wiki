---
title: Developer manual
---

# Create hybrid ISO

1. Clone the git repository(e.g. `git clone https://github.com/limelime/cust-live-deb.git`)
1. Import the wiki to `./scripts/settings/doc/`.
1. `./cld.sh <SYSTEM> <DEB_REPO_URL>`. 
    * **SYSTEM** can be:
        * min: Strict minimum system with JWM light-weight window manager. From there, you can add your desired applications.
        * std: Standard system includes minimum system + common applications.
        * all: Will execute all scripts in `./scripts/repository/`.
    * **DEB_REPO_URL** is the URL to the Debian repository(e.g. http://ftp.debian.org/debian/).
1. `cust-live-deb-64-<SYSTEM>_YYYY-MM-DD_HH.MM.SS.iso` will be created.

# Add / Remove applications
Installation scripts are residing in `./scripts/repository/` directory.

## Script name nomenclature
*  Script name must starts with `inst-` and end with `.sh`.
    * `inst-`: Install.
    * `-min-`: Minimum system.
    * `-min-con-`: Minimum console.
    * `-min-win-`: Require X window.
    * `-xtra-`: Extra, no required for the system to work properly.
    * `-std-`: Standard system.
    * `-zclean-`: Clean up scripts that will run at the end.


## Add new script
- Copy the template script file `inst.template.sh` and rename it using the [nomenclature](#script-name-nomenclature) stated above.
- Scripts are executed in alphabetically order.
- Before any script is run, the whole `./scripts/` directory is copied to `/root/` of the chroot environment.
- Write your script as if you are located at `/root/scripts/`.
- Put your script file in `./scripts/repository/`. It will be copied from `./scripts/repository/inst-your-script.sh` to `/root/scripts/inst-your-script.sh` and then run from `/root/scripts/`.
- Put your setting files in `./scripts/settings/`, if needed.
- Put your binary files in `./scripts/settings/binary/`, if needed.

## Scripts to exclude
To exclude a specific script from the installation, add its name in `./scripts/scripts-ex.lst`, 1 per line.

# Help
## Get version of zfs
    dkms status
    # OR
    ZFS_VERSION=$(modinfo zfs | grep ^version | tr -s ' ')
    echo ${ZFS_VERSION}
    
## Manually test the installation script within chroot environment

    ./in-chroot.sh
    apt-get udpate
    cd /root/scripts/
    cp repository/YOUR_SCRIPT.sh .
    source load-global-vars-funcs.sh
    ./YOUR_SCRIPT.sh
    
## Find keyboard key you can map in .jwmrc

    ~>xmodmap -pke | grep -iE 'escape|return'
    keycode   9 = Escape NoSymbol Escape
    keycode  36 = Return NoSymbol Return
    
Example in .jwmrc
    
    ...
    <Key key="Return">select</Key>
    <Key key="Escape">escape</Key>
    ...
    
## Debian default JWM menu
The default Debian JWM menu is located at `/etc/jwm/debian-menu`. It is auto-generated when you add a new application. You can copy the execution command line and add it in your installation script.

## Preseed Debian package answers
1. Install the package and answer all the question manually.
1. Get the answers by running `debconf-get-selections | grep "YOUR_PACKAGE_NAME > YOUR_ANSWERS.seed"`. Note: Answers are not always good.
1. Seed the answers before installing the package: `debconf-set-selections -v YOUR_ANSWERS.seed`.
1. Install your package.

https://wiki.debian.org/Multistrap/Environment


## Install applications that use port(e.g. mysql, mariadb)
1. You need to shutdown your local running copy of the same application before running your install script. Otherwise, it will get all kind of errors.
1. After it is being installed in the chroot environment, then shut it down there too.

        # To shutdown MySQL server/ MariaDB
        mysqladmin -u root -p shutdown
    
        # Start mysql
        service mysql start

        # Stop mysql
        service mysql stop
    
*  https://lists.debian.org/debian-live/2011/06/msg00002.html
*  https://mariadb.com/kb/en/mariadb/installing-vm-images-for-testing-deb-upgrade-between-versions/

## hostname: Name or service not known

    hostname --fqdn

## Disable debconf user interface
Don't use the following command line to disable debconf user interface:

    export DEBIAN_FRONTEND=noninteractive DEBCONF_NONINTERACTIVE_SEEN=true

If your preseed file answer all questions, then the user interface shouldn't pop up.

## Debug debconf user interface
    
    # List all questions and debug information on the command prompt.
    export DEBCONF_DEBUG=developer
    
    # Press Alt-F4 to switch from the debconf user interface to the command prompt. 

## Dump
    
    # Set root password to empty string.
    echo "
    USE mysql;
    UPDATE user SET Password = PASSWORD('') where User = 'root';
    FLUSH PRIVILEGES;
    " | mysql -u root -prootpasswd