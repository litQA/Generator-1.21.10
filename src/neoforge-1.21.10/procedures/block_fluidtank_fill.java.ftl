<#include "mcelements.ftl">
<#include "mcitems.ftl">
<#-- @formatter:off -->
if (world instanceof ILevelExtension _ext) {
	var _resourceHandler = _ext.getCapability(Capabilities.Fluid.BLOCK, ${toBlockPos(input$x,input$y,input$z)}, ${input$direction});
	IFluidHandler _fluidHandler = _resourceHandler != null ? IFluidHandler.of(_resourceHandler) : null;
	if (_fluidHandler != null)
		_fluidHandler.fill(new FluidStack(${generator.map(field$fluid, "fluids")}, ${opt.toInt(input$amount)}), IFluidHandler.FluidAction.EXECUTE);
}
<#-- @formatter:on -->