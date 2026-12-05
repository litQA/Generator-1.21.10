<#include "mcelements.ftl">
<#include "mcitems.ftl">
<#-- @formatter:off -->
if (world instanceof ILevelExtension _ext) {
	var _resourceHandler = _ext.getCapability(Capabilities.Item.BLOCK, ${toBlockPos(input$x,input$y,input$z)}, null);
	if (_resourceHandler != null) {
		IItemHandler _itemHandler = IItemHandler.of(_resourceHandler);
		int _slotid = ${opt.toInt(input$slotid)};
		ItemStack _setstack = ${mappedMCItemToItemStackCode(input$item, 1)}.copy();
		_setstack.setCount(${opt.toInt(input$amount)});
		_itemHandler.extractItem(_slotid, _itemHandler.getStackInSlot(_slotid).getCount(), false);
		_itemHandler.insertItem(_slotid, _setstack, false);
	}
}
<#-- @formatter:on -->