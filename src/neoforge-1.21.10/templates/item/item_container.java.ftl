<#--
 # MCreator (https://mcreator.net/)
 # Copyright (C) 2012-2020, Pylo
 # Copyright (C) 2020-2023, Pylo, opensource contributors
 #
 # This program is free software: you can redistribute it and/or modify
 # it under the terms of the GNU General Public License as published by
 # the Free Software Foundation, either version 3 of the License, or
 # (at your option) any later version.
 #
 # This program is distributed in the hope that it will be useful,
 # but WITHOUT ANY WARRANTY; without even the implied warranty of
 # MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 # GNU General Public License for more details.
 #
 # You should have received a copy of the GNU General Public License
 # along with this program.  If not, see <https://www.gnu.org/licenses/>.
 #
 # Additional permission for code generator templates (*.ftl files)
 #
 # As a special exception, you may create a larger work that contains part or
 # all of the MCreator code generator templates (*.ftl files) and distribute
 # that work under terms of your choice, so long as that work isn't itself a
 # template for code generation. Alternatively, if you modify or redistribute
 # the template itself, you may (at your option) remove this special exception,
 # which will cause the template and the resulting code generator output files
 # to be licensed under the GNU General Public License without this special
 # exception.
-->

<#-- @formatter:off -->
package ${package}.item.inventory;

<@javacompress>
@EventBusSubscriber public class ${name}InventoryCapability extends net.neoforged.neoforge.items.ComponentItemHandler
		implements net.neoforged.neoforge.transfer.ResourceHandler<net.neoforged.neoforge.transfer.item.ItemResource> {

	@SubscribeEvent public static void onItemDropped(ItemTossEvent event) {
		if (event.getEntity().getItem().getItem() == ${JavaModName}Items.${REGISTRYNAME}.get()) {
			Player player = event.getPlayer();
			if (player.containerMenu instanceof ${data.guiBoundTo}Menu)
				player.closeContainer();
		}
	}

	public ${name}InventoryCapability(net.neoforged.neoforge.common.MutableDataComponentHolder parent) {
		super(parent, DataComponents.CONTAINER, ${data.inventorySize});
	}

	<#if data.inventoryStackSize != 99>
	@Override public int getSlotLimit(int slot) {
		return ${data.inventoryStackSize};
	}
	</#if>

	@Override public boolean isItemValid(int slot, @Nonnull ItemStack stack) {
		return stack.getItem() != ${JavaModName}Items.${REGISTRYNAME}.get();
	}

	@Override public ItemStack getStackInSlot(int slot) {
		return super.getStackInSlot(slot).copy();
	}

	@Override public int size() {
		return getSlots();
	}

	@Override public net.neoforged.neoforge.transfer.item.ItemResource getResource(int slot) {
		return net.neoforged.neoforge.transfer.item.ItemResource.of(getStackInSlot(slot));
	}

	@Override public long getAmountAsLong(int slot) {
		return getStackInSlot(slot).getCount();
	}

	@Override public long getCapacityAsLong(int slot, net.neoforged.neoforge.transfer.item.ItemResource resource) {
		return getSlotLimit(slot);
	}

	@Override public boolean isValid(int slot, net.neoforged.neoforge.transfer.item.ItemResource resource) {
		return isItemValid(slot, resource.toStack(1));
	}

	@Override public int insert(int slot, net.neoforged.neoforge.transfer.item.ItemResource resource, int amount,
			net.neoforged.neoforge.transfer.transaction.TransactionContext transaction) {
		ItemStack remaining = insertItem(slot, resource.toStack(amount), true);
		int inserted = amount - remaining.getCount();
		if (inserted > 0)
			insertItem(slot, resource.toStack(inserted), false);
		return inserted;
	}

	@Override public int extract(int slot, net.neoforged.neoforge.transfer.item.ItemResource resource, int amount,
			net.neoforged.neoforge.transfer.transaction.TransactionContext transaction) {
		int extracted = extractItem(slot, amount, true).getCount();
		if (extracted > 0)
			extractItem(slot, extracted, false);
		return extracted;
	}

}
</@javacompress>

<#-- @formatter:on -->