<#include "mcelements.ftl">
<#-- @formatter:off -->
if (world instanceof ILevelExtension _ext) {
	var _resourceHandler = _ext.getCapability(Capabilities.Item.BLOCK, ${toBlockPos(input$x,input$y,input$z)}, null);
	if (_resourceHandler != null) {
		IItemHandler _itemHandler = IItemHandler.of(_resourceHandler);
		int _slotid = ${opt.toInt(input$slotid)};
		_itemHandler.extractItem(_slotid, _itemHandler.getStackInSlot(_slotid).getCount(), false);
	}
}
<#-- @formatter:on -->