private static ItemStack getItemStackFromItemStackSlot(int slotID, ItemStack itemStack) {
	var _resourceHandler = net.neoforged.neoforge.transfer.access.ItemAccess.forStack(itemStack).getCapability(Capabilities.Item.ITEM);
	IItemHandler itemHandler = _resourceHandler != null ? IItemHandler.of(_resourceHandler) : null;
	if (itemHandler != null)
		return itemHandler.getStackInSlot(slotID).copy();
	return ItemStack.EMPTY;
}