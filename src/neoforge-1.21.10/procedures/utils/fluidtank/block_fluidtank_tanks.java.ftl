private static int getBlockTanks(LevelAccessor level, BlockPos pos, Direction direction) {
	if (level instanceof ILevelExtension levelExtension) {
		var _resourceHandler = levelExtension.getCapability(Capabilities.Fluid.BLOCK, pos, direction);
		IFluidHandler fluidHandler = _resourceHandler != null ? IFluidHandler.of(_resourceHandler) : null;
		if (fluidHandler != null)
			return fluidHandler.getTanks();
	}
	return 0;
}