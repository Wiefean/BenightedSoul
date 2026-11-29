--昧化伯大尼(未完成)

local mod = Isaac_BenightedSoul
local IBS_ItemID = mod.IBS_ItemID
local CharacterLock = mod.IBS_Achiev.CharacterLock
local EveBaby = mod.IBS_Familiar.EveBaby

local game = Game()
local sfx = SFXManager()

local BBeth = mod.IBS_Class.Character(mod.IBS_PlayerID.BBeth, {
	BossIntroName = 'bbeth',
	PocketActive = 635,
	HiddenItems = {63, 116},
})

--降低织布魔偶最大充能
function BBeth:OnGetMaxCharge(item, player, varData, maxCharge)
	if player:GetPlayerType() == self.ID then	
		return maxCharge - 45
	end
end
BBeth:AddCallback(ModCallbacks.MC_PLAYER_GET_ACTIVE_MAX_CHARGE, 'OnGetMaxCharge', 635)

--角色更新
function BBeth:OnPlayerUpdate(player)
	if player:GetPlayerType() ~= self.ID then return end
	local effects = player:GetEffects()
	
	if not effects:HasNullEffect(NullItemID.ID_LAZARUS_SOUL_REVIVE) then
		effects:AddNullEffect(NullItemID.ID_LAZARUS_SOUL_REVIVE)
	end
	
	player.Color = Color(1.5, 1.7, 2, 1, 0.05, 0.12, 0.2)
end
BBeth:AddCallback(ModCallbacks.MC_POST_PLAYER_RENDER, 'OnPlayerUpdate', 0)

--织布魔偶更新
function BBeth:OnStitchesUpdate(familiar)
	local player = familiar.Player if not player then return end
	if player:GetPlayerType() ~= self.ID then return end
	local cid = player.ControllerIndex
	local vec = Vector(0,0)

	if Input.IsActionPressed(ButtonAction.ACTION_RIGHT, cid) then
		vec.X = vec.X + 1
	end
	if Input.IsActionPressed(ButtonAction.ACTION_LEFT, cid) then
		vec.X = vec.X - 1
	end
	if Input.IsActionPressed(ButtonAction.ACTION_UP, cid) then
		vec.Y = vec.Y - 1
	end
	if Input.IsActionPressed(ButtonAction.ACTION_DOWN, cid) then
		vec.Y = vec.Y + 1
	end	
	
	if vec:Length() > 0.9 then
		familiar.Velocity = vec:Resized(10)
	else
		familiar.Velocity = Vector.Zero
	end
	
	return true
end
BBeth:AddCallback(ModCallbacks.MC_FAMILIAR_UPDATE, 'OnStitchesUpdate', 222)

--禁止移动
function BBeth:CheckInput(ent, hook, action)
	local player = (ent and ent:ToPlayer())
	
	if player and player:GetPlayerType() == self.ID then
		local Press = (hook == InputHook.IS_ACTION_PRESSED)
		local Trigger = (hook == InputHook.IS_ACTION_TRIGGERED)
		local GetValue = (hook == InputHook.GET_ACTION_VALUE)
		local cid = player.ControllerIndex
	
		if (action >= 0 and action <= 3) then
			if Press or Trigger then
				return false
			elseif GetValue then
				return 0
			end
		end
	end
end
BBeth:AddPriorityCallback(ModCallbacks.MC_INPUT_ACTION, -9999, 'CheckInput')

--双击移动键传送
function BBeth:OnDoubleTap(player, type, action)
	if type ~= 0 then return end
	if player:GetPlayerType() ~= self.ID then return end
	local offset = 0

	if action == ButtonAction.ACTION_LEFT then
		offset = -1
	elseif action == ButtonAction.ACTION_RIGHT then
		offset = 1
	elseif action == ButtonAction.ACTION_UP then
		offset = -13
	elseif action == ButtonAction.ACTION_DOWN then
		offset = 13
	end

	if offset ~= 0 then
		local level = game:GetLevel()
		local roomDesc = level:GetCurrentRoomDesc()
		local roomIdx = self._Levels:GetChunkedRoomIndex(roomDesc.GridIndex, player.Position) + offset
		local roomDesc2 = level:GetRoomByIdx(roomIdx)
		
		if roomDesc2 and roomDesc2.GridIndex >= 0 and roomDesc2.Data then
			self._Players:CachePosition(player, self._Levels:GetChunkedPos(player.Position, roomIdx))
			player:SetMinDamageCooldown(180)
			game:StartRoomTransition(roomIdx, -1, RoomTransitionAnim.WALK, player)
		end
	end
end
BBeth:AddCallback(mod.IBS_CallbackID.DOUBLE_TAP, 'OnDoubleTap')

return BBeth