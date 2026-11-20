-- [yue]: darkrp_modules\food\sh_food.yue
local FoodRot -- 1
do -- 1
	local _class_0 -- 1
	local _parent_0 = SOUND -- 1
	local _base_0 = { -- 1
		sound = (function() -- 2
			local _accum_0 = { } -- 2
			local _len_0 = 1 -- 2
			for i = 1, 3 do -- 2
				_accum_0[_len_0] = "weapons/bugbait/bugbait_squeeze" .. tostring(i) .. ".wav" -- 2
				_len_0 = _len_0 + 1 -- 2
			end -- 2
			return _accum_0 -- 2
		end)(), -- 3
		level = SNDLVL_50dB -- 1
	} -- 1
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 3
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 1
			_base_0[_key_0] = _val_0 -- 1
		end -- 1
	end -- 3
	if _base_0.__index == nil then -- 1
		_base_0.__index = _base_0 -- 1
	end -- 3
	setmetatable(_base_0, _parent_0.__base) -- 1
	_class_0 = setmetatable({ -- 1
		__init = function(self, ...) -- 1
			return _class_0.__parent.__init(self, ...) -- 1
		end, -- 1
		__base = _base_0, -- 1
		__name = "FoodRot", -- 1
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
	FoodRot = _class_0 -- 1
end -- 3
local Food -- 5
do -- 5
	local _class_0 -- 5
	local _parent_0 = ITEM -- 5
	local _base_0 = { -- 5
		SetupDataTables = function(self) -- 6
			_class_0.__parent.__base.SetupDataTables(self) -- 7
			return self:NetworkVar("Bool", "Rotten") -- 8
		end, -- 10
		Model = Model("models/props_junk/garbage_plasticbottle002a.mdl"), -- 11
		Category = "EvilRP: Food", -- 12
		Spawnable = true, -- 13
		Interesting = true, -- 14
		CanSell = true, -- 16
		Sound = Sound("npc/barnacle/barnacle_crunch2.wav"), -- 18
		Hunger = 0, -- 19
		Thirst = 0, -- 20
		Despair = 0, -- 21
		HealthAdd = 0, -- 23
		RotTime = 0, -- 25
		Eat = function(self, ply) -- 25
			if CLIENT then -- 26
				return -- 26
			end -- 26
			local amt -- 27
			if self.Hunger then -- 28
				amt = self.Hunger -- 29
				if isfunction(amt) then -- 30
					amt = amt() -- 30
				end -- 30
				ply:AddHunger(amt) -- 31
			end -- 28
			if self.Thirst then -- 32
				amt = self.Thirst -- 33
				if isfunction(amt) then -- 34
					amt = amt() -- 34
				end -- 34
				ply:AddThirst(amt) -- 35
			end -- 32
			if self.Despair then -- 36
				amt = self.Despair -- 37
				if isfunction(amt) then -- 38
					amt = amt() -- 38
				end -- 38
				ply:AddDespair(amt) -- 39
			end -- 36
			if self.HealthAdd then -- 40
				amt = self.HealthAdd -- 41
				if isfunction(amt) then -- 42
					amt = amt() -- 42
				end -- 42
				if amt > 0 then -- 43
					ply:SetHealth(math.min(ply:Health() + amt, ply:GetMaxHealth())) -- 44
				elseif amt < 0 then -- 45
					ply:TakeDamage(-amt) -- 46
				end -- 43
			end -- 40
			if not self.PersistAfterEat then -- 49
				return self:Trash() -- 49
			end -- 49
		end, -- 51
		OnUseFinish = function(self, ply) -- 51
			_class_0.__parent.__base.OnUseFinish(self, ply) -- 52
			return self:Eat(ply) -- 53
		end, -- 55
		OnSpawned = function(self) -- 55
			_class_0.__parent.__base.OnSpawned(self) -- 56
			self:SetRotten(false) -- 57
			if self.RotTime > 0 then -- 58
				self.RotsIn = CurTime() + self.RotTime -- 58
			end -- 58
			return -- 59
		end, -- 61
		Think = function(self) -- 61
			_class_0.__parent.__base.Think(self) -- 62
			if CLIENT then -- 63
				return -- 63
			end -- 63
			if self.RotsIn and (not self:GetRotten()) and self.RotsIn < CurTime() then -- 64
				return self:Rot() -- 64
			end -- 64
		end, -- 66
		Rot = function(self) -- 66
			self:SetRotten(true) -- 67
			self:SetColor(Color(100, 0, 150)) -- 68
			return self:EmitSound("FoodRot") -- 69
		end -- 5
	} -- 5
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 69
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 5
			_base_0[_key_0] = _val_0 -- 5
		end -- 5
	end -- 69
	if _base_0.__index == nil then -- 5
		_base_0.__index = _base_0 -- 5
	end -- 69
	setmetatable(_base_0, _parent_0.__base) -- 5
	_class_0 = setmetatable({ -- 5
		__init = function(self, ...) -- 5
			return _class_0.__parent.__init(self, ...) -- 5
		end, -- 5
		__base = _base_0, -- 5
		__name = "Food", -- 5
		__parent = _parent_0 -- 5
	}, { -- 5
		__index = function(cls, name) -- 5
			local val = rawget(_base_0, name) -- 5
			if val == nil then -- 5
				local parent = rawget(cls, "__parent") -- 5
				if parent then -- 5
					return parent[name] -- 5
				end -- 5
			else -- 5
				return val -- 5
			end -- 5
		end, -- 5
		__call = function(cls, ...) -- 5
			local _self_0 = setmetatable({ }, _base_0) -- 5
			cls.__init(_self_0, ...) -- 5
			return _self_0 -- 5
		end -- 5
	}) -- 5
	_base_0.__class = _class_0 -- 5
	if _parent_0.__inherited then -- 5
		_parent_0.__inherited(_parent_0, _class_0) -- 5
	end -- 5
	Food = _class_0 -- 5
end -- 69
local Ambrosia -- 71
do -- 71
	local _class_0 -- 71
	local _parent_0 = Food -- 71
	local _base_0 = { -- 71
		PrintName = "Ambrosia", -- 73
		Model = Model("models/props_lab/cactus.mdl"), -- 74
		Hunger = -100, -- 75
		Thirst = -100, -- 76
		Despair = -100, -- 77
		HealthAdd = 100, -- 78
		Description = "A food made for gods.", -- 79
		RotTime = 0, -- 81
		UseText = { -- 82
			"indulges in some ambrosia." -- 82
		}, -- 85
		Precursor = { -- 86
			biomass = 20, -- 86
			wood = 20, -- 87
			metal = 20, -- 88
			plastic = 20, -- 89
			chemical = 20 -- 90
		}, -- 92
		Eat = function(self, ply) -- 92
			_class_0.__parent.__base.Eat(self, ply) -- 93
			if CLIENT then -- 94
				return -- 94
			end -- 94
			return ply:AddStemCells(5) -- 95
		end -- 71
	} -- 71
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 95
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 71
			_base_0[_key_0] = _val_0 -- 71
		end -- 71
	end -- 95
	if _base_0.__index == nil then -- 71
		_base_0.__index = _base_0 -- 71
	end -- 95
	setmetatable(_base_0, _parent_0.__base) -- 71
	_class_0 = setmetatable({ -- 71
		__init = function(self, ...) -- 71
			return _class_0.__parent.__init(self, ...) -- 71
		end, -- 71
		__base = _base_0, -- 71
		__name = "Ambrosia", -- 71
		__parent = _parent_0 -- 71
	}, { -- 71
		__index = function(cls, name) -- 71
			local val = rawget(_base_0, name) -- 71
			if val == nil then -- 71
				local parent = rawget(cls, "__parent") -- 71
				if parent then -- 71
					return parent[name] -- 71
				end -- 71
			else -- 71
				return val -- 71
			end -- 71
		end, -- 71
		__call = function(cls, ...) -- 71
			local _self_0 = setmetatable({ }, _base_0) -- 71
			cls.__init(_self_0, ...) -- 71
			return _self_0 -- 71
		end -- 71
	}) -- 71
	_base_0.__class = _class_0 -- 71
	if _parent_0.__inherited then -- 71
		_parent_0.__inherited(_parent_0, _class_0) -- 71
	end -- 71
	Ambrosia = _class_0 -- 71
end -- 95
local SlopSkull -- 97
do -- 97
	local _class_0 -- 97
	local _parent_0 = Food -- 97
	local _base_0 = { -- 97
		PrintName = "Slop Skull", -- 99
		Model = Model("models/gibs/antlion_gib_large_2.mdl"), -- 100
		Hunger = -5, -- 101
		Despair = 10, -- 102
		Description = "A bloody, festering bug skull skull.\nHow did it get this big?", -- 103
		RotTime = 120, -- 105
		UseText = { -- 106
			"munches and crunches on a slop skull.", -- 106
			"slurps the brain matter out of a slop skull.", -- 107
			"digs around in a slop skull with their tongue.", -- 108
			"ravenously consumes a slop skull.", -- 109
			"gets pink sludge everywhere while eating a slop skull.", -- 110
			"scours a slop skull for brainmeat.", -- 111
			"cracks open a slop skull and slurps the brains out." -- 112
		}, -- 115
		Precursor = { -- 116
			biomass = 1 -- 116
		}, -- 117
		Mince = { -- 118
			result = "item/food/mincemeat/bugguts", -- 118
			grinds = 6 -- 119
		} -- 97
	} -- 97
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 119
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 97
			_base_0[_key_0] = _val_0 -- 97
		end -- 97
	end -- 119
	if _base_0.__index == nil then -- 97
		_base_0.__index = _base_0 -- 97
	end -- 119
	setmetatable(_base_0, _parent_0.__base) -- 97
	_class_0 = setmetatable({ -- 97
		__init = function(self, ...) -- 97
			return _class_0.__parent.__init(self, ...) -- 97
		end, -- 97
		__base = _base_0, -- 97
		__name = "SlopSkull", -- 97
		__parent = _parent_0 -- 97
	}, { -- 97
		__index = function(cls, name) -- 97
			local val = rawget(_base_0, name) -- 97
			if val == nil then -- 97
				local parent = rawget(cls, "__parent") -- 97
				if parent then -- 97
					return parent[name] -- 97
				end -- 97
			else -- 97
				return val -- 97
			end -- 97
		end, -- 97
		__call = function(cls, ...) -- 97
			local _self_0 = setmetatable({ }, _base_0) -- 97
			cls.__init(_self_0, ...) -- 97
			return _self_0 -- 97
		end -- 97
	}) -- 97
	_base_0.__class = _class_0 -- 97
	if _parent_0.__inherited then -- 97
		_parent_0.__inherited(_parent_0, _class_0) -- 97
	end -- 97
	SlopSkull = _class_0 -- 97
end -- 119
local RatMeat -- 121
do -- 121
	local _class_0 -- 121
	local _parent_0 = Food -- 121
	local _base_0 = { -- 121
		PrintName = "Rat Meat", -- 123
		Model = Model("models/in/gibs/human/mgib_07.mdl"), -- 124
		Hunger = -10, -- 125
		Despair = 5, -- 126
		Description = "A piece of flesh, cut from a rat carcass.\nYou can still hear the squeaks.", -- 127
		RotTime = 120, -- 129
		UseText = { -- 130
			"munches and crunches on a rat.", -- 130
			"slurps the brain matter out of a rat." -- 131
		}, -- 134
		Precursor = { -- 135
			biomass = 1 -- 135
		}, -- 136
		Mince = { -- 137
			result = "item/food/mincemeat/ratchunks", -- 137
			grinds = 8 -- 138
		} -- 121
	} -- 121
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 138
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 121
			_base_0[_key_0] = _val_0 -- 121
		end -- 121
	end -- 138
	if _base_0.__index == nil then -- 121
		_base_0.__index = _base_0 -- 121
	end -- 138
	setmetatable(_base_0, _parent_0.__base) -- 121
	_class_0 = setmetatable({ -- 121
		__init = function(self, ...) -- 121
			return _class_0.__parent.__init(self, ...) -- 121
		end, -- 121
		__base = _base_0, -- 121
		__name = "RatMeat", -- 121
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
	RatMeat = _class_0 -- 121
end -- 138
local MysteryMeat -- 140
do -- 140
	local _class_0 -- 140
	local _parent_0 = Food -- 140
	local _base_0 = { -- 140
		PrintName = "Mystery Meat", -- 142
		Model = Model("models/in/gibs/human/mgib_01.mdl"), -- 143
		Hunger = -15, -- 144
		Despair = 25, -- 145
		Description = "A slab of red, bloody meat.\nIt's no mystery where it came from.", -- 146
		RotTime = 120, -- 148
		UseText = { -- 149
			"munches and crunches on mystery meat.", -- 149
			"slurps the blood and eats the flesh." -- 150
		}, -- 153
		Precursor = { -- 154
			biomass = 1 -- 154
		}, -- 155
		Mince = { -- 156
			result = "item/food/mincemeat/pinkslop", -- 156
			grinds = 10 -- 157
		} -- 140
	} -- 140
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 157
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 140
			_base_0[_key_0] = _val_0 -- 140
		end -- 140
	end -- 157
	if _base_0.__index == nil then -- 140
		_base_0.__index = _base_0 -- 140
	end -- 157
	setmetatable(_base_0, _parent_0.__base) -- 140
	_class_0 = setmetatable({ -- 140
		__init = function(self, ...) -- 140
			return _class_0.__parent.__init(self, ...) -- 140
		end, -- 140
		__base = _base_0, -- 140
		__name = "MysteryMeat", -- 140
		__parent = _parent_0 -- 140
	}, { -- 140
		__index = function(cls, name) -- 140
			local val = rawget(_base_0, name) -- 140
			if val == nil then -- 140
				local parent = rawget(cls, "__parent") -- 140
				if parent then -- 140
					return parent[name] -- 140
				end -- 140
			else -- 140
				return val -- 140
			end -- 140
		end, -- 140
		__call = function(cls, ...) -- 140
			local _self_0 = setmetatable({ }, _base_0) -- 140
			cls.__init(_self_0, ...) -- 140
			return _self_0 -- 140
		end -- 140
	}) -- 140
	_base_0.__class = _class_0 -- 140
	if _parent_0.__inherited then -- 140
		_parent_0.__inherited(_parent_0, _class_0) -- 140
	end -- 140
	MysteryMeat = _class_0 -- 140
end -- 157
local Paper -- 159
do -- 159
	local _class_0 -- 159
	local _parent_0 = Food -- 159
	local _base_0 = { -- 159
		PrintName = "Paper", -- 161
		Model = Model("models/props_lab/papersheet001a.mdl"), -- 162
		Hunger = -7, -- 163
		Thirst = 10, -- 164
		Description = "A dirty scrap of used paper.\nThe writing is too faint to make out.", -- 166
		UseText = { -- 167
			"chokes down a sheet of paper.", -- 167
			"tears up and eats a sheet of paper.", -- 168
			"chews the paper into a stiff pulp and swallows.", -- 169
			"struggles to swallow a dry sheet of paper.", -- 170
			"eats paper.", -- 171
			"crumples up some paper and struggles to chew it.", -- 172
			"munches on a piece of paper." -- 173
		} -- 159
	} -- 159
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 174
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 159
			_base_0[_key_0] = _val_0 -- 159
		end -- 159
	end -- 174
	if _base_0.__index == nil then -- 159
		_base_0.__index = _base_0 -- 159
	end -- 174
	setmetatable(_base_0, _parent_0.__base) -- 159
	_class_0 = setmetatable({ -- 159
		__init = function(self, ...) -- 159
			return _class_0.__parent.__init(self, ...) -- 159
		end, -- 159
		__base = _base_0, -- 159
		__name = "Paper", -- 159
		__parent = _parent_0 -- 159
	}, { -- 159
		__index = function(cls, name) -- 159
			local val = rawget(_base_0, name) -- 159
			if val == nil then -- 159
				local parent = rawget(cls, "__parent") -- 159
				if parent then -- 159
					return parent[name] -- 159
				end -- 159
			else -- 159
				return val -- 159
			end -- 159
		end, -- 159
		__call = function(cls, ...) -- 159
			local _self_0 = setmetatable({ }, _base_0) -- 159
			cls.__init(_self_0, ...) -- 159
			return _self_0 -- 159
		end -- 159
	}) -- 159
	_base_0.__class = _class_0 -- 159
	if _parent_0.__inherited then -- 159
		_parent_0.__inherited(_parent_0, _class_0) -- 159
	end -- 159
	Paper = _class_0 -- 159
end -- 174
local RibBone -- 176
do -- 176
	local _class_0 -- 176
	local _parent_0 = Food -- 176
	local _base_0 = { -- 176
		PrintName = "Dry Rib", -- 178
		Model = Model("models/Gibs/hgibs_rib.mdl"), -- 179
		Hunger = -8, -- 180
		HealthAdd = -7, -- 181
		RotTime = 240, -- 182
		Description = "A lone human rib.\nYou could chew the marrow out, but it'd probably hurt.", -- 184
		UseText = { -- 185
			"breaks a tooth chewing on a rib bone.", -- 185
			"sucks marrow and bone shards from the rib.", -- 186
			"cuts up their throat eating a rib bone.", -- 187
			"bleeds from the mouth as they eat a rib bone.", -- 188
			"eats a bone, like a vulture.", -- 189
			"chokes on the broken points of a rib bone." -- 190
		}, -- 193
		Precursor = { -- 194
			biomass = 1 -- 194
		}, -- 196
		Mince = { -- 197
			result = "item/food/medicine/bonedust" -- 197
		} -- 176
	} -- 176
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 197
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 176
			_base_0[_key_0] = _val_0 -- 176
		end -- 176
	end -- 197
	if _base_0.__index == nil then -- 176
		_base_0.__index = _base_0 -- 176
	end -- 197
	setmetatable(_base_0, _parent_0.__base) -- 176
	_class_0 = setmetatable({ -- 176
		__init = function(self, ...) -- 176
			return _class_0.__parent.__init(self, ...) -- 176
		end, -- 176
		__base = _base_0, -- 176
		__name = "RibBone", -- 176
		__parent = _parent_0 -- 176
	}, { -- 176
		__index = function(cls, name) -- 176
			local val = rawget(_base_0, name) -- 176
			if val == nil then -- 176
				local parent = rawget(cls, "__parent") -- 176
				if parent then -- 176
					return parent[name] -- 176
				end -- 176
			else -- 176
				return val -- 176
			end -- 176
		end, -- 176
		__call = function(cls, ...) -- 176
			local _self_0 = setmetatable({ }, _base_0) -- 176
			cls.__init(_self_0, ...) -- 176
			return _self_0 -- 176
		end -- 176
	}) -- 176
	_base_0.__class = _class_0 -- 176
	if _parent_0.__inherited then -- 176
		_parent_0.__inherited(_parent_0, _class_0) -- 176
	end -- 176
	RibBone = _class_0 -- 176
end -- 197
local Skin -- 199
do -- 199
	local _class_0 -- 199
	local _parent_0 = Food -- 199
	local _base_0 = { -- 199
		PrintName = "Skin", -- 201
		Description = "A greasy patch of some kind of hide.\nIt would probably taste nasty.", -- 202
		Model = Model("models/gibs/antlion_gib_small_2.mdl"), -- 203
		HealthAdd = function(self) -- 203
			return math.random(10, 20) -- 203
		end -- 199
	} -- 199
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 203
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 199
			_base_0[_key_0] = _val_0 -- 199
		end -- 199
	end -- 203
	if _base_0.__index == nil then -- 199
		_base_0.__index = _base_0 -- 199
	end -- 203
	setmetatable(_base_0, _parent_0.__base) -- 199
	_class_0 = setmetatable({ -- 199
		__init = function(self, ...) -- 199
			return _class_0.__parent.__init(self, ...) -- 199
		end, -- 199
		__base = _base_0, -- 199
		__name = "Skin", -- 199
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
	Skin = _class_0 -- 199
end -- 203
local Ration -- 205
do -- 205
	local _class_0 -- 205
	local _parent_0 = Food -- 205
	local _base_0 = { -- 205
		PrintName = "K-Ration", -- 207
		Model = Model("models/weapons/w_package.mdl"), -- 208
		Hunger = -30, -- 209
		Thirst = -20, -- 210
		HealthAdd = 20, -- 211
		Description = "A package containing an entire 'homestyle' meal.\nIt even comes with a cookie.", -- 213
		Price = 150, -- 215
		UseText = { -- 216
			"eats a synthetic family meal.", -- 216
			"savors the flavor.", -- 217
			"delicately devours a K-Ration.", -- 218
			"eats a lovingly fabricated meal.", -- 219
			"chomps on a smashed cookie." -- 220
		} -- 205
	} -- 205
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 221
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 205
			_base_0[_key_0] = _val_0 -- 205
		end -- 205
	end -- 221
	if _base_0.__index == nil then -- 205
		_base_0.__index = _base_0 -- 205
	end -- 221
	setmetatable(_base_0, _parent_0.__base) -- 205
	_class_0 = setmetatable({ -- 205
		__init = function(self, ...) -- 205
			return _class_0.__parent.__init(self, ...) -- 205
		end, -- 205
		__base = _base_0, -- 205
		__name = "Ration", -- 205
		__parent = _parent_0 -- 205
	}, { -- 205
		__index = function(cls, name) -- 205
			local val = rawget(_base_0, name) -- 205
			if val == nil then -- 205
				local parent = rawget(cls, "__parent") -- 205
				if parent then -- 205
					return parent[name] -- 205
				end -- 205
			else -- 205
				return val -- 205
			end -- 205
		end, -- 205
		__call = function(cls, ...) -- 205
			local _self_0 = setmetatable({ }, _base_0) -- 205
			cls.__init(_self_0, ...) -- 205
			return _self_0 -- 205
		end -- 205
	}) -- 205
	_base_0.__class = _class_0 -- 205
	if _parent_0.__inherited then -- 205
		_parent_0.__inherited(_parent_0, _class_0) -- 205
	end -- 205
	Ration = _class_0 -- 205
end -- 221
local JoyChips -- 223
do -- 223
	local _class_0 -- 223
	local _parent_0 = Food -- 223
	local _base_0 = { -- 223
		PrintName = "Joylent Chips", -- 225
		Model = Model("models/props_junk/food_pile_bluechips.mdl"), -- 226
		Hunger = -20, -- 227
		Thirst = 12, -- 228
		Despair = -25, -- 229
		RotTime = 480, -- 230
		Description = "A bag of sugary chips made from Joy.\nOnce you eat one, you can't stop.", -- 232
		UseText = { -- 233
			"funnels chips into their gullet.", -- 233
			"eats chips by the handful.", -- 234
			"chews on a mouthful of Joy.", -- 235
			"crunches on Joylent chips." -- 236
		} -- 223
	} -- 223
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 237
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 223
			_base_0[_key_0] = _val_0 -- 223
		end -- 223
	end -- 237
	if _base_0.__index == nil then -- 223
		_base_0.__index = _base_0 -- 223
	end -- 237
	setmetatable(_base_0, _parent_0.__base) -- 223
	_class_0 = setmetatable({ -- 223
		__init = function(self, ...) -- 223
			return _class_0.__parent.__init(self, ...) -- 223
		end, -- 223
		__base = _base_0, -- 223
		__name = "JoyChips", -- 223
		__parent = _parent_0 -- 223
	}, { -- 223
		__index = function(cls, name) -- 223
			local val = rawget(_base_0, name) -- 223
			if val == nil then -- 223
				local parent = rawget(cls, "__parent") -- 223
				if parent then -- 223
					return parent[name] -- 223
				end -- 223
			else -- 223
				return val -- 223
			end -- 223
		end, -- 223
		__call = function(cls, ...) -- 223
			local _self_0 = setmetatable({ }, _base_0) -- 223
			cls.__init(_self_0, ...) -- 223
			return _self_0 -- 223
		end -- 223
	}) -- 223
	_base_0.__class = _class_0 -- 223
	if _parent_0.__inherited then -- 223
		_parent_0.__inherited(_parent_0, _class_0) -- 223
	end -- 223
	JoyChips = _class_0 -- 223
end -- 237
local JoyWafer -- 239
do -- 239
	local _class_0 -- 239
	local _parent_0 = Food -- 239
	local _base_0 = { -- 239
		PrintName = "Joylent Wafer", -- 241
		Model = Model("models/props_interiors/krispwafers_yellow.mdl"), -- 242
		Hunger = -10, -- 243
		Thirst = 3, -- 244
		Despair = -15, -- 245
		Description = "A sweet wafer made from Joy.\nThe secret ingredient is Love.", -- 247
		Price = 30, -- 249
		UseText = { -- 250
			"melts a wafer on their tongue.", -- 250
			"chews on a wafer of Joy.", -- 251
			"pupils grow as they eat a wafer.", -- 252
			"enjoys a joyful snack." -- 253
		} -- 239
	} -- 239
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 254
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 239
			_base_0[_key_0] = _val_0 -- 239
		end -- 239
	end -- 254
	if _base_0.__index == nil then -- 239
		_base_0.__index = _base_0 -- 239
	end -- 254
	setmetatable(_base_0, _parent_0.__base) -- 239
	_class_0 = setmetatable({ -- 239
		__init = function(self, ...) -- 239
			return _class_0.__parent.__init(self, ...) -- 239
		end, -- 239
		__base = _base_0, -- 239
		__name = "JoyWafer", -- 239
		__parent = _parent_0 -- 239
	}, { -- 239
		__index = function(cls, name) -- 239
			local val = rawget(_base_0, name) -- 239
			if val == nil then -- 239
				local parent = rawget(cls, "__parent") -- 239
				if parent then -- 239
					return parent[name] -- 239
				end -- 239
			else -- 239
				return val -- 239
			end -- 239
		end, -- 239
		__call = function(cls, ...) -- 239
			local _self_0 = setmetatable({ }, _base_0) -- 239
			cls.__init(_self_0, ...) -- 239
			return _self_0 -- 239
		end -- 239
	}) -- 239
	_base_0.__class = _class_0 -- 239
	if _parent_0.__inherited then -- 239
		_parent_0.__inherited(_parent_0, _class_0) -- 239
	end -- 239
	JoyWafer = _class_0 -- 239
end -- 254
local Boot -- 256
do -- 256
	local _class_0 -- 256
	local _parent_0 = Food -- 256
	local _base_0 = { -- 256
		PrintName = "Boot", -- 258
		Model = Model("models/props_junk/Shoe001a.mdl"), -- 259
		AddHealth = -4, -- 260
		Hunger = -5, -- 261
		Thirst = 40, -- 262
		Despair = 40, -- 263
		Description = "A dirty old boot, nearly fallen apart.", -- 265
		UseText = { -- 266
			"chews on a nasty boot!", -- 266
			"chokes on an old boot.", -- 267
			"gnaws a boot to shreds.", -- 268
			"shoves a boot in their mouth!", -- 269
			"eats a rotten leather boot.", -- 270
			"devours a dirty old boot!", -- 271
			"eats a boot." -- 272
		} -- 256
	} -- 256
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 273
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 256
			_base_0[_key_0] = _val_0 -- 256
		end -- 256
	end -- 273
	if _base_0.__index == nil then -- 256
		_base_0.__index = _base_0 -- 256
	end -- 273
	setmetatable(_base_0, _parent_0.__base) -- 256
	_class_0 = setmetatable({ -- 256
		__init = function(self, ...) -- 256
			return _class_0.__parent.__init(self, ...) -- 256
		end, -- 256
		__base = _base_0, -- 256
		__name = "Boot", -- 256
		__parent = _parent_0 -- 256
	}, { -- 256
		__index = function(cls, name) -- 256
			local val = rawget(_base_0, name) -- 256
			if val == nil then -- 256
				local parent = rawget(cls, "__parent") -- 256
				if parent then -- 256
					return parent[name] -- 256
				end -- 256
			else -- 256
				return val -- 256
			end -- 256
		end, -- 256
		__call = function(cls, ...) -- 256
			local _self_0 = setmetatable({ }, _base_0) -- 256
			cls.__init(_self_0, ...) -- 256
			return _self_0 -- 256
		end -- 256
	}) -- 256
	_base_0.__class = _class_0 -- 256
	if _parent_0.__inherited then -- 256
		_parent_0.__inherited(_parent_0, _class_0) -- 256
	end -- 256
	Boot = _class_0 -- 256
end -- 273
local MoldMelon -- 275
do -- 275
	local _class_0 -- 275
	local _parent_0 = Food -- 275
	local _base_0 = { -- 275
		PrintName = "Mold Melon", -- 277
		Model = Model("models/gibs/antlionegg01_chunk01c.mdl"), -- 278
		AddHealth = 5, -- 279
		Hunger = function(self) -- 279
			return math.random(-10, -18) -- 279
		end, -- 280
		Description = "A pithy husk of fruit, fully colonized by white mold.", -- 282
		Price = 25, -- 284
		UseText = { -- 285
			"eats a moldy melon.", -- 285
			"devours a moldy chunk of melon.", -- 286
			"munches on a mold melon.", -- 287
			"feasts on a fungus fruit.", -- 288
			"tears into some mold melon.", -- 289
			"crunches up a mold melon.", -- 290
			"chows down on a mold melon." -- 291
		} -- 275
	} -- 275
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 292
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 275
			_base_0[_key_0] = _val_0 -- 275
		end -- 275
	end -- 292
	if _base_0.__index == nil then -- 275
		_base_0.__index = _base_0 -- 275
	end -- 292
	setmetatable(_base_0, _parent_0.__base) -- 275
	_class_0 = setmetatable({ -- 275
		__init = function(self, ...) -- 275
			return _class_0.__parent.__init(self, ...) -- 275
		end, -- 275
		__base = _base_0, -- 275
		__name = "MoldMelon", -- 275
		__parent = _parent_0 -- 275
	}, { -- 275
		__index = function(cls, name) -- 275
			local val = rawget(_base_0, name) -- 275
			if val == nil then -- 275
				local parent = rawget(cls, "__parent") -- 275
				if parent then -- 275
					return parent[name] -- 275
				end -- 275
			else -- 275
				return val -- 275
			end -- 275
		end, -- 275
		__call = function(cls, ...) -- 275
			local _self_0 = setmetatable({ }, _base_0) -- 275
			cls.__init(_self_0, ...) -- 275
			return _self_0 -- 275
		end -- 275
	}) -- 275
	_base_0.__class = _class_0 -- 275
	if _parent_0.__inherited then -- 275
		_parent_0.__inherited(_parent_0, _class_0) -- 275
	end -- 275
	MoldMelon = _class_0 -- 275
end -- 292
local DrinkFluid -- 294
do -- 294
	local _class_0 -- 294
	local _parent_0 = SOUND -- 294
	local _base_0 = { -- 294
		sound = (function() -- 295
			local _accum_0 = { } -- 295
			local _len_0 = 1 -- 295
			for i = 1, 2 do -- 295
				_accum_0[_len_0] = "npc/barnacle/barnacle_gulp" .. tostring(i) .. ".wav" -- 295
				_len_0 = _len_0 + 1 -- 295
			end -- 295
			return _accum_0 -- 295
		end)(), -- 296
		level = SNDLVL_65DB -- 294
	} -- 294
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 296
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 294
			_base_0[_key_0] = _val_0 -- 294
		end -- 294
	end -- 296
	if _base_0.__index == nil then -- 294
		_base_0.__index = _base_0 -- 294
	end -- 296
	setmetatable(_base_0, _parent_0.__base) -- 294
	_class_0 = setmetatable({ -- 294
		__init = function(self, ...) -- 294
			return _class_0.__parent.__init(self, ...) -- 294
		end, -- 294
		__base = _base_0, -- 294
		__name = "DrinkFluid", -- 294
		__parent = _parent_0 -- 294
	}, { -- 294
		__index = function(cls, name) -- 294
			local val = rawget(_base_0, name) -- 294
			if val == nil then -- 294
				local parent = rawget(cls, "__parent") -- 294
				if parent then -- 294
					return parent[name] -- 294
				end -- 294
			else -- 294
				return val -- 294
			end -- 294
		end, -- 294
		__call = function(cls, ...) -- 294
			local _self_0 = setmetatable({ }, _base_0) -- 294
			cls.__init(_self_0, ...) -- 294
			return _self_0 -- 294
		end -- 294
	}) -- 294
	_base_0.__class = _class_0 -- 294
	if _parent_0.__inherited then -- 294
		_parent_0.__inherited(_parent_0, _class_0) -- 294
	end -- 294
	DrinkFluid = _class_0 -- 294
end -- 296
local Drink -- 298
do -- 298
	local _class_0 -- 298
	local _parent_0 = Food -- 298
	local _base_0 = { -- 298
		Sound = "DrinkFluid" -- 298
	} -- 298
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 299
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 298
			_base_0[_key_0] = _val_0 -- 298
		end -- 298
	end -- 299
	if _base_0.__index == nil then -- 298
		_base_0.__index = _base_0 -- 298
	end -- 299
	setmetatable(_base_0, _parent_0.__base) -- 298
	_class_0 = setmetatable({ -- 298
		__init = function(self, ...) -- 298
			return _class_0.__parent.__init(self, ...) -- 298
		end, -- 298
		__base = _base_0, -- 298
		__name = "Drink", -- 298
		__parent = _parent_0 -- 298
	}, { -- 298
		__index = function(cls, name) -- 298
			local val = rawget(_base_0, name) -- 298
			if val == nil then -- 298
				local parent = rawget(cls, "__parent") -- 298
				if parent then -- 298
					return parent[name] -- 298
				end -- 298
			else -- 298
				return val -- 298
			end -- 298
		end, -- 298
		__call = function(cls, ...) -- 298
			local _self_0 = setmetatable({ }, _base_0) -- 298
			cls.__init(_self_0, ...) -- 298
			return _self_0 -- 298
		end -- 298
	}) -- 298
	_base_0.__class = _class_0 -- 298
	if _parent_0.__inherited then -- 298
		_parent_0.__inherited(_parent_0, _class_0) -- 298
	end -- 298
	Drink = _class_0 -- 298
end -- 299
local FearBeer -- 301
do -- 301
	local _class_0 -- 301
	local _parent_0 = Drink -- 301
	local _base_0 = { -- 301
		PrintName = "Fear Beer", -- 303
		Model = Model("models/props_junk/garbage_glassbottle001a.mdl"), -- 304
		Thirst = -12, -- 305
		Despair = -15, -- 306
		Description = "A bottle of foul off-yellow liquid.\n'BEER' is hand-written on the label.", -- 308
		Price = 60, -- 310
		TrashClass = "trash/bottle/fearbeer", -- 312
		ImpactThreshold = 256, -- 314
		UseText = { -- 315
			"chugs a fear beer.", -- 315
			"downs a bottle of piss beer.", -- 316
			"drinks a ratty bottle of brew.", -- 317
			"quaffs a beer and grimaces.", -- 318
			"takes a swig of fear beer and shivers.", -- 319
			"guzzles a fear beer.", -- 320
			"chokes down some piss beer." -- 321
		}, -- 324
		Initialize = function(self) -- 324
			_class_0.__parent.__base.Initialize(self) -- 325
			if SERVER then -- 326
				return self:PrecacheGibs() -- 326
			end -- 326
		end, -- 328
		OnTakeDamage = function(self, dmg) -- 328
			_class_0.__parent.__base.OnTakeDamage(self, dmg) -- 329
			local types = DMG_CLUB + DMG_SLASH + DMG_BULLET + DMG_CRUSH -- 330
			if dmg:GetDamage() > 10 and dmg:IsDamageType(types) then -- 331
				self:Shatter(dmg:GetDamageForce()) -- 331
			end -- 331
			if attacker and IsValid(attacker) and attacker:IsPlayer() then -- 332
				if attacker:HasOddity(ODDITY_DELINQUENCY) then -- 333
					return attacker:AddDespair(-math.random(2, 4)) -- 334
				end -- 333
			end -- 332
		end, -- 336
		PhysicsCollide = function(self, data) -- 336
			_class_0.__parent.__base.PhysicsCollide(self, data) -- 337
			if CLIENT then -- 338
				return -- 338
			end -- 338
			if data.Speed > self.ImpactThreshold then -- 339
				if data.HitEntity and IsValid(data.HitEntity) then -- 340
					local attacker = self:GetNWEntity("evilrp_submitter") -- 341
					do -- 342
						local dmg = DamageInfo() -- 342
						dmg:SetDamage(25) -- 343
						if IsValid(attacker) then -- 344
							dmg:SetAttacker(attacker) -- 344
						end -- 344
						dmg:SetInflictor(self) -- 345
						dmg:SetDamageType(DMG_SLASH) -- 346
						dmg:SetDamagePosition(data.HitPos) -- 347
						data.HitEntity:TakeDamageInfo(dmg) -- 348
					end -- 342
				end -- 340
				local force = data.OurNewVelocity -- 349
				return self:Shatter(force) -- 350
			end -- 339
		end, -- 352
		Shatter = function(self, force) -- 352
			if self.broken then -- 353
				return -- 353
			end -- 353
			self.broken = true -- 354
			local pos = self:GetPos() -- 355
			local _list_0 = player.GetAll() -- 356
			for _index_0 = 1, #_list_0 do -- 356
				local ply = _list_0[_index_0] -- 356
				local _continue_0 = false -- 357
				repeat -- 357
					if not ply:HasOddity(ODDITY_DELINQUENCY) then -- 357
						_continue_0 = true -- 357
						break -- 357
					end -- 357
					if ply:CanSee(self) and ply:LookingInDirection(pos) then -- 358
						ply:AddDespair(-math.random(2, 4)) -- 359
					end -- 358
					_continue_0 = true -- 357
				until true -- 359
				if not _continue_0 then -- 359
					break -- 359
				end -- 359
			end -- 359
			do -- 360
				local ed = EffectData() -- 360
				ed:SetStart(pos) -- 361
				ed:SetOrigin(pos) -- 362
				ed:SetScale(8) -- 363
				util.Effect("GlassImpact", ed, true, true) -- 364
			end -- 360
			self:EmitSound("BottleSmash") -- 365
			self:GibBreakServer(force) -- 366
			return self:Remove() -- 367
		end -- 301
	} -- 301
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 367
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 301
			_base_0[_key_0] = _val_0 -- 301
		end -- 301
	end -- 367
	if _base_0.__index == nil then -- 301
		_base_0.__index = _base_0 -- 301
	end -- 367
	setmetatable(_base_0, _parent_0.__base) -- 301
	_class_0 = setmetatable({ -- 301
		__init = function(self, ...) -- 301
			return _class_0.__parent.__init(self, ...) -- 301
		end, -- 301
		__base = _base_0, -- 301
		__name = "FearBeer", -- 301
		__parent = _parent_0 -- 301
	}, { -- 301
		__index = function(cls, name) -- 301
			local val = rawget(_base_0, name) -- 301
			if val == nil then -- 301
				local parent = rawget(cls, "__parent") -- 301
				if parent then -- 301
					return parent[name] -- 301
				end -- 301
			else -- 301
				return val -- 301
			end -- 301
		end, -- 301
		__call = function(cls, ...) -- 301
			local _self_0 = setmetatable({ }, _base_0) -- 301
			cls.__init(_self_0, ...) -- 301
			return _self_0 -- 301
		end -- 301
	}) -- 301
	_base_0.__class = _class_0 -- 301
	if _parent_0.__inherited then -- 301
		_parent_0.__inherited(_parent_0, _class_0) -- 301
	end -- 301
	FearBeer = _class_0 -- 301
end -- 367
local SmearBeer -- 369
do -- 369
	local _class_0 -- 369
	local _parent_0 = Drink -- 369
	local _base_0 = { -- 369
		PrintName = "Smear Beer", -- 371
		Model = Model("models/props_junk/garbage_glassbottle003a.mdl"), -- 372
		Thirst = -12, -- 373
		Despair = -35, -- 374
		Description = "A bottle of cloudy, greyish red booze.\nThe label is obscured with a smear of old blood.", -- 376
		Price = 95, -- 378
		TrashClass = "trash/bottle", -- 380
		ImpactThreshold = 256, -- 382
		UseText = { -- 383
			"chugs a smear beer.", -- 383
			"downs a bottle of red brew.", -- 384
			"drinks a cloudy bottle of beer.", -- 385
			"quaffs a smear beer and shivers.", -- 386
			"takes a swig of smear beer.", -- 387
			"guzzles a bloody beer.", -- 388
			"nurses a bottle of blood beer." -- 389
		}, -- 392
		Initialize = function(self) -- 392
			_class_0.__parent.__base.Initialize(self) -- 393
			if SERVER then -- 394
				return self:PrecacheGibs() -- 394
			end -- 394
		end, -- 396
		OnTakeDamage = function(self, dmg) -- 396
			_class_0.__parent.__base.OnTakeDamage(self, dmg) -- 397
			local types = DMG_CLUB + DMG_SLASH + DMG_BULLET + DMG_CRUSH -- 398
			if dmg:GetDamage() > 10 and dmg:IsDamageType(types) then -- 399
				self:Shatter(dmg:GetDamageForce()) -- 399
			end -- 399
			if attacker and IsValid(attacker) and attacker:IsPlayer() then -- 400
				if attacker:HasOddity(ODDITY_DELINQUENCY) then -- 401
					return attacker:AddDespair(-math.random(2, 4)) -- 402
				end -- 401
			end -- 400
		end, -- 404
		PhysicsCollide = function(self, data) -- 404
			_class_0.__parent.__base.PhysicsCollide(self, data) -- 405
			if CLIENT then -- 406
				return -- 406
			end -- 406
			if data.Speed > self.ImpactThreshold then -- 407
				if data.HitEntity and IsValid(data.HitEntity) then -- 408
					local attacker = self:GetNWEntity("evilrp_submitter") -- 409
					do -- 410
						local dmg = DamageInfo() -- 410
						dmg:SetDamage(25) -- 411
						if IsValid(attacker) then -- 412
							dmg:SetAttacker(attacker) -- 412
						end -- 412
						dmg:SetInflictor(self) -- 413
						dmg:SetDamageType(DMG_SLASH) -- 414
						dmg:SetDamagePosition(data.HitPos) -- 415
						data.HitEntity:TakeDamageInfo(dmg) -- 416
					end -- 410
				end -- 408
				local force = data.OurNewVelocity -- 417
				return self:Shatter(force) -- 418
			end -- 407
		end, -- 420
		Shatter = function(self, force) -- 420
			if self.broken then -- 421
				return -- 421
			end -- 421
			self.broken = true -- 422
			local pos = self:GetPos() -- 423
			local _list_0 = player.GetAll() -- 424
			for _index_0 = 1, #_list_0 do -- 424
				local ply = _list_0[_index_0] -- 424
				local _continue_0 = false -- 425
				repeat -- 425
					if not ply:HasOddity(ODDITY_DELINQUENCY) then -- 425
						_continue_0 = true -- 425
						break -- 425
					end -- 425
					if ply:CanSee(self) and ply:LookingInDirection(pos) then -- 426
						ply:AddDespair(-math.random(2, 4)) -- 427
					end -- 426
					_continue_0 = true -- 425
				until true -- 427
				if not _continue_0 then -- 427
					break -- 427
				end -- 427
			end -- 427
			do -- 428
				local ed = EffectData() -- 428
				ed:SetStart(pos) -- 429
				ed:SetOrigin(pos) -- 430
				ed:SetScale(8) -- 431
				util.Effect("GlassImpact", ed, true, true) -- 432
			end -- 428
			self:EmitSound("BottleSmash") -- 433
			self:GibBreakServer(force) -- 434
			return self:Remove() -- 435
		end -- 369
	} -- 369
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 435
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 369
			_base_0[_key_0] = _val_0 -- 369
		end -- 369
	end -- 435
	if _base_0.__index == nil then -- 369
		_base_0.__index = _base_0 -- 369
	end -- 435
	setmetatable(_base_0, _parent_0.__base) -- 369
	_class_0 = setmetatable({ -- 369
		__init = function(self, ...) -- 369
			return _class_0.__parent.__init(self, ...) -- 369
		end, -- 369
		__base = _base_0, -- 369
		__name = "SmearBeer", -- 369
		__parent = _parent_0 -- 369
	}, { -- 369
		__index = function(cls, name) -- 369
			local val = rawget(_base_0, name) -- 369
			if val == nil then -- 369
				local parent = rawget(cls, "__parent") -- 369
				if parent then -- 369
					return parent[name] -- 369
				end -- 369
			else -- 369
				return val -- 369
			end -- 369
		end, -- 369
		__call = function(cls, ...) -- 369
			local _self_0 = setmetatable({ }, _base_0) -- 369
			cls.__init(_self_0, ...) -- 369
			return _self_0 -- 369
		end -- 369
	}) -- 369
	_base_0.__class = _class_0 -- 369
	if _parent_0.__inherited then -- 369
		_parent_0.__inherited(_parent_0, _class_0) -- 369
	end -- 369
	SmearBeer = _class_0 -- 369
end -- 435
local Twitchel -- 437
do -- 437
	local _class_0 -- 437
	local _parent_0 = Drink -- 437
	local _base_0 = { -- 437
		PrintName = "Twitchel", -- 439
		Model = Model("models/props_junk/garbage_plasticbottle003a.mdl"), -- 440
		Thirst = -44, -- 441
		Hunger = 6, -- 442
		Despair = 6, -- 443
		Description = "A bottle of refreshingly lukewarm, cloudy green drink.", -- 445
		Price = 80, -- 447
		TrashClass = "trash/plastic/twitchel", -- 449
		UseText = { -- 450
			"necks a bottle of twitchel.", -- 450
			"can't get enough of that green stuff.", -- 451
			"sucks down a bottle of twitchel.", -- 452
			"sips up their twitchel.", -- 453
			"pours twitchel down their throat.", -- 454
			"drinks a bottle of twitchel.", -- 455
			"slurps up a green drink." -- 456
		} -- 437
	} -- 437
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 457
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 437
			_base_0[_key_0] = _val_0 -- 437
		end -- 437
	end -- 457
	if _base_0.__index == nil then -- 437
		_base_0.__index = _base_0 -- 437
	end -- 457
	setmetatable(_base_0, _parent_0.__base) -- 437
	_class_0 = setmetatable({ -- 437
		__init = function(self, ...) -- 437
			return _class_0.__parent.__init(self, ...) -- 437
		end, -- 437
		__base = _base_0, -- 437
		__name = "Twitchel", -- 437
		__parent = _parent_0 -- 437
	}, { -- 437
		__index = function(cls, name) -- 437
			local val = rawget(_base_0, name) -- 437
			if val == nil then -- 437
				local parent = rawget(cls, "__parent") -- 437
				if parent then -- 437
					return parent[name] -- 437
				end -- 437
			else -- 437
				return val -- 437
			end -- 437
		end, -- 437
		__call = function(cls, ...) -- 437
			local _self_0 = setmetatable({ }, _base_0) -- 437
			cls.__init(_self_0, ...) -- 437
			return _self_0 -- 437
		end -- 437
	}) -- 437
	_base_0.__class = _class_0 -- 437
	if _parent_0.__inherited then -- 437
		_parent_0.__inherited(_parent_0, _class_0) -- 437
	end -- 437
	Twitchel = _class_0 -- 437
end -- 457
local TakeMeds -- 459
do -- 459
	local _class_0 -- 459
	local _parent_0 = SOUND -- 459
	local _base_0 = { -- 459
		sound = (function() -- 460
			local _accum_0 = { } -- 460
			local _len_0 = 1 -- 460
			for i = 1, 3 do -- 460
				_accum_0[_len_0] = "npc/zombie/zombie_pain" .. tostring(i) .. ".wav" -- 460
				_len_0 = _len_0 + 1 -- 460
			end -- 460
			return _accum_0 -- 460
		end)() -- 459
	} -- 459
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 460
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 459
			_base_0[_key_0] = _val_0 -- 459
		end -- 459
	end -- 460
	if _base_0.__index == nil then -- 459
		_base_0.__index = _base_0 -- 459
	end -- 460
	setmetatable(_base_0, _parent_0.__base) -- 459
	_class_0 = setmetatable({ -- 459
		__init = function(self, ...) -- 459
			return _class_0.__parent.__init(self, ...) -- 459
		end, -- 459
		__base = _base_0, -- 459
		__name = "TakeMeds", -- 459
		__parent = _parent_0 -- 459
	}, { -- 459
		__index = function(cls, name) -- 459
			local val = rawget(_base_0, name) -- 459
			if val == nil then -- 459
				local parent = rawget(cls, "__parent") -- 459
				if parent then -- 459
					return parent[name] -- 459
				end -- 459
			else -- 459
				return val -- 459
			end -- 459
		end, -- 459
		__call = function(cls, ...) -- 459
			local _self_0 = setmetatable({ }, _base_0) -- 459
			cls.__init(_self_0, ...) -- 459
			return _self_0 -- 459
		end -- 459
	}) -- 459
	_base_0.__class = _class_0 -- 459
	if _parent_0.__inherited then -- 459
		_parent_0.__inherited(_parent_0, _class_0) -- 459
	end -- 459
	TakeMeds = _class_0 -- 459
end -- 460
local Medicine -- 462
do -- 462
	local _class_0 -- 462
	local _parent_0 = Food -- 462
	local _base_0 = { -- 462
		Sound = "TakeMeds" -- 462
	} -- 462
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 463
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 462
			_base_0[_key_0] = _val_0 -- 462
		end -- 462
	end -- 463
	if _base_0.__index == nil then -- 462
		_base_0.__index = _base_0 -- 462
	end -- 463
	setmetatable(_base_0, _parent_0.__base) -- 462
	_class_0 = setmetatable({ -- 462
		__init = function(self, ...) -- 462
			return _class_0.__parent.__init(self, ...) -- 462
		end, -- 462
		__base = _base_0, -- 462
		__name = "Medicine", -- 462
		__parent = _parent_0 -- 462
	}, { -- 462
		__index = function(cls, name) -- 462
			local val = rawget(_base_0, name) -- 462
			if val == nil then -- 462
				local parent = rawget(cls, "__parent") -- 462
				if parent then -- 462
					return parent[name] -- 462
				end -- 462
			else -- 462
				return val -- 462
			end -- 462
		end, -- 462
		__call = function(cls, ...) -- 462
			local _self_0 = setmetatable({ }, _base_0) -- 462
			cls.__init(_self_0, ...) -- 462
			return _self_0 -- 462
		end -- 462
	}) -- 462
	_base_0.__class = _class_0 -- 462
	if _parent_0.__inherited then -- 462
		_parent_0.__inherited(_parent_0, _class_0) -- 462
	end -- 462
	Medicine = _class_0 -- 462
end -- 463
local Pills -- 465
do -- 465
	local _class_0 -- 465
	local _parent_0 = Medicine -- 465
	local _base_0 = { -- 465
		PrintName = "Pills", -- 467
		Model = Model("models/props_lab/jar01b.mdl"), -- 468
		AddHealth = function(self) -- 468
			return math.random(-15, -30) -- 468
		end, -- 469
		Hunger = function(self) -- 469
			return math.random(30, 50) -- 469
		end, -- 470
		Thirst = function(self) -- 470
			return math.random(30, 60) -- 470
		end, -- 471
		Despair = function(self) -- 471
			return math.random(-60, -100) -- 471
		end, -- 473
		Description = "A white plastic bottle, full of random pills.", -- 475
		Price = 125, -- 477
		TrashClass = "trash/plastic/pills", -- 479
		UseText = { -- 480
			"throws a mess of pills into their mouth.", -- 480
			"consumes the whole contents of a pill bottle.", -- 481
			"devours handfuls of scary-looking pills.", -- 482
			"chokes down some strange pills.", -- 483
			"takes eir medicine, like a good citizen should.", -- 484
			"swallows a mouthful of pills.", -- 485
			"takes an excessive dose of colorful pills.", -- 486
			"tosses back an entire bottle of pills.", -- 487
			"throws back a bottle of mystery pills." -- 488
		} -- 465
	} -- 465
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 489
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 465
			_base_0[_key_0] = _val_0 -- 465
		end -- 465
	end -- 489
	if _base_0.__index == nil then -- 465
		_base_0.__index = _base_0 -- 465
	end -- 489
	setmetatable(_base_0, _parent_0.__base) -- 465
	_class_0 = setmetatable({ -- 465
		__init = function(self, ...) -- 465
			return _class_0.__parent.__init(self, ...) -- 465
		end, -- 465
		__base = _base_0, -- 465
		__name = "Pills", -- 465
		__parent = _parent_0 -- 465
	}, { -- 465
		__index = function(cls, name) -- 465
			local val = rawget(_base_0, name) -- 465
			if val == nil then -- 465
				local parent = rawget(cls, "__parent") -- 465
				if parent then -- 465
					return parent[name] -- 465
				end -- 465
			else -- 465
				return val -- 465
			end -- 465
		end, -- 465
		__call = function(cls, ...) -- 465
			local _self_0 = setmetatable({ }, _base_0) -- 465
			cls.__init(_self_0, ...) -- 465
			return _self_0 -- 465
		end -- 465
	}) -- 465
	_base_0.__class = _class_0 -- 465
	if _parent_0.__inherited then -- 465
		_parent_0.__inherited(_parent_0, _class_0) -- 465
	end -- 465
	Pills = _class_0 -- 465
end -- 489
local TimeGas -- 491
do -- 491
	local _class_0 -- 491
	local _parent_0 = Medicine -- 491
	local _base_0 = { -- 491
		PrintName = "Time Gas", -- 493
		Model = Model("models/props_wasteland/prison_sinkchunk001e.mdl"), -- 494
		Sound = (function() -- 494
			local _accum_0 = { } -- 494
			local _len_0 = 1 -- 494
			for i = 2, 3 do -- 494
				_accum_0[_len_0] = "npc/fast_zombie/idle" .. tostring(i) -- 494
				_len_0 = _len_0 + 1 -- 494
			end -- 494
			return _accum_0 -- 494
		end)(), -- 495
		AddHealth = function(self) -- 495
			return math.random(20, 40) -- 495
		end, -- 496
		Hunger = function(self) -- 496
			return math.random(10, 20) -- 496
		end, -- 497
		Thirst = function(self) -- 497
			return math.random(20, 30) -- 497
		end, -- 498
		Despair = function(self) -- 498
			return math.random(0, 10) -- 498
		end, -- 500
		Description = "An inhaler of time acceleration gas.\nSpeeds up healing, and dying.", -- 502
		Price = 100, -- 504
		TrashClass = "trash/inhaler", -- 506
		UseText = { -- 507
			"breathes in some time gas.", -- 507
			"huffs a healing gas.", -- 508
			"isn't yet tired of the time gas.", -- 509
			"inhales a big cloud of time gas.", -- 510
			"takes a deep breath of time gas.", -- 511
			"drags in a lungful of time gas.", -- 512
			"sniffs up a cloud of time gas.", -- 513
			"huffs time gas from the rusty inhaler." -- 514
		} -- 491
	} -- 491
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 515
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 491
			_base_0[_key_0] = _val_0 -- 491
		end -- 491
	end -- 515
	if _base_0.__index == nil then -- 491
		_base_0.__index = _base_0 -- 491
	end -- 515
	setmetatable(_base_0, _parent_0.__base) -- 491
	_class_0 = setmetatable({ -- 491
		__init = function(self, ...) -- 491
			return _class_0.__parent.__init(self, ...) -- 491
		end, -- 491
		__base = _base_0, -- 491
		__name = "TimeGas", -- 491
		__parent = _parent_0 -- 491
	}, { -- 491
		__index = function(cls, name) -- 491
			local val = rawget(_base_0, name) -- 491
			if val == nil then -- 491
				local parent = rawget(cls, "__parent") -- 491
				if parent then -- 491
					return parent[name] -- 491
				end -- 491
			else -- 491
				return val -- 491
			end -- 491
		end, -- 491
		__call = function(cls, ...) -- 491
			local _self_0 = setmetatable({ }, _base_0) -- 491
			cls.__init(_self_0, ...) -- 491
			return _self_0 -- 491
		end -- 491
	}) -- 491
	_base_0.__class = _class_0 -- 491
	if _parent_0.__inherited then -- 491
		_parent_0.__inherited(_parent_0, _class_0) -- 491
	end -- 491
	TimeGas = _class_0 -- 491
end -- 515
local CleanBandage -- 517
do -- 517
	local _class_0 -- 517
	local _parent_0 = Medicine -- 517
	local _base_0 = { -- 517
		PrintName = "Bleached Bandage", -- 519
		Model = Model("models/props_equipment/surgicaltray_01_bandage.mdl"), -- 520
		Sound = "cannery/equip/clothing3.ogg", -- 521
		AddHealth = function(self) -- 521
			return math.random(10, 30) -- 521
		end, -- 522
		Description = "Closest thing to safe healthcare.\nA surgeon would help more.", -- 524
		Price = 100, -- 526
		UseText = { -- 527
			"wraps a bandage on their wounds.", -- 527
			"heals themself with a bleach-soaked rag.", -- 528
			"attempts to save themself.", -- 529
			"uses a bleached bandage on themself." -- 530
		} -- 517
	} -- 517
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 531
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 517
			_base_0[_key_0] = _val_0 -- 517
		end -- 517
	end -- 531
	if _base_0.__index == nil then -- 517
		_base_0.__index = _base_0 -- 517
	end -- 531
	setmetatable(_base_0, _parent_0.__base) -- 517
	_class_0 = setmetatable({ -- 517
		__init = function(self, ...) -- 517
			return _class_0.__parent.__init(self, ...) -- 517
		end, -- 517
		__base = _base_0, -- 517
		__name = "CleanBandage", -- 517
		__parent = _parent_0 -- 517
	}, { -- 517
		__index = function(cls, name) -- 517
			local val = rawget(_base_0, name) -- 517
			if val == nil then -- 517
				local parent = rawget(cls, "__parent") -- 517
				if parent then -- 517
					return parent[name] -- 517
				end -- 517
			else -- 517
				return val -- 517
			end -- 517
		end, -- 517
		__call = function(cls, ...) -- 517
			local _self_0 = setmetatable({ }, _base_0) -- 517
			cls.__init(_self_0, ...) -- 517
			return _self_0 -- 517
		end -- 517
	}) -- 517
	_base_0.__class = _class_0 -- 517
	if _parent_0.__inherited then -- 517
		_parent_0.__inherited(_parent_0, _class_0) -- 517
	end -- 517
	CleanBandage = _class_0 -- 517
end -- 531
local BoneDust -- 533
do -- 533
	local _class_0 -- 533
	local _parent_0 = Medicine -- 533
	local _base_0 = { -- 533
		PrintName = "Bone Dust", -- 535
		Model = Model("models/props_lab/jar01b.mdl"), -- 536
		Hunger = -1, -- 537
		Thirst = 30, -- 538
		Despair = 15, -- 539
		Description = "Grinded up human bones.\nUsed in remedies.", -- 540
		RotTime = 0, -- 542
		UseText = { -- 543
			"huffs some bone dust.", -- 543
			"sprinkles bone dust on their tongue", -- 544
			"inhales someone's soul." -- 545
		}, -- 548
		Precursor = { -- 549
			chemical = 1 -- 549
		} -- 533
	} -- 533
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 549
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 533
			_base_0[_key_0] = _val_0 -- 533
		end -- 533
	end -- 549
	if _base_0.__index == nil then -- 533
		_base_0.__index = _base_0 -- 533
	end -- 549
	setmetatable(_base_0, _parent_0.__base) -- 533
	_class_0 = setmetatable({ -- 533
		__init = function(self, ...) -- 533
			return _class_0.__parent.__init(self, ...) -- 533
		end, -- 533
		__base = _base_0, -- 533
		__name = "BoneDust", -- 533
		__parent = _parent_0 -- 533
	}, { -- 533
		__index = function(cls, name) -- 533
			local val = rawget(_base_0, name) -- 533
			if val == nil then -- 533
				local parent = rawget(cls, "__parent") -- 533
				if parent then -- 533
					return parent[name] -- 533
				end -- 533
			else -- 533
				return val -- 533
			end -- 533
		end, -- 533
		__call = function(cls, ...) -- 533
			local _self_0 = setmetatable({ }, _base_0) -- 533
			cls.__init(_self_0, ...) -- 533
			return _self_0 -- 533
		end -- 533
	}) -- 533
	_base_0.__class = _class_0 -- 533
	if _parent_0.__inherited then -- 533
		_parent_0.__inherited(_parent_0, _class_0) -- 533
	end -- 533
	BoneDust = _class_0 -- 533
end -- 549
local Mincemeat -- 552
do -- 552
	local _class_0 -- 552
	local _parent_0 = Food -- 552
	local _base_0 = { -- 552
		Sound = Sound("npc/barnacle/barnacle_crunch2.wav"), -- 555
		CanClass = "metal/metalcan", -- 556
		Canned = nil, -- 558
		PhysicsCollide = function(self, data, physobj) -- 558
			_class_0.__parent.__base.PhysicsCollide(self, data, physobj) -- 559
			if CLIENT then -- 560
				return -- 560
			end -- 560
			if not self.Canned then -- 561
				return -- 561
			end -- 561
			local can = data.HitEntity -- 562
			if not (IsValid(can) and can:GetClass() == self.CanClass) then -- 563
				return -- 563
			end -- 563
			if self.Processed or can.Processed then -- 564
				return -- 564
			end -- 564
			self.Processed = true -- 565
			can.Processed = true -- 566
			return timer.Simple(0, function() -- 567
				if not (IsValid(self) and IsValid(can)) then -- 568
					return -- 568
				end -- 568
				local pos = (self:GetPos() + can:GetPos()) / 2 -- 569
				local ang = can:GetAngles() -- 570
				local submitter = self:GetNWEntity("evilrp_submitter", NULL) -- 571
				self:Remove() -- 572
				can:Remove() -- 573
				local canned = ents.Create(self.Canned) -- 574
				if not IsValid(canned) then -- 575
					return -- 575
				end -- 575
				canned:SetPos(pos) -- 577
				canned:SetAngles(ang) -- 578
				canned:Spawn() -- 579
				canned:Activate() -- 580
				if IsValid(submitter) then -- 581
					canned:SetNWEntity("evilrp_submitter", submitter) -- 581
				end -- 581
				canned:EmitSound("physics/metal/metal_canister_impact_hard" .. tostring(math.random(1, 3)) .. ".wav") -- 582
				return canned -- 576
			end) -- 582
		end -- 552
	} -- 552
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 582
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 552
			_base_0[_key_0] = _val_0 -- 552
		end -- 552
	end -- 582
	if _base_0.__index == nil then -- 552
		_base_0.__index = _base_0 -- 552
	end -- 582
	setmetatable(_base_0, _parent_0.__base) -- 552
	_class_0 = setmetatable({ -- 552
		__init = function(self, ...) -- 552
			return _class_0.__parent.__init(self, ...) -- 552
		end, -- 552
		__base = _base_0, -- 552
		__name = "Mincemeat", -- 552
		__parent = _parent_0 -- 552
	}, { -- 552
		__index = function(cls, name) -- 552
			local val = rawget(_base_0, name) -- 552
			if val == nil then -- 552
				local parent = rawget(cls, "__parent") -- 552
				if parent then -- 552
					return parent[name] -- 552
				end -- 552
			else -- 552
				return val -- 552
			end -- 552
		end, -- 552
		__call = function(cls, ...) -- 552
			local _self_0 = setmetatable({ }, _base_0) -- 552
			cls.__init(_self_0, ...) -- 552
			return _self_0 -- 552
		end -- 552
	}) -- 552
	_base_0.__class = _class_0 -- 552
	if _parent_0.__inherited then -- 552
		_parent_0.__inherited(_parent_0, _class_0) -- 552
	end -- 552
	Mincemeat = _class_0 -- 552
end -- 582
local BugGuts -- 584
do -- 584
	local _class_0 -- 584
	local _parent_0 = Mincemeat -- 584
	local _base_0 = { -- 584
		PrintName = "Bug Guts", -- 586
		Model = Model("models/gibs/antlion_gib_medium_1.mdl"), -- 587
		Hunger = -10, -- 588
		Description = "Mashed up bug carcasses.\nReady for canning.", -- 589
		RotTime = 120, -- 591
		Canned = "item/food/can/bug", -- 593
		UseText = { -- 594
			"munches and crunches on a bug guts.", -- 594
			"slurps the blood of a big bug.", -- 595
			"digs around in a some bug guts with their tongue." -- 596
		}, -- 599
		Precursor = { -- 600
			biomass = 1 -- 600
		} -- 584
	} -- 584
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 600
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 584
			_base_0[_key_0] = _val_0 -- 584
		end -- 584
	end -- 600
	if _base_0.__index == nil then -- 584
		_base_0.__index = _base_0 -- 584
	end -- 600
	setmetatable(_base_0, _parent_0.__base) -- 584
	_class_0 = setmetatable({ -- 584
		__init = function(self, ...) -- 584
			return _class_0.__parent.__init(self, ...) -- 584
		end, -- 584
		__base = _base_0, -- 584
		__name = "BugGuts", -- 584
		__parent = _parent_0 -- 584
	}, { -- 584
		__index = function(cls, name) -- 584
			local val = rawget(_base_0, name) -- 584
			if val == nil then -- 584
				local parent = rawget(cls, "__parent") -- 584
				if parent then -- 584
					return parent[name] -- 584
				end -- 584
			else -- 584
				return val -- 584
			end -- 584
		end, -- 584
		__call = function(cls, ...) -- 584
			local _self_0 = setmetatable({ }, _base_0) -- 584
			cls.__init(_self_0, ...) -- 584
			return _self_0 -- 584
		end -- 584
	}) -- 584
	_base_0.__class = _class_0 -- 584
	if _parent_0.__inherited then -- 584
		_parent_0.__inherited(_parent_0, _class_0) -- 584
	end -- 584
	BugGuts = _class_0 -- 584
end -- 600
local PinkSlop -- 602
do -- 602
	local _class_0 -- 602
	local _parent_0 = Mincemeat -- 602
	local _base_0 = { -- 602
		PrintName = "Pink Slop", -- 604
		Model = Model("models/gibs/antlion_gib_medium_1.mdl"), -- 605
		Hunger = -10, -- 606
		Description = "Goopy mystery meat.\nReady for canning.", -- 607
		RotTime = 120, -- 609
		Canned = "item/food/can/pink", -- 611
		UseText = { -- 612
			"slurps down pink slop.", -- 612
			"laps up mystery slop.", -- 613
			"scarfs down a mix of blood and pink meat." -- 614
		}, -- 617
		Precursor = { -- 618
			biomass = 1 -- 618
		} -- 602
	} -- 602
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 618
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 602
			_base_0[_key_0] = _val_0 -- 602
		end -- 602
	end -- 618
	if _base_0.__index == nil then -- 602
		_base_0.__index = _base_0 -- 602
	end -- 618
	setmetatable(_base_0, _parent_0.__base) -- 602
	_class_0 = setmetatable({ -- 602
		__init = function(self, ...) -- 602
			return _class_0.__parent.__init(self, ...) -- 602
		end, -- 602
		__base = _base_0, -- 602
		__name = "PinkSlop", -- 602
		__parent = _parent_0 -- 602
	}, { -- 602
		__index = function(cls, name) -- 602
			local val = rawget(_base_0, name) -- 602
			if val == nil then -- 602
				local parent = rawget(cls, "__parent") -- 602
				if parent then -- 602
					return parent[name] -- 602
				end -- 602
			else -- 602
				return val -- 602
			end -- 602
		end, -- 602
		__call = function(cls, ...) -- 602
			local _self_0 = setmetatable({ }, _base_0) -- 602
			cls.__init(_self_0, ...) -- 602
			return _self_0 -- 602
		end -- 602
	}) -- 602
	_base_0.__class = _class_0 -- 602
	if _parent_0.__inherited then -- 602
		_parent_0.__inherited(_parent_0, _class_0) -- 602
	end -- 602
	PinkSlop = _class_0 -- 602
end -- 618
local RatChunks -- 620
do -- 620
	local _class_0 -- 620
	local _parent_0 = Mincemeat -- 620
	local _base_0 = { -- 620
		PrintName = "Rat Chunks", -- 622
		Model = Model("models/gibs/antlion_gib_medium_1.mdl"), -- 623
		Hunger = -10, -- 624
		Description = "Stringy, mushy rat meat. There's still some fur in there.\nReady for canning.", -- 625
		RotTime = 120, -- 627
		Canned = "item/food/can/rat", -- 629
		UseText = { -- 630
			"chews on raw rat chunks.", -- 630
			"chokes on a fur tuft.", -- 631
			"eats a mix of blood, fur, and rat meat." -- 632
		}, -- 635
		Precursor = { -- 636
			biomass = 1 -- 636
		} -- 620
	} -- 620
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 636
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 620
			_base_0[_key_0] = _val_0 -- 620
		end -- 620
	end -- 636
	if _base_0.__index == nil then -- 620
		_base_0.__index = _base_0 -- 620
	end -- 636
	setmetatable(_base_0, _parent_0.__base) -- 620
	_class_0 = setmetatable({ -- 620
		__init = function(self, ...) -- 620
			return _class_0.__parent.__init(self, ...) -- 620
		end, -- 620
		__base = _base_0, -- 620
		__name = "RatChunks", -- 620
		__parent = _parent_0 -- 620
	}, { -- 620
		__index = function(cls, name) -- 620
			local val = rawget(_base_0, name) -- 620
			if val == nil then -- 620
				local parent = rawget(cls, "__parent") -- 620
				if parent then -- 620
					return parent[name] -- 620
				end -- 620
			else -- 620
				return val -- 620
			end -- 620
		end, -- 620
		__call = function(cls, ...) -- 620
			local _self_0 = setmetatable({ }, _base_0) -- 620
			cls.__init(_self_0, ...) -- 620
			return _self_0 -- 620
		end -- 620
	}) -- 620
	_base_0.__class = _class_0 -- 620
	if _parent_0.__inherited then -- 620
		_parent_0.__inherited(_parent_0, _class_0) -- 620
	end -- 620
	RatChunks = _class_0 -- 620
end -- 636
local Can -- 639
do -- 639
	local _class_0 -- 639
	local _parent_0 = Food -- 639
	local _base_0 = { -- 639
		Sound = "placenta/weapons/club.ogg" -- 639
	} -- 639
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 640
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 639
			_base_0[_key_0] = _val_0 -- 639
		end -- 639
	end -- 640
	if _base_0.__index == nil then -- 639
		_base_0.__index = _base_0 -- 639
	end -- 640
	setmetatable(_base_0, _parent_0.__base) -- 639
	_class_0 = setmetatable({ -- 639
		__init = function(self, ...) -- 639
			return _class_0.__parent.__init(self, ...) -- 639
		end, -- 639
		__base = _base_0, -- 639
		__name = "Can", -- 639
		__parent = _parent_0 -- 639
	}, { -- 639
		__index = function(cls, name) -- 639
			local val = rawget(_base_0, name) -- 639
			if val == nil then -- 639
				local parent = rawget(cls, "__parent") -- 639
				if parent then -- 639
					return parent[name] -- 639
				end -- 639
			else -- 639
				return val -- 639
			end -- 639
		end, -- 639
		__call = function(cls, ...) -- 639
			local _self_0 = setmetatable({ }, _base_0) -- 639
			cls.__init(_self_0, ...) -- 639
			return _self_0 -- 639
		end -- 639
	}) -- 639
	_base_0.__class = _class_0 -- 639
	if _parent_0.__inherited then -- 639
		_parent_0.__inherited(_parent_0, _class_0) -- 639
	end -- 639
	Can = _class_0 -- 639
end -- 640
local Bug -- 642
do -- 642
	local _class_0 -- 642
	local _parent_0 = Can -- 642
	local _base_0 = { -- 642
		PrintName = "Bug Soup", -- 644
		Model = Model("models/props_junk/food_pile_metalcan2.mdl"), -- 645
		Thirst = -10, -- 646
		Hunger = -20, -- 647
		Despair = 15, -- 648
		Description = "A can full of partially blended bug remains.\nIt's warm and chunky.", -- 650
		Price = 30, -- 652
		TrashClass = "metal/usedcan/usedbug", -- 654
		UseText = { -- 655
			"chokes down bug slurry.", -- 655
			"slurps up some bug juice.", -- 656
			"swigs blended bugs and shudders.", -- 657
			"shoots back a bad protein shake.", -- 658
			"guzzles a roach smoothie." -- 659
		} -- 642
	} -- 642
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 660
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 642
			_base_0[_key_0] = _val_0 -- 642
		end -- 642
	end -- 660
	if _base_0.__index == nil then -- 642
		_base_0.__index = _base_0 -- 642
	end -- 660
	setmetatable(_base_0, _parent_0.__base) -- 642
	_class_0 = setmetatable({ -- 642
		__init = function(self, ...) -- 642
			return _class_0.__parent.__init(self, ...) -- 642
		end, -- 642
		__base = _base_0, -- 642
		__name = "Bug", -- 642
		__parent = _parent_0 -- 642
	}, { -- 642
		__index = function(cls, name) -- 642
			local val = rawget(_base_0, name) -- 642
			if val == nil then -- 642
				local parent = rawget(cls, "__parent") -- 642
				if parent then -- 642
					return parent[name] -- 642
				end -- 642
			else -- 642
				return val -- 642
			end -- 642
		end, -- 642
		__call = function(cls, ...) -- 642
			local _self_0 = setmetatable({ }, _base_0) -- 642
			cls.__init(_self_0, ...) -- 642
			return _self_0 -- 642
		end -- 642
	}) -- 642
	_base_0.__class = _class_0 -- 642
	if _parent_0.__inherited then -- 642
		_parent_0.__inherited(_parent_0, _class_0) -- 642
	end -- 642
	Bug = _class_0 -- 642
end -- 660
local Pink -- 662
do -- 662
	local _class_0 -- 662
	local _parent_0 = Can -- 662
	local _base_0 = { -- 662
		PrintName = "MYME Can", -- 664
		Model = Model("models/props_junk/food_pile_metalcan1.mdl"), -- 665
		Thirst = -5, -- 666
		Hunger = -30, -- 667
		Despair = 5, -- 668
		Description = "A can full of emulsified pink meat.\nIt smells familiar.", -- 670
		Price = 50, -- 672
		TrashClass = "metal/usedcan/usedbug", -- 674
		UseText = { -- 675
			"eats a slab of pink meat.", -- 675
			"chews on rubbery canned meat.", -- 676
			"gulps down a mix of meat and blood." -- 677
		} -- 662
	} -- 662
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 678
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 662
			_base_0[_key_0] = _val_0 -- 662
		end -- 662
	end -- 678
	if _base_0.__index == nil then -- 662
		_base_0.__index = _base_0 -- 662
	end -- 678
	setmetatable(_base_0, _parent_0.__base) -- 662
	_class_0 = setmetatable({ -- 662
		__init = function(self, ...) -- 662
			return _class_0.__parent.__init(self, ...) -- 662
		end, -- 662
		__base = _base_0, -- 662
		__name = "Pink", -- 662
		__parent = _parent_0 -- 662
	}, { -- 662
		__index = function(cls, name) -- 662
			local val = rawget(_base_0, name) -- 662
			if val == nil then -- 662
				local parent = rawget(cls, "__parent") -- 662
				if parent then -- 662
					return parent[name] -- 662
				end -- 662
			else -- 662
				return val -- 662
			end -- 662
		end, -- 662
		__call = function(cls, ...) -- 662
			local _self_0 = setmetatable({ }, _base_0) -- 662
			cls.__init(_self_0, ...) -- 662
			return _self_0 -- 662
		end -- 662
	}) -- 662
	_base_0.__class = _class_0 -- 662
	if _parent_0.__inherited then -- 662
		_parent_0.__inherited(_parent_0, _class_0) -- 662
	end -- 662
	Pink = _class_0 -- 662
end -- 678
local Rat -- 680
do -- 680
	local _class_0 -- 680
	local _parent_0 = Can -- 680
	local _base_0 = { -- 680
		PrintName = "Rat Stew", -- 682
		Model = Model("models/props_junk/food_pile_metalcan1.mdl"), -- 683
		Hunger = -40, -- 684
		Despair = 10, -- 685
		Description = "A can full of stewed rat meat.\nIt's... Beige.", -- 687
		Price = 40, -- 689
		TrashClass = "metal/usedcan/usedbug", -- 691
		UseText = { -- 692
			"bites down on a tough rat chunk.", -- 692
			"chews on grey rat meat.", -- 693
			"slurps up the fuzzy broth." -- 694
		} -- 680
	} -- 680
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 695
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 680
			_base_0[_key_0] = _val_0 -- 680
		end -- 680
	end -- 695
	if _base_0.__index == nil then -- 680
		_base_0.__index = _base_0 -- 680
	end -- 695
	setmetatable(_base_0, _parent_0.__base) -- 680
	_class_0 = setmetatable({ -- 680
		__init = function(self, ...) -- 680
			return _class_0.__parent.__init(self, ...) -- 680
		end, -- 680
		__base = _base_0, -- 680
		__name = "Rat", -- 680
		__parent = _parent_0 -- 680
	}, { -- 680
		__index = function(cls, name) -- 680
			local val = rawget(_base_0, name) -- 680
			if val == nil then -- 680
				local parent = rawget(cls, "__parent") -- 680
				if parent then -- 680
					return parent[name] -- 680
				end -- 680
			else -- 680
				return val -- 680
			end -- 680
		end, -- 680
		__call = function(cls, ...) -- 680
			local _self_0 = setmetatable({ }, _base_0) -- 680
			cls.__init(_self_0, ...) -- 680
			return _self_0 -- 680
		end -- 680
	}) -- 680
	_base_0.__class = _class_0 -- 680
	if _parent_0.__inherited then -- 680
		_parent_0.__inherited(_parent_0, _class_0) -- 680
	end -- 680
	Rat = _class_0 -- 680
	return _class_0 -- 695
end -- 695
