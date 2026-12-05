private static int fillTankSimulate(LevelAccessor level, BlockPos pos, int amount, Direction direction, Fluid fluid) {
	if (level instanceof ILevelExtension levelExtension) {
		var _resourceHandler = levelExtension.getCapability(Capabilities.Fluid.BLOCK, pos, direction);
		IFluidHandler fluidHandler = _resourceHandler != null ? IFluidHandler.of(_resourceHandler) : null;
		if (fluidHandler != null)
			return fluidHandler.fill(new FluidStack(fluid, amount), IFluidHandler.FluidAction.SIMULATE);
	}
	return 0;
}