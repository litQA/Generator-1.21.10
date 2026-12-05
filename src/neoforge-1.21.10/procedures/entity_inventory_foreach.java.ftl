if (${input$entity}.getCapability(Capabilities.Item.ENTITY) instanceof net.neoforged.neoforge.transfer.ResourceHandler<net.neoforged.neoforge.transfer.item.ItemResource> _hIter) {
	IItemHandler _modHandlerIter = IItemHandler.of(_hIter);
	for(int _idx = 0; _idx < _modHandlerIter.getSlots(); _idx++) {
		ItemStack itemstackiterator = _modHandlerIter.getStackInSlot(_idx).copy();
		${statement$foreach}
	}
}