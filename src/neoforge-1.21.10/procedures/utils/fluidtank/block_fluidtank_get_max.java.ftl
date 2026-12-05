private static int getFluidTankCapacity(LevelAccessor level, BlockPos pos, int tank, Direction direction) {
	if (level instanceof ILevelExtension levelExtension) {
		var _resourceHandler = levelExtension.getCapability(Capabilities.Fluid.BLOCK, pos, direction);
		IFluidHandler fluidHandler = _resourceHandler != null ? IFluidHandler.of(_resourceHandler) : null;
		if (fluidHandler != null)
			return fluidHandler.getTankCapacity(tank);
	}
	return 0;
}