private static ItemStack itemFromBlockInventory(LevelAccessor world, BlockPos pos, int slot) {
	if (world instanceof ILevelExtension ext) {
		var _resourceHandler = ext.getCapability(Capabilities.Item.BLOCK, pos, null);
		IItemHandler itemHandler = _resourceHandler != null ? IItemHandler.of(_resourceHandler) : null;
		if (itemHandler != null)
			return itemHandler.getStackInSlot(slot);
	}
	return ItemStack.EMPTY;
}