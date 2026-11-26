-- [yue]: darkrp_modules\trash\sh_trash.yue
local Trash_Cardboard -- 1
do -- 1
	local _class_0 -- 1
	local _parent_0 = SOUND -- 1
	local _base_0 = { -- 1
		sound = (function() -- 2
			local _accum_0 = { } -- 2
			local _len_0 = 1 -- 2
			for i = 1, 3 do -- 2
				_accum_0[_len_0] = "physics/cardboard/cardboard_box_break" .. tostring(i) .. ".wav" -- 2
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
		__name = "Trash_Cardboard", -- 1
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
	Trash_Cardboard = _class_0 -- 1
end -- 2
local Trash_Metal -- 4
do -- 4
	local _class_0 -- 4
	local _parent_0 = SOUND -- 4
	local _base_0 = { -- 4
		sound = (function() -- 5
			local _accum_0 = { } -- 5
			local _len_0 = 1 -- 5
			for i = 1, 2 do -- 5
				_accum_0[_len_0] = "physics/metal/metal_box_break" .. tostring(i) .. ".wav" -- 5
				_len_0 = _len_0 + 1 -- 5
			end -- 5
			return _accum_0 -- 5
		end)() -- 4
	} -- 4
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 5
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 4
			_base_0[_key_0] = _val_0 -- 4
		end -- 4
	end -- 5
	if _base_0.__index == nil then -- 4
		_base_0.__index = _base_0 -- 4
	end -- 5
	setmetatable(_base_0, _parent_0.__base) -- 4
	_class_0 = setmetatable({ -- 4
		__init = function(self, ...) -- 4
			return _class_0.__parent.__init(self, ...) -- 4
		end, -- 4
		__base = _base_0, -- 4
		__name = "Trash_Metal", -- 4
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
	if _parent_0.__inherited then -- 4
		_parent_0.__inherited(_parent_0, _class_0) -- 4
	end -- 4
	Trash_Metal = _class_0 -- 4
end -- 5
local Trash_Glass -- 7
do -- 7
	local _class_0 -- 7
	local _parent_0 = SOUND -- 7
	local _base_0 = { -- 7
		sound = (function() -- 8
			local _accum_0 = { } -- 8
			local _len_0 = 1 -- 8
			for i = 2, 3 do -- 8
				_accum_0[_len_0] = "physics/glass/glass_largesheet_break" .. tostring(i) .. ".wav" -- 8
				_len_0 = _len_0 + 1 -- 8
			end -- 8
			return _accum_0 -- 8
		end)() -- 7
	} -- 7
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 8
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 7
			_base_0[_key_0] = _val_0 -- 7
		end -- 7
	end -- 8
	if _base_0.__index == nil then -- 7
		_base_0.__index = _base_0 -- 7
	end -- 8
	setmetatable(_base_0, _parent_0.__base) -- 7
	_class_0 = setmetatable({ -- 7
		__init = function(self, ...) -- 7
			return _class_0.__parent.__init(self, ...) -- 7
		end, -- 7
		__base = _base_0, -- 7
		__name = "Trash_Glass", -- 7
		__parent = _parent_0 -- 7
	}, { -- 7
		__index = function(cls, name) -- 7
			local val = rawget(_base_0, name) -- 7
			if val == nil then -- 7
				local parent = rawget(cls, "__parent") -- 7
				if parent then -- 7
					return parent[name] -- 7
				end -- 7
			else -- 7
				return val -- 7
			end -- 7
		end, -- 7
		__call = function(cls, ...) -- 7
			local _self_0 = setmetatable({ }, _base_0) -- 7
			cls.__init(_self_0, ...) -- 7
			return _self_0 -- 7
		end -- 7
	}) -- 7
	_base_0.__class = _class_0 -- 7
	if _parent_0.__inherited then -- 7
		_parent_0.__inherited(_parent_0, _class_0) -- 7
	end -- 7
	Trash_Glass = _class_0 -- 7
end -- 8
local Trash_Plastic -- 10
do -- 10
	local _class_0 -- 10
	local _parent_0 = SOUND -- 10
	local _base_0 = { -- 10
		sound = (function() -- 11
			local _accum_0 = { } -- 11
			local _len_0 = 1 -- 11
			for i = 1, 2 do -- 11
				_accum_0[_len_0] = "physics/plastic/plastic_barrel_break" .. tostring(i) .. ".wav" -- 11
				_len_0 = _len_0 + 1 -- 11
			end -- 11
			return _accum_0 -- 11
		end)() -- 10
	} -- 10
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 11
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 10
			_base_0[_key_0] = _val_0 -- 10
		end -- 10
	end -- 11
	if _base_0.__index == nil then -- 10
		_base_0.__index = _base_0 -- 10
	end -- 11
	setmetatable(_base_0, _parent_0.__base) -- 10
	_class_0 = setmetatable({ -- 10
		__init = function(self, ...) -- 10
			return _class_0.__parent.__init(self, ...) -- 10
		end, -- 10
		__base = _base_0, -- 10
		__name = "Trash_Plastic", -- 10
		__parent = _parent_0 -- 10
	}, { -- 10
		__index = function(cls, name) -- 10
			local val = rawget(_base_0, name) -- 10
			if val == nil then -- 10
				local parent = rawget(cls, "__parent") -- 10
				if parent then -- 10
					return parent[name] -- 10
				end -- 10
			else -- 10
				return val -- 10
			end -- 10
		end, -- 10
		__call = function(cls, ...) -- 10
			local _self_0 = setmetatable({ }, _base_0) -- 10
			cls.__init(_self_0, ...) -- 10
			return _self_0 -- 10
		end -- 10
	}) -- 10
	_base_0.__class = _class_0 -- 10
	if _parent_0.__inherited then -- 10
		_parent_0.__inherited(_parent_0, _class_0) -- 10
	end -- 10
	Trash_Plastic = _class_0 -- 10
end -- 11
local Trash -- 13
do -- 13
	local _class_0 -- 13
	local _parent_0 = ENTITY -- 13
	local _base_0 = { -- 13
		Base = "base_anim", -- 15
		Type = "anim", -- 17
		Spawnable = true, -- 18
		AdminSpawnable = true, -- 20
		Category = "EvilRP: Trash", -- 22
		Interesting = true, -- 24
		PrintName = "Trash", -- 26
		Description = "It no longer serves its intended purpose.\nIts corpse could be recycled at a Refinery.", -- 28
		OnTakeDamage = function(self, dmg) -- 28
			return self:TakePhysicsDamage(dmg) -- 29
		end, -- 31
		PhysicsCollide = function(self, data, physobj) -- 31
			local prop1 = util.GetSurfaceData(data.OurSurfaceProps) -- 32
			local prop2 = util.GetSurfaceData(data.TheirSurfaceProps) -- 33
			if data.Speed >= 75 and ((self.LastImpact or 0) + 0.1 < CurTime()) then -- 34
				self.LastImpact = CurTime() -- 35
				local snd -- 36
				do -- 36
					local _exp_0 = type(self.ImpactSound) -- 36
					if "table" == _exp_0 then -- 37
						snd = self.ImpactSound.hard -- 38
					elseif "string" == _exp_0 then -- 39
						snd = self.ImpactSound -- 40
					elseif "nil" == _exp_0 then -- 41
						snd = prop1.impactHardSound -- 42
					end -- 42
				end -- 42
				return self:EmitSound(snd) -- 43
			elseif data.Speed >= 25 and ((self.LastImpact or 0) + 0.1 < CurTime()) then -- 45
				self.LastImpact = CurTime() -- 46
				local snd -- 47
				do -- 47
					local _exp_0 = type(self.ImpactSound) -- 47
					if "table" == _exp_0 then -- 48
						snd = self.ImpactSound.soft -- 49
					elseif "string" == _exp_0 then -- 50
						snd = self.ImpactSound -- 51
					elseif "nil" == _exp_0 then -- 52
						snd = prop1.impactSoftSound -- 53
					end -- 53
				end -- 53
				return self:EmitSound(snd) -- 54
			end -- 34
		end, -- 56
		SubmitSound = "Trash_Cardboard", -- 58
		Initialize = function(self) -- 58
			self:SetModel(self.Model) -- 59
			if SERVER then -- 60
				self:PhysicsInit(SOLID_VPHYSICS) -- 61
				self:SetMoveType(MOVETYPE_VPHYSICS) -- 62
				self:SetSolid(SOLID_VPHYSICS) -- 63
				self:SetUseType(SIMPLE_USE) -- 64
				return self:PhysWake() -- 65
			end -- 60
		end, -- 67
		Use = function(self, ply) -- 67
			if self:IsPlayerHolding() and ply == self.ply then -- 68
				return ply:DropObject() -- 69
			else -- 71
				self.ply = ply -- 71
				ply:PickupObject(self) -- 72
				return self:SetNWEntity("evilrp_submitter", ply) -- 73
			end -- 68
		end, -- 75
		PMRender = function(item) -- 75
			local ct = { } -- 76
			local wt = scripted_ents.Get(item.class) -- 77
			ct[#ct + 1] = wt.PrintName -- 78
			if wt.Description then -- 79
				ct[#ct + 1] = "" -- 80
				ct[#ct + 1] = { -- 81
					text = wt.Description, -- 81
					font = "Spleen_Label_Small" -- 81
				} -- 81
			end -- 79
			return ct -- 82
		end, -- 84
		HUDRender = function(self) -- 84
			local ct = { } -- 85
			ct[#ct + 1] = self.PrintName -- 86
			if self.Description then -- 87
				ct[#ct + 1] = "" -- 88
				ct[#ct + 1] = { -- 89
					text = self.Description, -- 89
					font = "Spleen_Label_Small" -- 89
				} -- 89
			end -- 87
			return ct -- 90
		end, -- 92
		Interactions = function(self, ply) -- 92
			local actions = { } -- 93
			if (self.Pocketable ~= false) then -- 94
				actions[#actions + 1] = { -- 95
					desc = "Pocket", -- 95
					func = (function() -- 95
						return netstream.Send("PocketItem", self) -- 95
					end) -- 95
				} -- 95
			end -- 94
			return actions -- 96
		end -- 13
	} -- 13
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 96
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 13
			_base_0[_key_0] = _val_0 -- 13
		end -- 13
	end -- 96
	if _base_0.__index == nil then -- 13
		_base_0.__index = _base_0 -- 13
	end -- 96
	setmetatable(_base_0, _parent_0.__base) -- 13
	_class_0 = setmetatable({ -- 13
		__init = function(self, ...) -- 13
			return _class_0.__parent.__init(self, ...) -- 13
		end, -- 13
		__base = _base_0, -- 13
		__name = "Trash", -- 13
		__parent = _parent_0 -- 13
	}, { -- 13
		__index = function(cls, name) -- 13
			local val = rawget(_base_0, name) -- 13
			if val == nil then -- 13
				local parent = rawget(cls, "__parent") -- 13
				if parent then -- 13
					return parent[name] -- 13
				end -- 13
			else -- 13
				return val -- 13
			end -- 13
		end, -- 13
		__call = function(cls, ...) -- 13
			local _self_0 = setmetatable({ }, _base_0) -- 13
			cls.__init(_self_0, ...) -- 13
			return _self_0 -- 13
		end -- 13
	}) -- 13
	_base_0.__class = _class_0 -- 13
	if _parent_0.__inherited then -- 13
		_parent_0.__inherited(_parent_0, _class_0) -- 13
	end -- 13
	Trash = _class_0 -- 13
end -- 96
local Bentpipe -- 98
do -- 98
	local _class_0 -- 98
	local _parent_0 = Trash -- 98
	local _base_0 = { -- 98
		PrintName = "Bent Pipe", -- 101
		Description = "a bent pipe salvaged from scrap metal but it's too fragile for bluntwork. \n Probably should shove it into one of those refineries to harden it.", -- 103
		Model = Model("models/props_canal/mattpipe.mdl"), -- 104
		SubmitSound = "Trash_Metal", -- 105
		Refinement = { -- 106
			result = "evilrp_melee/pipe", -- 106
			time = 5, -- 107
			rust = 3 -- 108
		} -- 98
	} -- 98
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 108
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 98
			_base_0[_key_0] = _val_0 -- 98
		end -- 98
	end -- 108
	if _base_0.__index == nil then -- 98
		_base_0.__index = _base_0 -- 98
	end -- 108
	setmetatable(_base_0, _parent_0.__base) -- 98
	_class_0 = setmetatable({ -- 98
		__init = function(self, ...) -- 98
			return _class_0.__parent.__init(self, ...) -- 98
		end, -- 98
		__base = _base_0, -- 98
		__name = "Bentpipe", -- 98
		__parent = _parent_0 -- 98
	}, { -- 98
		__index = function(cls, name) -- 98
			local val = rawget(_base_0, name) -- 98
			if val == nil then -- 98
				local parent = rawget(cls, "__parent") -- 98
				if parent then -- 98
					return parent[name] -- 98
				end -- 98
			else -- 98
				return val -- 98
			end -- 98
		end, -- 98
		__call = function(cls, ...) -- 98
			local _self_0 = setmetatable({ }, _base_0) -- 98
			cls.__init(_self_0, ...) -- 98
			return _self_0 -- 98
		end -- 98
	}) -- 98
	_base_0.__class = _class_0 -- 98
	if _parent_0.__inherited then -- 98
		_parent_0.__inherited(_parent_0, _class_0) -- 98
	end -- 98
	Bentpipe = _class_0 -- 98
end -- 108
local Fuel -- 110
do -- 110
	local _class_0 -- 110
	local _parent_0 = Trash -- 110
	local _base_0 = { -- 110
		PrintName = "Empty Jerrycan", -- 113
		Model = Model("models/props_junk/metalgascan.mdl"), -- 114
		SubmitSound = "Trash_Metal", -- 115
		Refinement = { -- 116
			result = "metal/scrap", -- 116
			time = 5, -- 117
			rust = 3 -- 118
		} -- 110
	} -- 110
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 118
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 110
			_base_0[_key_0] = _val_0 -- 110
		end -- 110
	end -- 118
	if _base_0.__index == nil then -- 110
		_base_0.__index = _base_0 -- 110
	end -- 118
	setmetatable(_base_0, _parent_0.__base) -- 110
	_class_0 = setmetatable({ -- 110
		__init = function(self, ...) -- 110
			return _class_0.__parent.__init(self, ...) -- 110
		end, -- 110
		__base = _base_0, -- 110
		__name = "Fuel", -- 110
		__parent = _parent_0 -- 110
	}, { -- 110
		__index = function(cls, name) -- 110
			local val = rawget(_base_0, name) -- 110
			if val == nil then -- 110
				local parent = rawget(cls, "__parent") -- 110
				if parent then -- 110
					return parent[name] -- 110
				end -- 110
			else -- 110
				return val -- 110
			end -- 110
		end, -- 110
		__call = function(cls, ...) -- 110
			local _self_0 = setmetatable({ }, _base_0) -- 110
			cls.__init(_self_0, ...) -- 110
			return _self_0 -- 110
		end -- 110
	}) -- 110
	_base_0.__class = _class_0 -- 110
	if _parent_0.__inherited then -- 110
		_parent_0.__inherited(_parent_0, _class_0) -- 110
	end -- 110
	Fuel = _class_0 -- 110
end -- 118
local Inhaler -- 120
do -- 120
	local _class_0 -- 120
	local _parent_0 = Trash -- 120
	local _base_0 = { -- 120
		PrintName = "Dead Inhaler", -- 123
		Model = Model("models/props_wasteland/prison_sinkchunk001e.mdl"), -- 125
		SubmitSound = "Trash_Metal", -- 127
		Refinement = { -- 128
			result = "metal/scrap", -- 128
			time = 5, -- 129
			rust = 3 -- 130
		} -- 120
	} -- 120
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 130
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 120
			_base_0[_key_0] = _val_0 -- 120
		end -- 120
	end -- 130
	if _base_0.__index == nil then -- 120
		_base_0.__index = _base_0 -- 120
	end -- 130
	setmetatable(_base_0, _parent_0.__base) -- 120
	_class_0 = setmetatable({ -- 120
		__init = function(self, ...) -- 120
			return _class_0.__parent.__init(self, ...) -- 120
		end, -- 120
		__base = _base_0, -- 120
		__name = "Inhaler", -- 120
		__parent = _parent_0 -- 120
	}, { -- 120
		__index = function(cls, name) -- 120
			local val = rawget(_base_0, name) -- 120
			if val == nil then -- 120
				local parent = rawget(cls, "__parent") -- 120
				if parent then -- 120
					return parent[name] -- 120
				end -- 120
			else -- 120
				return val -- 120
			end -- 120
		end, -- 120
		__call = function(cls, ...) -- 120
			local _self_0 = setmetatable({ }, _base_0) -- 120
			cls.__init(_self_0, ...) -- 120
			return _self_0 -- 120
		end -- 120
	}) -- 120
	_base_0.__class = _class_0 -- 120
	if _parent_0.__inherited then -- 120
		_parent_0.__inherited(_parent_0, _class_0) -- 120
	end -- 120
	Inhaler = _class_0 -- 120
end -- 130
local BottleSmash -- 132
do -- 132
	local _class_0 -- 132
	local _parent_0 = SOUND -- 132
	local _base_0 = { -- 132
		sound = "placenta/weapons/bottle_break.wav" -- 132
	} -- 132
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 133
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 132
			_base_0[_key_0] = _val_0 -- 132
		end -- 132
	end -- 133
	if _base_0.__index == nil then -- 132
		_base_0.__index = _base_0 -- 132
	end -- 133
	setmetatable(_base_0, _parent_0.__base) -- 132
	_class_0 = setmetatable({ -- 132
		__init = function(self, ...) -- 132
			return _class_0.__parent.__init(self, ...) -- 132
		end, -- 132
		__base = _base_0, -- 132
		__name = "BottleSmash", -- 132
		__parent = _parent_0 -- 132
	}, { -- 132
		__index = function(cls, name) -- 132
			local val = rawget(_base_0, name) -- 132
			if val == nil then -- 132
				local parent = rawget(cls, "__parent") -- 132
				if parent then -- 132
					return parent[name] -- 132
				end -- 132
			else -- 132
				return val -- 132
			end -- 132
		end, -- 132
		__call = function(cls, ...) -- 132
			local _self_0 = setmetatable({ }, _base_0) -- 132
			cls.__init(_self_0, ...) -- 132
			return _self_0 -- 132
		end -- 132
	}) -- 132
	_base_0.__class = _class_0 -- 132
	if _parent_0.__inherited then -- 132
		_parent_0.__inherited(_parent_0, _class_0) -- 132
	end -- 132
	BottleSmash = _class_0 -- 132
end -- 133
local Bottle -- 135
do -- 135
	local _class_0 -- 135
	local _parent_0 = Trash -- 135
	local _base_0 = { -- 135
		PrintName = "Empty Bottle", -- 138
		Model = Model("models/props_junk/garbage_glassbottle003a.mdl"), -- 140
		Description = "Where's the booze?", -- 142
		SubmitSound = "Trash_Glass", -- 144
		Refinement = { -- 145
			time = 2, -- 145
			rust = 1 -- 146
		}, -- 148
		ImpactThreshold = 256, -- 150
		Initialize = function(self) -- 150
			_class_0.__parent.__base.Initialize(self) -- 151
			if SERVER then -- 152
				return self:PrecacheGibs() -- 152
			end -- 152
		end, -- 154
		OnTakeDamage = function(self, dmg) -- 154
			_class_0.__parent.__base.OnTakeDamage(self, dmg) -- 155
			local types = DMG_CLUB + DMG_SLASH + DMG_BULLET + DMG_CRUSH -- 156
			local attacker = dmg:GetAttacker() -- 157
			if dmg:GetDamage() > 10 and dmg:IsDamageType(types) then -- 158
				self:Shatter(dmg:GetDamageForce(), attacker) -- 158
			end -- 158
			if attacker and IsValid(attacker) and attacker:IsPlayer() then -- 159
				if attacker:HasOddity(ODDITY_DELINQUENCY) then -- 160
					return attacker:AddDespair(-math.random(2, 4)) -- 161
				end -- 160
			end -- 159
		end, -- 163
		PhysicsCollide = function(self, data) -- 163
			_class_0.__parent.__base.PhysicsCollide(self, data) -- 164
			if CLIENT then -- 165
				return -- 165
			end -- 165
			if data.Speed > self.ImpactThreshold then -- 166
				if data.HitEntity and IsValid(data.HitEntity) then -- 167
					local attacker = self:GetNWEntity("evilrp_submitter") -- 168
					do -- 169
						local dmg = DamageInfo() -- 169
						dmg:SetDamage(25) -- 170
						if IsValid(attacker) then -- 171
							dmg:SetAttacker(attacker) -- 171
						end -- 171
						dmg:SetInflictor(self) -- 172
						dmg:SetDamageType(DMG_SLASH) -- 173
						dmg:SetDamagePosition(data.HitPos) -- 174
						data.HitEntity:TakeDamageInfo(dmg) -- 175
					end -- 169
				end -- 167
				local force = data.OurNewVelocity -- 176
				return self:Shatter(force) -- 177
			end -- 166
		end, -- 179
		Shatter = function(self, force, attacker) -- 179
			if attacker == nil then -- 179
				attacker = self:GetNWEntity("evilrp_submitter") -- 179
			end -- 179
			if self.broken then -- 180
				return -- 180
			end -- 180
			self.broken = true -- 181
			local pos = self:GetPos() -- 182
			local _list_0 = player.GetAll() -- 183
			for _index_0 = 1, #_list_0 do -- 183
				local ply = _list_0[_index_0] -- 183
				local _continue_0 = false -- 184
				repeat -- 184
					if not ply:HasOddity(ODDITY_DELINQUENCY) then -- 184
						_continue_0 = true -- 184
						break -- 184
					end -- 184
					if ply:CanSee(self) and ply:LookingInDirection(pos) then -- 185
						ply:AddDespair(-math.random(2, 4)) -- 186
					end -- 185
					_continue_0 = true -- 184
				until true -- 186
				if not _continue_0 then -- 186
					break -- 186
				end -- 186
			end -- 186
			do -- 187
				local ed = EffectData() -- 187
				ed:SetStart(pos) -- 188
				ed:SetOrigin(pos) -- 189
				ed:SetScale(8) -- 190
				util.Effect("GlassImpact", ed, true, true) -- 191
			end -- 187
			self:EmitSound("BottleSmash") -- 192
			if force then -- 193
				self:GibBreakServer(force) -- 193
			end -- 193
			return self:Remove() -- 194
		end -- 135
	} -- 135
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 195
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 135
			_base_0[_key_0] = _val_0 -- 135
		end -- 135
	end -- 195
	if _base_0.__index == nil then -- 135
		_base_0.__index = _base_0 -- 135
	end -- 195
	setmetatable(_base_0, _parent_0.__base) -- 135
	_class_0 = setmetatable({ -- 135
		__init = function(self, ...) -- 135
			return _class_0.__parent.__init(self, ...) -- 135
		end, -- 135
		__base = _base_0, -- 135
		__name = "Bottle", -- 135
		__parent = _parent_0 -- 135
	}, { -- 135
		__index = function(cls, name) -- 135
			local val = rawget(_base_0, name) -- 135
			if val == nil then -- 135
				local parent = rawget(cls, "__parent") -- 135
				if parent then -- 135
					return parent[name] -- 135
				end -- 135
			else -- 135
				return val -- 135
			end -- 135
		end, -- 135
		__call = function(cls, ...) -- 135
			local _self_0 = setmetatable({ }, _base_0) -- 135
			cls.__init(_self_0, ...) -- 135
			return _self_0 -- 135
		end -- 135
	}) -- 135
	_base_0.__class = _class_0 -- 135
	if _parent_0.__inherited then -- 135
		_parent_0.__inherited(_parent_0, _class_0) -- 135
	end -- 135
	Bottle = _class_0 -- 135
end -- 195
local Eyeshine -- 196
do -- 196
	local _class_0 -- 196
	local _parent_0 = Bottle -- 196
	local _base_0 = { -- 196
		Model = Model("models/props_junk/glassjug01.mdl") -- 196
	} -- 196
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 197
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 196
			_base_0[_key_0] = _val_0 -- 196
		end -- 196
	end -- 197
	if _base_0.__index == nil then -- 196
		_base_0.__index = _base_0 -- 196
	end -- 197
	setmetatable(_base_0, _parent_0.__base) -- 196
	_class_0 = setmetatable({ -- 196
		__init = function(self, ...) -- 196
			return _class_0.__parent.__init(self, ...) -- 196
		end, -- 196
		__base = _base_0, -- 196
		__name = "Eyeshine", -- 196
		__parent = _parent_0 -- 196
	}, { -- 196
		__index = function(cls, name) -- 196
			local val = rawget(_base_0, name) -- 196
			if val == nil then -- 196
				local parent = rawget(cls, "__parent") -- 196
				if parent then -- 196
					return parent[name] -- 196
				end -- 196
			else -- 196
				return val -- 196
			end -- 196
		end, -- 196
		__call = function(cls, ...) -- 196
			local _self_0 = setmetatable({ }, _base_0) -- 196
			cls.__init(_self_0, ...) -- 196
			return _self_0 -- 196
		end -- 196
	}) -- 196
	_base_0.__class = _class_0 -- 196
	if _parent_0.__inherited then -- 196
		_parent_0.__inherited(_parent_0, _class_0) -- 196
	end -- 196
	Eyeshine = _class_0 -- 196
end -- 197
local FearBeer -- 199
do -- 199
	local _class_0 -- 199
	local _parent_0 = Bottle -- 199
	local _base_0 = { -- 199
		Model = Model("models/props_junk/garbage_glassbottle001a.mdl") -- 199
	} -- 199
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 200
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 199
			_base_0[_key_0] = _val_0 -- 199
		end -- 199
	end -- 200
	if _base_0.__index == nil then -- 199
		_base_0.__index = _base_0 -- 199
	end -- 200
	setmetatable(_base_0, _parent_0.__base) -- 199
	_class_0 = setmetatable({ -- 199
		__init = function(self, ...) -- 199
			return _class_0.__parent.__init(self, ...) -- 199
		end, -- 199
		__base = _base_0, -- 199
		__name = "FearBeer", -- 199
		__parent = _parent_0 -- 199
	}, { -- 199
		__index = function(cls, name) -- 199
			local val = rawget(_base_0, name) -- 199
			if val == nil then -- 199
				local parent = rawget(cls, "__parent") -- 199
				if parent then -- 199
					return parent[name] -- 199
				end -- 199
			else -- 199
				return val -- 199
			end -- 199
		end, -- 199
		__call = function(cls, ...) -- 199
			local _self_0 = setmetatable({ }, _base_0) -- 199
			cls.__init(_self_0, ...) -- 199
			return _self_0 -- 199
		end -- 199
	}) -- 199
	_base_0.__class = _class_0 -- 199
	if _parent_0.__inherited then -- 199
		_parent_0.__inherited(_parent_0, _class_0) -- 199
	end -- 199
	FearBeer = _class_0 -- 199
end -- 200
local Plastic -- 202
do -- 202
	local _class_0 -- 202
	local _parent_0 = Trash -- 202
	local _base_0 = { -- 202
		PrintName = "Macroplastics", -- 205
		Model = Model("models/props_junk/garbage_bag001a"), -- 207
		Description = "Plastic waste, dead to the world.\nRecycle in a refinery, or dispose of it properly in a nearby river.", -- 209
		SubmitSound = "Trash_Plastic", -- 211
		Refinement = { -- 212
			result = "polymer/thermoplastic", -- 212
			time = 2, -- 213
			rust = 1 -- 214
		} -- 202
	} -- 202
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 214
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 202
			_base_0[_key_0] = _val_0 -- 202
		end -- 202
	end -- 214
	if _base_0.__index == nil then -- 202
		_base_0.__index = _base_0 -- 202
	end -- 214
	setmetatable(_base_0, _parent_0.__base) -- 202
	_class_0 = setmetatable({ -- 202
		__init = function(self, ...) -- 202
			return _class_0.__parent.__init(self, ...) -- 202
		end, -- 202
		__base = _base_0, -- 202
		__name = "Plastic", -- 202
		__parent = _parent_0 -- 202
	}, { -- 202
		__index = function(cls, name) -- 202
			local val = rawget(_base_0, name) -- 202
			if val == nil then -- 202
				local parent = rawget(cls, "__parent") -- 202
				if parent then -- 202
					return parent[name] -- 202
				end -- 202
			else -- 202
				return val -- 202
			end -- 202
		end, -- 202
		__call = function(cls, ...) -- 202
			local _self_0 = setmetatable({ }, _base_0) -- 202
			cls.__init(_self_0, ...) -- 202
			return _self_0 -- 202
		end -- 202
	}) -- 202
	_base_0.__class = _class_0 -- 202
	if _parent_0.__inherited then -- 202
		_parent_0.__inherited(_parent_0, _class_0) -- 202
	end -- 202
	Plastic = _class_0 -- 202
end -- 214
local Twitchel -- 216
do -- 216
	local _class_0 -- 216
	local _parent_0 = Plastic -- 216
	local _base_0 = { -- 216
		Model = Model("models/props_junk/garbage_plasticbottle003a.mdl") -- 216
	} -- 216
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 217
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 216
			_base_0[_key_0] = _val_0 -- 216
		end -- 216
	end -- 217
	if _base_0.__index == nil then -- 216
		_base_0.__index = _base_0 -- 216
	end -- 217
	setmetatable(_base_0, _parent_0.__base) -- 216
	_class_0 = setmetatable({ -- 216
		__init = function(self, ...) -- 216
			return _class_0.__parent.__init(self, ...) -- 216
		end, -- 216
		__base = _base_0, -- 216
		__name = "Twitchel", -- 216
		__parent = _parent_0 -- 216
	}, { -- 216
		__index = function(cls, name) -- 216
			local val = rawget(_base_0, name) -- 216
			if val == nil then -- 216
				local parent = rawget(cls, "__parent") -- 216
				if parent then -- 216
					return parent[name] -- 216
				end -- 216
			else -- 216
				return val -- 216
			end -- 216
		end, -- 216
		__call = function(cls, ...) -- 216
			local _self_0 = setmetatable({ }, _base_0) -- 216
			cls.__init(_self_0, ...) -- 216
			return _self_0 -- 216
		end -- 216
	}) -- 216
	_base_0.__class = _class_0 -- 216
	if _parent_0.__inherited then -- 216
		_parent_0.__inherited(_parent_0, _class_0) -- 216
	end -- 216
	Twitchel = _class_0 -- 216
end -- 217
local Shake -- 219
do -- 219
	local _class_0 -- 219
	local _parent_0 = Plastic -- 219
	local _base_0 = { -- 219
		Model = Model("models/props_junk/garbage_milkcarton001a.mdl") -- 219
	} -- 219
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 220
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 219
			_base_0[_key_0] = _val_0 -- 219
		end -- 219
	end -- 220
	if _base_0.__index == nil then -- 219
		_base_0.__index = _base_0 -- 219
	end -- 220
	setmetatable(_base_0, _parent_0.__base) -- 219
	_class_0 = setmetatable({ -- 219
		__init = function(self, ...) -- 219
			return _class_0.__parent.__init(self, ...) -- 219
		end, -- 219
		__base = _base_0, -- 219
		__name = "Shake", -- 219
		__parent = _parent_0 -- 219
	}, { -- 219
		__index = function(cls, name) -- 219
			local val = rawget(_base_0, name) -- 219
			if val == nil then -- 219
				local parent = rawget(cls, "__parent") -- 219
				if parent then -- 219
					return parent[name] -- 219
				end -- 219
			else -- 219
				return val -- 219
			end -- 219
		end, -- 219
		__call = function(cls, ...) -- 219
			local _self_0 = setmetatable({ }, _base_0) -- 219
			cls.__init(_self_0, ...) -- 219
			return _self_0 -- 219
		end -- 219
	}) -- 219
	_base_0.__class = _class_0 -- 219
	if _parent_0.__inherited then -- 219
		_parent_0.__inherited(_parent_0, _class_0) -- 219
	end -- 219
	Shake = _class_0 -- 219
end -- 220
local Pills -- 222
do -- 222
	local _class_0 -- 222
	local _parent_0 = Plastic -- 222
	local _base_0 = { -- 222
		Model = Model("models/props_lab/jar01b.mdl") -- 222
	} -- 222
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 223
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 222
			_base_0[_key_0] = _val_0 -- 222
		end -- 222
	end -- 223
	if _base_0.__index == nil then -- 222
		_base_0.__index = _base_0 -- 222
	end -- 223
	setmetatable(_base_0, _parent_0.__base) -- 222
	_class_0 = setmetatable({ -- 222
		__init = function(self, ...) -- 222
			return _class_0.__parent.__init(self, ...) -- 222
		end, -- 222
		__base = _base_0, -- 222
		__name = "Pills", -- 222
		__parent = _parent_0 -- 222
	}, { -- 222
		__index = function(cls, name) -- 222
			local val = rawget(_base_0, name) -- 222
			if val == nil then -- 222
				local parent = rawget(cls, "__parent") -- 222
				if parent then -- 222
					return parent[name] -- 222
				end -- 222
			else -- 222
				return val -- 222
			end -- 222
		end, -- 222
		__call = function(cls, ...) -- 222
			local _self_0 = setmetatable({ }, _base_0) -- 222
			cls.__init(_self_0, ...) -- 222
			return _self_0 -- 222
		end -- 222
	}) -- 222
	_base_0.__class = _class_0 -- 222
	if _parent_0.__inherited then -- 222
		_parent_0.__inherited(_parent_0, _class_0) -- 222
	end -- 222
	Pills = _class_0 -- 222
end -- 223
local Bleach -- 225
do -- 225
	local _class_0 -- 225
	local _parent_0 = Plastic -- 225
	local _base_0 = { -- 225
		Model = Model("models/props_junk/garbage_plasticbottle001a.mdl") -- 225
	} -- 225
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 226
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 225
			_base_0[_key_0] = _val_0 -- 225
		end -- 225
	end -- 226
	if _base_0.__index == nil then -- 225
		_base_0.__index = _base_0 -- 225
	end -- 226
	setmetatable(_base_0, _parent_0.__base) -- 225
	_class_0 = setmetatable({ -- 225
		__init = function(self, ...) -- 225
			return _class_0.__parent.__init(self, ...) -- 225
		end, -- 225
		__base = _base_0, -- 225
		__name = "Bleach", -- 225
		__parent = _parent_0 -- 225
	}, { -- 225
		__index = function(cls, name) -- 225
			local val = rawget(_base_0, name) -- 225
			if val == nil then -- 225
				local parent = rawget(cls, "__parent") -- 225
				if parent then -- 225
					return parent[name] -- 225
				end -- 225
			else -- 225
				return val -- 225
			end -- 225
		end, -- 225
		__call = function(cls, ...) -- 225
			local _self_0 = setmetatable({ }, _base_0) -- 225
			cls.__init(_self_0, ...) -- 225
			return _self_0 -- 225
		end -- 225
	}) -- 225
	_base_0.__class = _class_0 -- 225
	if _parent_0.__inherited then -- 225
		_parent_0.__inherited(_parent_0, _class_0) -- 225
	end -- 225
	Bleach = _class_0 -- 225
end -- 226
local Tech -- 228
do -- 228
	local _class_0 -- 228
	local _parent_0 = Trash -- 228
	local _base_0 = { -- 228
		PrintName = "Tech Trash", -- 231
		Model = Model("models/props_junk/garbage_bag001a"), -- 233
		Description = "E-waste, rusted and dead.", -- 235
		SubmitSound = "Trash_Metal", -- 237
		Refinement = { -- 238
			time = 2, -- 238
			rust = 1 -- 239
		} -- 228
	} -- 228
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 239
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 228
			_base_0[_key_0] = _val_0 -- 228
		end -- 228
	end -- 239
	if _base_0.__index == nil then -- 228
		_base_0.__index = _base_0 -- 228
	end -- 239
	setmetatable(_base_0, _parent_0.__base) -- 228
	_class_0 = setmetatable({ -- 228
		__init = function(self, ...) -- 228
			return _class_0.__parent.__init(self, ...) -- 228
		end, -- 228
		__base = _base_0, -- 228
		__name = "Tech", -- 228
		__parent = _parent_0 -- 228
	}, { -- 228
		__index = function(cls, name) -- 228
			local val = rawget(_base_0, name) -- 228
			if val == nil then -- 228
				local parent = rawget(cls, "__parent") -- 228
				if parent then -- 228
					return parent[name] -- 228
				end -- 228
			else -- 228
				return val -- 228
			end -- 228
		end, -- 228
		__call = function(cls, ...) -- 228
			local _self_0 = setmetatable({ }, _base_0) -- 228
			cls.__init(_self_0, ...) -- 228
			return _self_0 -- 228
		end -- 228
	}) -- 228
	_base_0.__class = _class_0 -- 228
	if _parent_0.__inherited then -- 228
		_parent_0.__inherited(_parent_0, _class_0) -- 228
	end -- 228
	Tech = _class_0 -- 228
end -- 239
local Reciever -- 241
do -- 241
	local _class_0 -- 241
	local _parent_0 = Tech -- 241
	local _base_0 = { -- 241
		Model = Model("models/props_lab/reciever01d.mdl") -- 241
	} -- 241
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 242
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 241
			_base_0[_key_0] = _val_0 -- 241
		end -- 241
	end -- 242
	if _base_0.__index == nil then -- 241
		_base_0.__index = _base_0 -- 241
	end -- 242
	setmetatable(_base_0, _parent_0.__base) -- 241
	_class_0 = setmetatable({ -- 241
		__init = function(self, ...) -- 241
			return _class_0.__parent.__init(self, ...) -- 241
		end, -- 241
		__base = _base_0, -- 241
		__name = "Reciever", -- 241
		__parent = _parent_0 -- 241
	}, { -- 241
		__index = function(cls, name) -- 241
			local val = rawget(_base_0, name) -- 241
			if val == nil then -- 241
				local parent = rawget(cls, "__parent") -- 241
				if parent then -- 241
					return parent[name] -- 241
				end -- 241
			else -- 241
				return val -- 241
			end -- 241
		end, -- 241
		__call = function(cls, ...) -- 241
			local _self_0 = setmetatable({ }, _base_0) -- 241
			cls.__init(_self_0, ...) -- 241
			return _self_0 -- 241
		end -- 241
	}) -- 241
	_base_0.__class = _class_0 -- 241
	if _parent_0.__inherited then -- 241
		_parent_0.__inherited(_parent_0, _class_0) -- 241
	end -- 241
	Reciever = _class_0 -- 241
end -- 242
do -- 244
	local _class_0 -- 244
	local _parent_0 = Tech -- 244
	local _base_0 = { -- 244
		Model = Model("models/props_lab/reciever01d.mdl") -- 244
	} -- 244
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 245
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 244
			_base_0[_key_0] = _val_0 -- 244
		end -- 244
	end -- 245
	if _base_0.__index == nil then -- 244
		_base_0.__index = _base_0 -- 244
	end -- 245
	setmetatable(_base_0, _parent_0.__base) -- 244
	_class_0 = setmetatable({ -- 244
		__init = function(self, ...) -- 244
			return _class_0.__parent.__init(self, ...) -- 244
		end, -- 244
		__base = _base_0, -- 244
		__name = "Reciever", -- 244
		__parent = _parent_0 -- 244
	}, { -- 244
		__index = function(cls, name) -- 244
			local val = rawget(_base_0, name) -- 244
			if val == nil then -- 244
				local parent = rawget(cls, "__parent") -- 244
				if parent then -- 244
					return parent[name] -- 244
				end -- 244
			else -- 244
				return val -- 244
			end -- 244
		end, -- 244
		__call = function(cls, ...) -- 244
			local _self_0 = setmetatable({ }, _base_0) -- 244
			cls.__init(_self_0, ...) -- 244
			return _self_0 -- 244
		end -- 244
	}) -- 244
	_base_0.__class = _class_0 -- 244
	if _parent_0.__inherited then -- 244
		_parent_0.__inherited(_parent_0, _class_0) -- 244
	end -- 244
	Reciever = _class_0 -- 244
end -- 245
local BlackBox -- 247
do -- 247
	local _class_0 -- 247
	local _parent_0 = Tech -- 247
	local _base_0 = { -- 247
		Model = Model("models/props_lab/reciever01b.mdl") -- 247
	} -- 247
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 248
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 247
			_base_0[_key_0] = _val_0 -- 247
		end -- 247
	end -- 248
	if _base_0.__index == nil then -- 247
		_base_0.__index = _base_0 -- 247
	end -- 248
	setmetatable(_base_0, _parent_0.__base) -- 247
	_class_0 = setmetatable({ -- 247
		__init = function(self, ...) -- 247
			return _class_0.__parent.__init(self, ...) -- 247
		end, -- 247
		__base = _base_0, -- 247
		__name = "BlackBox", -- 247
		__parent = _parent_0 -- 247
	}, { -- 247
		__index = function(cls, name) -- 247
			local val = rawget(_base_0, name) -- 247
			if val == nil then -- 247
				local parent = rawget(cls, "__parent") -- 247
				if parent then -- 247
					return parent[name] -- 247
				end -- 247
			else -- 247
				return val -- 247
			end -- 247
		end, -- 247
		__call = function(cls, ...) -- 247
			local _self_0 = setmetatable({ }, _base_0) -- 247
			cls.__init(_self_0, ...) -- 247
			return _self_0 -- 247
		end -- 247
	}) -- 247
	_base_0.__class = _class_0 -- 247
	if _parent_0.__inherited then -- 247
		_parent_0.__inherited(_parent_0, _class_0) -- 247
	end -- 247
	BlackBox = _class_0 -- 247
end -- 248
local Switchboard -- 250
do -- 250
	local _class_0 -- 250
	local _parent_0 = Tech -- 250
	local _base_0 = { -- 250
		Model = Model("models/props_lab/reciever01a.mdl") -- 250
	} -- 250
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 251
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 250
			_base_0[_key_0] = _val_0 -- 250
		end -- 250
	end -- 251
	if _base_0.__index == nil then -- 250
		_base_0.__index = _base_0 -- 250
	end -- 251
	setmetatable(_base_0, _parent_0.__base) -- 250
	_class_0 = setmetatable({ -- 250
		__init = function(self, ...) -- 250
			return _class_0.__parent.__init(self, ...) -- 250
		end, -- 250
		__base = _base_0, -- 250
		__name = "Switchboard", -- 250
		__parent = _parent_0 -- 250
	}, { -- 250
		__index = function(cls, name) -- 250
			local val = rawget(_base_0, name) -- 250
			if val == nil then -- 250
				local parent = rawget(cls, "__parent") -- 250
				if parent then -- 250
					return parent[name] -- 250
				end -- 250
			else -- 250
				return val -- 250
			end -- 250
		end, -- 250
		__call = function(cls, ...) -- 250
			local _self_0 = setmetatable({ }, _base_0) -- 250
			cls.__init(_self_0, ...) -- 250
			return _self_0 -- 250
		end -- 250
	}) -- 250
	_base_0.__class = _class_0 -- 250
	if _parent_0.__inherited then -- 250
		_parent_0.__inherited(_parent_0, _class_0) -- 250
	end -- 250
	Switchboard = _class_0 -- 250
end -- 251
local Monitor -- 253
do -- 253
	local _class_0 -- 253
	local _parent_0 = Tech -- 253
	local _base_0 = { -- 253
		Model = Model("models/props_lab/monitor01b.mdl") -- 253
	} -- 253
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 254
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 253
			_base_0[_key_0] = _val_0 -- 253
		end -- 253
	end -- 254
	if _base_0.__index == nil then -- 253
		_base_0.__index = _base_0 -- 253
	end -- 254
	setmetatable(_base_0, _parent_0.__base) -- 253
	_class_0 = setmetatable({ -- 253
		__init = function(self, ...) -- 253
			return _class_0.__parent.__init(self, ...) -- 253
		end, -- 253
		__base = _base_0, -- 253
		__name = "Monitor", -- 253
		__parent = _parent_0 -- 253
	}, { -- 253
		__index = function(cls, name) -- 253
			local val = rawget(_base_0, name) -- 253
			if val == nil then -- 253
				local parent = rawget(cls, "__parent") -- 253
				if parent then -- 253
					return parent[name] -- 253
				end -- 253
			else -- 253
				return val -- 253
			end -- 253
		end, -- 253
		__call = function(cls, ...) -- 253
			local _self_0 = setmetatable({ }, _base_0) -- 253
			cls.__init(_self_0, ...) -- 253
			return _self_0 -- 253
		end -- 253
	}) -- 253
	_base_0.__class = _class_0 -- 253
	if _parent_0.__inherited then -- 253
		_parent_0.__inherited(_parent_0, _class_0) -- 253
	end -- 253
	Monitor = _class_0 -- 253
	return _class_0 -- 254
end -- 254
