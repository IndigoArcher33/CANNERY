-- [yue]: darkrp_modules\metal\sh_metal.yue
local Submit_Metal -- 1
do -- 1
	local _class_0 -- 1
	local _parent_0 = SOUND -- 1
	local _base_0 = { -- 1
		sound = (function() -- 2
			local _accum_0 = { } -- 2
			local _len_0 = 1 -- 2
			for i = 1, 2 do -- 2
				_accum_0[_len_0] = "weapons/crowbar/crowbar_impact" .. tostring(i) .. ".wav" -- 2
				_len_0 = _len_0 + 1 -- 2
			end -- 2
			return _accum_0 -- 2
		end)() -- 1
	} -- 1
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 2
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 1
			_base_0[_key_0] = _val_0 -- 1
		end -- 1
	end -- 2
	if _base_0.__index == nil then -- 1
		_base_0.__index = _base_0 -- 1
	end -- 2
	setmetatable(_base_0, _parent_0.__base) -- 1
	_class_0 = setmetatable({ -- 1
		__init = function(self, ...) -- 1
			return _class_0.__parent.__init(self, ...) -- 1
		end, -- 1
		__base = _base_0, -- 1
		__name = "Submit_Metal", -- 1
		__parent = _parent_0 -- 1
	}, { -- 1
		__index = function(cls, name) -- 1
			local val = rawget(_base_0, name) -- 1
			if val == nil then -- 1
				local parent = rawget(cls, "__parent") -- 1
				if parent then -- 1
					return parent[name] -- 1
				end -- 1
			else -- 1
				return val -- 1
			end -- 1
		end, -- 1
		__call = function(cls, ...) -- 1
			local _self_0 = setmetatable({ }, _base_0) -- 1
			cls.__init(_self_0, ...) -- 1
			return _self_0 -- 1
		end -- 1
	}) -- 1
	_base_0.__class = _class_0 -- 1
	if _parent_0.__inherited then -- 1
		_parent_0.__inherited(_parent_0, _class_0) -- 1
	end -- 1
	Submit_Metal = _class_0 -- 1
end -- 2
local Metal -- 4
do -- 4
	local _class_0 -- 4
	local _parent_0 = ITEM -- 4
	local _base_0 = { -- 4
		Spawnable = true, -- 8
		Category = "EvilRP: Precursor", -- 10
		Sound = "npc/barnacle/neck_snap" .. tostring(math.random(1, 2)) .. ".wav", -- 12
		SubmitSound = "Submit_Metal", -- 14
		Submitted = function(self) -- 14
			local pos = self:GetPos() -- 15
			local ed = EffectData() -- 16
			ed:SetOrigin(pos) -- 18
			ed:SetScale(1) -- 19
			ed:SetMagnitude(1) -- 20
			ed:SetRadius(3) -- 21
			return util.Effect("Sparks", ed) -- 22
		end, -- 24
		OnlyInventoryUse = false, -- 26
		OnUseFinish = function(self, ply) -- 26
			_class_0.__parent.__base.OnUseFinish(self, ply) -- 27
			local dmg = DamageInfo() -- 28
			dmg:SetDamage(self.BiteDamage) -- 30
			dmg:SetDamageType(DMG_SLASH) -- 31
			dmg:SetAttacker(ply) -- 32
			dmg:SetInflictor(self) -- 33
			dmg:SetDamagePosition(ply:EyePos()) -- 34
			ply:TakeDamageInfo(dmg) -- 35
			return self:Remove() -- 36
		end -- 4
	} -- 4
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 37
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 4
			_base_0[_key_0] = _val_0 -- 4
		end -- 4
	end -- 37
	if _base_0.__index == nil then -- 4
		_base_0.__index = _base_0 -- 4
	end -- 37
	setmetatable(_base_0, _parent_0.__base) -- 4
	_class_0 = setmetatable({ -- 4
		__init = function(self, ...) -- 4
			return _class_0.__parent.__init(self, ...) -- 4
		end, -- 4
		__base = _base_0, -- 4
		__name = "Metal", -- 4
		__parent = _parent_0 -- 4
	}, { -- 4
		__index = function(cls, name) -- 4
			local val = rawget(_base_0, name) -- 4
			if val == nil then -- 4
				local parent = rawget(cls, "__parent") -- 4
				if parent then -- 4
					return parent[name] -- 4
				end -- 4
			else -- 4
				return val -- 4
			end -- 4
		end, -- 4
		__call = function(cls, ...) -- 4
			local _self_0 = setmetatable({ }, _base_0) -- 4
			cls.__init(_self_0, ...) -- 4
			return _self_0 -- 4
		end -- 4
	}) -- 4
	_base_0.__class = _class_0 -- 4
	local self = _class_0; -- 4
	self.__entity = "metal" -- 5
	if _parent_0.__inherited then -- 4
		_parent_0.__inherited(_parent_0, _class_0) -- 4
	end -- 4
	Metal = _class_0 -- 4
end -- 37
local Scrap -- 38
do -- 38
	local _class_0 -- 38
	local _parent_0 = Metal -- 38
	local _base_0 = { -- 38
		Model = Model("models/gibs/manhack_gib01.mdl"), -- 41
		PrintName = "Scrap Metal", -- 42
		Description = "A chunk of delectable scrap metal.", -- 43
		UseText = { -- 44
			"%s cuts their tongue eating the sharp metal.", -- 44
			"%s disfigures themselves enjoying a nice chunk of metal.", -- 45
			"%s lets the sharp metal wreak havoc on their stomach.", -- 46
			"%s pierces their cheeks trying to eat scrap metal." -- 47
		}, -- 50
		BiteDamage = 25, -- 52
		Precursor = { -- 53
			metal = 1 -- 53
		} -- 38
	} -- 38
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 53
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 38
			_base_0[_key_0] = _val_0 -- 38
		end -- 38
	end -- 53
	if _base_0.__index == nil then -- 38
		_base_0.__index = _base_0 -- 38
	end -- 53
	setmetatable(_base_0, _parent_0.__base) -- 38
	_class_0 = setmetatable({ -- 38
		__init = function(self, ...) -- 38
			return _class_0.__parent.__init(self, ...) -- 38
		end, -- 38
		__base = _base_0, -- 38
		__name = "Scrap", -- 38
		__parent = _parent_0 -- 38
	}, { -- 38
		__index = function(cls, name) -- 38
			local val = rawget(_base_0, name) -- 38
			if val == nil then -- 38
				local parent = rawget(cls, "__parent") -- 38
				if parent then -- 38
					return parent[name] -- 38
				end -- 38
			else -- 38
				return val -- 38
			end -- 38
		end, -- 38
		__call = function(cls, ...) -- 38
			local _self_0 = setmetatable({ }, _base_0) -- 38
			cls.__init(_self_0, ...) -- 38
			return _self_0 -- 38
		end -- 38
	}) -- 38
	_base_0.__class = _class_0 -- 38
	if _parent_0.__inherited then -- 38
		_parent_0.__inherited(_parent_0, _class_0) -- 38
	end -- 38
	Scrap = _class_0 -- 38
end -- 53
local Sheet -- 55
do -- 55
	local _class_0 -- 55
	local _parent_0 = Metal -- 55
	local _base_0 = { -- 55
		Model = Model("models/xqm/panel1x1.mdl"), -- 58
		PrintName = "Sheet Metal", -- 59
		Description = "A refined sheet of metal.", -- 60
		UseText = { -- 61
			"%s cuts the corners of their mouth on the sheet.", -- 61
			"%s disfigures themselves enjoying a nice sheet of metal.", -- 62
			"%s lets the sharp metal wreak havoc on their stomach.", -- 63
			"%s pierces their cheeks trying to eat metal." -- 64
		}, -- 67
		BiteDamage = 50, -- 69
		Precursor = { -- 70
			refined = 1, -- 70
			metal = 4 -- 71
		} -- 55
	} -- 55
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 71
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 55
			_base_0[_key_0] = _val_0 -- 55
		end -- 55
	end -- 71
	if _base_0.__index == nil then -- 55
		_base_0.__index = _base_0 -- 55
	end -- 71
	setmetatable(_base_0, _parent_0.__base) -- 55
	_class_0 = setmetatable({ -- 55
		__init = function(self, ...) -- 55
			return _class_0.__parent.__init(self, ...) -- 55
		end, -- 55
		__base = _base_0, -- 55
		__name = "Sheet", -- 55
		__parent = _parent_0 -- 55
	}, { -- 55
		__index = function(cls, name) -- 55
			local val = rawget(_base_0, name) -- 55
			if val == nil then -- 55
				local parent = rawget(cls, "__parent") -- 55
				if parent then -- 55
					return parent[name] -- 55
				end -- 55
			else -- 55
				return val -- 55
			end -- 55
		end, -- 55
		__call = function(cls, ...) -- 55
			local _self_0 = setmetatable({ }, _base_0) -- 55
			cls.__init(_self_0, ...) -- 55
			return _self_0 -- 55
		end -- 55
	}) -- 55
	_base_0.__class = _class_0 -- 55
	if _parent_0.__inherited then -- 55
		_parent_0.__inherited(_parent_0, _class_0) -- 55
	end -- 55
	Sheet = _class_0 -- 55
end -- 71
local MetalCan -- 73
do -- 73
	local _class_0 -- 73
	local _parent_0 = Metal -- 73
	local _base_0 = { -- 73
		Model = Model("models/props_junk/garbage_metalcan002a.mdl"), -- 76
		PrintName = "Metal Can", -- 77
		Description = "A metal can.\nPack it with mincemeat.", -- 78
		UseText = { -- 79
			"%s thought there was food in it.", -- 79
			"%s couldn't wait for canning." -- 80
		}, -- 83
		BiteDamage = 50, -- 85
		Precursor = { -- 86
			refined = 1, -- 86
			metal = 4 -- 87
		} -- 73
	} -- 73
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 87
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 73
			_base_0[_key_0] = _val_0 -- 73
		end -- 73
	end -- 87
	if _base_0.__index == nil then -- 73
		_base_0.__index = _base_0 -- 73
	end -- 87
	setmetatable(_base_0, _parent_0.__base) -- 73
	_class_0 = setmetatable({ -- 73
		__init = function(self, ...) -- 73
			return _class_0.__parent.__init(self, ...) -- 73
		end, -- 73
		__base = _base_0, -- 73
		__name = "MetalCan", -- 73
		__parent = _parent_0 -- 73
	}, { -- 73
		__index = function(cls, name) -- 73
			local val = rawget(_base_0, name) -- 73
			if val == nil then -- 73
				local parent = rawget(cls, "__parent") -- 73
				if parent then -- 73
					return parent[name] -- 73
				end -- 73
			else -- 73
				return val -- 73
			end -- 73
		end, -- 73
		__call = function(cls, ...) -- 73
			local _self_0 = setmetatable({ }, _base_0) -- 73
			cls.__init(_self_0, ...) -- 73
			return _self_0 -- 73
		end -- 73
	}) -- 73
	_base_0.__class = _class_0 -- 73
	if _parent_0.__inherited then -- 73
		_parent_0.__inherited(_parent_0, _class_0) -- 73
	end -- 73
	MetalCan = _class_0 -- 73
end -- 87
local Slag -- 90
do -- 90
	local _class_0 -- 90
	local _parent_0 = Metal -- 90
	local _base_0 = { -- 90
		Model = Model("models/props_junk/rock001a.mdl"), -- 93
		PrintName = "Slag Metal", -- 94
		Description = "A rock with a piece of metal stuck in it.\nCan be processed in a Refinery.", -- 95
		UseText = { -- 96
			"%s breaks their teeth trying to crack open the slag metal.", -- 96
			"%s shatters their morals gnawing a piece of slag metal.", -- 97
			"%s hurts their jaw on a piece of slag metal." -- 98
		}, -- 101
		BiteDamage = 34, -- 103
		Refinement = { -- 104
			result = "metal/scrap", -- 104
			time = 2 -- 105
		} -- 90
	} -- 90
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 105
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 90
			_base_0[_key_0] = _val_0 -- 90
		end -- 90
	end -- 105
	if _base_0.__index == nil then -- 90
		_base_0.__index = _base_0 -- 90
	end -- 105
	setmetatable(_base_0, _parent_0.__base) -- 90
	_class_0 = setmetatable({ -- 90
		__init = function(self, ...) -- 90
			return _class_0.__parent.__init(self, ...) -- 90
		end, -- 90
		__base = _base_0, -- 90
		__name = "Slag", -- 90
		__parent = _parent_0 -- 90
	}, { -- 90
		__index = function(cls, name) -- 90
			local val = rawget(_base_0, name) -- 90
			if val == nil then -- 90
				local parent = rawget(cls, "__parent") -- 90
				if parent then -- 90
					return parent[name] -- 90
				end -- 90
			else -- 90
				return val -- 90
			end -- 90
		end, -- 90
		__call = function(cls, ...) -- 90
			local _self_0 = setmetatable({ }, _base_0) -- 90
			cls.__init(_self_0, ...) -- 90
			return _self_0 -- 90
		end -- 90
	}) -- 90
	_base_0.__class = _class_0 -- 90
	if _parent_0.__inherited then -- 90
		_parent_0.__inherited(_parent_0, _class_0) -- 90
	end -- 90
	Slag = _class_0 -- 90
end -- 105
local UsedCan -- 107
do -- 107
	local _class_0 -- 107
	local _parent_0 = Metal -- 107
	local _base_0 = { -- 107
		PrintName = "Used Can", -- 110
		Model = Model("models/props_junk/garbage_bag001a"), -- 112
		Description = "A can with food residue.\nToo dirty for reuse.", -- 114
		SubmitSound = "Trash_Metal", -- 116
		Refinement = { -- 117
			time = 2, -- 117
			rust = 1, -- 118
			result = "metal/scrap" -- 119
		} -- 107
	} -- 107
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 119
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 107
			_base_0[_key_0] = _val_0 -- 107
		end -- 107
	end -- 119
	if _base_0.__index == nil then -- 107
		_base_0.__index = _base_0 -- 107
	end -- 119
	setmetatable(_base_0, _parent_0.__base) -- 107
	_class_0 = setmetatable({ -- 107
		__init = function(self, ...) -- 107
			return _class_0.__parent.__init(self, ...) -- 107
		end, -- 107
		__base = _base_0, -- 107
		__name = "UsedCan", -- 107
		__parent = _parent_0 -- 107
	}, { -- 107
		__index = function(cls, name) -- 107
			local val = rawget(_base_0, name) -- 107
			if val == nil then -- 107
				local parent = rawget(cls, "__parent") -- 107
				if parent then -- 107
					return parent[name] -- 107
				end -- 107
			else -- 107
				return val -- 107
			end -- 107
		end, -- 107
		__call = function(cls, ...) -- 107
			local _self_0 = setmetatable({ }, _base_0) -- 107
			cls.__init(_self_0, ...) -- 107
			return _self_0 -- 107
		end -- 107
	}) -- 107
	_base_0.__class = _class_0 -- 107
	if _parent_0.__inherited then -- 107
		_parent_0.__inherited(_parent_0, _class_0) -- 107
	end -- 107
	UsedCan = _class_0 -- 107
end -- 119
local UsedBug -- 121
do -- 121
	local _class_0 -- 121
	local _parent_0 = UsedCan -- 121
	local _base_0 = { -- 121
		Model = Model("models/props_junk/food_pile_metalcan2_used.mdl") -- 121
	} -- 121
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 122
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 121
			_base_0[_key_0] = _val_0 -- 121
		end -- 121
	end -- 122
	if _base_0.__index == nil then -- 121
		_base_0.__index = _base_0 -- 121
	end -- 122
	setmetatable(_base_0, _parent_0.__base) -- 121
	_class_0 = setmetatable({ -- 121
		__init = function(self, ...) -- 121
			return _class_0.__parent.__init(self, ...) -- 121
		end, -- 121
		__base = _base_0, -- 121
		__name = "UsedBug", -- 121
		__parent = _parent_0 -- 121
	}, { -- 121
		__index = function(cls, name) -- 121
			local val = rawget(_base_0, name) -- 121
			if val == nil then -- 121
				local parent = rawget(cls, "__parent") -- 121
				if parent then -- 121
					return parent[name] -- 121
				end -- 121
			else -- 121
				return val -- 121
			end -- 121
		end, -- 121
		__call = function(cls, ...) -- 121
			local _self_0 = setmetatable({ }, _base_0) -- 121
			cls.__init(_self_0, ...) -- 121
			return _self_0 -- 121
		end -- 121
	}) -- 121
	_base_0.__class = _class_0 -- 121
	if _parent_0.__inherited then -- 121
		_parent_0.__inherited(_parent_0, _class_0) -- 121
	end -- 121
	UsedBug = _class_0 -- 121
end -- 122
local UsedRat -- 124
do -- 124
	local _class_0 -- 124
	local _parent_0 = UsedCan -- 124
	local _base_0 = { -- 124
		Model = Model("models/props_junk/food_pile_metalcan1_used.mdl") -- 124
	} -- 124
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 125
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 124
			_base_0[_key_0] = _val_0 -- 124
		end -- 124
	end -- 125
	if _base_0.__index == nil then -- 124
		_base_0.__index = _base_0 -- 124
	end -- 125
	setmetatable(_base_0, _parent_0.__base) -- 124
	_class_0 = setmetatable({ -- 124
		__init = function(self, ...) -- 124
			return _class_0.__parent.__init(self, ...) -- 124
		end, -- 124
		__base = _base_0, -- 124
		__name = "UsedRat", -- 124
		__parent = _parent_0 -- 124
	}, { -- 124
		__index = function(cls, name) -- 124
			local val = rawget(_base_0, name) -- 124
			if val == nil then -- 124
				local parent = rawget(cls, "__parent") -- 124
				if parent then -- 124
					return parent[name] -- 124
				end -- 124
			else -- 124
				return val -- 124
			end -- 124
		end, -- 124
		__call = function(cls, ...) -- 124
			local _self_0 = setmetatable({ }, _base_0) -- 124
			cls.__init(_self_0, ...) -- 124
			return _self_0 -- 124
		end -- 124
	}) -- 124
	_base_0.__class = _class_0 -- 124
	if _parent_0.__inherited then -- 124
		_parent_0.__inherited(_parent_0, _class_0) -- 124
	end -- 124
	UsedRat = _class_0 -- 124
end -- 125
local UsedPink -- 127
do -- 127
	local _class_0 -- 127
	local _parent_0 = UsedCan -- 127
	local _base_0 = { -- 127
		Model = Model("models/props_junk/garbage_beancan01a_fullsheet.mdl") -- 127
	} -- 127
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 128
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 127
			_base_0[_key_0] = _val_0 -- 127
		end -- 127
	end -- 128
	if _base_0.__index == nil then -- 127
		_base_0.__index = _base_0 -- 127
	end -- 128
	setmetatable(_base_0, _parent_0.__base) -- 127
	_class_0 = setmetatable({ -- 127
		__init = function(self, ...) -- 127
			return _class_0.__parent.__init(self, ...) -- 127
		end, -- 127
		__base = _base_0, -- 127
		__name = "UsedPink", -- 127
		__parent = _parent_0 -- 127
	}, { -- 127
		__index = function(cls, name) -- 127
			local val = rawget(_base_0, name) -- 127
			if val == nil then -- 127
				local parent = rawget(cls, "__parent") -- 127
				if parent then -- 127
					return parent[name] -- 127
				end -- 127
			else -- 127
				return val -- 127
			end -- 127
		end, -- 127
		__call = function(cls, ...) -- 127
			local _self_0 = setmetatable({ }, _base_0) -- 127
			cls.__init(_self_0, ...) -- 127
			return _self_0 -- 127
		end -- 127
	}) -- 127
	_base_0.__class = _class_0 -- 127
	if _parent_0.__inherited then -- 127
		_parent_0.__inherited(_parent_0, _class_0) -- 127
	end -- 127
	UsedPink = _class_0 -- 127
	return _class_0 -- 128
end -- 128
