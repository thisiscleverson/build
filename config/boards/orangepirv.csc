BOARD_NAME="Orange Pi RV"
BOARDFAMILY="starfive2"
BOOTCONFIG="starfive_visionfive2_defconfig"
MODULES_BLACKLIST_CURRENT="starfive_mailbox_test e24 xrp starfive_mailbox wave5"
KERNEL_TARGET="current,edge"
IMAGE_PARTITION_TABLE="gpt"
SRC_EXTLINUX="yes"
SKIP_BOOTSPLASH="yes" # Skip boot splash patch, conflicts with CONFIG_VT=yes
BOOT_FDT_FILE="starfive/jh7110-orangepi-rv.dtb"
BOOTFS_TYPE="fat"


function post_assign_board_extlinux_paths() {
	KERNEL_PATH="/boot/Image"
	INITRD_PATH="/boot/uInitrd"
	FDT_PATH="/boot/dtb/${BOOT_FDT_FILE}"
}
