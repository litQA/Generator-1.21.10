<#include "mcelements.ftl">
<#-- @formatter:off -->
if (world instanceof ILevelExtension _ext && world instanceof ServerLevel _serverLevel) {
	var _resourceHandler = _ext.getCapability(Capabilities.Item.BLOCK, ${toBlockPos(input$x,input$y,input$z)}, null);
	if (_resourceHandler != null) {
		IItemHandler _itemHandler = IItemHandler.of(_resourceHandler);
		int _slotid = ${opt.toInt(input$slotid)};
		ItemStack _stk = _itemHandler.getStackInSlot(_slotid).copy();
		int _count = _stk.getCount();
		_stk.hurtAndBreak(${opt.toInt(input$amount)}, _serverLevel, null, _stkprov -> {});
		_itemHandler.extractItem(_slotid, _count, false);
		_itemHandler.insertItem(_slotid, _stk, false);
	}
}
<#-- @formatter:on -->