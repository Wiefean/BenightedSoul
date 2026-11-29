--昧化拉撒路(未完成)

local mod = Isaac_BenightedSoul
local IBS_ItemID = mod.IBS_ItemID
local CharacterLock = mod.IBS_Achiev.CharacterLock
local EveBaby = mod.IBS_Familiar.EveBaby

local game = Game()
local sfx = SFXManager()

local BLazarus = mod.IBS_Class.Character(mod.IBS_PlayerID.BLazarus, {
	BossIntroName = 'blazarus',
	HiddenItems = {IBS_ItemID.Regret},
})

--角色初始化
function BLazarus:OnPlayerInit(player)
    if player:GetPlayerType() ~= self.ID then return end

	for i = 1,67 do
		player:AddCollectible(11, 0, false)
	end
end
BLazarus:AddCallback(ModCallbacks.MC_POST_PLAYER_INIT, 'OnPlayerInit')

--心数限制
function BLazarus:HeartLimit(player, limit)
	return limit - 22
end
BLazarus:AddCallback(mod.IBS_CallbackID.GET_HEART_LIMIT, 'HeartLimit', BLazarus.ID)

--死亡触发R键
function BLazarus:OnPlayerKilled(ent)
	local player = ent:ToPlayer()
	if player and player:GetPlayerType() == self.ID then
		self:DelayFunction(function()
			player:UseActiveItem(636, false, false)
		end, 45)
	end
end
BLazarus:AddCallback(ModCallbacks.MC_POST_ENTITY_KILL, 'OnPlayerKilled', EntityType.ENTITY_PLAYER)

return BLazarus