<#include "mcitems.ftl">
if (${input$entity}.getCapability(Capabilities.Item.ENTITY) instanceof net.neoforged.neoforge.transfer.ResourceHandler<net.neoforged.neoforge.transfer.item.ItemResource> _h) {
	IItemHandler _modHandler = IItemHandler.of(_h);
	ItemStack _setstack = ${mappedMCItemToItemStackCode(input$slotitem, 1)}.copy();
	_setstack.setCount(${opt.toInt(input$amount)});
	int _slotid = ${opt.toInt(input$slotid)};
	_modHandler.extractItem(_slotid, _modHandler.getStackInSlot(_slotid).getCount(), false);
	_modHandler.insertItem(_slotid, _setstack, false);
}