--口袋物品Class

local mod = Isaac_BenightedSoul

local Component = mod.IBS_Class.Component

local Pocket = mod.Class(Component, function(self, id, isPill)
	Component._ctor(self)

	self.ID = id
	self.IsPill = isPill

end, { {expectedType = 'number'} })

return Pocket





