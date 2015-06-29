# User manual - Standard system
## Boot settings
* Disable persistence:
  * Ensure there is no `persistence` image file on any partitions. Or,
  * On **Boot Menu**, press `TAB` and delete `persistence`. Or,
  * Remove `persistence` word in `../binary/isolinux/isolinux.cfg` and [remaster the whole live system](#remaster-live-system). 

## System settings
* Change time zone:
  * Application: `dpkg-reconfigure tzdata`
  * Menu path: **Menu->Administration->Time Zone**
 
* Change keyboard:
  * Application: `dpkg-reconfigure keyboard-configuration`
  * Menu path: **Menu->Administration->Keyboard**
  
* Change screen resolution or switch monitors:
  * Shortcut: `Window key + p`
  * Application: `lxrandr`
  * Menu path: **Menu->Administration->LXRandR**

* Volume control:
  * Shortcut: `Window key + UP` to increase volume.
  * Shortcut: `Window key + DOWN` to decrease volume.
  * Shortcut: `Window key + 0` to mute.    

* Change sound card settings:
  * Application: `pavucontrol`
  * Menu path: **Menu->Administration->Sound**

* Network settings:
  * Application: `wicd`
  * Menu path: **Menu->Network->WICD**

* Hard drive management:
  * Application: `gparted`
  * Menu path: **Menu->Administration->GNOME partition editor**

* Mount partitions:
  * Application: `disk-manager`
  * Menu path: **Menu->Administration->Disk Manager**


## Applications
### Slideshows
```
feh -d -Y -F -D 1,5 -f files.list
# -d: Draw the filename at the top-left of the image.
# -F: fullscreen
# -Y, --hide-pointer
# -D 1.5: slideshow-delay for 1.5 second
# -f files.list:

```

## Remaster live system
```
# Copy the whole live system to a WORKING directory.
cld-remaster.sh /path/to/WORKING/

# Create HYBRID-ISO
cld-mkiso.sh /path/to/WORKING/

# Burn HYBRID-ISO to USB key(e.g. /dev/sdX)
cld-dd-usb.sh cust-live-deb_YYYY-MM-DD_HH.MM.SS.iso /dev/sdX
```

### Tips
```
# List USB key device available.
ll /dev/disk/by-id/
```

## Limitations
* Can't upgrade kernel(not yet).