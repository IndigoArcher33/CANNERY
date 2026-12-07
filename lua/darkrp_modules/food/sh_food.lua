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
		Description = "A bottle of refreshingly lukewarm, cloudy green drink.", -- 465
		Price = 80, -- 467
		TrashClass = "trash/plastic/twitchel", -- 469
		UseText = { -- 470
			"necks a bottle of twitchel.", -- 470
			"can't get enough of that green stuff.", -- 471
			"sucks down a bottle of twitchel.", -- 472
			"sips up their twitchel.", -- 473
			"pours twitchel down their throat.", -- 474
			"drinks a bottle of twitchel.", -- 475
			"slurps up a green drink." -- 476
		} -- 457
	} -- 457
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 477
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 457
			_base_0[_key_0] = _val_0 -- 457
		end -- 457
	end -- 477
	if _base_0.__index == nil then -- 457
		_base_0.__index = _base_0 -- 457
	end -- 477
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
end -- 477
local TakeMeds -- 479
do -- 479
	local _class_0 -- 479
	local _parent_0 = SOUND -- 479
	local _base_0 = { -- 479
		sound = (function() -- 480
			local _accum_0 = { } -- 480
			local _len_0 = 1 -- 480
			for i = 1, 3 do -- 480
				_accum_0[_len_0] = "npc/zombie/zombie_pain" .. tostring(i) .. ".wav" -- 480
				_len_0 = _len_0 + 1 -- 480
			end -- 480
			return _accum_0 -- 480
		end)() -- 479
	} -- 479
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 480
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 479
			_base_0[_key_0] = _val_0 -- 479
		end -- 479
	end -- 480
	if _base_0.__index == nil then -- 479
		_base_0.__index = _base_0 -- 479
	end -- 480
	setmetatable(_base_0, _parent_0.__base) -- 479
	_class_0 = setmetatable({ -- 479
		__init = function(self, ...) -- 479
			return _class_0.__parent.__init(self, ...) -- 479
		end, -- 479
		__base = _base_0, -- 479
		__name = "TakeMeds", -- 479
		__parent = _parent_0 -- 479
	}, { -- 479
		__index = function(cls, name) -- 479
			local val = rawget(_base_0, name) -- 479
			if val == nil then -- 479
				local parent = rawget(cls, "__parent") -- 479
				if parent then -- 479
					return parent[name] -- 479
				end -- 479
			else -- 479
				return val -- 479
			end -- 479
		end, -- 479
		__call = function(cls, ...) -- 479
			local _self_0 = setmetatable({ }, _base_0) -- 479
			cls.__init(_self_0, ...) -- 479
			return _self_0 -- 479
		end -- 479
	}) -- 479
	_base_0.__class = _class_0 -- 479
	if _parent_0.__inherited then -- 479
		_parent_0.__inherited(_parent_0, _class_0) -- 479
	end -- 479
	TakeMeds = _class_0 -- 479
end -- 480
local Medicine -- 482
do -- 482
	local _class_0 -- 482
	local _parent_0 = Food -- 482
	local _base_0 = { -- 482
		Sound = "TakeMeds" -- 482
	} -- 482
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 483
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 482
			_base_0[_key_0] = _val_0 -- 482
		end -- 482
	end -- 483
	if _base_0.__index == nil then -- 482
		_base_0.__index = _base_0 -- 482
	end -- 483
	setmetatable(_base_0, _parent_0.__base) -- 482
	_class_0 = setmetatable({ -- 482
		__init = function(self, ...) -- 482
			return _class_0.__parent.__init(self, ...) -- 482
		end, -- 482
		__base = _base_0, -- 482
		__name = "Medicine", -- 482
		__parent = _parent_0 -- 482
	}, { -- 482
		__index = function(cls, name) -- 482
			local val = rawget(_base_0, name) -- 482
			if val == nil then -- 482
				local parent = rawget(cls, "__parent") -- 482
				if parent then -- 482
					return parent[name] -- 482
				end -- 482
			else -- 482
				return val -- 482
			end -- 482
		end, -- 482
		__call = function(cls, ...) -- 482
			local _self_0 = setmetatable({ }, _base_0) -- 482
			cls.__init(_self_0, ...) -- 482
			return _self_0 -- 482
		end -- 482
	}) -- 482
	_base_0.__class = _class_0 -- 482
	if _parent_0.__inherited then -- 482
		_parent_0.__inherited(_parent_0, _class_0) -- 482
	end -- 482
	Medicine = _class_0 -- 482
end -- 483
local Pills -- 485
do -- 485
	local _class_0 -- 485
	local _parent_0 = Medicine -- 485
	local _base_0 = { -- 485
		PrintName = "Pills", -- 487
		Model = Model("models/props_lab/jar01b.mdl"), -- 488
		AddHealth = function(self) -- 488
			return math.random(-15, -30) -- 488
		end, -- 489
		Hunger = function(self) -- 489
			return math.random(30, 50) -- 489
		end, -- 490
		Thirst = function(self) -- 490
			return math.random(30, 60) -- 490
		end, -- 491
		Despair = function(self) -- 491
			return math.random(-60, -100) -- 491
		end, -- 493
		Description = "A white plastic bottle, full of random pills.", -- 495
		Price = 125, -- 497
		TrashClass = "trash/plastic/pills", -- 499
		UseText = { -- 500
			"throws a mess of pills into their mouth.", -- 500
			"consumes the whole contents of a pill bottle.", -- 501
			"devours handfuls of scary-looking pills.", -- 502
			"chokes down some strange pills.", -- 503
			"takes eir medicine, like a good citizen should.", -- 504
			"swallows a mouthful of pills.", -- 505
			"takes an excessive dose of colorful pills.", -- 506
			"tosses back an entire bottle of pills.", -- 507
			"throws back a bottle of mystery pills." -- 508
		} -- 485
	} -- 485
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 509
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 485
			_base_0[_key_0] = _val_0 -- 485
		end -- 485
	end -- 509
	if _base_0.__index == nil then -- 485
		_base_0.__index = _base_0 -- 485
	end -- 509
	setmetatable(_base_0, _parent_0.__base) -- 485
	_class_0 = setmetatable({ -- 485
		__init = function(self, ...) -- 485
			return _class_0.__parent.__init(self, ...) -- 485
		end, -- 485
		__base = _base_0, -- 485
		__name = "Pills", -- 485
		__parent = _parent_0 -- 485
	}, { -- 485
		__index = function(cls, name) -- 485
			local val = rawget(_base_0, name) -- 485
			if val == nil then -- 485
				local parent = rawget(cls, "__parent") -- 485
				if parent then -- 485
					return parent[name] -- 485
				end -- 485
			else -- 485
				return val -- 485
			end -- 485
		end, -- 485
		__call = function(cls, ...) -- 485
			local _self_0 = setmetatable({ }, _base_0) -- 485
			cls.__init(_self_0, ...) -- 485
			return _self_0 -- 485
		end -- 485
	}) -- 485
	_base_0.__class = _class_0 -- 485
	if _parent_0.__inherited then -- 485
		_parent_0.__inherited(_parent_0, _class_0) -- 485
	end -- 485
	Pills = _class_0 -- 485
end -- 509
local TimeGas -- 511
do -- 511
	local _class_0 -- 511
	local _parent_0 = Medicine -- 511
	local _base_0 = { -- 511
		PrintName = "Time Gas", -- 513
		Model = Model("models/props_wasteland/prison_sinkchunk001e.mdl"), -- 514
		Sound = (function() -- 514
			local _accum_0 = { } -- 514
			local _len_0 = 1 -- 514
			for i = 2, 3 do -- 514
				_accum_0[_len_0] = "npc/fast_zombie/idle" .. tostring(i) -- 514
				_len_0 = _len_0 + 1 -- 514
			end -- 514
			return _accum_0 -- 514
		end)(), -- 515
		AddHealth = function(self) -- 515
			return math.random(20, 40) -- 515
		end, -- 516
		Hunger = function(self) -- 516
			return math.random(10, 20) -- 516
		end, -- 517
		Thirst = function(self) -- 517
			return math.random(20, 30) -- 517
		end, -- 518
		Despair = function(self) -- 518
			return math.random(0, 10) -- 518
		end, -- 520
		Description = "An inhaler of time acceleration gas.\nSpeeds up healing, and dying.", -- 522
		Price = 100, -- 524
		TrashClass = "trash/inhaler", -- 526
		UseText = { -- 527
			"breathes in some time gas.", -- 527
			"huffs a healing gas.", -- 528
			"isn't yet tired of the time gas.", -- 529
			"inhales a big cloud of time gas.", -- 530
			"takes a deep breath of time gas.", -- 531
			"drags in a lungful of time gas.", -- 532
			"sniffs up a cloud of time gas.", -- 533
			"huffs time gas from the rusty inhaler." -- 534
		} -- 511
	} -- 511
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 535
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 511
			_base_0[_key_0] = _val_0 -- 511
		end -- 511
	end -- 535
	if _base_0.__index == nil then -- 511
		_base_0.__index = _base_0 -- 511
	end -- 535
	setmetatable(_base_0, _parent_0.__base) -- 511
	_class_0 = setmetatable({ -- 511
		__init = function(self, ...) -- 511
			return _class_0.__parent.__init(self, ...) -- 511
		end, -- 511
		__base = _base_0, -- 511
		__name = "TimeGas", -- 511
		__parent = _parent_0 -- 511
	}, { -- 511
		__index = function(cls, name) -- 511
			local val = rawget(_base_0, name) -- 511
			if val == nil then -- 511
				local parent = rawget(cls, "__parent") -- 511
				if parent then -- 511
					return parent[name] -- 511
				end -- 511
			else -- 511
				return val -- 511
			end -- 511
		end, -- 511
		__call = function(cls, ...) -- 511
			local _self_0 = setmetatable({ }, _base_0) -- 511
			cls.__init(_self_0, ...) -- 511
			return _self_0 -- 511
		end -- 511
	}) -- 511
	_base_0.__class = _class_0 -- 511
	if _parent_0.__inherited then -- 511
		_parent_0.__inherited(_parent_0, _class_0) -- 511
	end -- 511
	TimeGas = _class_0 -- 511
end -- 535
local CleanBandage -- 537
do -- 537
	local _class_0 -- 537
	local _parent_0 = Medicine -- 537
	local _base_0 = { -- 537
		PrintName = "Bleached Bandage", -- 539
		Model = Model("models/props_equipment/surgicaltray_01_bandage.mdl"), -- 540
		Sound = "cannery/equip/clothing3.ogg", -- 541
		AddHealth = function(self) -- 541
			return math.random(10, 30) -- 541
		end, -- 542
		Description = "Closest thing to safe healthcare.\nA surgeon would help more.", -- 544
		Price = 100, -- 546
		UseText = { -- 547
			"wraps a bandage on their wounds.", -- 547
			"heals themself with a bleach-soaked rag.", -- 548
			"attempts to save themself.", -- 549
			"uses a bleached bandage on themself." -- 550
		} -- 537
	} -- 537
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 551
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 537
			_base_0[_key_0] = _val_0 -- 537
		end -- 537
	end -- 551
	if _base_0.__index == nil then -- 537
		_base_0.__index = _base_0 -- 537
	end -- 551
	setmetatable(_base_0, _parent_0.__base) -- 537
	_class_0 = setmetatable({ -- 537
		__init = function(self, ...) -- 537
			return _class_0.__parent.__init(self, ...) -- 537
		end, -- 537
		__base = _base_0, -- 537
		__name = "CleanBandage", -- 537
		__parent = _parent_0 -- 537
	}, { -- 537
		__index = function(cls, name) -- 537
			local val = rawget(_base_0, name) -- 537
			if val == nil then -- 537
				local parent = rawget(cls, "__parent") -- 537
				if parent then -- 537
					return parent[name] -- 537
				end -- 537
			else -- 537
				return val -- 537
			end -- 537
		end, -- 537
		__call = function(cls, ...) -- 537
			local _self_0 = setmetatable({ }, _base_0) -- 537
			cls.__init(_self_0, ...) -- 537
			return _self_0 -- 537
		end -- 537
	}) -- 537
	_base_0.__class = _class_0 -- 537
	if _parent_0.__inherited then -- 537
		_parent_0.__inherited(_parent_0, _class_0) -- 537
	end -- 537
	CleanBandage = _class_0 -- 537
end -- 551
local BoneDust -- 553
do -- 553
	local _class_0 -- 553
	local _parent_0 = Medicine -- 553
	local _base_0 = { -- 553
		PrintName = "Bone Dust", -- 555
		Model = Model("models/props_lab/jar01b.mdl"), -- 556
		Hunger = -1, -- 557
		Thirst = 30, -- 558
		Despair = 15, -- 559
		Description = "Grinded up human bones.\nUsed in remedies.", -- 560
		RotTime = 0, -- 562
		UseText = { -- 563
			"huffs some bone dust.", -- 563
			"sprinkles bone dust on their tongue", -- 564
			"inhales someone's soul." -- 565
		}, -- 568
		Precursor = { -- 569
			chemical = 1 -- 569
		} -- 553
	} -- 553
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 569
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 553
			_base_0[_key_0] = _val_0 -- 553
		end -- 553
	end -- 569
	if _base_0.__index == nil then -- 553
		_base_0.__index = _base_0 -- 553
	end -- 569
	setmetatable(_base_0, _parent_0.__base) -- 553
	_class_0 = setmetatable({ -- 553
		__init = function(self, ...) -- 553
			return _class_0.__parent.__init(self, ...) -- 553
		end, -- 553
		__base = _base_0, -- 553
		__name = "BoneDust", -- 553
		__parent = _parent_0 -- 553
	}, { -- 553
		__index = function(cls, name) -- 553
			local val = rawget(_base_0, name) -- 553
			if val == nil then -- 553
				local parent = rawget(cls, "__parent") -- 553
				if parent then -- 553
					return parent[name] -- 553
				end -- 553
			else -- 553
				return val -- 553
			end -- 553
		end, -- 553
		__call = function(cls, ...) -- 553
			local _self_0 = setmetatable({ }, _base_0) -- 553
			cls.__init(_self_0, ...) -- 553
			return _self_0 -- 553
		end -- 553
	}) -- 553
	_base_0.__class = _class_0 -- 553
	if _parent_0.__inherited then -- 553
		_parent_0.__inherited(_parent_0, _class_0) -- 553
	end -- 553
	BoneDust = _class_0 -- 553
end -- 569
local Mincemeat -- 572
do -- 572
	local _class_0 -- 572
	local _parent_0 = Food -- 572
	local _base_0 = { -- 572
		Sound = Sound("npc/barnacle/barnacle_crunch2.wav"), -- 575
		CanClass = "metal/metalcan", -- 576
		Canned = nil, -- 578
		PhysicsCollide = function(self, data, physobj) -- 578
			_class_0.__parent.__base.PhysicsCollide(self, data, physobj) -- 579
			if CLIENT then -- 580
				return -- 580
			end -- 580
			if not self.Canned then -- 581
				return -- 581
			end -- 581
			local can = data.HitEntity -- 582
			if not (IsValid(can) and can:GetClass() == self.CanClass) then -- 583
				return -- 583
			end -- 583
			if self.Processed or can.Processed then -- 584
				return -- 584
			end -- 584
			self.Processed = true -- 585
			can.Processed = true -- 586
			return timer.Simple(0, function() -- 587
				if not (IsValid(self) and IsValid(can)) then -- 588
					return -- 588
				end -- 588
				local pos = (self:GetPos() + can:GetPos()) / 2 -- 589
				local ang = can:GetAngles() -- 590
				local submitter = self:GetNWEntity("evilrp_submitter", NULL) -- 591
				self:Remove() -- 592
				can:Remove() -- 593
				local canned = ents.Create(self.Canned) -- 594
				if not IsValid(canned) then -- 595
					return -- 595
				end -- 595
				canned:SetPos(pos) -- 597
				canned:SetAngles(ang) -- 598
				canned:Spawn() -- 599
				canned:Activate() -- 600
				if IsValid(submitter) then -- 601
					canned:SetNWEntity("evilrp_submitter", submitter) -- 601
				end -- 601
				canned:EmitSound("physics/metal/metal_canister_impact_hard" .. tostring(math.random(1, 3)) .. ".wav") -- 602
				return hook.Run("EvilRP_FoodCanned", submitter, canned) -- 603
			end) -- 603
		end -- 572
	} -- 572
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 603
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 572
			_base_0[_key_0] = _val_0 -- 572
		end -- 572
	end -- 603
	if _base_0.__index == nil then -- 572
		_base_0.__index = _base_0 -- 572
	end -- 603
	setmetatable(_base_0, _parent_0.__base) -- 572
	_class_0 = setmetatable({ -- 572
		__init = function(self, ...) -- 572
			return _class_0.__parent.__init(self, ...) -- 572
		end, -- 572
		__base = _base_0, -- 572
		__name = "Mincemeat", -- 572
		__parent = _parent_0 -- 572
	}, { -- 572
		__index = function(cls, name) -- 572
			local val = rawget(_base_0, name) -- 572
			if val == nil then -- 572
				local parent = rawget(cls, "__parent") -- 572
				if parent then -- 572
					return parent[name] -- 572
				end -- 572
			else -- 572
				return val -- 572
			end -- 572
		end, -- 572
		__call = function(cls, ...) -- 572
			local _self_0 = setmetatable({ }, _base_0) -- 572
			cls.__init(_self_0, ...) -- 572
			return _self_0 -- 572
		end -- 572
	}) -- 572
	_base_0.__class = _class_0 -- 572
	if _parent_0.__inherited then -- 572
		_parent_0.__inherited(_parent_0, _class_0) -- 572
	end -- 572
	Mincemeat = _class_0 -- 572
end -- 603
local BugGuts -- 605
do -- 605
	local _class_0 -- 605
	local _parent_0 = Mincemeat -- 605
	local _base_0 = { -- 605
		PrintName = "Bug Guts", -- 607
		Model = Model("models/gibs/antlion_gib_medium_1.mdl"), -- 608
		Hunger = -10, -- 609
		Description = "Mashed up bug carcasses.\nReady for canning.", -- 610
		RotTime = 120, -- 612
		Canned = "item/food/can/bug", -- 614
		UseText = { -- 615
			"munches and crunches on a bug guts.", -- 615
			"slurps the blood of a big bug.", -- 616
			"digs around in a some bug guts with their tongue." -- 617
		}, -- 620
		Precursor = { -- 621
			biomass = 1 -- 621
		} -- 605
	} -- 605
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 621
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 605
			_base_0[_key_0] = _val_0 -- 605
		end -- 605
	end -- 621
	if _base_0.__index == nil then -- 605
		_base_0.__index = _base_0 -- 605
	end -- 621
	setmetatable(_base_0, _parent_0.__base) -- 605
	_class_0 = setmetatable({ -- 605
		__init = function(self, ...) -- 605
			return _class_0.__parent.__init(self, ...) -- 605
		end, -- 605
		__base = _base_0, -- 605
		__name = "BugGuts", -- 605
		__parent = _parent_0 -- 605
	}, { -- 605
		__index = function(cls, name) -- 605
			local val = rawget(_base_0, name) -- 605
			if val == nil then -- 605
				local parent = rawget(cls, "__parent") -- 605
				if parent then -- 605
					return parent[name] -- 605
				end -- 605
			else -- 605
				return val -- 605
			end -- 605
		end, -- 605
		__call = function(cls, ...) -- 605
			local _self_0 = setmetatable({ }, _base_0) -- 605
			cls.__init(_self_0, ...) -- 605
			return _self_0 -- 605
		end -- 605
	}) -- 605
	_base_0.__class = _class_0 -- 605
	if _parent_0.__inherited then -- 605
		_parent_0.__inherited(_parent_0, _class_0) -- 605
	end -- 605
	BugGuts = _class_0 -- 605
end -- 621
local PinkSlop -- 623
do -- 623
	local _class_0 -- 623
	local _parent_0 = Mincemeat -- 623
	local _base_0 = { -- 623
		PrintName = "Pink Slop", -- 625
		Model = Model("models/gibs/antlion_gib_medium_1.mdl"), -- 626
		Hunger = -10, -- 627
		Description = "Goopy mystery meat.\nReady for canning.", -- 628
		RotTime = 120, -- 630
		Canned = "item/food/can/pink", -- 632
		UseText = { -- 633
			"slurps down pink slop.", -- 633
			"laps up mystery slop.", -- 634
			"scarfs down a mix of blood and pink meat." -- 635
		}, -- 638
		Precursor = { -- 639
			biomass = 1 -- 639
		} -- 623
	} -- 623
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 639
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 623
			_base_0[_key_0] = _val_0 -- 623
		end -- 623
	end -- 639
	if _base_0.__index == nil then -- 623
		_base_0.__index = _base_0 -- 623
	end -- 639
	setmetatable(_base_0, _parent_0.__base) -- 623
	_class_0 = setmetatable({ -- 623
		__init = function(self, ...) -- 623
			return _class_0.__parent.__init(self, ...) -- 623
		end, -- 623
		__base = _base_0, -- 623
		__name = "PinkSlop", -- 623
		__parent = _parent_0 -- 623
	}, { -- 623
		__index = function(cls, name) -- 623
			local val = rawget(_base_0, name) -- 623
			if val == nil then -- 623
				local parent = rawget(cls, "__parent") -- 623
				if parent then -- 623
					return parent[name] -- 623
				end -- 623
			else -- 623
				return val -- 623
			end -- 623
		end, -- 623
		__call = function(cls, ...) -- 623
			local _self_0 = setmetatable({ }, _base_0) -- 623
			cls.__init(_self_0, ...) -- 623
			return _self_0 -- 623
		end -- 623
	}) -- 623
	_base_0.__class = _class_0 -- 623
	if _parent_0.__inherited then -- 623
		_parent_0.__inherited(_parent_0, _class_0) -- 623
	end -- 623
	PinkSlop = _class_0 -- 623
end -- 639
local RatChunks -- 641
do -- 641
	local _class_0 -- 641
	local _parent_0 = Mincemeat -- 641
	local _base_0 = { -- 641
		PrintName = "Rat Chunks", -- 643
		Model = Model("models/gibs/antlion_gib_medium_1.mdl"), -- 644
		Hunger = -10, -- 645
		Description = "Stringy, mushy rat meat. There's still some fur in there.\nReady for canning.", -- 646
		RotTime = 120, -- 648
		Canned = "item/food/can/rat", -- 650
		UseText = { -- 651
			"chews on raw rat chunks.", -- 651
			"chokes on a fur tuft.", -- 652
			"eats a mix of blood, fur, and rat meat." -- 653
		}, -- 656
		Precursor = { -- 657
			biomass = 1 -- 657
		} -- 641
	} -- 641
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 657
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 641
			_base_0[_key_0] = _val_0 -- 641
		end -- 641
	end -- 657
	if _base_0.__index == nil then -- 641
		_base_0.__index = _base_0 -- 641
	end -- 657
	setmetatable(_base_0, _parent_0.__base) -- 641
	_class_0 = setmetatable({ -- 641
		__init = function(self, ...) -- 641
			return _class_0.__parent.__init(self, ...) -- 641
		end, -- 641
		__base = _base_0, -- 641
		__name = "RatChunks", -- 641
		__parent = _parent_0 -- 641
	}, { -- 641
		__index = function(cls, name) -- 641
			local val = rawget(_base_0, name) -- 641
			if val == nil then -- 641
				local parent = rawget(cls, "__parent") -- 641
				if parent then -- 641
					return parent[name] -- 641
				end -- 641
			else -- 641
				return val -- 641
			end -- 641
		end, -- 641
		__call = function(cls, ...) -- 641
			local _self_0 = setmetatable({ }, _base_0) -- 641
			cls.__init(_self_0, ...) -- 641
			return _self_0 -- 641
		end -- 641
	}) -- 641
	_base_0.__class = _class_0 -- 641
	if _parent_0.__inherited then -- 641
		_parent_0.__inherited(_parent_0, _class_0) -- 641
	end -- 641
	RatChunks = _class_0 -- 641
end -- 657
local Can -- 660
do -- 660
	local _class_0 -- 660
	local _parent_0 = Food -- 660
	local _base_0 = { -- 660
		Sound = "placenta/weapons/club.ogg" -- 660
	} -- 660
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 661
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 660
			_base_0[_key_0] = _val_0 -- 660
		end -- 660
	end -- 661
	if _base_0.__index == nil then -- 660
		_base_0.__index = _base_0 -- 660
	end -- 661
	setmetatable(_base_0, _parent_0.__base) -- 660
	_class_0 = setmetatable({ -- 660
		__init = function(self, ...) -- 660
			return _class_0.__parent.__init(self, ...) -- 660
		end, -- 660
		__base = _base_0, -- 660
		__name = "Can", -- 660
		__parent = _parent_0 -- 660
	}, { -- 660
		__index = function(cls, name) -- 660
			local val = rawget(_base_0, name) -- 660
			if val == nil then -- 660
				local parent = rawget(cls, "__parent") -- 660
				if parent then -- 660
					return parent[name] -- 660
				end -- 660
			else -- 660
				return val -- 660
			end -- 660
		end, -- 660
		__call = function(cls, ...) -- 660
			local _self_0 = setmetatable({ }, _base_0) -- 660
			cls.__init(_self_0, ...) -- 660
			return _self_0 -- 660
		end -- 660
	}) -- 660
	_base_0.__class = _class_0 -- 660
	if _parent_0.__inherited then -- 660
		_parent_0.__inherited(_parent_0, _class_0) -- 660
	end -- 660
	Can = _class_0 -- 660
end -- 661
local Bug -- 663
do -- 663
	local _class_0 -- 663
	local _parent_0 = Can -- 663
	local _base_0 = { -- 663
		PrintName = "Bug Soup", -- 665
		Model = Model("models/props_junk/food_pile_metalcan2.mdl"), -- 666
		Thirst = -10, -- 667
		Hunger = -20, -- 668
		Despair = 15, -- 669
		Description = "A can full of partially blended bug remains.\nIt's warm and chunky.", -- 671
		Price = 30, -- 673
		TrashClass = "metal/usedcan/usedbug", -- 675
		UseText = { -- 676
			"chokes down bug slurry.", -- 676
			"slurps up some bug juice.", -- 677
			"swigs blended bugs and shudders.", -- 678
			"shoots back a bad protein shake.", -- 679
			"guzzles a roach smoothie." -- 680
		} -- 663
	} -- 663
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 681
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 663
			_base_0[_key_0] = _val_0 -- 663
		end -- 663
	end -- 681
	if _base_0.__index == nil then -- 663
		_base_0.__index = _base_0 -- 663
	end -- 681
	setmetatable(_base_0, _parent_0.__base) -- 663
	_class_0 = setmetatable({ -- 663
		__init = function(self, ...) -- 663
			return _class_0.__parent.__init(self, ...) -- 663
		end, -- 663
		__base = _base_0, -- 663
		__name = "Bug", -- 663
		__parent = _parent_0 -- 663
	}, { -- 663
		__index = function(cls, name) -- 663
			local val = rawget(_base_0, name) -- 663
			if val == nil then -- 663
				local parent = rawget(cls, "__parent") -- 663
				if parent then -- 663
					return parent[name] -- 663
				end -- 663
			else -- 663
				return val -- 663
			end -- 663
		end, -- 663
		__call = function(cls, ...) -- 663
			local _self_0 = setmetatable({ }, _base_0) -- 663
			cls.__init(_self_0, ...) -- 663
			return _self_0 -- 663
		end -- 663
	}) -- 663
	_base_0.__class = _class_0 -- 663
	if _parent_0.__inherited then -- 663
		_parent_0.__inherited(_parent_0, _class_0) -- 663
	end -- 663
	Bug = _class_0 -- 663
end -- 681
local Pink -- 683
do -- 683
	local _class_0 -- 683
	local _parent_0 = Can -- 683
	local _base_0 = { -- 683
		PrintName = "MYME Can", -- 685
		Model = Model("models/props_junk/food_pile_metalcan1.mdl"), -- 686
		Thirst = -5, -- 687
		Hunger = -30, -- 688
		Despair = 5, -- 689
		Description = "A can full of emulsified pink meat.\nIt smells familiar.", -- 691
		Price = 50, -- 693
		TrashClass = "metal/usedcan/usedbug", -- 695
		UseText = { -- 696
			"eats a slab of pink meat.", -- 696
			"chews on rubbery canned meat.", -- 697
			"gulps down a mix of meat and blood." -- 698
		} -- 683
	} -- 683
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 699
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 683
			_base_0[_key_0] = _val_0 -- 683
		end -- 683
	end -- 699
	if _base_0.__index == nil then -- 683
		_base_0.__index = _base_0 -- 683
	end -- 699
	setmetatable(_base_0, _parent_0.__base) -- 683
	_class_0 = setmetatable({ -- 683
		__init = function(self, ...) -- 683
			return _class_0.__parent.__init(self, ...) -- 683
		end, -- 683
		__base = _base_0, -- 683
		__name = "Pink", -- 683
		__parent = _parent_0 -- 683
	}, { -- 683
		__index = function(cls, name) -- 683
			local val = rawget(_base_0, name) -- 683
			if val == nil then -- 683
				local parent = rawget(cls, "__parent") -- 683
				if parent then -- 683
					return parent[name] -- 683
				end -- 683
			else -- 683
				return val -- 683
			end -- 683
		end, -- 683
		__call = function(cls, ...) -- 683
			local _self_0 = setmetatable({ }, _base_0) -- 683
			cls.__init(_self_0, ...) -- 683
			return _self_0 -- 683
		end -- 683
	}) -- 683
	_base_0.__class = _class_0 -- 683
	if _parent_0.__inherited then -- 683
		_parent_0.__inherited(_parent_0, _class_0) -- 683
	end -- 683
	Pink = _class_0 -- 683
end -- 699
local Rat -- 701
do -- 701
	local _class_0 -- 701
	local _parent_0 = Can -- 701
	local _base_0 = { -- 701
		PrintName = "Rat Stew", -- 703
		Model = Model("models/props_junk/food_pile_metalcan1.mdl"), -- 704
		Hunger = -40, -- 705
		Despair = 10, -- 706
		Description = "A can full of stewed rat meat.\nIt's... Beige.", -- 708
		Price = 40, -- 710
		TrashClass = "metal/usedcan/usedbug", -- 712
		UseText = { -- 713
			"bites down on a tough rat chunk.", -- 713
			"chews on grey rat meat.", -- 714
			"slurps up the fuzzy broth." -- 715
		} -- 701
	} -- 701
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 716
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 701
			_base_0[_key_0] = _val_0 -- 701
		end -- 701
	end -- 716
	if _base_0.__index == nil then -- 701
		_base_0.__index = _base_0 -- 701
	end -- 716
	setmetatable(_base_0, _parent_0.__base) -- 701
	_class_0 = setmetatable({ -- 701
		__init = function(self, ...) -- 701
			return _class_0.__parent.__init(self, ...) -- 701
		end, -- 701
		__base = _base_0, -- 701
		__name = "Rat", -- 701
		__parent = _parent_0 -- 701
	}, { -- 701
		__index = function(cls, name) -- 701
			local val = rawget(_base_0, name) -- 701
			if val == nil then -- 701
				local parent = rawget(cls, "__parent") -- 701
				if parent then -- 701
					return parent[name] -- 701
				end -- 701
			else -- 701
				return val -- 701
			end -- 701
		end, -- 701
		__call = function(cls, ...) -- 701
			local _self_0 = setmetatable({ }, _base_0) -- 701
			cls.__init(_self_0, ...) -- 701
			return _self_0 -- 701
		end -- 701
	}) -- 701
	_base_0.__class = _class_0 -- 701
	if _parent_0.__inherited then -- 701
		_parent_0.__inherited(_parent_0, _class_0) -- 701
	end -- 701
	Rat = _class_0 -- 701
	return _class_0 -- 716
end -- 716
