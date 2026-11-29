--赌徒之眼

local mod = Isaac_BenightedSoul
local AbandonedItem = mod.IBS_Effect.AbandonedItem

local game = Game()
local config = Isaac.GetItemConfig()

local GamblersEye = mod.IBS_Class.Trinket(mod.IBS_TrinketID.GamblersEye)

--接触时尝试重置道具
function GamblersEye:PrePickupCollision(pickup, other)
	if pickup.SubType == 668 then return end --忽略爸条
	if pickup.Wait > 0 then return end
	local player = other:ToPlayer()
	if not player or not player:HasTrinket(self.ID) then return end
	local quality = player:GetTrinketMultiplier(self.ID)

	local itemConfig = config:GetCollectible(pickup.SubType)		
	if itemConfig and itemConfig.Quality <= quality and not itemConfig:HasTags(ItemConfig.TAG_QUEST) then 
		local seed = self._Levels:GetRoomUniqueSeed()
		local pool = self._Pools:GetRoomPool(seed)
		local id = game:GetItemPool():GetCollectible(pool, true, seed, 25)	
		pickup:Morph(5, 100, id, true, true)
	
		--品质更低则获得
		local itemConfig2 = config:GetCollectible(id)
		local newQuality = (itemConfig2 and itemConfig2.Quality) or 0
		if newQuality < itemConfig.Quality then
			pickup:TryRemoveCollectible()
			
			--主动
			if itemConfig2 and itemConfig2.Type == ItemType.ITEM_ACTIVE then
				local slot = 0
				
				--移除原来的主动
				local oldactive = player:GetActiveItem(slot)
				if oldactive then
					player:RemoveCollectible(oldactive, true, slot, false)
				end
				
				player:AddCollectible(id, itemConfig2.InitCharge)
			else
				player:AddCollectible(id)
			end
		end
		
		pickup.Wait = 40

		return false
	end
end
GamblersEye:AddPriorityCallback(ModCallbacks.MC_PRE_PICKUP_COLLISION, -10, 'PrePickupCollision', 100)



return GamblersEye