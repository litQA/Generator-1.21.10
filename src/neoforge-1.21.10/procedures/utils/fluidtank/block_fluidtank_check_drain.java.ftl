private static int drainTankSimulate(LevelAccessor level, BlockPos pos, int amount, Direction direction) {
	if (level instanceof ILevelExtension levelExtension) {
		var _resourceHandler = levelExtension.getCapability(Capabilities.Fluid.BLOCK, pos, direction);
		IFluidHandler fluidHandler = _resourceHandler != null ? IFluidHandler.of(_resourceHandler) : null;
		if (fluidHandler != null)
			return fluidHandler.drain(amount, IFluidHandler.FluidAction.SIMULATE).getAmount();
	}
	return 0;
}