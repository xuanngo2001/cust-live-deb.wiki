# User manual - Standard system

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