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
local SlopEgg -- 121
do -- 121
	local _class_0 -- 121
	local _parent_0 = Food -- 121
	local _base_0 = { -- 121
		PrintName = "Gunk Egg", -- 123
		Model = Model("models/gibs/antlionegg01_chunk02a.mdl"), -- 124
		Hunger = -2, -- 125
		Despair = -2, -- 126
		Description = "A slimey bug egg.\nInside it is pure life essence.", -- 127
		RotTime = 120, -- 129
		UseText = { -- 130
			"munches and crunches on a bug egg.", -- 130
			"digs around in a bug egg with their tongue.", -- 131
			"cracks open a bug egg and slurps the syrup out." -- 132
		}, -- 135
		Precursor = { -- 136
			biomass = 1 -- 136
		}, -- 137
		Mince = { -- 138
			result = "packet/biougar", -- 138
			grinds = 4 -- 139
		} -- 121
	} -- 121
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 139
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 121
			_base_0[_key_0] = _val_0 -- 121
		end -- 121
	end -- 139
	if _base_0.__index == nil then -- 121
		_base_0.__index = _base_0 -- 121
	end -- 139
	setmetatable(_base_0, _parent_0.__base) -- 121
	_class_0 = setmetatable({ -- 121
		__init = function(self, ...) -- 121
			return _class_0.__parent.__init(self, ...) -- 121
		end, -- 121
		__base = _base_0, -- 121
		__name = "SlopEgg", -- 121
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
	SlopEgg = _class_0 -- 121
end -- 139
local RatMeat -- 141
do -- 141
	local _class_0 -- 141
	local _parent_0 = Food -- 141
	local _base_0 = { -- 141
		PrintName = "Rat Meat", -- 143
		Model = Model("models/in/gibs/human/mgib_07.mdl"), -- 144
		Hunger = -10, -- 145
		Despair = 5, -- 146
		Description = "A piece of flesh, cut from a rat carcass.\nYou can still hear the squeaks.", -- 147
		RotTime = 120, -- 149
		UseText = { -- 150
			"munches and crunches on a rat.", -- 150
			"slurps the brain matter out of a rat." -- 151
		}, -- 154
		Precursor = { -- 155
			biomass = 1 -- 155
		}, -- 156
		Mince = { -- 157
			result = "item/food/mincemeat/ratchunks", -- 157
			grinds = 8 -- 158
		} -- 141
	} -- 141
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 158
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 141
			_base_0[_key_0] = _val_0 -- 141
		end -- 141
	end -- 158
	if _base_0.__index == nil then -- 141
		_base_0.__index = _base_0 -- 141
	end -- 158
	setmetatable(_base_0, _parent_0.__base) -- 141
	_class_0 = setmetatable({ -- 141
		__init = function(self, ...) -- 141
			return _class_0.__parent.__init(self, ...) -- 141
		end, -- 141
		__base = _base_0, -- 141
		__name = "RatMeat", -- 141
		__parent = _parent_0 -- 141
	}, { -- 141
		__index = function(cls, name) -- 141
			local val = rawget(_base_0, name) -- 141
			if val == nil then -- 141
				local parent = rawget(cls, "__parent") -- 141
				if parent then -- 141
					return parent[name] -- 141
				end -- 141
			else -- 141
				return val -- 141
			end -- 141
		end, -- 141
		__call = function(cls, ...) -- 141
			local _self_0 = setmetatable({ }, _base_0) -- 141
			cls.__init(_self_0, ...) -- 141
			return _self_0 -- 141
		end -- 141
	}) -- 141
	_base_0.__class = _class_0 -- 141
	if _parent_0.__inherited then -- 141
		_parent_0.__inherited(_parent_0, _class_0) -- 141
	end -- 141
	RatMeat = _class_0 -- 141
end -- 158
local MysteryMeat -- 160
do -- 160
	local _class_0 -- 160
	local _parent_0 = Food -- 160
	local _base_0 = { -- 160
		PrintName = "Mystery Meat", -- 162
		Model = Model("models/in/gibs/human/mgib_01.mdl"), -- 163
		Hunger = -15, -- 164
		Despair = 25, -- 165
		Description = "A slab of red, bloody meat.\nIt's no mystery where it came from.", -- 166
		RotTime = 120, -- 168
		UseText = { -- 169
			"munches and crunches on mystery meat.", -- 169
			"slurps the blood and eats the flesh." -- 170
		}, -- 173
		Precursor = { -- 174
			biomass = 1 -- 174
		}, -- 175
		Mince = { -- 176
			result = "item/food/mincemeat/pinkslop", -- 176
			grinds = 10 -- 177
		} -- 160
	} -- 160
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 177
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 160
			_base_0[_key_0] = _val_0 -- 160
		end -- 160
	end -- 177
	if _base_0.__index == nil then -- 160
		_base_0.__index = _base_0 -- 160
	end -- 177
	setmetatable(_base_0, _parent_0.__base) -- 160
	_class_0 = setmetatable({ -- 160
		__init = function(self, ...) -- 160
			return _class_0.__parent.__init(self, ...) -- 160
		end, -- 160
		__base = _base_0, -- 160
		__name = "MysteryMeat", -- 160
		__parent = _parent_0 -- 160
	}, { -- 160
		__index = function(cls, name) -- 160
			local val = rawget(_base_0, name) -- 160
			if val == nil then -- 160
				local parent = rawget(cls, "__parent") -- 160
				if parent then -- 160
					return parent[name] -- 160
				end -- 160
			else -- 160
				return val -- 160
			end -- 160
		end, -- 160
		__call = function(cls, ...) -- 160
			local _self_0 = setmetatable({ }, _base_0) -- 160
			cls.__init(_self_0, ...) -- 160
			return _self_0 -- 160
		end -- 160
	}) -- 160
	_base_0.__class = _class_0 -- 160
	if _parent_0.__inherited then -- 160
		_parent_0.__inherited(_parent_0, _class_0) -- 160
	end -- 160
	MysteryMeat = _class_0 -- 160
end -- 177
local Paper -- 179
do -- 179
	local _class_0 -- 179
	local _parent_0 = Food -- 179
	local _base_0 = { -- 179
		PrintName = "Paper", -- 181
		Model = Model("models/props_lab/papersheet001a.mdl"), -- 182
		Hunger = -7, -- 183
		Thirst = 10, -- 184
		Description = "A dirty scrap of used paper.\nThe writing is too faint to make out.", -- 186
		UseText = { -- 187
			"chokes down a sheet of paper.", -- 187
			"tears up and eats a sheet of paper.", -- 188
			"chews the paper into a stiff pulp and swallows.", -- 189
			"struggles to swallow a dry sheet of paper.", -- 190
			"eats paper.", -- 191
			"crumples up some paper and struggles to chew it.", -- 192
			"munches on a piece of paper." -- 193
		} -- 179
	} -- 179
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 194
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 179
			_base_0[_key_0] = _val_0 -- 179
		end -- 179
	end -- 194
	if _base_0.__index == nil then -- 179
		_base_0.__index = _base_0 -- 179
	end -- 194
	setmetatable(_base_0, _parent_0.__base) -- 179
	_class_0 = setmetatable({ -- 179
		__init = function(self, ...) -- 179
			return _class_0.__parent.__init(self, ...) -- 179
		end, -- 179
		__base = _base_0, -- 179
		__name = "Paper", -- 179
		__parent = _parent_0 -- 179
	}, { -- 179
		__index = function(cls, name) -- 179
			local val = rawget(_base_0, name) -- 179
			if val == nil then -- 179
				local parent = rawget(cls, "__parent") -- 179
				if parent then -- 179
					return parent[name] -- 179
				end -- 179
			else -- 179
				return val -- 179
			end -- 179
		end, -- 179
		__call = function(cls, ...) -- 179
			local _self_0 = setmetatable({ }, _base_0) -- 179
			cls.__init(_self_0, ...) -- 179
			return _self_0 -- 179
		end -- 179
	}) -- 179
	_base_0.__class = _class_0 -- 179
	if _parent_0.__inherited then -- 179
		_parent_0.__inherited(_parent_0, _class_0) -- 179
	end -- 179
	Paper = _class_0 -- 179
end -- 194
local RibBone -- 196
do -- 196
	local _class_0 -- 196
	local _parent_0 = Food -- 196
	local _base_0 = { -- 196
		PrintName = "Dry Rib", -- 198
		Model = Model("models/Gibs/hgibs_rib.mdl"), -- 199
		Hunger = -8, -- 200
		HealthAdd = -7, -- 201
		RotTime = 240, -- 202
		Description = "A lone human rib.\nYou could chew the marrow out, but it'd probably hurt.", -- 204
		UseText = { -- 205
			"breaks a tooth chewing on a rib bone.", -- 205
			"sucks marrow and bone shards from the rib.", -- 206
			"cuts up their throat eating a rib bone.", -- 207
			"bleeds from the mouth as they eat a rib bone.", -- 208
			"eats a bone, like a vulture.", -- 209
			"chokes on the broken points of a rib bone." -- 210
		}, -- 213
		Precursor = { -- 214
			biomass = 1 -- 214
		}, -- 216
		Mince = { -- 217
			result = "item/food/medicine/bonedust" -- 217
		} -- 196
	} -- 196
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 217
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 196
			_base_0[_key_0] = _val_0 -- 196
		end -- 196
	end -- 217
	if _base_0.__index == nil then -- 196
		_base_0.__index = _base_0 -- 196
	end -- 217
	setmetatable(_base_0, _parent_0.__base) -- 196
	_class_0 = setmetatable({ -- 196
		__init = function(self, ...) -- 196
			return _class_0.__parent.__init(self, ...) -- 196
		end, -- 196
		__base = _base_0, -- 196
		__name = "RibBone", -- 196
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
	RibBone = _class_0 -- 196
end -- 217
local Skin -- 219
do -- 219
	local _class_0 -- 219
	local _parent_0 = Food -- 219
	local _base_0 = { -- 219
		PrintName = "Skin", -- 221
		Description = "A greasy patch of some kind of hide.\nIt would probably taste nasty.", -- 222
		Model = Model("models/gibs/antlion_gib_small_2.mdl"), -- 223
		HealthAdd = function(self) -- 223
			return math.random(10, 20) -- 223
		end -- 219
	} -- 219
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 223
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 219
			_base_0[_key_0] = _val_0 -- 219
		end -- 219
	end -- 223
	if _base_0.__index == nil then -- 219
		_base_0.__index = _base_0 -- 219
	end -- 223
	setmetatable(_base_0, _parent_0.__base) -- 219
	_class_0 = setmetatable({ -- 219
		__init = function(self, ...) -- 219
			return _class_0.__parent.__init(self, ...) -- 219
		end, -- 219
		__base = _base_0, -- 219
		__name = "Skin", -- 219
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
	Skin = _class_0 -- 219
end -- 223
local Ration -- 225
do -- 225
	local _class_0 -- 225
	local _parent_0 = Food -- 225
	local _base_0 = { -- 225
		PrintName = "K-Ration", -- 227
		Model = Model("models/weapons/w_package.mdl"), -- 228
		Hunger = -30, -- 229
		Thirst = -20, -- 230
		HealthAdd = 20, -- 231
		Description = "A package containing an entire 'homestyle' meal.\nIt even comes with a cookie.", -- 233
		Price = 150, -- 235
		UseText = { -- 236
			"eats a synthetic family meal.", -- 236
			"savors the flavor.", -- 237
			"delicately devours a K-Ration.", -- 238
			"eats a lovingly fabricated meal.", -- 239
			"chomps on a smashed cookie." -- 240
		} -- 225
	} -- 225
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 241
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 225
			_base_0[_key_0] = _val_0 -- 225
		end -- 225
	end -- 241
	if _base_0.__index == nil then -- 225
		_base_0.__index = _base_0 -- 225
	end -- 241
	setmetatable(_base_0, _parent_0.__base) -- 225
	_class_0 = setmetatable({ -- 225
		__init = function(self, ...) -- 225
			return _class_0.__parent.__init(self, ...) -- 225
		end, -- 225
		__base = _base_0, -- 225
		__name = "Ration", -- 225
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
	Ration = _class_0 -- 225
end -- 241
local JoyChips -- 243
do -- 243
	local _class_0 -- 243
	local _parent_0 = Food -- 243
	local _base_0 = { -- 243
		PrintName = "Joylent Chips", -- 245
		Model = Model("models/props_junk/food_pile_bluechips.mdl"), -- 246
		Hunger = -20, -- 247
		Thirst = 12, -- 248
		Despair = -25, -- 249
		RotTime = 480, -- 250
		Description = "A bag of sugary chips made from Joy.\nOnce you eat one, you can't stop.", -- 252
		UseText = { -- 253
			"funnels chips into their gullet.", -- 253
			"eats chips by the handful.", -- 254
			"chews on a mouthful of Joy.", -- 255
			"crunches on Joylent chips." -- 256
		} -- 243
	} -- 243
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 257
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 243
			_base_0[_key_0] = _val_0 -- 243
		end -- 243
	end -- 257
	if _base_0.__index == nil then -- 243
		_base_0.__index = _base_0 -- 243
	end -- 257
	setmetatable(_base_0, _parent_0.__base) -- 243
	_class_0 = setmetatable({ -- 243
		__init = function(self, ...) -- 243
			return _class_0.__parent.__init(self, ...) -- 243
		end, -- 243
		__base = _base_0, -- 243
		__name = "JoyChips", -- 243
		__parent = _parent_0 -- 243
	}, { -- 243
		__index = function(cls, name) -- 243
			local val = rawget(_base_0, name) -- 243
			if val == nil then -- 243
				local parent = rawget(cls, "__parent") -- 243
				if parent then -- 243
					return parent[name] -- 243
				end -- 243
			else -- 243
				return val -- 243
			end -- 243
		end, -- 243
		__call = function(cls, ...) -- 243
			local _self_0 = setmetatable({ }, _base_0) -- 243
			cls.__init(_self_0, ...) -- 243
			return _self_0 -- 243
		end -- 243
	}) -- 243
	_base_0.__class = _class_0 -- 243
	if _parent_0.__inherited then -- 243
		_parent_0.__inherited(_parent_0, _class_0) -- 243
	end -- 243
	JoyChips = _class_0 -- 243
end -- 257
local JoyWafer -- 259
do -- 259
	local _class_0 -- 259
	local _parent_0 = Food -- 259
	local _base_0 = { -- 259
		PrintName = "Joylent Wafer", -- 261
		Model = Model("models/props_interiors/krispwafers_yellow.mdl"), -- 262
		Hunger = -10, -- 263
		Thirst = 3, -- 264
		Despair = -15, -- 265
		Description = "A sweet wafer made from Joy.\nThe secret ingredient is Love.", -- 267
		Price = 30, -- 269
		UseText = { -- 270
			"melts a wafer on their tongue.", -- 270
			"chews on a wafer of Joy.", -- 271
			"pupils grow as they eat a wafer.", -- 272
			"enjoys a joyful snack." -- 273
		} -- 259
	} -- 259
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 274
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 259
			_base_0[_key_0] = _val_0 -- 259
		end -- 259
	end -- 274
	if _base_0.__index == nil then -- 259
		_base_0.__index = _base_0 -- 259
	end -- 274
	setmetatable(_base_0, _parent_0.__base) -- 259
	_class_0 = setmetatable({ -- 259
		__init = function(self, ...) -- 259
			return _class_0.__parent.__init(self, ...) -- 259
		end, -- 259
		__base = _base_0, -- 259
		__name = "JoyWafer", -- 259
		__parent = _parent_0 -- 259
	}, { -- 259
		__index = function(cls, name) -- 259
			local val = rawget(_base_0, name) -- 259
			if val == nil then -- 259
				local parent = rawget(cls, "__parent") -- 259
				if parent then -- 259
					return parent[name] -- 259
				end -- 259
			else -- 259
				return val -- 259
			end -- 259
		end, -- 259
		__call = function(cls, ...) -- 259
			local _self_0 = setmetatable({ }, _base_0) -- 259
			cls.__init(_self_0, ...) -- 259
			return _self_0 -- 259
		end -- 259
	}) -- 259
	_base_0.__class = _class_0 -- 259
	if _parent_0.__inherited then -- 259
		_parent_0.__inherited(_parent_0, _class_0) -- 259
	end -- 259
	JoyWafer = _class_0 -- 259
end -- 274
local Boot -- 276
do -- 276
	local _class_0 -- 276
	local _parent_0 = Food -- 276
	local _base_0 = { -- 276
		PrintName = "Boot", -- 278
		Model = Model("models/props_junk/Shoe001a.mdl"), -- 279
		AddHealth = -4, -- 280
		Hunger = -5, -- 281
		Thirst = 40, -- 282
		Despair = 40, -- 283
		Description = "A dirty old boot, nearly fallen apart.", -- 285
		UseText = { -- 286
			"chews on a nasty boot!", -- 286
			"chokes on an old boot.", -- 287
			"gnaws a boot to shreds.", -- 288
			"shoves a boot in their mouth!", -- 289
			"eats a rotten leather boot.", -- 290
			"devours a dirty old boot!", -- 291
			"eats a boot." -- 292
		} -- 276
	} -- 276
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 293
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 276
			_base_0[_key_0] = _val_0 -- 276
		end -- 276
	end -- 293
	if _base_0.__index == nil then -- 276
		_base_0.__index = _base_0 -- 276
	end -- 293
	setmetatable(_base_0, _parent_0.__base) -- 276
	_class_0 = setmetatable({ -- 276
		__init = function(self, ...) -- 276
			return _class_0.__parent.__init(self, ...) -- 276
		end, -- 276
		__base = _base_0, -- 276
		__name = "Boot", -- 276
		__parent = _parent_0 -- 276
	}, { -- 276
		__index = function(cls, name) -- 276
			local val = rawget(_base_0, name) -- 276
			if val == nil then -- 276
				local parent = rawget(cls, "__parent") -- 276
				if parent then -- 276
					return parent[name] -- 276
				end -- 276
			else -- 276
				return val -- 276
			end -- 276
		end, -- 276
		__call = function(cls, ...) -- 276
			local _self_0 = setmetatable({ }, _base_0) -- 276
			cls.__init(_self_0, ...) -- 276
			return _self_0 -- 276
		end -- 276
	}) -- 276
	_base_0.__class = _class_0 -- 276
	if _parent_0.__inherited then -- 276
		_parent_0.__inherited(_parent_0, _class_0) -- 276
	end -- 276
	Boot = _class_0 -- 276
end -- 293
local MoldMelon -- 295
do -- 295
	local _class_0 -- 295
	local _parent_0 = Food -- 295
	local _base_0 = { -- 295
		PrintName = "Mold Melon", -- 297
		Model = Model("models/gibs/antlionegg01_chunk01c.mdl"), -- 298
		AddHealth = 5, -- 299
		Hunger = function(self) -- 299
			return math.random(-10, -18) -- 299
		end, -- 300
		Description = "A pithy husk of fruit, fully colonized by white mold.", -- 302
		Price = 25, -- 304
		UseText = { -- 305
			"eats a moldy melon.", -- 305
			"devours a moldy chunk of melon.", -- 306
			"munches on a mold melon.", -- 307
			"feasts on a fungus fruit.", -- 308
			"tears into some mold melon.", -- 309
			"crunches up a mold melon.", -- 310
			"chows down on a mold melon." -- 311
		} -- 295
	} -- 295
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 312
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 295
			_base_0[_key_0] = _val_0 -- 295
		end -- 295
	end -- 312
	if _base_0.__index == nil then -- 295
		_base_0.__index = _base_0 -- 295
	end -- 312
	setmetatable(_base_0, _parent_0.__base) -- 295
	_class_0 = setmetatable({ -- 295
		__init = function(self, ...) -- 295
			return _class_0.__parent.__init(self, ...) -- 295
		end, -- 295
		__base = _base_0, -- 295
		__name = "MoldMelon", -- 295
		__parent = _parent_0 -- 295
	}, { -- 295
		__index = function(cls, name) -- 295
			local val = rawget(_base_0, name) -- 295
			if val == nil then -- 295
				local parent = rawget(cls, "__parent") -- 295
				if parent then -- 295
					return parent[name] -- 295
				end -- 295
			else -- 295
				return val -- 295
			end -- 295
		end, -- 295
		__call = function(cls, ...) -- 295
			local _self_0 = setmetatable({ }, _base_0) -- 295
			cls.__init(_self_0, ...) -- 295
			return _self_0 -- 295
		end -- 295
	}) -- 295
	_base_0.__class = _class_0 -- 295
	if _parent_0.__inherited then -- 295
		_parent_0.__inherited(_parent_0, _class_0) -- 295
	end -- 295
	MoldMelon = _class_0 -- 295
end -- 312
local DrinkFluid -- 314
do -- 314
	local _class_0 -- 314
	local _parent_0 = SOUND -- 314
	local _base_0 = { -- 314
		sound = (function() -- 315
			local _accum_0 = { } -- 315
			local _len_0 = 1 -- 315
			for i = 1, 2 do -- 315
				_accum_0[_len_0] = "npc/barnacle/barnacle_gulp" .. tostring(i) .. ".wav" -- 315
				_len_0 = _len_0 + 1 -- 315
			end -- 315
			return _accum_0 -- 315
		end)(), -- 316
		level = SNDLVL_65DB -- 314
	} -- 314
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 316
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 314
			_base_0[_key_0] = _val_0 -- 314
		end -- 314
	end -- 316
	if _base_0.__index == nil then -- 314
		_base_0.__index = _base_0 -- 314
	end -- 316
	setmetatable(_base_0, _parent_0.__base) -- 314
	_class_0 = setmetatable({ -- 314
		__init = function(self, ...) -- 314
			return _class_0.__parent.__init(self, ...) -- 314
		end, -- 314
		__base = _base_0, -- 314
		__name = "DrinkFluid", -- 314
		__parent = _parent_0 -- 314
	}, { -- 314
		__index = function(cls, name) -- 314
			local val = rawget(_base_0, name) -- 314
			if val == nil then -- 314
				local parent = rawget(cls, "__parent") -- 314
				if parent then -- 314
					return parent[name] -- 314
				end -- 314
			else -- 314
				return val -- 314
			end -- 314
		end, -- 314
		__call = function(cls, ...) -- 314
			local _self_0 = setmetatable({ }, _base_0) -- 314
			cls.__init(_self_0, ...) -- 314
			return _self_0 -- 314
		end -- 314
	}) -- 314
	_base_0.__class = _class_0 -- 314
	if _parent_0.__inherited then -- 314
		_parent_0.__inherited(_parent_0, _class_0) -- 314
	end -- 314
	DrinkFluid = _class_0 -- 314
end -- 316
local Drink -- 318
do -- 318
	local _class_0 -- 318
	local _parent_0 = Food -- 318
	local _base_0 = { -- 318
		Sound = "DrinkFluid" -- 318
	} -- 318
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 319
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 318
			_base_0[_key_0] = _val_0 -- 318
		end -- 318
	end -- 319
	if _base_0.__index == nil then -- 318
		_base_0.__index = _base_0 -- 318
	end -- 319
	setmetatable(_base_0, _parent_0.__base) -- 318
	_class_0 = setmetatable({ -- 318
		__init = function(self, ...) -- 318
			return _class_0.__parent.__init(self, ...) -- 318
		end, -- 318
		__base = _base_0, -- 318
		__name = "Drink", -- 318
		__parent = _parent_0 -- 318
	}, { -- 318
		__index = function(cls, name) -- 318
			local val = rawget(_base_0, name) -- 318
			if val == nil then -- 318
				local parent = rawget(cls, "__parent") -- 318
				if parent then -- 318
					return parent[name] -- 318
				end -- 318
			else -- 318
				return val -- 318
			end -- 318
		end, -- 318
		__call = function(cls, ...) -- 318
			local _self_0 = setmetatable({ }, _base_0) -- 318
			cls.__init(_self_0, ...) -- 318
			return _self_0 -- 318
		end -- 318
	}) -- 318
	_base_0.__class = _class_0 -- 318
	if _parent_0.__inherited then -- 318
		_parent_0.__inherited(_parent_0, _class_0) -- 318
	end -- 318
	Drink = _class_0 -- 318
end -- 319
local FearBeer -- 321
do -- 321
	local _class_0 -- 321
	local _parent_0 = Drink -- 321
	local _base_0 = { -- 321
		PrintName = "Fear Beer", -- 323
		Model = Model("models/props_junk/garbage_glassbottle001a.mdl"), -- 324
		Thirst = -12, -- 325
		Despair = -15, -- 326
		Description = "A bottle of foul off-yellow liquid.\n'BEER' is hand-written on the label.", -- 328
		Price = 60, -- 330
		TrashClass = "trash/bottle/fearbeer", -- 332
		ImpactThreshold = 256, -- 334
		UseText = { -- 335
			"chugs a fear beer.", -- 335
			"downs a bottle of piss beer.", -- 336
			"drinks a ratty bottle of brew.", -- 337
			"quaffs a beer and grimaces.", -- 338
			"takes a swig of fear beer and shivers.", -- 339
			"guzzles a fear beer.", -- 340
			"chokes down some piss beer." -- 341
		}, -- 344
		Initialize = function(self) -- 344
			_class_0.__parent.__base.Initialize(self) -- 345
			if SERVER then -- 346
				return self:PrecacheGibs() -- 346
			end -- 346
		end, -- 348
		OnTakeDamage = function(self, dmg) -- 348
			_class_0.__parent.__base.OnTakeDamage(self, dmg) -- 349
			local types = DMG_CLUB + DMG_SLASH + DMG_BULLET + DMG_CRUSH -- 350
			if dmg:GetDamage() > 10 and dmg:IsDamageType(types) then -- 351
				self:Shatter(dmg:GetDamageForce()) -- 351
			end -- 351
			if attacker and IsValid(attacker) and attacker:IsPlayer() then -- 352
				if attacker:HasOddity(ODDITY_DELINQUENCY) then -- 353
					return attacker:AddDespair(-math.random(2, 4)) -- 354
				end -- 353
			end -- 352
		end, -- 356
		PhysicsCollide = function(self, data) -- 356
			_class_0.__parent.__base.PhysicsCollide(self, data) -- 357
			if CLIENT then -- 358
				return -- 358
			end -- 358
			if data.Speed > self.ImpactThreshold then -- 359
				if data.HitEntity and IsValid(data.HitEntity) then -- 360
					local attacker = self:GetNWEntity("evilrp_submitter") -- 361
					do -- 362
						local dmg = DamageInfo() -- 362
						dmg:SetDamage(25) -- 363
						if IsValid(attacker) then -- 364
							dmg:SetAttacker(attacker) -- 364
						end -- 364
						dmg:SetInflictor(self) -- 365
						dmg:SetDamageType(DMG_SLASH) -- 366
						dmg:SetDamagePosition(data.HitPos) -- 367
						data.HitEntity:TakeDamageInfo(dmg) -- 368
					end -- 362
				end -- 360
				local force = data.OurNewVelocity -- 369
				return self:Shatter(force) -- 370
			end -- 359
		end, -- 372
		Shatter = function(self, force) -- 372
			if self.broken then -- 373
				return -- 373
			end -- 373
			self.broken = true -- 374
			local pos = self:GetPos() -- 375
			local _list_0 = player.GetAll() -- 376
			for _index_0 = 1, #_list_0 do -- 376
				local ply = _list_0[_index_0] -- 376
				local _continue_0 = false -- 377
				repeat -- 377
					if not ply:HasOddity(ODDITY_DELINQUENCY) then -- 377
						_continue_0 = true -- 377
						break -- 377
					end -- 377
					if ply:CanSee(self) and ply:LookingInDirection(pos) then -- 378
						ply:AddDespair(-math.random(2, 4)) -- 379
					end -- 378
					_continue_0 = true -- 377
				until true -- 379
				if not _continue_0 then -- 379
					break -- 379
				end -- 379
			end -- 379
			do -- 380
				local ed = EffectData() -- 380
				ed:SetStart(pos) -- 381
				ed:SetOrigin(pos) -- 382
				ed:SetScale(8) -- 383
				util.Effect("GlassImpact", ed, true, true) -- 384
			end -- 380
			self:EmitSound("BottleSmash") -- 385
			self:GibBreakServer(force) -- 386
			return self:Remove() -- 387
		end -- 321
	} -- 321
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 387
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 321
			_base_0[_key_0] = _val_0 -- 321
		end -- 321
	end -- 387
	if _base_0.__index == nil then -- 321
		_base_0.__index = _base_0 -- 321
	end -- 387
	setmetatable(_base_0, _parent_0.__base) -- 321
	_class_0 = setmetatable({ -- 321
		__init = function(self, ...) -- 321
			return _class_0.__parent.__init(self, ...) -- 321
		end, -- 321
		__base = _base_0, -- 321
		__name = "FearBeer", -- 321
		__parent = _parent_0 -- 321
	}, { -- 321
		__index = function(cls, name) -- 321
			local val = rawget(_base_0, name) -- 321
			if val == nil then -- 321
				local parent = rawget(cls, "__parent") -- 321
				if parent then -- 321
					return parent[name] -- 321
				end -- 321
			else -- 321
				return val -- 321
			end -- 321
		end, -- 321
		__call = function(cls, ...) -- 321
			local _self_0 = setmetatable({ }, _base_0) -- 321
			cls.__init(_self_0, ...) -- 321
			return _self_0 -- 321
		end -- 321
	}) -- 321
	_base_0.__class = _class_0 -- 321
	if _parent_0.__inherited then -- 321
		_parent_0.__inherited(_parent_0, _class_0) -- 321
	end -- 321
	FearBeer = _class_0 -- 321
end -- 387
local SmearBeer -- 389
do -- 389
	local _class_0 -- 389
	local _parent_0 = Drink -- 389
	local _base_0 = { -- 389
		PrintName = "Smear Beer", -- 391
		Model = Model("models/props_junk/garbage_glassbottle003a.mdl"), -- 392
		Thirst = -12, -- 393
		Despair = -35, -- 394
		Description = "A bottle of cloudy, greyish red booze.\nThe label is obscured with a smear of old blood.", -- 396
		Price = 95, -- 398
		TrashClass = "trash/bottle", -- 400
		ImpactThreshold = 256, -- 402
		UseText = { -- 403
			"chugs a smear beer.", -- 403
			"downs a bottle of red brew.", -- 404
			"drinks a cloudy bottle of beer.", -- 405
			"quaffs a smear beer and shivers.", -- 406
			"takes a swig of smear beer.", -- 407
			"guzzles a bloody beer.", -- 408
			"nurses a bottle of blood beer." -- 409
		}, -- 412
		Initialize = function(self) -- 412
			_class_0.__parent.__base.Initialize(self) -- 413
			if SERVER then -- 414
				return self:PrecacheGibs() -- 414
			end -- 414
		end, -- 416
		OnTakeDamage = function(self, dmg) -- 416
			_class_0.__parent.__base.OnTakeDamage(self, dmg) -- 417
			local types = DMG_CLUB + DMG_SLASH + DMG_BULLET + DMG_CRUSH -- 418
			if dmg:GetDamage() > 10 and dmg:IsDamageType(types) then -- 419
				self:Shatter(dmg:GetDamageForce()) -- 419
			end -- 419
			if attacker and IsValid(attacker) and attacker:IsPlayer() then -- 420
				if attacker:HasOddity(ODDITY_DELINQUENCY) then -- 421
					return attacker:AddDespair(-math.random(2, 4)) -- 422
				end -- 421
			end -- 420
		end, -- 424
		PhysicsCollide = function(self, data) -- 424
			_class_0.__parent.__base.PhysicsCollide(self, data) -- 425
			if CLIENT then -- 426
				return -- 426
			end -- 426
			if data.Speed > self.ImpactThreshold then -- 427
				if data.HitEntity and IsValid(data.HitEntity) then -- 428
					local attacker = self:GetNWEntity("evilrp_submitter") -- 429
					do -- 430
						local dmg = DamageInfo() -- 430
						dmg:SetDamage(25) -- 431
						if IsValid(attacker) then -- 432
							dmg:SetAttacker(attacker) -- 432
						end -- 432
						dmg:SetInflictor(self) -- 433
						dmg:SetDamageType(DMG_SLASH) -- 434
						dmg:SetDamagePosition(data.HitPos) -- 435
						data.HitEntity:TakeDamageInfo(dmg) -- 436
					end -- 430
				end -- 428
				local force = data.OurNewVelocity -- 437
				return self:Shatter(force) -- 438
			end -- 427
		end, -- 440
		Shatter = function(self, force) -- 440
			if self.broken then -- 441
				return -- 441
			end -- 441
			self.broken = true -- 442
			local pos = self:GetPos() -- 443
			local _list_0 = player.GetAll() -- 444
			for _index_0 = 1, #_list_0 do -- 444
				local ply = _list_0[_index_0] -- 444
				local _continue_0 = false -- 445
				repeat -- 445
					if not ply:HasOddity(ODDITY_DELINQUENCY) then -- 445
						_continue_0 = true -- 445
						break -- 445
					end -- 445
					if ply:CanSee(self) and ply:LookingInDirection(pos) then -- 446
						ply:AddDespair(-math.random(2, 4)) -- 447
					end -- 446
					_continue_0 = true -- 445
				until true -- 447
				if not _continue_0 then -- 447
					break -- 447
				end -- 447
			end -- 447
			do -- 448
				local ed = EffectData() -- 448
				ed:SetStart(pos) -- 449
				ed:SetOrigin(pos) -- 450
				ed:SetScale(8) -- 451
				util.Effect("GlassImpact", ed, true, true) -- 452
			end -- 448
			self:EmitSound("BottleSmash") -- 453
			self:GibBreakServer(force) -- 454
			return self:Remove() -- 455
		end -- 389
	} -- 389
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 455
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 389
			_base_0[_key_0] = _val_0 -- 389
		end -- 389
	end -- 455
	if _base_0.__index == nil then -- 389
		_base_0.__index = _base_0 -- 389
	end -- 455
	setmetatable(_base_0, _parent_0.__base) -- 389
	_class_0 = setmetatable({ -- 389
		__init = function(self, ...) -- 389
			return _class_0.__parent.__init(self, ...) -- 389
		end, -- 389
		__base = _base_0, -- 389
		__name = "SmearBeer", -- 389
		__parent = _parent_0 -- 389
	}, { -- 389
		__index = function(cls, name) -- 389
			local val = rawget(_base_0, name) -- 389
			if val == nil then -- 389
				local parent = rawget(cls, "__parent") -- 389
				if parent then -- 389
					return parent[name] -- 389
				end -- 389
			else -- 389
				return val -- 389
			end -- 389
		end, -- 389
		__call = function(cls, ...) -- 389
			local _self_0 = setmetatable({ }, _base_0) -- 389
			cls.__init(_self_0, ...) -- 389
			return _self_0 -- 389
		end -- 389
	}) -- 389
	_base_0.__class = _class_0 -- 389
	if _parent_0.__inherited then -- 389
		_parent_0.__inherited(_parent_0, _class_0) -- 389
	end -- 389
	SmearBeer = _class_0 -- 389
end -- 455
local Twitchel -- 457
do -- 457
	local _class_0 -- 457
	local _parent_0 = Drink -- 457
	local _base_0 = { -- 457
		PrintName = "Twitchel", -- 459
		Model = Model("models/props_junk/garbage_plasticbottle003a.mdl"), -- 460
		Thirst = -44, -- 461
		Hunger = 6, -- 462
		Despair = 6, -- 463
		Description = "A bottle of refreshingly lukewarm, cloudy green drink.\nThe favorite drink of underground brewers across the territories.", -- 465
		Brewing = { -- 466
			result = "item/booze/caverndew", -- 466
			time = 40, -- 467
			hunger = 25 -- 468
		}, -- 470
		Price = 80, -- 472
		TrashClass = "trash/plastic/twitchel", -- 474
		UseText = { -- 475
			"necks a bottle of twitchel.", -- 475
			"can't get enough of that green stuff.", -- 476
			"sucks down a bottle of twitchel.", -- 477
			"sips up their twitchel.", -- 478
			"pours twitchel down their throat.", -- 479
			"drinks a bottle of twitchel.", -- 480
			"slurps up a green drink." -- 481
		} -- 457
	} -- 457
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 482
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 457
			_base_0[_key_0] = _val_0 -- 457
		end -- 457
	end -- 482
	if _base_0.__index == nil then -- 457
		_base_0.__index = _base_0 -- 457
	end -- 482
	setmetatable(_base_0, _parent_0.__base) -- 457
	_class_0 = setmetatable({ -- 457
		__init = function(self, ...) -- 457
			return _class_0.__parent.__init(self, ...) -- 457
		end, -- 457
		__base = _base_0, -- 457
		__name = "Twitchel", -- 457
		__parent = _parent_0 -- 457
	}, { -- 457
		__index = function(cls, name) -- 457
			local val = rawget(_base_0, name) -- 457
			if val == nil then -- 457
				local parent = rawget(cls, "__parent") -- 457
				if parent then -- 457
					return parent[name] -- 457
				end -- 457
			else -- 457
				return val -- 457
			end -- 457
		end, -- 457
		__call = function(cls, ...) -- 457
			local _self_0 = setmetatable({ }, _base_0) -- 457
			cls.__init(_self_0, ...) -- 457
			return _self_0 -- 457
		end -- 457
	}) -- 457
	_base_0.__class = _class_0 -- 457
	if _parent_0.__inherited then -- 457
		_parent_0.__inherited(_parent_0, _class_0) -- 457
	end -- 457
	Twitchel = _class_0 -- 457
end -- 482
local TakeMeds -- 484
do -- 484
	local _class_0 -- 484
	local _parent_0 = SOUND -- 484
	local _base_0 = { -- 484
		sound = (function() -- 485
			local _accum_0 = { } -- 485
			local _len_0 = 1 -- 485
			for i = 1, 3 do -- 485
				_accum_0[_len_0] = "npc/zombie/zombie_pain" .. tostring(i) .. ".wav" -- 485
				_len_0 = _len_0 + 1 -- 485
			end -- 485
			return _accum_0 -- 485
		end)() -- 484
	} -- 484
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 485
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 484
			_base_0[_key_0] = _val_0 -- 484
		end -- 484
	end -- 485
	if _base_0.__index == nil then -- 484
		_base_0.__index = _base_0 -- 484
	end -- 485
	setmetatable(_base_0, _parent_0.__base) -- 484
	_class_0 = setmetatable({ -- 484
		__init = function(self, ...) -- 484
			return _class_0.__parent.__init(self, ...) -- 484
		end, -- 484
		__base = _base_0, -- 484
		__name = "TakeMeds", -- 484
		__parent = _parent_0 -- 484
	}, { -- 484
		__index = function(cls, name) -- 484
			local val = rawget(_base_0, name) -- 484
			if val == nil then -- 484
				local parent = rawget(cls, "__parent") -- 484
				if parent then -- 484
					return parent[name] -- 484
				end -- 484
			else -- 484
				return val -- 484
			end -- 484
		end, -- 484
		__call = function(cls, ...) -- 484
			local _self_0 = setmetatable({ }, _base_0) -- 484
			cls.__init(_self_0, ...) -- 484
			return _self_0 -- 484
		end -- 484
	}) -- 484
	_base_0.__class = _class_0 -- 484
	if _parent_0.__inherited then -- 484
		_parent_0.__inherited(_parent_0, _class_0) -- 484
	end -- 484
	TakeMeds = _class_0 -- 484
end -- 485
local Medicine -- 487
do -- 487
	local _class_0 -- 487
	local _parent_0 = Food -- 487
	local _base_0 = { -- 487
		Sound = "TakeMeds" -- 487
	} -- 487
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 488
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 487
			_base_0[_key_0] = _val_0 -- 487
		end -- 487
	end -- 488
	if _base_0.__index == nil then -- 487
		_base_0.__index = _base_0 -- 487
	end -- 488
	setmetatable(_base_0, _parent_0.__base) -- 487
	_class_0 = setmetatable({ -- 487
		__init = function(self, ...) -- 487
			return _class_0.__parent.__init(self, ...) -- 487
		end, -- 487
		__base = _base_0, -- 487
		__name = "Medicine", -- 487
		__parent = _parent_0 -- 487
	}, { -- 487
		__index = function(cls, name) -- 487
			local val = rawget(_base_0, name) -- 487
			if val == nil then -- 487
				local parent = rawget(cls, "__parent") -- 487
				if parent then -- 487
					return parent[name] -- 487
				end -- 487
			else -- 487
				return val -- 487
			end -- 487
		end, -- 487
		__call = function(cls, ...) -- 487
			local _self_0 = setmetatable({ }, _base_0) -- 487
			cls.__init(_self_0, ...) -- 487
			return _self_0 -- 487
		end -- 487
	}) -- 487
	_base_0.__class = _class_0 -- 487
	if _parent_0.__inherited then -- 487
		_parent_0.__inherited(_parent_0, _class_0) -- 487
	end -- 487
	Medicine = _class_0 -- 487
end -- 488
local Pills -- 490
do -- 490
	local _class_0 -- 490
	local _parent_0 = Medicine -- 490
	local _base_0 = { -- 490
		PrintName = "Pills", -- 492
		Model = Model("models/props_lab/jar01b.mdl"), -- 493
		AddHealth = function(self) -- 493
			return math.random(-15, -30) -- 493
		end, -- 494
		Hunger = function(self) -- 494
			return math.random(30, 50) -- 494
		end, -- 495
		Thirst = function(self) -- 495
			return math.random(30, 60) -- 495
		end, -- 496
		Despair = function(self) -- 496
			return math.random(-60, -100) -- 496
		end, -- 498
		Description = "A white plastic bottle, full of random pills.", -- 500
		Price = 125, -- 502
		TrashClass = "trash/plastic/pills", -- 504
		UseText = { -- 505
			"throws a mess of pills into their mouth.", -- 505
			"consumes the whole contents of a pill bottle.", -- 506
			"devours handfuls of scary-looking pills.", -- 507
			"chokes down some strange pills.", -- 508
			"takes eir medicine, like a good citizen should.", -- 509
			"swallows a mouthful of pills.", -- 510
			"takes an excessive dose of colorful pills.", -- 511
			"tosses back an entire bottle of pills.", -- 512
			"throws back a bottle of mystery pills." -- 513
		} -- 490
	} -- 490
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 514
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 490
			_base_0[_key_0] = _val_0 -- 490
		end -- 490
	end -- 514
	if _base_0.__index == nil then -- 490
		_base_0.__index = _base_0 -- 490
	end -- 514
	setmetatable(_base_0, _parent_0.__base) -- 490
	_class_0 = setmetatable({ -- 490
		__init = function(self, ...) -- 490
			return _class_0.__parent.__init(self, ...) -- 490
		end, -- 490
		__base = _base_0, -- 490
		__name = "Pills", -- 490
		__parent = _parent_0 -- 490
	}, { -- 490
		__index = function(cls, name) -- 490
			local val = rawget(_base_0, name) -- 490
			if val == nil then -- 490
				local parent = rawget(cls, "__parent") -- 490
				if parent then -- 490
					return parent[name] -- 490
				end -- 490
			else -- 490
				return val -- 490
			end -- 490
		end, -- 490
		__call = function(cls, ...) -- 490
			local _self_0 = setmetatable({ }, _base_0) -- 490
			cls.__init(_self_0, ...) -- 490
			return _self_0 -- 490
		end -- 490
	}) -- 490
	_base_0.__class = _class_0 -- 490
	if _parent_0.__inherited then -- 490
		_parent_0.__inherited(_parent_0, _class_0) -- 490
	end -- 490
	Pills = _class_0 -- 490
end -- 514
local TimeGas -- 516
do -- 516
	local _class_0 -- 516
	local _parent_0 = Medicine -- 516
	local _base_0 = { -- 516
		PrintName = "Time Gas", -- 518
		Model = Model("models/props_wasteland/prison_sinkchunk001e.mdl"), -- 519
		Sound = (function() -- 519
			local _accum_0 = { } -- 519
			local _len_0 = 1 -- 519
			for i = 2, 3 do -- 519
				_accum_0[_len_0] = "npc/fast_zombie/idle" .. tostring(i) -- 519
				_len_0 = _len_0 + 1 -- 519
			end -- 519
			return _accum_0 -- 519
		end)(), -- 520
		AddHealth = function(self) -- 520
			return math.random(20, 40) -- 520
		end, -- 521
		Hunger = function(self) -- 521
			return math.random(10, 20) -- 521
		end, -- 522
		Thirst = function(self) -- 522
			return math.random(20, 30) -- 522
		end, -- 523
		Despair = function(self) -- 523
			return math.random(0, 10) -- 523
		end, -- 525
		Description = "An inhaler of time acceleration gas.\nSpeeds up healing, and dying.", -- 527
		Price = 100, -- 529
		TrashClass = "trash/inhaler", -- 531
		UseText = { -- 532
			"breathes in some time gas.", -- 532
			"huffs a healing gas.", -- 533
			"isn't yet tired of the time gas.", -- 534
			"inhales a big cloud of time gas.", -- 535
			"takes a deep breath of time gas.", -- 536
			"drags in a lungful of time gas.", -- 537
			"sniffs up a cloud of time gas.", -- 538
			"huffs time gas from the rusty inhaler." -- 539
		} -- 516
	} -- 516
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 540
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 516
			_base_0[_key_0] = _val_0 -- 516
		end -- 516
	end -- 540
	if _base_0.__index == nil then -- 516
		_base_0.__index = _base_0 -- 516
	end -- 540
	setmetatable(_base_0, _parent_0.__base) -- 516
	_class_0 = setmetatable({ -- 516
		__init = function(self, ...) -- 516
			return _class_0.__parent.__init(self, ...) -- 516
		end, -- 516
		__base = _base_0, -- 516
		__name = "TimeGas", -- 516
		__parent = _parent_0 -- 516
	}, { -- 516
		__index = function(cls, name) -- 516
			local val = rawget(_base_0, name) -- 516
			if val == nil then -- 516
				local parent = rawget(cls, "__parent") -- 516
				if parent then -- 516
					return parent[name] -- 516
				end -- 516
			else -- 516
				return val -- 516
			end -- 516
		end, -- 516
		__call = function(cls, ...) -- 516
			local _self_0 = setmetatable({ }, _base_0) -- 516
			cls.__init(_self_0, ...) -- 516
			return _self_0 -- 516
		end -- 516
	}) -- 516
	_base_0.__class = _class_0 -- 516
	if _parent_0.__inherited then -- 516
		_parent_0.__inherited(_parent_0, _class_0) -- 516
	end -- 516
	TimeGas = _class_0 -- 516
end -- 540
local CleanBandage -- 542
do -- 542
	local _class_0 -- 542
	local _parent_0 = Medicine -- 542
	local _base_0 = { -- 542
		PrintName = "Bleached Bandage", -- 544
		Model = Model("models/props_equipment/surgicaltray_01_bandage.mdl"), -- 545
		Sound = "cannery/equip/clothing3.ogg", -- 546
		AddHealth = function(self) -- 546
			return math.random(10, 30) -- 546
		end, -- 547
		Description = "Closest thing to safe healthcare.\nA surgeon would help more.", -- 549
		Price = 100, -- 551
		UseText = { -- 552
			"wraps a bandage on their wounds.", -- 552
			"heals themself with a bleach-soaked rag.", -- 553
			"attempts to save themself.", -- 554
			"uses a bleached bandage on themself." -- 555
		} -- 542
	} -- 542
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 556
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 542
			_base_0[_key_0] = _val_0 -- 542
		end -- 542
	end -- 556
	if _base_0.__index == nil then -- 542
		_base_0.__index = _base_0 -- 542
	end -- 556
	setmetatable(_base_0, _parent_0.__base) -- 542
	_class_0 = setmetatable({ -- 542
		__init = function(self, ...) -- 542
			return _class_0.__parent.__init(self, ...) -- 542
		end, -- 542
		__base = _base_0, -- 542
		__name = "CleanBandage", -- 542
		__parent = _parent_0 -- 542
	}, { -- 542
		__index = function(cls, name) -- 542
			local val = rawget(_base_0, name) -- 542
			if val == nil then -- 542
				local parent = rawget(cls, "__parent") -- 542
				if parent then -- 542
					return parent[name] -- 542
				end -- 542
			else -- 542
				return val -- 542
			end -- 542
		end, -- 542
		__call = function(cls, ...) -- 542
			local _self_0 = setmetatable({ }, _base_0) -- 542
			cls.__init(_self_0, ...) -- 542
			return _self_0 -- 542
		end -- 542
	}) -- 542
	_base_0.__class = _class_0 -- 542
	if _parent_0.__inherited then -- 542
		_parent_0.__inherited(_parent_0, _class_0) -- 542
	end -- 542
	CleanBandage = _class_0 -- 542
end -- 556
local BoneDust -- 558
do -- 558
	local _class_0 -- 558
	local _parent_0 = Medicine -- 558
	local _base_0 = { -- 558
		PrintName = "Bone Dust", -- 560
		Model = Model("models/props_lab/jar01b.mdl"), -- 561
		Hunger = -1, -- 562
		Thirst = 30, -- 563
		Despair = 15, -- 564
		Description = "Grinded up human bones.\nUsed in remedies.", -- 565
		RotTime = 0, -- 567
		UseText = { -- 568
			"huffs some bone dust.", -- 568
			"sprinkles bone dust on their tongue", -- 569
			"inhales someone's soul." -- 570
		}, -- 573
		Precursor = { -- 574
			chemical = 1 -- 574
		} -- 558
	} -- 558
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 574
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 558
			_base_0[_key_0] = _val_0 -- 558
		end -- 558
	end -- 574
	if _base_0.__index == nil then -- 558
		_base_0.__index = _base_0 -- 558
	end -- 574
	setmetatable(_base_0, _parent_0.__base) -- 558
	_class_0 = setmetatable({ -- 558
		__init = function(self, ...) -- 558
			return _class_0.__parent.__init(self, ...) -- 558
		end, -- 558
		__base = _base_0, -- 558
		__name = "BoneDust", -- 558
		__parent = _parent_0 -- 558
	}, { -- 558
		__index = function(cls, name) -- 558
			local val = rawget(_base_0, name) -- 558
			if val == nil then -- 558
				local parent = rawget(cls, "__parent") -- 558
				if parent then -- 558
					return parent[name] -- 558
				end -- 558
			else -- 558
				return val -- 558
			end -- 558
		end, -- 558
		__call = function(cls, ...) -- 558
			local _self_0 = setmetatable({ }, _base_0) -- 558
			cls.__init(_self_0, ...) -- 558
			return _self_0 -- 558
		end -- 558
	}) -- 558
	_base_0.__class = _class_0 -- 558
	if _parent_0.__inherited then -- 558
		_parent_0.__inherited(_parent_0, _class_0) -- 558
	end -- 558
	BoneDust = _class_0 -- 558
end -- 574
local Mincemeat -- 577
do -- 577
	local _class_0 -- 577
	local _parent_0 = Food -- 577
	local _base_0 = { -- 577
		Sound = Sound("npc/barnacle/barnacle_crunch2.wav"), -- 580
		CanClass = "metal/metalcan", -- 581
		Canned = nil, -- 583
		PhysicsCollide = function(self, data, physobj) -- 583
			_class_0.__parent.__base.PhysicsCollide(self, data, physobj) -- 584
			if CLIENT then -- 585
				return -- 585
			end -- 585
			if not self.Canned then -- 586
				return -- 586
			end -- 586
			local can = data.HitEntity -- 587
			if not (IsValid(can) and can:GetClass() == self.CanClass) then -- 588
				return -- 588
			end -- 588
			if self.Processed or can.Processed then -- 589
				return -- 589
			end -- 589
			self.Processed = true -- 590
			can.Processed = true -- 591
			return timer.Simple(0, function() -- 592
				if not (IsValid(self) and IsValid(can)) then -- 593
					return -- 593
				end -- 593
				local pos = (self:GetPos() + can:GetPos()) / 2 -- 594
				local ang = can:GetAngles() -- 595
				local submitter = self:GetNWEntity("evilrp_submitter", NULL) -- 596
				self:Remove() -- 597
				can:Remove() -- 598
				local canned = ents.Create(self.Canned) -- 599
				if not IsValid(canned) then -- 600
					return -- 600
				end -- 600
				canned:SetPos(pos) -- 602
				canned:SetAngles(ang) -- 603
				canned:Spawn() -- 604
				canned:Activate() -- 605
				if IsValid(submitter) then -- 606
					canned:SetNWEntity("evilrp_submitter", submitter) -- 606
				end -- 606
				canned:EmitSound("physics/metal/metal_canister_impact_hard" .. tostring(math.random(1, 3)) .. ".wav") -- 607
				return hook.Run("EvilRP_FoodCanned", submitter, canned) -- 608
			end) -- 608
		end -- 577
	} -- 577
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 608
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 577
			_base_0[_key_0] = _val_0 -- 577
		end -- 577
	end -- 608
	if _base_0.__index == nil then -- 577
		_base_0.__index = _base_0 -- 577
	end -- 608
	setmetatable(_base_0, _parent_0.__base) -- 577
	_class_0 = setmetatable({ -- 577
		__init = function(self, ...) -- 577
			return _class_0.__parent.__init(self, ...) -- 577
		end, -- 577
		__base = _base_0, -- 577
		__name = "Mincemeat", -- 577
		__parent = _parent_0 -- 577
	}, { -- 577
		__index = function(cls, name) -- 577
			local val = rawget(_base_0, name) -- 577
			if val == nil then -- 577
				local parent = rawget(cls, "__parent") -- 577
				if parent then -- 577
					return parent[name] -- 577
				end -- 577
			else -- 577
				return val -- 577
			end -- 577
		end, -- 577
		__call = function(cls, ...) -- 577
			local _self_0 = setmetatable({ }, _base_0) -- 577
			cls.__init(_self_0, ...) -- 577
			return _self_0 -- 577
		end -- 577
	}) -- 577
	_base_0.__class = _class_0 -- 577
	if _parent_0.__inherited then -- 577
		_parent_0.__inherited(_parent_0, _class_0) -- 577
	end -- 577
	Mincemeat = _class_0 -- 577
end -- 608
local BugGuts -- 610
do -- 610
	local _class_0 -- 610
	local _parent_0 = Mincemeat -- 610
	local _base_0 = { -- 610
		PrintName = "Bug Guts", -- 612
		Model = Model("models/gibs/antlion_gib_medium_1.mdl"), -- 613
		Hunger = -10, -- 614
		Description = "Mashed up bug carcasses.\nReady for canning.", -- 615
		RotTime = 120, -- 617
		Canned = "item/food/can/bug", -- 619
		UseText = { -- 620
			"munches and crunches on a bug guts.", -- 620
			"slurps the blood of a big bug.", -- 621
			"digs around in a some bug guts with their tongue." -- 622
		}, -- 625
		Precursor = { -- 626
			biomass = 1 -- 626
		} -- 610
	} -- 610
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 626
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 610
			_base_0[_key_0] = _val_0 -- 610
		end -- 610
	end -- 626
	if _base_0.__index == nil then -- 610
		_base_0.__index = _base_0 -- 610
	end -- 626
	setmetatable(_base_0, _parent_0.__base) -- 610
	_class_0 = setmetatable({ -- 610
		__init = function(self, ...) -- 610
			return _class_0.__parent.__init(self, ...) -- 610
		end, -- 610
		__base = _base_0, -- 610
		__name = "BugGuts", -- 610
		__parent = _parent_0 -- 610
	}, { -- 610
		__index = function(cls, name) -- 610
			local val = rawget(_base_0, name) -- 610
			if val == nil then -- 610
				local parent = rawget(cls, "__parent") -- 610
				if parent then -- 610
					return parent[name] -- 610
				end -- 610
			else -- 610
				return val -- 610
			end -- 610
		end, -- 610
		__call = function(cls, ...) -- 610
			local _self_0 = setmetatable({ }, _base_0) -- 610
			cls.__init(_self_0, ...) -- 610
			return _self_0 -- 610
		end -- 610
	}) -- 610
	_base_0.__class = _class_0 -- 610
	if _parent_0.__inherited then -- 610
		_parent_0.__inherited(_parent_0, _class_0) -- 610
	end -- 610
	BugGuts = _class_0 -- 610
end -- 626
local PinkSlop -- 628
do -- 628
	local _class_0 -- 628
	local _parent_0 = Mincemeat -- 628
	local _base_0 = { -- 628
		PrintName = "Pink Slop", -- 630
		Model = Model("models/gibs/antlion_gib_medium_1.mdl"), -- 631
		Hunger = -10, -- 632
		Description = "Goopy mystery meat.\nReady for canning.", -- 633
		RotTime = 120, -- 635
		Canned = "item/food/can/pink", -- 637
		UseText = { -- 638
			"slurps down pink slop.", -- 638
			"laps up mystery slop.", -- 639
			"scarfs down a mix of blood and pink meat." -- 640
		}, -- 643
		Precursor = { -- 644
			biomass = 1 -- 644
		} -- 628
	} -- 628
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 644
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 628
			_base_0[_key_0] = _val_0 -- 628
		end -- 628
	end -- 644
	if _base_0.__index == nil then -- 628
		_base_0.__index = _base_0 -- 628
	end -- 644
	setmetatable(_base_0, _parent_0.__base) -- 628
	_class_0 = setmetatable({ -- 628
		__init = function(self, ...) -- 628
			return _class_0.__parent.__init(self, ...) -- 628
		end, -- 628
		__base = _base_0, -- 628
		__name = "PinkSlop", -- 628
		__parent = _parent_0 -- 628
	}, { -- 628
		__index = function(cls, name) -- 628
			local val = rawget(_base_0, name) -- 628
			if val == nil then -- 628
				local parent = rawget(cls, "__parent") -- 628
				if parent then -- 628
					return parent[name] -- 628
				end -- 628
			else -- 628
				return val -- 628
			end -- 628
		end, -- 628
		__call = function(cls, ...) -- 628
			local _self_0 = setmetatable({ }, _base_0) -- 628
			cls.__init(_self_0, ...) -- 628
			return _self_0 -- 628
		end -- 628
	}) -- 628
	_base_0.__class = _class_0 -- 628
	if _parent_0.__inherited then -- 628
		_parent_0.__inherited(_parent_0, _class_0) -- 628
	end -- 628
	PinkSlop = _class_0 -- 628
end -- 644
local RatChunks -- 646
do -- 646
	local _class_0 -- 646
	local _parent_0 = Mincemeat -- 646
	local _base_0 = { -- 646
		PrintName = "Rat Chunks", -- 648
		Model = Model("models/gibs/antlion_gib_medium_1.mdl"), -- 649
		Hunger = -10, -- 650
		Description = "Stringy, mushy rat meat. There's still some fur in there.\nReady for canning.", -- 651
		RotTime = 120, -- 653
		Canned = "item/food/can/rat", -- 655
		UseText = { -- 656
			"chews on raw rat chunks.", -- 656
			"chokes on a fur tuft.", -- 657
			"eats a mix of blood, fur, and rat meat." -- 658
		}, -- 661
		Precursor = { -- 662
			biomass = 1 -- 662
		} -- 646
	} -- 646
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 662
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 646
			_base_0[_key_0] = _val_0 -- 646
		end -- 646
	end -- 662
	if _base_0.__index == nil then -- 646
		_base_0.__index = _base_0 -- 646
	end -- 662
	setmetatable(_base_0, _parent_0.__base) -- 646
	_class_0 = setmetatable({ -- 646
		__init = function(self, ...) -- 646
			return _class_0.__parent.__init(self, ...) -- 646
		end, -- 646
		__base = _base_0, -- 646
		__name = "RatChunks", -- 646
		__parent = _parent_0 -- 646
	}, { -- 646
		__index = function(cls, name) -- 646
			local val = rawget(_base_0, name) -- 646
			if val == nil then -- 646
				local parent = rawget(cls, "__parent") -- 646
				if parent then -- 646
					return parent[name] -- 646
				end -- 646
			else -- 646
				return val -- 646
			end -- 646
		end, -- 646
		__call = function(cls, ...) -- 646
			local _self_0 = setmetatable({ }, _base_0) -- 646
			cls.__init(_self_0, ...) -- 646
			return _self_0 -- 646
		end -- 646
	}) -- 646
	_base_0.__class = _class_0 -- 646
	if _parent_0.__inherited then -- 646
		_parent_0.__inherited(_parent_0, _class_0) -- 646
	end -- 646
	RatChunks = _class_0 -- 646
end -- 662
local Can -- 665
do -- 665
	local _class_0 -- 665
	local _parent_0 = Food -- 665
	local _base_0 = { -- 665
		Sound = "placenta/weapons/club.ogg" -- 665
	} -- 665
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 666
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 665
			_base_0[_key_0] = _val_0 -- 665
		end -- 665
	end -- 666
	if _base_0.__index == nil then -- 665
		_base_0.__index = _base_0 -- 665
	end -- 666
	setmetatable(_base_0, _parent_0.__base) -- 665
	_class_0 = setmetatable({ -- 665
		__init = function(self, ...) -- 665
			return _class_0.__parent.__init(self, ...) -- 665
		end, -- 665
		__base = _base_0, -- 665
		__name = "Can", -- 665
		__parent = _parent_0 -- 665
	}, { -- 665
		__index = function(cls, name) -- 665
			local val = rawget(_base_0, name) -- 665
			if val == nil then -- 665
				local parent = rawget(cls, "__parent") -- 665
				if parent then -- 665
					return parent[name] -- 665
				end -- 665
			else -- 665
				return val -- 665
			end -- 665
		end, -- 665
		__call = function(cls, ...) -- 665
			local _self_0 = setmetatable({ }, _base_0) -- 665
			cls.__init(_self_0, ...) -- 665
			return _self_0 -- 665
		end -- 665
	}) -- 665
	_base_0.__class = _class_0 -- 665
	if _parent_0.__inherited then -- 665
		_parent_0.__inherited(_parent_0, _class_0) -- 665
	end -- 665
	Can = _class_0 -- 665
end -- 666
local Bug -- 668
do -- 668
	local _class_0 -- 668
	local _parent_0 = Can -- 668
	local _base_0 = { -- 668
		PrintName = "Bug Soup", -- 670
		Model = Model("models/props_junk/food_pile_metalcan2.mdl"), -- 671
		Thirst = -10, -- 672
		Hunger = -20, -- 673
		Despair = 15, -- 674
		Description = "A can full of partially blended bug remains.\nIt's warm and chunky.", -- 676
		Price = 30, -- 678
		TrashClass = "metal/usedcan/usedbug", -- 680
		UseText = { -- 681
			"chokes down bug slurry.", -- 681
			"slurps up some bug juice.", -- 682
			"swigs blended bugs and shudders.", -- 683
			"shoots back a bad protein shake.", -- 684
			"guzzles a roach smoothie." -- 685
		} -- 668
	} -- 668
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 686
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 668
			_base_0[_key_0] = _val_0 -- 668
		end -- 668
	end -- 686
	if _base_0.__index == nil then -- 668
		_base_0.__index = _base_0 -- 668
	end -- 686
	setmetatable(_base_0, _parent_0.__base) -- 668
	_class_0 = setmetatable({ -- 668
		__init = function(self, ...) -- 668
			return _class_0.__parent.__init(self, ...) -- 668
		end, -- 668
		__base = _base_0, -- 668
		__name = "Bug", -- 668
		__parent = _parent_0 -- 668
	}, { -- 668
		__index = function(cls, name) -- 668
			local val = rawget(_base_0, name) -- 668
			if val == nil then -- 668
				local parent = rawget(cls, "__parent") -- 668
				if parent then -- 668
					return parent[name] -- 668
				end -- 668
			else -- 668
				return val -- 668
			end -- 668
		end, -- 668
		__call = function(cls, ...) -- 668
			local _self_0 = setmetatable({ }, _base_0) -- 668
			cls.__init(_self_0, ...) -- 668
			return _self_0 -- 668
		end -- 668
	}) -- 668
	_base_0.__class = _class_0 -- 668
	if _parent_0.__inherited then -- 668
		_parent_0.__inherited(_parent_0, _class_0) -- 668
	end -- 668
	Bug = _class_0 -- 668
end -- 686
local Pink -- 688
do -- 688
	local _class_0 -- 688
	local _parent_0 = Can -- 688
	local _base_0 = { -- 688
		PrintName = "MYME Can", -- 690
		Model = Model("models/props_junk/food_pile_metalcan1.mdl"), -- 691
		Thirst = -5, -- 692
		Hunger = -30, -- 693
		Despair = 5, -- 694
		Description = "A can full of emulsified pink meat.\nIt smells familiar.", -- 696
		Price = 50, -- 698
		TrashClass = "metal/usedcan/usedbug", -- 700
		UseText = { -- 701
			"eats a slab of pink meat.", -- 701
			"chews on rubbery canned meat.", -- 702
			"gulps down a mix of meat and blood." -- 703
		} -- 688
	} -- 688
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 704
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 688
			_base_0[_key_0] = _val_0 -- 688
		end -- 688
	end -- 704
	if _base_0.__index == nil then -- 688
		_base_0.__index = _base_0 -- 688
	end -- 704
	setmetatable(_base_0, _parent_0.__base) -- 688
	_class_0 = setmetatable({ -- 688
		__init = function(self, ...) -- 688
			return _class_0.__parent.__init(self, ...) -- 688
		end, -- 688
		__base = _base_0, -- 688
		__name = "Pink", -- 688
		__parent = _parent_0 -- 688
	}, { -- 688
		__index = function(cls, name) -- 688
			local val = rawget(_base_0, name) -- 688
			if val == nil then -- 688
				local parent = rawget(cls, "__parent") -- 688
				if parent then -- 688
					return parent[name] -- 688
				end -- 688
			else -- 688
				return val -- 688
			end -- 688
		end, -- 688
		__call = function(cls, ...) -- 688
			local _self_0 = setmetatable({ }, _base_0) -- 688
			cls.__init(_self_0, ...) -- 688
			return _self_0 -- 688
		end -- 688
	}) -- 688
	_base_0.__class = _class_0 -- 688
	if _parent_0.__inherited then -- 688
		_parent_0.__inherited(_parent_0, _class_0) -- 688
	end -- 688
	Pink = _class_0 -- 688
end -- 704
local Rat -- 706
do -- 706
	local _class_0 -- 706
	local _parent_0 = Can -- 706
	local _base_0 = { -- 706
		PrintName = "Rat Stew", -- 708
		Model = Model("models/props_junk/food_pile_metalcan1.mdl"), -- 709
		Hunger = -40, -- 710
		Despair = 10, -- 711
		Description = "A can full of stewed rat meat.\nIt's... Beige.", -- 713
		Price = 40, -- 715
		TrashClass = "metal/usedcan/usedbug", -- 717
		UseText = { -- 718
			"bites down on a tough rat chunk.", -- 718
			"chews on grey rat meat.", -- 719
			"slurps up the fuzzy broth." -- 720
		} -- 706
	} -- 706
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 721
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 706
			_base_0[_key_0] = _val_0 -- 706
		end -- 706
	end -- 721
	if _base_0.__index == nil then -- 706
		_base_0.__index = _base_0 -- 706
	end -- 721
	setmetatable(_base_0, _parent_0.__base) -- 706
	_class_0 = setmetatable({ -- 706
		__init = function(self, ...) -- 706
			return _class_0.__parent.__init(self, ...) -- 706
		end, -- 706
		__base = _base_0, -- 706
		__name = "Rat", -- 706
		__parent = _parent_0 -- 706
	}, { -- 706
		__index = function(cls, name) -- 706
			local val = rawget(_base_0, name) -- 706
			if val == nil then -- 706
				local parent = rawget(cls, "__parent") -- 706
				if parent then -- 706
					return parent[name] -- 706
				end -- 706
			else -- 706
				return val -- 706
			end -- 706
		end, -- 706
		__call = function(cls, ...) -- 706
			local _self_0 = setmetatable({ }, _base_0) -- 706
			cls.__init(_self_0, ...) -- 706
			return _self_0 -- 706
		end -- 706
	}) -- 706
	_base_0.__class = _class_0 -- 706
	if _parent_0.__inherited then -- 706
		_parent_0.__inherited(_parent_0, _class_0) -- 706
	end -- 706
	Rat = _class_0 -- 706
	return _class_0 -- 721
end -- 721
