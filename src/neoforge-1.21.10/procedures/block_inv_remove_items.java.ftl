<#include "mcelements.ftl">
<#-- @formatter:off -->
if (world instanceof ILevelExtension _ext) {
	var _resourceHandler = _ext.getCapability(Capabilities.Item.BLOCK, ${toBlockPos(input$x,input$y,input$z)}, null);
	if (_resourceHandler != null) {
		IItemHandler _itemHandler = IItemHandler.of(_resourceHandler);
		_itemHandler.extractItem(${opt.toInt(input$slotid)}, ${opt.toInt(input$amount)}, false);
	}
}
<#-- @formatter:on -->