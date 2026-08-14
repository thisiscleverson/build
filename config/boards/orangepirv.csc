
BOARD_NAME="Orange Pi RV"
BOARDFAMILY="orangepirv"
BOOTCONFIG="starfive_visionfive2_defconfig"
MODULES_BLACKLIST_CURRENT="starfive_mailbox_test e24 xrp starfive_mailbox wave5"
KERNEL_TARGET="edge"
SRC_EXTLINUX="yes"
SKIP_BOOTSPLASH="yes" # Skip boot splash patch, conflicts with CONFIG_VT=yes
BOOT_FDT_FILE="starfive/jh7110-orangepi-rv.dtb"
IMAGE_PARTITION_TABLE="gpt"
BOOTFS_TYPE="fat"
SKIP_EXTERNAL_TOOLCHAINS='yes'

SRC_CMDLINE="console=tty0 console=ttyS0,115200 earlycon rootwait"
SERIALCON="ttyS0"


function post_assign_board_extlinux_paths() {
	KERNEL_PATH="/boot/Image"
	INITRD_PATH="/boot/uInitrd"
	FDT_PATH="/boot/dtb/${BOOT_FDT_FILE}"
}

function write_uboot_platform() {
	:	
}
