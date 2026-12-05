private static int getBlockInventorySlotStackLimit(LevelAccessor world, BlockPos pos, int slotId) {
	if (world instanceof ILevelExtension ext) {
		var _resourceHandler = ext.getCapability(Capabilities.Item.BLOCK, pos, null);
		IItemHandler itemHandler = _resourceHandler != null ? IItemHandler.of(_resourceHandler) : null;
		if (itemHandler != null && slotId >= 0 && slotId < itemHandler.getSlots())
			return itemHandler.getSlotLimit(slotId);
	}
	return 0;
}