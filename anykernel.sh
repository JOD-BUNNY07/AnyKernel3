### AnyKernel3 Ramdisk Mod Script
## osm0sis @ xda-developers

### AnyKernel setup
# global properties
properties() { '
kernel.string=
do.devicecheck=1
do.modules=0
do.systemless=0
do.cleanup=1
do.cleanuponabort=1
device.name1=RMX2061
device.name2=RMX2063
device.name3=RMX2170
device.name4=atoll
device.name5=
supported.versions=13-17
supported.patchlevels=
supported.vendorpatchlevels=
'; } # end properties

### AnyKernel install
## boot files attributes
boot_attributes() {
set_perm_recursive 0 0 755 644 $RAMDISK/*;
set_perm_recursive 0 0 750 750 $RAMDISK/init* $RAMDISK/sbin;
} # end attributes

# boot shell variables
BLOCK=/dev/block/bootdevice/by-name/boot;
IS_SLOT_DEVICE=0;
RAMDISK_COMPRESSION=auto;
PATCH_VBMETA_FLAG=auto;

# import functions/variables and setup patching - see for reference (DO NOT REMOVE)
. tools/ak3-core.sh;

# boot install
dump_boot; # use split_boot to skip ramdisk unpack, e.g. for devices with init_boot ramdisk


ui_print " "
ui_print "  _____  _    _          _   _ _______ ____  __  __ "
ui_print " |  __ \| |  | |   /\   | \ | |__   __/ __ \|  \/  |"
ui_print " | |__) | |__| |  /  \  |  \| |  | | | |  | | \  / |"
ui_print " |  ___/|  __  | / /\ \ | . ` |  | | | |  | | |\/| |"
ui_print " | |    | |  | |/ ____ \| |\  |  | | | |__| | |  | |"
ui_print " |_|    |_|  |_/_/    \_\_| \_|  |_|  \____/|_|  |_|"
ui_print " "
ui_print "  -----------------------------------------------"
ui_print "    B U N N Y  X  P H A N T O M  K E R N E L"
ui_print "  -----------------------------------------------"
ui_print " "
ui_print "  Developer : JOD BUNNY"
ui_print "  Device    : RMX2061 (atoll)"
ui_print "  Variant   : SUKISU-NOVA"
ui_print "  Status    : Stable version"
ui_print " "
ui_print "  -----------------------------------------------"
ui_print "       ENTER THE PHANTOM REALM"
ui_print "  -----------------------------------------------"
ui_print " "



ui_print " "
ui_print "  ================================================"
ui_print " "
ui_print "       ____  _   _    _    _   _ _____ ___  __  __"
ui_print "      |  _ \| | | |  / \  | \ | |_   _/ _ \|  \/  |"
ui_print "      | |_) | |_| | / _ \ |  \| | | || | | | |\/| |"
ui_print "      |  __/|  _  |/ ___ \| |\  | | || |_| | |  | |"
ui_print "      |_|   |_| |_/_/   \_\_| \_| |_| \___/|_|  |_|"
ui_print " "
ui_print "  ================================================"
ui_print " "
ui_print "          B U N N Y  X  P H A N T O M"
ui_print "                  K E R N E L"
ui_print " "
ui_print "  -----------------------------------------------"
ui_print " "
ui_print "   DEVELOPER    : JOD BUNNY 07"
ui_print "   DEVICE       : REALME 6 PRO"
ui_print "   CODENAME     : ATOLL"
ui_print "   PLATFORM     : QUALCOMM SM7125"
ui_print "   ARCH         : ARM64"
ui_print "   KERNEL       : LINUX 4.14.357"
ui_print "   VARIANT      : SUKISU-NOVA"
ui_print "   STATUS       : EXPERIMENTAL"
ui_print " "
ui_print "  -----------------------------------------------"
ui_print " "
ui_print "   [1] Initializing Environment..."
ui_print "   [2] Patching Boot Image..."
ui_print "   [3] Applying Kernel Configuration..."
ui_print "   [4] Finalizing Installation..."
ui_print " "
ui_print "  ================================================"
ui_print " "
ui_print "        >>> ENTER THE PHANTOM REALM <<<"
ui_print " "
ui_print "       BUNNY X PHANTOM KERNEL"
ui_print "          STABLE • SMOOTH • POWERFUL"
ui_print " "
ui_print "  ================================================"
ui_print " "



write_boot; # use flash_boot to skip ramdisk repack, e.g. for devices with init_boot ramdisk
## end boot install

## init_boot files attributes
#init_boot_attributes() {
#set_perm_recursive 0 0 755 644 $RAMDISK/*;
#set_perm_recursive 0 0 750 750 $RAMDISK/init* $RAMDISK/sbin;
#} # end attributes

# init_boot shell variables
#BLOCK=init_boot;
#IS_SLOT_DEVICE=1;
#RAMDISK_COMPRESSION=auto;
#PATCH_VBMETA_FLAG=auto;

# reset for init_boot patching
#reset_ak;

# init_boot install
#dump_boot; # unpack ramdisk since it is the new first stage init ramdisk where overlay.d must go

#write_boot;
## end init_boot install


## vendor_kernel_boot shell variables
#BLOCK=vendor_kernel_boot;
#IS_SLOT_DEVICE=1;
#RAMDISK_COMPRESSION=auto;
#PATCH_VBMETA_FLAG=auto;

# reset for vendor_kernel_boot patching
#reset_ak;

# vendor_kernel_boot install
#split_boot; # skip unpack/repack ramdisk, e.g. for dtb on devices with hdr v4 and vendor_kernel_boot

#flash_boot;
## end vendor_kernel_boot install


## vendor_boot files attributes
#vendor_boot_attributes() {
#set_perm_recursive 0 0 755 644 $RAMDISK/*;
#set_perm_recursive 0 0 750 750 $RAMDISK/init* $RAMDISK/sbin;
#} # end attributes

# vendor_boot shell variables
#BLOCK=vendor_boot;
#IS_SLOT_DEVICE=1;
#RAMDISK_COMPRESSION=auto;
#PATCH_VBMETA_FLAG=auto;

# reset for vendor_boot patching
#reset_ak;

# vendor_boot install
#dump_boot; # use split_boot to skip ramdisk unpack, e.g. for dtb on devices with hdr v4 but no vendor_kernel_boot

#write_boot; # use flash_boot to skip ramdisk repack, e.g. for dtb on devices with hdr v4 but no vendor_kernel_boot
## end vendor_boot install

