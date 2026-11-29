--卡巴斯基

local mod = Isaac_BenightedSoul

local game = Game()
local sfx = SFXManager()

local Kaspersky = mod.IBS_Class.Pocket(mod.IBS_PocketID.Kaspersky, true)

--使用效果
function Kaspersky:OnUse(pill, player, flag, pillColor)
	local horse = (pillColor & PillColor.PILL_GIANT_FLAG > 0)
	
	--取消捐款机损坏事件
	game:SetStateFlag(GameStateFlag.STATE_DONATION_SLOT_BROKEN, false)
	game:SetStateFlag(GameStateFlag.STATE_DONATION_SLOT_JAMMED, false)
	game:SetStateFlag(GameStateFlag.STATE_DONATION_SLOT_BLOWN, false)
	game:SetStateFlag(GameStateFlag.STATE_GREED_SLOT_JAMMED, false)
	
	--大药丸
	if horse then
		for _,ent in ipairs(Isaac.FindByType(6)) do
			if ent.GridCollisionClass == 5 then
				Isaac.Spawn(6, 16, 0, ent.Position, Vector.Zero, nil)
				Isaac.Spawn(1000, 15, 0, ent.Position, Vector.Zero, nil)
				ent:Remove()
			end
		end
		sfx:Play(602)
	else
		for _,ent in ipairs(Isaac.FindByType(6)) do
			if ent.GridCollisionClass == 5 then
				Isaac.Spawn(ent.Type, ent.Variant, ent.SubType, ent.Position, Vector.Zero, nil)
				Isaac.Spawn(1000, 15, 0, ent.Position, Vector.Zero, nil)
				ent:Remove()
			end
		end
	end	
	
	player:AnimateHappy()
end
Kaspersky:AddCallback(ModCallbacks.MC_USE_PILL, 'OnUse', Kaspersky.ID)


return Kaspersky