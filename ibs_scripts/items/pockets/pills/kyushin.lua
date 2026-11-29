--延迟救心丸

local mod = Isaac_BenightedSoul

local game = Game()
local sfx = SFXManager()

local Kyushin = mod.IBS_Class.Pocket(mod.IBS_PocketID.Kyushin, true)

--生成随机心
function Kyushin:SpawnRandomHeart(spawner, pos)
	local pickup = Isaac.Spawn(5,10,0, pos or spawner.Position, 2*RandomVector(), spawner):ToPickup()
	pickup.Wait = 15
	return pickup
end

--使用效果
function Kyushin:OnUse(pill, player, flag, pillColor)
	local data = self._Players:GetData(player)
	local horse = (pillColor & PillColor.PILL_GIANT_FLAG > 0)
	
	self:SpawnRandomHeart(player)
	
	if data.KyushinPillUsed or horse then
		player:AddBrokenHearts(-1)
		self:SpawnRandomHeart(player)
	end
	
	--大药丸
	if horse then
		sfx:Play(602)
	end	
	
	player:AnimateHappy()
	data.KyushinPillUsed = true
end
Kyushin:AddCallback(ModCallbacks.MC_USE_PILL, 'OnUse', Kyushin.ID)


return Kyushin