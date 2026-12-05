private static int getBlockInventorySlotCount(LevelAccessor world, BlockPos pos) {
	if (world instanceof ILevelExtension ext) {
		var _resourceHandler = ext.getCapability(Capabilities.Item.BLOCK, pos, null);
		IItemHandler itemHandler = _resourceHandler != null ? IItemHandler.of(_resourceHandler) : null;
		if (itemHandler != null)
			return itemHandler.getSlots();
	}
	return 0;
}