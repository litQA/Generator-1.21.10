public static boolean canInsertInBlockInventory(LevelAccessor world, BlockPos pos, int slotId, int amount, ItemStack itemstack) {
	if (world instanceof ILevelExtension ext) {
		var _resourceHandler = ext.getCapability(Capabilities.Item.BLOCK, pos, null);
		IItemHandler itemHandler = _resourceHandler != null ? IItemHandler.of(_resourceHandler) : null;
		if (itemHandler != null && slotId >= 0 && slotId < itemHandler.getSlots()) {
			itemstack.setCount(amount);
			return itemHandler.isItemValid(slotId, itemstack);
		}
	}
	return false;
}