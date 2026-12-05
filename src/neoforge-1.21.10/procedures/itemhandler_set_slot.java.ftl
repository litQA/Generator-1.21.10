<#include "mcitems.ftl">
ItemStack _holderStack = ${mappedMCItemToItemStackCode(input$item, 1)};
if (!_holderStack.isEmpty()) {
	var _resourceHandler = net.neoforged.neoforge.transfer.access.ItemAccess.forStack(_holderStack).getCapability(Capabilities.Item.ITEM);
	if (_resourceHandler != null) {
		IItemHandler _modHandlerItemSetSlot = IItemHandler.of(_resourceHandler);
		ItemStack _setstack = ${mappedMCItemToItemStackCode(input$slotitem, 1)}.copy();
		_setstack.setCount(${opt.toInt(input$amount)});
		int _slotid = ${opt.toInt(input$slotid)};
		_modHandlerItemSetSlot.extractItem(_slotid, _modHandlerItemSetSlot.getStackInSlot(_slotid).getCount(), false);
		_modHandlerItemSetSlot.insertItem(_slotid, _setstack, false);
	}
}