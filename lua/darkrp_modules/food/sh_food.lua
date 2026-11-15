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
		Interesting = true, -- 15
		Sound = Sound("npc/barnacle/barnacle_crunch2.wav"), -- 17
		Hunger = 0, -- 18
		Thirst = 0, -- 19
		Despair = 0, -- 20
		HealthAdd = 0, -- 22
		RotTime = 0, -- 24
		Eat = function(self, ply) -- 24
			if CLIENT then -- 25
				return -- 25
			end -- 25
			local amt -- 26
			if self.Hunger then -- 27
				amt = self.Hunger -- 28
				if isfunction(amt) then -- 29
					amt = amt() -- 29
				end -- 29
				ply:AddHunger(amt) -- 30
			end -- 27
			if self.Thirst then -- 31
				amt = self.Thirst -- 32
				if isfunction(amt) then -- 33
					amt = amt() -- 33
				end -- 33
				ply:AddThirst(amt) -- 34
			end -- 31
			if self.Despair then -- 35
				amt = self.Despair -- 36
				if isfunction(amt) then -- 37
					amt = amt() -- 37
				end -- 37
				ply:AddDespair(amt) -- 38
			end -- 35
			if self.HealthAdd then -- 39
				amt = self.HealthAdd -- 40
				if isfunction(amt) then -- 41
					amt = amt() -- 41
				end -- 41
				if amt > 0 then -- 42
					ply:SetHealth(math.min(ply:Health() + amt, ply:GetMaxHealth())) -- 43
				elseif amt < 0 then -- 44
					ply:TakeDamage(-amt) -- 45
				end -- 42
			end -- 39
			if not self.PersistAfterEat then -- 48
				return self:Trash() -- 48
			end -- 48
		end, -- 50
		OnUseFinish = function(self, ply) -- 50
			_class_0.__parent.__base.OnUseFinish(self, ply) -- 51
			return self:Eat(ply) -- 52
		end, -- 54
		OnSpawned = function(self) -- 54
			_class_0.__parent.__base.OnSpawned(self) -- 55
			self:SetRotten(false) -- 56
			if self.RotTime > 0 then -- 57
				self.RotsIn = CurTime() + self.RotTime -- 57
			end -- 57
			return -- 58
		end, -- 60
		Think = function(self) -- 60
			_class_0.__parent.__base.Think(self) -- 61
			if CLIENT then -- 62
				return -- 62
			end -- 62
			if self.RotsIn and (not self:GetRotten()) and self.RotsIn < CurTime() then -- 63
				return self:Rot() -- 63
			end -- 63
		end, -- 65
		Rot = function(self) -- 65
			self:SetRotten(true) -- 66
			self:SetColor(Color(100, 0, 150)) -- 67
			return self:EmitSound("FoodRot") -- 68
		end -- 5
	} -- 5
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 68
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 5
			_base_0[_key_0] = _val_0 -- 5
		end -- 5
	end -- 68
	if _base_0.__index == nil then -- 5
		_base_0.__index = _base_0 -- 5
	end -- 68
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
end -- 68
local Ambrosia -- 70
do -- 70
	local _class_0 -- 70
	local _parent_0 = Food -- 70
	local _base_0 = { -- 70
		PrintName = "Ambrosia", -- 72
		Model = Model("models/props_lab/cactus.mdl"), -- 73
		Hunger = -100, -- 74
		Thirst = -100, -- 75
		Despair = -100, -- 76
		HealthAdd = 100, -- 77
		Description = "A food made for gods.", -- 78
		RotTime = 0, -- 80
		UseText = { -- 81
			"indulges in some ambrosia." -- 81
		}, -- 84
		Precursor = { -- 85
			biomass = 20, -- 85
			wood = 20, -- 86
			metal = 20, -- 87
			polymer = 20 -- 88
		}, -- 90
		Eat = function(self, ply) -- 90
			_class_0.__parent.__base.Eat(self, ply) -- 91
			if CLIENT then -- 92
				return -- 92
			end -- 92
			return ply:AddStemCells(5) -- 93
		end -- 70
	} -- 70
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 93
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 70
			_base_0[_key_0] = _val_0 -- 70
		end -- 70
	end -- 93
	if _base_0.__index == nil then -- 70
		_base_0.__index = _base_0 -- 70
	end -- 93
	setmetatable(_base_0, _parent_0.__base) -- 70
	_class_0 = setmetatable({ -- 70
		__init = function(self, ...) -- 70
			return _class_0.__parent.__init(self, ...) -- 70
		end, -- 70
		__base = _base_0, -- 70
		__name = "Ambrosia", -- 70
		__parent = _parent_0 -- 70
	}, { -- 70
		__index = function(cls, name) -- 70
			local val = rawget(_base_0, name) -- 70
			if val == nil then -- 70
				local parent = rawget(cls, "__parent") -- 70
				if parent then -- 70
					return parent[name] -- 70
				end -- 70
			else -- 70
				return val -- 70
			end -- 70
		end, -- 70
		__call = function(cls, ...) -- 70
			local _self_0 = setmetatable({ }, _base_0) -- 70
			cls.__init(_self_0, ...) -- 70
			return _self_0 -- 70
		end -- 70
	}) -- 70
	_base_0.__class = _class_0 -- 70
	if _parent_0.__inherited then -- 70
		_parent_0.__inherited(_parent_0, _class_0) -- 70
	end -- 70
	Ambrosia = _class_0 -- 70
end -- 93
local SlopSkull -- 95
do -- 95
	local _class_0 -- 95
	local _parent_0 = Food -- 95
	local _base_0 = { -- 95
		PrintName = "Slop Skull", -- 97
		Model = Model("models/gibs/antlion_gib_large_2.mdl"), -- 98
		Hunger = -5, -- 99
		Despair = 10, -- 100
		Description = "A bloody, festering bug skull skull.\nHow did it get this big?", -- 101
		RotTime = 120, -- 103
		UseText = { -- 104
			"munches and crunches on a slop skull.", -- 104
			"slurps the brain matter out of a slop skull.", -- 105
			"digs around in a slop skull with their tongue.", -- 106
			"ravenously consumes a slop skull.", -- 107
			"gets pink sludge everywhere while eating a slop skull.", -- 108
			"scours a slop skull for brainmeat.", -- 109
			"cracks open a slop skull and slurps the brains out." -- 110
		}, -- 113
		Precursor = { -- 114
			biomass = 1 -- 114
		}, -- 115
		Mince = { -- 116
			result = "item/food/mincemeat/bugguts", -- 116
			grinds = 6 -- 117
		} -- 95
	} -- 95
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 117
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 95
			_base_0[_key_0] = _val_0 -- 95
		end -- 95
	end -- 117
	if _base_0.__index == nil then -- 95
		_base_0.__index = _base_0 -- 95
	end -- 117
	setmetatable(_base_0, _parent_0.__base) -- 95
	_class_0 = setmetatable({ -- 95
		__init = function(self, ...) -- 95
			return _class_0.__parent.__init(self, ...) -- 95
		end, -- 95
		__base = _base_0, -- 95
		__name = "SlopSkull", -- 95
		__parent = _parent_0 -- 95
	}, { -- 95
		__index = function(cls, name) -- 95
			local val = rawget(_base_0, name) -- 95
			if val == nil then -- 95
				local parent = rawget(cls, "__parent") -- 95
				if parent then -- 95
					return parent[name] -- 95
				end -- 95
			else -- 95
				return val -- 95
			end -- 95
		end, -- 95
		__call = function(cls, ...) -- 95
			local _self_0 = setmetatable({ }, _base_0) -- 95
			cls.__init(_self_0, ...) -- 95
			return _self_0 -- 95
		end -- 95
	}) -- 95
	_base_0.__class = _class_0 -- 95
	if _parent_0.__inherited then -- 95
		_parent_0.__inherited(_parent_0, _class_0) -- 95
	end -- 95
	SlopSkull = _class_0 -- 95
end -- 117
local RatMeat -- 119
do -- 119
	local _class_0 -- 119
	local _parent_0 = Food -- 119
	local _base_0 = { -- 119
		PrintName = "Rat Meat", -- 121
		Model = Model("models/gibs/antlion_gib_large_2.mdl"), -- 122
		Hunger = -10, -- 123
		Despair = 15, -- 124
		Description = "A piece of flesh, cut from a rat carcass.\nYou can still hear the squeaks.", -- 125
		RotTime = 120, -- 127
		UseText = { -- 128
			"munches and crunches on a rat.", -- 128
			"slurps the brain matter out of a rat." -- 129
		}, -- 132
		Precursor = { -- 133
			biomass = 1 -- 133
		}, -- 134
		Mince = { -- 135
			result = "item/food/mincemeat/ratchunks", -- 135
			grinds = 8 -- 136
		} -- 119
	} -- 119
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 136
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 119
			_base_0[_key_0] = _val_0 -- 119
		end -- 119
	end -- 136
	if _base_0.__index == nil then -- 119
		_base_0.__index = _base_0 -- 119
	end -- 136
	setmetatable(_base_0, _parent_0.__base) -- 119
	_class_0 = setmetatable({ -- 119
		__init = function(self, ...) -- 119
			return _class_0.__parent.__init(self, ...) -- 119
		end, -- 119
		__base = _base_0, -- 119
		__name = "RatMeat", -- 119
		__parent = _parent_0 -- 119
	}, { -- 119
		__index = function(cls, name) -- 119
			local val = rawget(_base_0, name) -- 119
			if val == nil then -- 119
				local parent = rawget(cls, "__parent") -- 119
				if parent then -- 119
					return parent[name] -- 119
				end -- 119
			else -- 119
				return val -- 119
			end -- 119
		end, -- 119
		__call = function(cls, ...) -- 119
			local _self_0 = setmetatable({ }, _base_0) -- 119
			cls.__init(_self_0, ...) -- 119
			return _self_0 -- 119
		end -- 119
	}) -- 119
	_base_0.__class = _class_0 -- 119
	if _parent_0.__inherited then -- 119
		_parent_0.__inherited(_parent_0, _class_0) -- 119
	end -- 119
	RatMeat = _class_0 -- 119
end -- 136
local MysteryMeat -- 138
do -- 138
	local _class_0 -- 138
	local _parent_0 = Food -- 138
	local _base_0 = { -- 138
		PrintName = "Mystery Meat", -- 140
		Model = Model("models/gibs/antlion_gib_large_2.mdl"), -- 141
		Hunger = -15, -- 142
		Despair = 25, -- 143
		Description = "A slab of pink, bloody meat.\nIt's no mystery where it came from.", -- 144
		RotTime = 120, -- 146
		UseText = { -- 147
			"munches and crunches on mystery meat.", -- 147
			"slurps the blood and eats the flesh." -- 148
		}, -- 151
		Precursor = { -- 152
			biomass = 1 -- 152
		}, -- 153
		Mince = { -- 154
			result = "item/food/mincemeat/pinkslop", -- 154
			grinds = 10 -- 155
		} -- 138
	} -- 138
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 155
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 138
			_base_0[_key_0] = _val_0 -- 138
		end -- 138
	end -- 155
	if _base_0.__index == nil then -- 138
		_base_0.__index = _base_0 -- 138
	end -- 155
	setmetatable(_base_0, _parent_0.__base) -- 138
	_class_0 = setmetatable({ -- 138
		__init = function(self, ...) -- 138
			return _class_0.__parent.__init(self, ...) -- 138
		end, -- 138
		__base = _base_0, -- 138
		__name = "MysteryMeat", -- 138
		__parent = _parent_0 -- 138
	}, { -- 138
		__index = function(cls, name) -- 138
			local val = rawget(_base_0, name) -- 138
			if val == nil then -- 138
				local parent = rawget(cls, "__parent") -- 138
				if parent then -- 138
					return parent[name] -- 138
				end -- 138
			else -- 138
				return val -- 138
			end -- 138
		end, -- 138
		__call = function(cls, ...) -- 138
			local _self_0 = setmetatable({ }, _base_0) -- 138
			cls.__init(_self_0, ...) -- 138
			return _self_0 -- 138
		end -- 138
	}) -- 138
	_base_0.__class = _class_0 -- 138
	if _parent_0.__inherited then -- 138
		_parent_0.__inherited(_parent_0, _class_0) -- 138
	end -- 138
	MysteryMeat = _class_0 -- 138
end -- 155
local Paper -- 157
do -- 157
	local _class_0 -- 157
	local _parent_0 = Food -- 157
	local _base_0 = { -- 157
		PrintName = "Paper", -- 159
		Model = Model("models/props_lab/papersheet001a.mdl"), -- 160
		Hunger = -7, -- 161
		Thirst = 10, -- 162
		Description = "A dirty scrap of used paper.\nThe writing is too faint to make out.", -- 164
		UseText = { -- 165
			"chokes down a sheet of paper.", -- 165
			"tears up and eats a sheet of paper.", -- 166
			"chews the paper into a stiff pulp and swallows.", -- 167
			"struggles to swallow a dry sheet of paper.", -- 168
			"eats paper.", -- 169
			"crumples up some paper and struggles to chew it.", -- 170
			"munches on a piece of paper." -- 171
		} -- 157
	} -- 157
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 172
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 157
			_base_0[_key_0] = _val_0 -- 157
		end -- 157
	end -- 172
	if _base_0.__index == nil then -- 157
		_base_0.__index = _base_0 -- 157
	end -- 172
	setmetatable(_base_0, _parent_0.__base) -- 157
	_class_0 = setmetatable({ -- 157
		__init = function(self, ...) -- 157
			return _class_0.__parent.__init(self, ...) -- 157
		end, -- 157
		__base = _base_0, -- 157
		__name = "Paper", -- 157
		__parent = _parent_0 -- 157
	}, { -- 157
		__index = function(cls, name) -- 157
			local val = rawget(_base_0, name) -- 157
			if val == nil then -- 157
				local parent = rawget(cls, "__parent") -- 157
				if parent then -- 157
					return parent[name] -- 157
				end -- 157
			else -- 157
				return val -- 157
			end -- 157
		end, -- 157
		__call = function(cls, ...) -- 157
			local _self_0 = setmetatable({ }, _base_0) -- 157
			cls.__init(_self_0, ...) -- 157
			return _self_0 -- 157
		end -- 157
	}) -- 157
	_base_0.__class = _class_0 -- 157
	if _parent_0.__inherited then -- 157
		_parent_0.__inherited(_parent_0, _class_0) -- 157
	end -- 157
	Paper = _class_0 -- 157
end -- 172
local RibBone -- 174
do -- 174
	local _class_0 -- 174
	local _parent_0 = Food -- 174
	local _base_0 = { -- 174
		PrintName = "Dry Rib", -- 176
		Model = Model("models/Gibs/hgibs_rib.mdl"), -- 177
		Hunger = -8, -- 178
		HealthAdd = -7, -- 179
		RotTime = 240, -- 180
		Description = "A lone human rib.\nYou could chew the marrow out, but it'd probably hurt.", -- 182
		UseText = { -- 183
			"breaks a tooth chewing on a rib bone.", -- 183
			"sucks marrow and bone shards from the rib.", -- 184
			"cuts up their throat eating a rib bone.", -- 185
			"bleeds from the mouth as they eat a rib bone.", -- 186
			"eats a bone, like a vulture.", -- 187
			"chokes on the broken points of a rib bone." -- 188
		}, -- 191
		Precursor = { -- 192
			biomass = 1 -- 192
		}, -- 194
		Mince = { -- 195
			result = "item/food/medicine/bonedust" -- 195
		} -- 174
	} -- 174
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 195
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 174
			_base_0[_key_0] = _val_0 -- 174
		end -- 174
	end -- 195
	if _base_0.__index == nil then -- 174
		_base_0.__index = _base_0 -- 174
	end -- 195
	setmetatable(_base_0, _parent_0.__base) -- 174
	_class_0 = setmetatable({ -- 174
		__init = function(self, ...) -- 174
			return _class_0.__parent.__init(self, ...) -- 174
		end, -- 174
		__base = _base_0, -- 174
		__name = "RibBone", -- 174
		__parent = _parent_0 -- 174
	}, { -- 174
		__index = function(cls, name) -- 174
			local val = rawget(_base_0, name) -- 174
			if val == nil then -- 174
				local parent = rawget(cls, "__parent") -- 174
				if parent then -- 174
					return parent[name] -- 174
				end -- 174
			else -- 174
				return val -- 174
			end -- 174
		end, -- 174
		__call = function(cls, ...) -- 174
			local _self_0 = setmetatable({ }, _base_0) -- 174
			cls.__init(_self_0, ...) -- 174
			return _self_0 -- 174
		end -- 174
	}) -- 174
	_base_0.__class = _class_0 -- 174
	if _parent_0.__inherited then -- 174
		_parent_0.__inherited(_parent_0, _class_0) -- 174
	end -- 174
	RibBone = _class_0 -- 174
end -- 195
local Skin -- 197
do -- 197
	local _class_0 -- 197
	local _parent_0 = Food -- 197
	local _base_0 = { -- 197
		PrintName = "Skin", -- 199
		Description = "A greasy patch of some kind of hide.\nIt would probably taste nasty.", -- 200
		Model = Model("models/gibs/antlion_gib_small_2.mdl"), -- 201
		HealthAdd = function(self) -- 201
			return math.random(10, 20) -- 201
		end -- 197
	} -- 197
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 201
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 197
			_base_0[_key_0] = _val_0 -- 197
		end -- 197
	end -- 201
	if _base_0.__index == nil then -- 197
		_base_0.__index = _base_0 -- 197
	end -- 201
	setmetatable(_base_0, _parent_0.__base) -- 197
	_class_0 = setmetatable({ -- 197
		__init = function(self, ...) -- 197
			return _class_0.__parent.__init(self, ...) -- 197
		end, -- 197
		__base = _base_0, -- 197
		__name = "Skin", -- 197
		__parent = _parent_0 -- 197
	}, { -- 197
		__index = function(cls, name) -- 197
			local val = rawget(_base_0, name) -- 197
			if val == nil then -- 197
				local parent = rawget(cls, "__parent") -- 197
				if parent then -- 197
					return parent[name] -- 197
				end -- 197
			else -- 197
				return val -- 197
			end -- 197
		end, -- 197
		__call = function(cls, ...) -- 197
			local _self_0 = setmetatable({ }, _base_0) -- 197
			cls.__init(_self_0, ...) -- 197
			return _self_0 -- 197
		end -- 197
	}) -- 197
	_base_0.__class = _class_0 -- 197
	if _parent_0.__inherited then -- 197
		_parent_0.__inherited(_parent_0, _class_0) -- 197
	end -- 197
	Skin = _class_0 -- 197
end -- 201
local Abortion -- 203
do -- 203
	local _class_0 -- 203
	local _parent_0 = Food -- 203
	local _base_0 = { -- 203
		PrintName = "Abortion", -- 205
		Model = Model("models/props_c17/doll01.mdl"), -- 206
		Hunger = -23, -- 207
		Thirst = -20, -- 208
		HealthAdd = 20, -- 209
		RotTime = 240, -- 210
		Description = "An artificial baby that never got the chance to be born.\nDelicious.", -- 212
		UseText = { -- 213
			"eats a baby.", -- 213
			"rips apart an abortion and eats the pieces.", -- 214
			"bites the head off an abortion and swallows the rest.", -- 215
			"chews an abortion into pink paste.", -- 216
			"tears chunks off an abortion until it's all gone.", -- 217
			"eats an abortion, baby blood dribbling down their neck.", -- 218
			"eats an abortion legs-first." -- 219
		}, -- 222
		Eat = function(self, ply) -- 222
			_class_0.__parent.__base.Eat(self, ply) -- 223
			if CLIENT then -- 224
				return -- 224
			end -- 224
			return ply:AddStemCells(1) -- 225
		end -- 203
	} -- 203
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 225
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 203
			_base_0[_key_0] = _val_0 -- 203
		end -- 203
	end -- 225
	if _base_0.__index == nil then -- 203
		_base_0.__index = _base_0 -- 203
	end -- 225
	setmetatable(_base_0, _parent_0.__base) -- 203
	_class_0 = setmetatable({ -- 203
		__init = function(self, ...) -- 203
			return _class_0.__parent.__init(self, ...) -- 203
		end, -- 203
		__base = _base_0, -- 203
		__name = "Abortion", -- 203
		__parent = _parent_0 -- 203
	}, { -- 203
		__index = function(cls, name) -- 203
			local val = rawget(_base_0, name) -- 203
			if val == nil then -- 203
				local parent = rawget(cls, "__parent") -- 203
				if parent then -- 203
					return parent[name] -- 203
				end -- 203
			else -- 203
				return val -- 203
			end -- 203
		end, -- 203
		__call = function(cls, ...) -- 203
			local _self_0 = setmetatable({ }, _base_0) -- 203
			cls.__init(_self_0, ...) -- 203
			return _self_0 -- 203
		end -- 203
	}) -- 203
	_base_0.__class = _class_0 -- 203
	if _parent_0.__inherited then -- 203
		_parent_0.__inherited(_parent_0, _class_0) -- 203
	end -- 203
	Abortion = _class_0 -- 203
end -- 225
local LiveBaby -- 227
do -- 227
	local _class_0 -- 227
	local _parent_0 = Food -- 227
	local _base_0 = { -- 227
		PrintName = "Live baby", -- 229
		Model = Model("models/props_c17/doll01.mdl"), -- 230
		Hunger = -52, -- 231
		Thirst = -47, -- 232
		HealthAdd = 40, -- 233
		RotTime = 480, -- 234
		Description = "An artifical baby, born paralyzed below the eyes.\nIt will know nothing but fear and pain.", -- 236
		UseText = { -- 237
			"eats a living infant.", -- 237
			"chews the head off a live baby and drinks its blood.", -- 238
			"eats a baby alive.", -- 239
			"eats a live baby and tastes its tears.", -- 240
			"rips apart a living baby and eats the pieces.", -- 241
			"tears open a live baby and feeds on its entrails.", -- 242
			"eats a live baby as it cries silently." -- 243
		} -- 227
	} -- 227
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 244
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 227
			_base_0[_key_0] = _val_0 -- 227
		end -- 227
	end -- 244
	if _base_0.__index == nil then -- 227
		_base_0.__index = _base_0 -- 227
	end -- 244
	setmetatable(_base_0, _parent_0.__base) -- 227
	_class_0 = setmetatable({ -- 227
		__init = function(self, ...) -- 227
			return _class_0.__parent.__init(self, ...) -- 227
		end, -- 227
		__base = _base_0, -- 227
		__name = "LiveBaby", -- 227
		__parent = _parent_0 -- 227
	}, { -- 227
		__index = function(cls, name) -- 227
			local val = rawget(_base_0, name) -- 227
			if val == nil then -- 227
				local parent = rawget(cls, "__parent") -- 227
				if parent then -- 227
					return parent[name] -- 227
				end -- 227
			else -- 227
				return val -- 227
			end -- 227
		end, -- 227
		__call = function(cls, ...) -- 227
			local _self_0 = setmetatable({ }, _base_0) -- 227
			cls.__init(_self_0, ...) -- 227
			return _self_0 -- 227
		end -- 227
	}) -- 227
	_base_0.__class = _class_0 -- 227
	if _parent_0.__inherited then -- 227
		_parent_0.__inherited(_parent_0, _class_0) -- 227
	end -- 227
	LiveBaby = _class_0 -- 227
end -- 244
local SoyLoaf -- 246
do -- 246
	local _class_0 -- 246
	local _parent_0 = Food -- 246
	local _base_0 = { -- 246
		PrintName = "Soylent Loaf", -- 248
		Model = Model("models/leakgibs/antlion_gib_small_3.mdl"), -- 249
		Hunger = -15, -- 250
		Thirst = 3, -- 251
		Despair = 5, -- 252
		Description = "A chewy loaf of dried Long Pig byproducts.\nLoathsome food, but it'll keep for a century.", -- 254
		Price = 20, -- 256
		UseText = { -- 257
			"gnaws at a soylent loaf.", -- 257
			"chokes down a soylent loaf.", -- 258
			"struggles to eat a soylent loaf.", -- 259
			"chomps on a loaf of mummified meat.", -- 260
			"grinds their teeth on a soylent loaf.", -- 261
			"chews off a chunk from a soylent loaf.", -- 262
			"eats some soylent, like a good citizen should." -- 263
		} -- 246
	} -- 246
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 264
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 246
			_base_0[_key_0] = _val_0 -- 246
		end -- 246
	end -- 264
	if _base_0.__index == nil then -- 246
		_base_0.__index = _base_0 -- 246
	end -- 264
	setmetatable(_base_0, _parent_0.__base) -- 246
	_class_0 = setmetatable({ -- 246
		__init = function(self, ...) -- 246
			return _class_0.__parent.__init(self, ...) -- 246
		end, -- 246
		__base = _base_0, -- 246
		__name = "SoyLoaf", -- 246
		__parent = _parent_0 -- 246
	}, { -- 246
		__index = function(cls, name) -- 246
			local val = rawget(_base_0, name) -- 246
			if val == nil then -- 246
				local parent = rawget(cls, "__parent") -- 246
				if parent then -- 246
					return parent[name] -- 246
				end -- 246
			else -- 246
				return val -- 246
			end -- 246
		end, -- 246
		__call = function(cls, ...) -- 246
			local _self_0 = setmetatable({ }, _base_0) -- 246
			cls.__init(_self_0, ...) -- 246
			return _self_0 -- 246
		end -- 246
	}) -- 246
	_base_0.__class = _class_0 -- 246
	if _parent_0.__inherited then -- 246
		_parent_0.__inherited(_parent_0, _class_0) -- 246
	end -- 246
	SoyLoaf = _class_0 -- 246
end -- 264
local Boot -- 266
do -- 266
	local _class_0 -- 266
	local _parent_0 = Food -- 266
	local _base_0 = { -- 266
		PrintName = "Boot", -- 268
		Model = Model("models/props_junk/Shoe001a.mdl"), -- 269
		AddHealth = -4, -- 270
		Hunger = -5, -- 271
		Thirst = 40, -- 272
		Despair = 40, -- 273
		Description = "A dirty old boot, nearly fallen apart.", -- 275
		UseText = { -- 276
			"chews on a nasty boot!", -- 276
			"chokes on an old boot.", -- 277
			"gnaws a boot to shreds.", -- 278
			"shoves a boot in their mouth!", -- 279
			"eats a rotten leather boot.", -- 280
			"devours a dirty old boot!", -- 281
			"eats a boot." -- 282
		} -- 266
	} -- 266
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 283
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 266
			_base_0[_key_0] = _val_0 -- 266
		end -- 266
	end -- 283
	if _base_0.__index == nil then -- 266
		_base_0.__index = _base_0 -- 266
	end -- 283
	setmetatable(_base_0, _parent_0.__base) -- 266
	_class_0 = setmetatable({ -- 266
		__init = function(self, ...) -- 266
			return _class_0.__parent.__init(self, ...) -- 266
		end, -- 266
		__base = _base_0, -- 266
		__name = "Boot", -- 266
		__parent = _parent_0 -- 266
	}, { -- 266
		__index = function(cls, name) -- 266
			local val = rawget(_base_0, name) -- 266
			if val == nil then -- 266
				local parent = rawget(cls, "__parent") -- 266
				if parent then -- 266
					return parent[name] -- 266
				end -- 266
			else -- 266
				return val -- 266
			end -- 266
		end, -- 266
		__call = function(cls, ...) -- 266
			local _self_0 = setmetatable({ }, _base_0) -- 266
			cls.__init(_self_0, ...) -- 266
			return _self_0 -- 266
		end -- 266
	}) -- 266
	_base_0.__class = _class_0 -- 266
	if _parent_0.__inherited then -- 266
		_parent_0.__inherited(_parent_0, _class_0) -- 266
	end -- 266
	Boot = _class_0 -- 266
end -- 283
local MoldMelon -- 285
do -- 285
	local _class_0 -- 285
	local _parent_0 = Food -- 285
	local _base_0 = { -- 285
		PrintName = "Mold Melon", -- 287
		Model = Model("models/gibs/antlionegg01_chunk01c.mdl"), -- 288
		AddHealth = 5, -- 289
		Hunger = function(self) -- 289
			return math.random(-10, -18) -- 289
		end, -- 290
		Description = "A pithy husk of fruit, fully colonized by white mold.", -- 292
		Price = 25, -- 294
		UseText = { -- 295
			"eats a moldy melon.", -- 295
			"devours a moldy chunk of melon.", -- 296
			"munches on a mold melon.", -- 297
			"feasts on a fungus fruit.", -- 298
			"tears into some mold melon.", -- 299
			"crunches up a mold melon.", -- 300
			"chows down on a mold melon." -- 301
		} -- 285
	} -- 285
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 302
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 285
			_base_0[_key_0] = _val_0 -- 285
		end -- 285
	end -- 302
	if _base_0.__index == nil then -- 285
		_base_0.__index = _base_0 -- 285
	end -- 302
	setmetatable(_base_0, _parent_0.__base) -- 285
	_class_0 = setmetatable({ -- 285
		__init = function(self, ...) -- 285
			return _class_0.__parent.__init(self, ...) -- 285
		end, -- 285
		__base = _base_0, -- 285
		__name = "MoldMelon", -- 285
		__parent = _parent_0 -- 285
	}, { -- 285
		__index = function(cls, name) -- 285
			local val = rawget(_base_0, name) -- 285
			if val == nil then -- 285
				local parent = rawget(cls, "__parent") -- 285
				if parent then -- 285
					return parent[name] -- 285
				end -- 285
			else -- 285
				return val -- 285
			end -- 285
		end, -- 285
		__call = function(cls, ...) -- 285
			local _self_0 = setmetatable({ }, _base_0) -- 285
			cls.__init(_self_0, ...) -- 285
			return _self_0 -- 285
		end -- 285
	}) -- 285
	_base_0.__class = _class_0 -- 285
	if _parent_0.__inherited then -- 285
		_parent_0.__inherited(_parent_0, _class_0) -- 285
	end -- 285
	MoldMelon = _class_0 -- 285
end -- 302
local DrinkFluid -- 304
do -- 304
	local _class_0 -- 304
	local _parent_0 = SOUND -- 304
	local _base_0 = { -- 304
		sound = (function() -- 305
			local _accum_0 = { } -- 305
			local _len_0 = 1 -- 305
			for i = 1, 2 do -- 305
				_accum_0[_len_0] = "npc/barnacle/barnacle_gulp" .. tostring(i) .. ".wav" -- 305
				_len_0 = _len_0 + 1 -- 305
			end -- 305
			return _accum_0 -- 305
		end)(), -- 306
		level = SNDLVL_65DB -- 304
	} -- 304
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 306
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 304
			_base_0[_key_0] = _val_0 -- 304
		end -- 304
	end -- 306
	if _base_0.__index == nil then -- 304
		_base_0.__index = _base_0 -- 304
	end -- 306
	setmetatable(_base_0, _parent_0.__base) -- 304
	_class_0 = setmetatable({ -- 304
		__init = function(self, ...) -- 304
			return _class_0.__parent.__init(self, ...) -- 304
		end, -- 304
		__base = _base_0, -- 304
		__name = "DrinkFluid", -- 304
		__parent = _parent_0 -- 304
	}, { -- 304
		__index = function(cls, name) -- 304
			local val = rawget(_base_0, name) -- 304
			if val == nil then -- 304
				local parent = rawget(cls, "__parent") -- 304
				if parent then -- 304
					return parent[name] -- 304
				end -- 304
			else -- 304
				return val -- 304
			end -- 304
		end, -- 304
		__call = function(cls, ...) -- 304
			local _self_0 = setmetatable({ }, _base_0) -- 304
			cls.__init(_self_0, ...) -- 304
			return _self_0 -- 304
		end -- 304
	}) -- 304
	_base_0.__class = _class_0 -- 304
	if _parent_0.__inherited then -- 304
		_parent_0.__inherited(_parent_0, _class_0) -- 304
	end -- 304
	DrinkFluid = _class_0 -- 304
end -- 306
local Drink -- 308
do -- 308
	local _class_0 -- 308
	local _parent_0 = Food -- 308
	local _base_0 = { -- 308
		Sound = "DrinkFluid" -- 308
	} -- 308
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 309
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 308
			_base_0[_key_0] = _val_0 -- 308
		end -- 308
	end -- 309
	if _base_0.__index == nil then -- 308
		_base_0.__index = _base_0 -- 308
	end -- 309
	setmetatable(_base_0, _parent_0.__base) -- 308
	_class_0 = setmetatable({ -- 308
		__init = function(self, ...) -- 308
			return _class_0.__parent.__init(self, ...) -- 308
		end, -- 308
		__base = _base_0, -- 308
		__name = "Drink", -- 308
		__parent = _parent_0 -- 308
	}, { -- 308
		__index = function(cls, name) -- 308
			local val = rawget(_base_0, name) -- 308
			if val == nil then -- 308
				local parent = rawget(cls, "__parent") -- 308
				if parent then -- 308
					return parent[name] -- 308
				end -- 308
			else -- 308
				return val -- 308
			end -- 308
		end, -- 308
		__call = function(cls, ...) -- 308
			local _self_0 = setmetatable({ }, _base_0) -- 308
			cls.__init(_self_0, ...) -- 308
			return _self_0 -- 308
		end -- 308
	}) -- 308
	_base_0.__class = _class_0 -- 308
	if _parent_0.__inherited then -- 308
		_parent_0.__inherited(_parent_0, _class_0) -- 308
	end -- 308
	Drink = _class_0 -- 308
end -- 309
local FearBeer -- 311
do -- 311
	local _class_0 -- 311
	local _parent_0 = Drink -- 311
	local _base_0 = { -- 311
		PrintName = "Fear Beer", -- 313
		Model = Model("models/props_junk/garbage_glassbottle001a.mdl"), -- 314
		Thirst = -12, -- 315
		Despair = -15, -- 316
		Description = "A bottle of foul off-yellow liquid.\n'BEER' is hand-written on the label.", -- 318
		Price = 60, -- 320
		TrashClass = "trash/bottle/fearbeer", -- 322
		ImpactThreshold = 256, -- 324
		UseText = { -- 325
			"chugs a fear beer.", -- 325
			"downs a bottle of piss beer.", -- 326
			"drinks a ratty bottle of brew.", -- 327
			"quaffs a beer and grimaces.", -- 328
			"takes a swig of fear beer and shivers.", -- 329
			"guzzles a fear beer.", -- 330
			"chokes down some piss beer." -- 331
		}, -- 334
		Initialize = function(self) -- 334
			_class_0.__parent.__base.Initialize(self) -- 335
			if SERVER then -- 336
				return self:PrecacheGibs() -- 336
			end -- 336
		end, -- 338
		OnTakeDamage = function(self, dmg) -- 338
			_class_0.__parent.__base.OnTakeDamage(self, dmg) -- 339
			local types = DMG_CLUB + DMG_SLASH + DMG_BULLET + DMG_CRUSH -- 340
			if dmg:GetDamage() > 10 and dmg:IsDamageType(types) then -- 341
				self:Shatter(dmg:GetDamageForce()) -- 341
			end -- 341
			if attacker and IsValid(attacker) and attacker:IsPlayer() then -- 342
				if attacker:HasOddity(ODDITY_DELINQUENCY) then -- 343
					return attacker:AddDespair(-math.random(2, 4)) -- 344
				end -- 343
			end -- 342
		end, -- 346
		PhysicsCollide = function(self, data) -- 346
			_class_0.__parent.__base.PhysicsCollide(self, data) -- 347
			if CLIENT then -- 348
				return -- 348
			end -- 348
			if data.Speed > self.ImpactThreshold then -- 349
				if data.HitEntity and IsValid(data.HitEntity) then -- 350
					local attacker = self:GetNWEntity("evilrp_submitter") -- 351
					do -- 352
						local dmg = DamageInfo() -- 352
						dmg:SetDamage(25) -- 353
						if IsValid(attacker) then -- 354
							dmg:SetAttacker(attacker) -- 354
						end -- 354
						dmg:SetInflictor(self) -- 355
						dmg:SetDamageType(DMG_SLASH) -- 356
						dmg:SetDamagePosition(data.HitPos) -- 357
						data.HitEntity:TakeDamageInfo(dmg) -- 358
					end -- 352
				end -- 350
				local force = data.OurNewVelocity -- 359
				return self:Shatter(force) -- 360
			end -- 349
		end, -- 362
		Shatter = function(self, force) -- 362
			if self.broken then -- 363
				return -- 363
			end -- 363
			self.broken = true -- 364
			local pos = self:GetPos() -- 365
			local _list_0 = player.GetAll() -- 366
			for _index_0 = 1, #_list_0 do -- 366
				local ply = _list_0[_index_0] -- 366
				local _continue_0 = false -- 367
				repeat -- 367
					if not ply:HasOddity(ODDITY_DELINQUENCY) then -- 367
						_continue_0 = true -- 367
						break -- 367
					end -- 367
					if ply:CanSee(self) and ply:LookingInDirection(pos) then -- 368
						ply:AddDespair(-math.random(2, 4)) -- 369
					end -- 368
					_continue_0 = true -- 367
				until true -- 369
				if not _continue_0 then -- 369
					break -- 369
				end -- 369
			end -- 369
			do -- 370
				local ed = EffectData() -- 370
				ed:SetStart(pos) -- 371
				ed:SetOrigin(pos) -- 372
				ed:SetScale(8) -- 373
				util.Effect("GlassImpact", ed, true, true) -- 374
			end -- 370
			self:EmitSound("BottleSmash") -- 375
			self:GibBreakServer(force) -- 376
			return self:Remove() -- 377
		end -- 311
	} -- 311
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 377
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 311
			_base_0[_key_0] = _val_0 -- 311
		end -- 311
	end -- 377
	if _base_0.__index == nil then -- 311
		_base_0.__index = _base_0 -- 311
	end -- 377
	setmetatable(_base_0, _parent_0.__base) -- 311
	_class_0 = setmetatable({ -- 311
		__init = function(self, ...) -- 311
			return _class_0.__parent.__init(self, ...) -- 311
		end, -- 311
		__base = _base_0, -- 311
		__name = "FearBeer", -- 311
		__parent = _parent_0 -- 311
	}, { -- 311
		__index = function(cls, name) -- 311
			local val = rawget(_base_0, name) -- 311
			if val == nil then -- 311
				local parent = rawget(cls, "__parent") -- 311
				if parent then -- 311
					return parent[name] -- 311
				end -- 311
			else -- 311
				return val -- 311
			end -- 311
		end, -- 311
		__call = function(cls, ...) -- 311
			local _self_0 = setmetatable({ }, _base_0) -- 311
			cls.__init(_self_0, ...) -- 311
			return _self_0 -- 311
		end -- 311
	}) -- 311
	_base_0.__class = _class_0 -- 311
	if _parent_0.__inherited then -- 311
		_parent_0.__inherited(_parent_0, _class_0) -- 311
	end -- 311
	FearBeer = _class_0 -- 311
end -- 377
local SmearBeer -- 379
do -- 379
	local _class_0 -- 379
	local _parent_0 = Drink -- 379
	local _base_0 = { -- 379
		PrintName = "Smear Beer", -- 381
		Model = Model("models/props_junk/garbage_glassbottle003a.mdl"), -- 382
		Thirst = -12, -- 383
		Despair = -35, -- 384
		Description = "A bottle of cloudy, greyish red booze.\nThe label is obscured with a smear of old blood.", -- 386
		Price = 95, -- 388
		TrashClass = "trash/bottle", -- 390
		ImpactThreshold = 256, -- 392
		UseText = { -- 393
			"chugs a smear beer.", -- 393
			"downs a bottle of red brew.", -- 394
			"drinks a cloudy bottle of beer.", -- 395
			"quaffs a smear beer and shivers.", -- 396
			"takes a swig of smear beer.", -- 397
			"guzzles a bloody beer.", -- 398
			"nurses a bottle of blood beer." -- 399
		}, -- 402
		Initialize = function(self) -- 402
			_class_0.__parent.__base.Initialize(self) -- 403
			if SERVER then -- 404
				return self:PrecacheGibs() -- 404
			end -- 404
		end, -- 406
		OnTakeDamage = function(self, dmg) -- 406
			_class_0.__parent.__base.OnTakeDamage(self, dmg) -- 407
			local types = DMG_CLUB + DMG_SLASH + DMG_BULLET + DMG_CRUSH -- 408
			if dmg:GetDamage() > 10 and dmg:IsDamageType(types) then -- 409
				self:Shatter(dmg:GetDamageForce()) -- 409
			end -- 409
			if attacker and IsValid(attacker) and attacker:IsPlayer() then -- 410
				if attacker:HasOddity(ODDITY_DELINQUENCY) then -- 411
					return attacker:AddDespair(-math.random(2, 4)) -- 412
				end -- 411
			end -- 410
		end, -- 414
		PhysicsCollide = function(self, data) -- 414
			_class_0.__parent.__base.PhysicsCollide(self, data) -- 415
			if CLIENT then -- 416
				return -- 416
			end -- 416
			if data.Speed > self.ImpactThreshold then -- 417
				if data.HitEntity and IsValid(data.HitEntity) then -- 418
					local attacker = self:GetNWEntity("evilrp_submitter") -- 419
					do -- 420
						local dmg = DamageInfo() -- 420
						dmg:SetDamage(25) -- 421
						if IsValid(attacker) then -- 422
							dmg:SetAttacker(attacker) -- 422
						end -- 422
						dmg:SetInflictor(self) -- 423
						dmg:SetDamageType(DMG_SLASH) -- 424
						dmg:SetDamagePosition(data.HitPos) -- 425
						data.HitEntity:TakeDamageInfo(dmg) -- 426
					end -- 420
				end -- 418
				local force = data.OurNewVelocity -- 427
				return self:Shatter(force) -- 428
			end -- 417
		end, -- 430
		Shatter = function(self, force) -- 430
			if self.broken then -- 431
				return -- 431
			end -- 431
			self.broken = true -- 432
			local pos = self:GetPos() -- 433
			local _list_0 = player.GetAll() -- 434
			for _index_0 = 1, #_list_0 do -- 434
				local ply = _list_0[_index_0] -- 434
				local _continue_0 = false -- 435
				repeat -- 435
					if not ply:HasOddity(ODDITY_DELINQUENCY) then -- 435
						_continue_0 = true -- 435
						break -- 435
					end -- 435
					if ply:CanSee(self) and ply:LookingInDirection(pos) then -- 436
						ply:AddDespair(-math.random(2, 4)) -- 437
					end -- 436
					_continue_0 = true -- 435
				until true -- 437
				if not _continue_0 then -- 437
					break -- 437
				end -- 437
			end -- 437
			do -- 438
				local ed = EffectData() -- 438
				ed:SetStart(pos) -- 439
				ed:SetOrigin(pos) -- 440
				ed:SetScale(8) -- 441
				util.Effect("GlassImpact", ed, true, true) -- 442
			end -- 438
			self:EmitSound("BottleSmash") -- 443
			self:GibBreakServer(force) -- 444
			return self:Remove() -- 445
		end -- 379
	} -- 379
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 445
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 379
			_base_0[_key_0] = _val_0 -- 379
		end -- 379
	end -- 445
	if _base_0.__index == nil then -- 379
		_base_0.__index = _base_0 -- 379
	end -- 445
	setmetatable(_base_0, _parent_0.__base) -- 379
	_class_0 = setmetatable({ -- 379
		__init = function(self, ...) -- 379
			return _class_0.__parent.__init(self, ...) -- 379
		end, -- 379
		__base = _base_0, -- 379
		__name = "SmearBeer", -- 379
		__parent = _parent_0 -- 379
	}, { -- 379
		__index = function(cls, name) -- 379
			local val = rawget(_base_0, name) -- 379
			if val == nil then -- 379
				local parent = rawget(cls, "__parent") -- 379
				if parent then -- 379
					return parent[name] -- 379
				end -- 379
			else -- 379
				return val -- 379
			end -- 379
		end, -- 379
		__call = function(cls, ...) -- 379
			local _self_0 = setmetatable({ }, _base_0) -- 379
			cls.__init(_self_0, ...) -- 379
			return _self_0 -- 379
		end -- 379
	}) -- 379
	_base_0.__class = _class_0 -- 379
	if _parent_0.__inherited then -- 379
		_parent_0.__inherited(_parent_0, _class_0) -- 379
	end -- 379
	SmearBeer = _class_0 -- 379
end -- 445
local Shake -- 447
do -- 447
	local _class_0 -- 447
	local _parent_0 = Drink -- 447
	local _base_0 = { -- 447
		PrintName = "Soylent Shake", -- 449
		Model = Model("models/props_junk/garbage_milkcarton001a.mdl"), -- 450
		Thirst = -40, -- 451
		Hunger = -40, -- 452
		Despair = 30, -- 453
		Description = "A jug full of partially blended human remains.\nIt's warm and chunky.", -- 455
		Price = 120, -- 457
		TrashClass = "trash/plastic/shake", -- 459
		UseText = { -- 460
			"chokes down a soylent shake.", -- 460
			"slurps up a soylent shake.", -- 461
			"swigs blended peoplemeat and shudders.", -- 462
			"struggles down a jug of human sludge.", -- 463
			"shoots back a bad protein shake.", -- 464
			"guzzles a meat smoothie.", -- 465
			"quaffs an entire soylent shake." -- 466
		} -- 447
	} -- 447
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 467
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 447
			_base_0[_key_0] = _val_0 -- 447
		end -- 447
	end -- 467
	if _base_0.__index == nil then -- 447
		_base_0.__index = _base_0 -- 447
	end -- 467
	setmetatable(_base_0, _parent_0.__base) -- 447
	_class_0 = setmetatable({ -- 447
		__init = function(self, ...) -- 447
			return _class_0.__parent.__init(self, ...) -- 447
		end, -- 447
		__base = _base_0, -- 447
		__name = "Shake", -- 447
		__parent = _parent_0 -- 447
	}, { -- 447
		__index = function(cls, name) -- 447
			local val = rawget(_base_0, name) -- 447
			if val == nil then -- 447
				local parent = rawget(cls, "__parent") -- 447
				if parent then -- 447
					return parent[name] -- 447
				end -- 447
			else -- 447
				return val -- 447
			end -- 447
		end, -- 447
		__call = function(cls, ...) -- 447
			local _self_0 = setmetatable({ }, _base_0) -- 447
			cls.__init(_self_0, ...) -- 447
			return _self_0 -- 447
		end -- 447
	}) -- 447
	_base_0.__class = _class_0 -- 447
	if _parent_0.__inherited then -- 447
		_parent_0.__inherited(_parent_0, _class_0) -- 447
	end -- 447
	Shake = _class_0 -- 447
end -- 467
local Twitchel -- 469
do -- 469
	local _class_0 -- 469
	local _parent_0 = Drink -- 469
	local _base_0 = { -- 469
		PrintName = "Twitchel", -- 471
		Model = Model("models/props_junk/garbage_plasticbottle003a.mdl"), -- 472
		Thirst = -44, -- 473
		Hunger = 6, -- 474
		Despair = 6, -- 475
		Description = "A bottle of refreshingly lukewarm, cloudy green drink.", -- 477
		Price = 80, -- 479
		TrashClass = "trash/plastic/twitchel", -- 481
		UseText = { -- 482
			"necks a bottle of twitchel.", -- 482
			"can't get enough of that green stuff.", -- 483
			"sucks down a bottle of twitchel.", -- 484
			"sips up their twitchel.", -- 485
			"pours twitchel down their throat.", -- 486
			"drinks a bottle of twitchel.", -- 487
			"slurps up a green drink." -- 488
		} -- 469
	} -- 469
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 489
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 469
			_base_0[_key_0] = _val_0 -- 469
		end -- 469
	end -- 489
	if _base_0.__index == nil then -- 469
		_base_0.__index = _base_0 -- 469
	end -- 489
	setmetatable(_base_0, _parent_0.__base) -- 469
	_class_0 = setmetatable({ -- 469
		__init = function(self, ...) -- 469
			return _class_0.__parent.__init(self, ...) -- 469
		end, -- 469
		__base = _base_0, -- 469
		__name = "Twitchel", -- 469
		__parent = _parent_0 -- 469
	}, { -- 469
		__index = function(cls, name) -- 469
			local val = rawget(_base_0, name) -- 469
			if val == nil then -- 469
				local parent = rawget(cls, "__parent") -- 469
				if parent then -- 469
					return parent[name] -- 469
				end -- 469
			else -- 469
				return val -- 469
			end -- 469
		end, -- 469
		__call = function(cls, ...) -- 469
			local _self_0 = setmetatable({ }, _base_0) -- 469
			cls.__init(_self_0, ...) -- 469
			return _self_0 -- 469
		end -- 469
	}) -- 469
	_base_0.__class = _class_0 -- 469
	if _parent_0.__inherited then -- 469
		_parent_0.__inherited(_parent_0, _class_0) -- 469
	end -- 469
	Twitchel = _class_0 -- 469
end -- 489
local TakeMeds -- 491
do -- 491
	local _class_0 -- 491
	local _parent_0 = SOUND -- 491
	local _base_0 = { -- 491
		sound = (function() -- 492
			local _accum_0 = { } -- 492
			local _len_0 = 1 -- 492
			for i = 1, 3 do -- 492
				_accum_0[_len_0] = "npc/zombie/zombie_pain" .. tostring(i) .. ".wav" -- 492
				_len_0 = _len_0 + 1 -- 492
			end -- 492
			return _accum_0 -- 492
		end)() -- 491
	} -- 491
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 492
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 491
			_base_0[_key_0] = _val_0 -- 491
		end -- 491
	end -- 492
	if _base_0.__index == nil then -- 491
		_base_0.__index = _base_0 -- 491
	end -- 492
	setmetatable(_base_0, _parent_0.__base) -- 491
	_class_0 = setmetatable({ -- 491
		__init = function(self, ...) -- 491
			return _class_0.__parent.__init(self, ...) -- 491
		end, -- 491
		__base = _base_0, -- 491
		__name = "TakeMeds", -- 491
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
	TakeMeds = _class_0 -- 491
end -- 492
local Medicine -- 494
do -- 494
	local _class_0 -- 494
	local _parent_0 = Food -- 494
	local _base_0 = { -- 494
		Sound = "TakeMeds" -- 494
	} -- 494
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 495
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 494
			_base_0[_key_0] = _val_0 -- 494
		end -- 494
	end -- 495
	if _base_0.__index == nil then -- 494
		_base_0.__index = _base_0 -- 494
	end -- 495
	setmetatable(_base_0, _parent_0.__base) -- 494
	_class_0 = setmetatable({ -- 494
		__init = function(self, ...) -- 494
			return _class_0.__parent.__init(self, ...) -- 494
		end, -- 494
		__base = _base_0, -- 494
		__name = "Medicine", -- 494
		__parent = _parent_0 -- 494
	}, { -- 494
		__index = function(cls, name) -- 494
			local val = rawget(_base_0, name) -- 494
			if val == nil then -- 494
				local parent = rawget(cls, "__parent") -- 494
				if parent then -- 494
					return parent[name] -- 494
				end -- 494
			else -- 494
				return val -- 494
			end -- 494
		end, -- 494
		__call = function(cls, ...) -- 494
			local _self_0 = setmetatable({ }, _base_0) -- 494
			cls.__init(_self_0, ...) -- 494
			return _self_0 -- 494
		end -- 494
	}) -- 494
	_base_0.__class = _class_0 -- 494
	if _parent_0.__inherited then -- 494
		_parent_0.__inherited(_parent_0, _class_0) -- 494
	end -- 494
	Medicine = _class_0 -- 494
end -- 495
local Pills -- 497
do -- 497
	local _class_0 -- 497
	local _parent_0 = Medicine -- 497
	local _base_0 = { -- 497
		PrintName = "Pills", -- 499
		Model = Model("models/props_lab/jar01b.mdl"), -- 500
		AddHealth = function(self) -- 500
			return math.random(-15, -30) -- 500
		end, -- 501
		Hunger = function(self) -- 501
			return math.random(30, 50) -- 501
		end, -- 502
		Thirst = function(self) -- 502
			return math.random(30, 60) -- 502
		end, -- 503
		Despair = function(self) -- 503
			return math.random(-60, -100) -- 503
		end, -- 505
		Description = "A white plastic bottle, full of random pills.", -- 507
		Price = 125, -- 509
		TrashClass = "trash/plastic/pills", -- 511
		UseText = { -- 512
			"throws a mess of pills into eir mouth.", -- 512
			"consumes the whole contents of a pill bottle.", -- 513
			"devours handfuls of scary-looking pills.", -- 514
			"chokes down some strange pills.", -- 515
			"takes eir medicine, like a good citizen should.", -- 516
			"swallows a mouthful of pills.", -- 517
			"takes an excessive dose of colorful pills.", -- 518
			"tosses back an entire bottle of pills.", -- 519
			"throws back a bottle of mystery pills." -- 520
		} -- 497
	} -- 497
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 521
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 497
			_base_0[_key_0] = _val_0 -- 497
		end -- 497
	end -- 521
	if _base_0.__index == nil then -- 497
		_base_0.__index = _base_0 -- 497
	end -- 521
	setmetatable(_base_0, _parent_0.__base) -- 497
	_class_0 = setmetatable({ -- 497
		__init = function(self, ...) -- 497
			return _class_0.__parent.__init(self, ...) -- 497
		end, -- 497
		__base = _base_0, -- 497
		__name = "Pills", -- 497
		__parent = _parent_0 -- 497
	}, { -- 497
		__index = function(cls, name) -- 497
			local val = rawget(_base_0, name) -- 497
			if val == nil then -- 497
				local parent = rawget(cls, "__parent") -- 497
				if parent then -- 497
					return parent[name] -- 497
				end -- 497
			else -- 497
				return val -- 497
			end -- 497
		end, -- 497
		__call = function(cls, ...) -- 497
			local _self_0 = setmetatable({ }, _base_0) -- 497
			cls.__init(_self_0, ...) -- 497
			return _self_0 -- 497
		end -- 497
	}) -- 497
	_base_0.__class = _class_0 -- 497
	if _parent_0.__inherited then -- 497
		_parent_0.__inherited(_parent_0, _class_0) -- 497
	end -- 497
	Pills = _class_0 -- 497
end -- 521
local TimeGas -- 523
do -- 523
	local _class_0 -- 523
	local _parent_0 = Medicine -- 523
	local _base_0 = { -- 523
		PrintName = "Time Gas", -- 525
		Model = Model("models/props_wasteland/prison_sinkchunk001e.mdl"), -- 526
		Sound = (function() -- 526
			local _accum_0 = { } -- 526
			local _len_0 = 1 -- 526
			for i = 2, 3 do -- 526
				_accum_0[_len_0] = "npc/fast_zombie/idle" .. tostring(i) -- 526
				_len_0 = _len_0 + 1 -- 526
			end -- 526
			return _accum_0 -- 526
		end)(), -- 527
		AddHealth = function(self) -- 527
			return math.random(20, 40) -- 527
		end, -- 528
		Hunger = function(self) -- 528
			return math.random(10, 20) -- 528
		end, -- 529
		Thirst = function(self) -- 529
			return math.random(20, 30) -- 529
		end, -- 530
		Despair = function(self) -- 530
			return math.random(0, 10) -- 530
		end, -- 532
		Description = "An inhaler of time acceleration gas.\nSpeeds up healing, and dying.", -- 534
		Price = 100, -- 536
		TrashClass = "trash/inhaler", -- 538
		UseText = { -- 539
			"breathes in some time gas.", -- 539
			"huffs a healing gas.", -- 540
			"isn't yet tired of the time gas.", -- 541
			"inhales a big cloud of time gas.", -- 542
			"takes a deep breath of time gas.", -- 543
			"drags in a lungful of time gas.", -- 544
			"sniffs up a cloud of time gas.", -- 545
			"huffs time gas from the rusty inhaler." -- 546
		} -- 523
	} -- 523
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 547
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 523
			_base_0[_key_0] = _val_0 -- 523
		end -- 523
	end -- 547
	if _base_0.__index == nil then -- 523
		_base_0.__index = _base_0 -- 523
	end -- 547
	setmetatable(_base_0, _parent_0.__base) -- 523
	_class_0 = setmetatable({ -- 523
		__init = function(self, ...) -- 523
			return _class_0.__parent.__init(self, ...) -- 523
		end, -- 523
		__base = _base_0, -- 523
		__name = "TimeGas", -- 523
		__parent = _parent_0 -- 523
	}, { -- 523
		__index = function(cls, name) -- 523
			local val = rawget(_base_0, name) -- 523
			if val == nil then -- 523
				local parent = rawget(cls, "__parent") -- 523
				if parent then -- 523
					return parent[name] -- 523
				end -- 523
			else -- 523
				return val -- 523
			end -- 523
		end, -- 523
		__call = function(cls, ...) -- 523
			local _self_0 = setmetatable({ }, _base_0) -- 523
			cls.__init(_self_0, ...) -- 523
			return _self_0 -- 523
		end -- 523
	}) -- 523
	_base_0.__class = _class_0 -- 523
	if _parent_0.__inherited then -- 523
		_parent_0.__inherited(_parent_0, _class_0) -- 523
	end -- 523
	TimeGas = _class_0 -- 523
end -- 547
local Bleach -- 549
do -- 549
	local _class_0 -- 549
	local _parent_0 = Medicine -- 549
	local _base_0 = { -- 549
		PrintName = "Chlorine", -- 551
		Model = Model("models/props_junk/garbage_plasticbottle002a"), -- 552
		Sound = "DrinkFluid", -- 553
		AddHealth = function(self) -- 553
			return math.random(75, 99) -- 553
		end, -- 554
		Hunger = 70, -- 555
		Thirst = 70, -- 556
		Despair = 70, -- 558
		Description = "A jug full of bleach.", -- 560
		Price = 100, -- 562
		TrashClass = "trash/plastic/bleach", -- 564
		UseText = { -- 565
			"drinks bleach.", -- 565
			"chugs an entire fucking jug of chlorine.", -- 566
			"unscrews a jug of bleach and pours it down the hatch.", -- 567
			"chokes down gulp after gulp of chlorine bleach." -- 568
		} -- 549
	} -- 549
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 569
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 549
			_base_0[_key_0] = _val_0 -- 549
		end -- 549
	end -- 569
	if _base_0.__index == nil then -- 549
		_base_0.__index = _base_0 -- 549
	end -- 569
	setmetatable(_base_0, _parent_0.__base) -- 549
	_class_0 = setmetatable({ -- 549
		__init = function(self, ...) -- 549
			return _class_0.__parent.__init(self, ...) -- 549
		end, -- 549
		__base = _base_0, -- 549
		__name = "Bleach", -- 549
		__parent = _parent_0 -- 549
	}, { -- 549
		__index = function(cls, name) -- 549
			local val = rawget(_base_0, name) -- 549
			if val == nil then -- 549
				local parent = rawget(cls, "__parent") -- 549
				if parent then -- 549
					return parent[name] -- 549
				end -- 549
			else -- 549
				return val -- 549
			end -- 549
		end, -- 549
		__call = function(cls, ...) -- 549
			local _self_0 = setmetatable({ }, _base_0) -- 549
			cls.__init(_self_0, ...) -- 549
			return _self_0 -- 549
		end -- 549
	}) -- 549
	_base_0.__class = _class_0 -- 549
	if _parent_0.__inherited then -- 549
		_parent_0.__inherited(_parent_0, _class_0) -- 549
	end -- 549
	Bleach = _class_0 -- 549
end -- 569
local BoneDust -- 571
do -- 571
	local _class_0 -- 571
	local _parent_0 = Medicine -- 571
	local _base_0 = { -- 571
		PrintName = "Bone Dust", -- 573
		Model = Model("models/props_lab/jar01b.mdl"), -- 574
		Hunger = -1, -- 575
		Thirst = 30, -- 576
		Despair = 15, -- 577
		Description = "Grinded up human bones.\nUsed in remedies.", -- 578
		RotTime = 0, -- 580
		UseText = { -- 581
			"huffs some bone dust.", -- 581
			"sprinkles bone dust on their tongue", -- 582
			"inhales someone's soul." -- 583
		}, -- 586
		Precursor = { -- 587
			biomass = 1 -- 587
		} -- 571
	} -- 571
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 587
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 571
			_base_0[_key_0] = _val_0 -- 571
		end -- 571
	end -- 587
	if _base_0.__index == nil then -- 571
		_base_0.__index = _base_0 -- 571
	end -- 587
	setmetatable(_base_0, _parent_0.__base) -- 571
	_class_0 = setmetatable({ -- 571
		__init = function(self, ...) -- 571
			return _class_0.__parent.__init(self, ...) -- 571
		end, -- 571
		__base = _base_0, -- 571
		__name = "BoneDust", -- 571
		__parent = _parent_0 -- 571
	}, { -- 571
		__index = function(cls, name) -- 571
			local val = rawget(_base_0, name) -- 571
			if val == nil then -- 571
				local parent = rawget(cls, "__parent") -- 571
				if parent then -- 571
					return parent[name] -- 571
				end -- 571
			else -- 571
				return val -- 571
			end -- 571
		end, -- 571
		__call = function(cls, ...) -- 571
			local _self_0 = setmetatable({ }, _base_0) -- 571
			cls.__init(_self_0, ...) -- 571
			return _self_0 -- 571
		end -- 571
	}) -- 571
	_base_0.__class = _class_0 -- 571
	if _parent_0.__inherited then -- 571
		_parent_0.__inherited(_parent_0, _class_0) -- 571
	end -- 571
	BoneDust = _class_0 -- 571
end -- 587
local Mincemeat -- 590
do -- 590
	local _class_0 -- 590
	local _parent_0 = Food -- 590
	local _base_0 = { -- 590
		Sound = Sound("npc/barnacle/barnacle_crunch2.wav"), -- 593
		CanClass = "metal/metalcan", -- 594
		Canned = nil, -- 596
		PhysicsCollide = function(self, data, physobj) -- 596
			_class_0.__parent.__base.PhysicsCollide(self, data, physobj) -- 597
			if CLIENT then -- 598
				return -- 598
			end -- 598
			if not self.Canned then -- 599
				return -- 599
			end -- 599
			local can = data.HitEntity -- 600
			if not (IsValid(can) and can:GetClass() == self.CanClass) then -- 601
				return -- 601
			end -- 601
			if self.Processed or can.Processed then -- 602
				return -- 602
			end -- 602
			self.Processed = true -- 603
			can.Processed = true -- 604
			return timer.Simple(0, function() -- 605
				if not (IsValid(self) and IsValid(can)) then -- 606
					return -- 606
				end -- 606
				local pos = (self:GetPos() + can:GetPos()) / 2 -- 607
				local ang = can:GetAngles() -- 608
				local submitter = self:GetNWEntity("evilrp_submitter", NULL) -- 609
				self:Remove() -- 610
				can:Remove() -- 611
				local canned = ents.Create(self.Canned) -- 612
				if not IsValid(canned) then -- 613
					return -- 613
				end -- 613
				canned:SetPos(pos) -- 615
				canned:SetAngles(ang) -- 616
				canned:Spawn() -- 617
				canned:Activate() -- 618
				if IsValid(submitter) then -- 619
					canned:SetNWEntity("evilrp_submitter", submitter) -- 619
				end -- 619
				canned:EmitSound("physics/metal/metal_canister_impact_hard" .. tostring(math.random(1, 3)) .. ".wav") -- 620
				return canned -- 614
			end) -- 620
		end -- 590
	} -- 590
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 620
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 590
			_base_0[_key_0] = _val_0 -- 590
		end -- 590
	end -- 620
	if _base_0.__index == nil then -- 590
		_base_0.__index = _base_0 -- 590
	end -- 620
	setmetatable(_base_0, _parent_0.__base) -- 590
	_class_0 = setmetatable({ -- 590
		__init = function(self, ...) -- 590
			return _class_0.__parent.__init(self, ...) -- 590
		end, -- 590
		__base = _base_0, -- 590
		__name = "Mincemeat", -- 590
		__parent = _parent_0 -- 590
	}, { -- 590
		__index = function(cls, name) -- 590
			local val = rawget(_base_0, name) -- 590
			if val == nil then -- 590
				local parent = rawget(cls, "__parent") -- 590
				if parent then -- 590
					return parent[name] -- 590
				end -- 590
			else -- 590
				return val -- 590
			end -- 590
		end, -- 590
		__call = function(cls, ...) -- 590
			local _self_0 = setmetatable({ }, _base_0) -- 590
			cls.__init(_self_0, ...) -- 590
			return _self_0 -- 590
		end -- 590
	}) -- 590
	_base_0.__class = _class_0 -- 590
	if _parent_0.__inherited then -- 590
		_parent_0.__inherited(_parent_0, _class_0) -- 590
	end -- 590
	Mincemeat = _class_0 -- 590
end -- 620
local BugGuts -- 622
do -- 622
	local _class_0 -- 622
	local _parent_0 = Mincemeat -- 622
	local _base_0 = { -- 622
		PrintName = "Bug Guts", -- 624
		Model = Model("models/gibs/antlion_gib_medium_1.mdl"), -- 625
		Hunger = -10, -- 626
		Description = "Mashed up bug carcasses.\nReady for canning.", -- 627
		RotTime = 120, -- 629
		Canned = "item/food/can/bug", -- 631
		UseText = { -- 632
			"munches and crunches on a bug guts.", -- 632
			"slurps the blood of a big bug.", -- 633
			"digs around in a some bug guts with their tongue." -- 634
		}, -- 637
		Precursor = { -- 638
			biomass = 1 -- 638
		} -- 622
	} -- 622
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 638
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 622
			_base_0[_key_0] = _val_0 -- 622
		end -- 622
	end -- 638
	if _base_0.__index == nil then -- 622
		_base_0.__index = _base_0 -- 622
	end -- 638
	setmetatable(_base_0, _parent_0.__base) -- 622
	_class_0 = setmetatable({ -- 622
		__init = function(self, ...) -- 622
			return _class_0.__parent.__init(self, ...) -- 622
		end, -- 622
		__base = _base_0, -- 622
		__name = "BugGuts", -- 622
		__parent = _parent_0 -- 622
	}, { -- 622
		__index = function(cls, name) -- 622
			local val = rawget(_base_0, name) -- 622
			if val == nil then -- 622
				local parent = rawget(cls, "__parent") -- 622
				if parent then -- 622
					return parent[name] -- 622
				end -- 622
			else -- 622
				return val -- 622
			end -- 622
		end, -- 622
		__call = function(cls, ...) -- 622
			local _self_0 = setmetatable({ }, _base_0) -- 622
			cls.__init(_self_0, ...) -- 622
			return _self_0 -- 622
		end -- 622
	}) -- 622
	_base_0.__class = _class_0 -- 622
	if _parent_0.__inherited then -- 622
		_parent_0.__inherited(_parent_0, _class_0) -- 622
	end -- 622
	BugGuts = _class_0 -- 622
end -- 638
local PinkSlop -- 640
do -- 640
	local _class_0 -- 640
	local _parent_0 = Mincemeat -- 640
	local _base_0 = { -- 640
		PrintName = "Pink Slop", -- 642
		Model = Model("models/gibs/antlion_gib_medium_1.mdl"), -- 643
		Hunger = -10, -- 644
		Description = "Goopy mystery meat.\nReady for canning.", -- 645
		RotTime = 120, -- 647
		Canned = "item/food/can/bug", -- 649
		UseText = { -- 650
			"slurps down pink slop.", -- 650
			"laps up mystery slop.", -- 651
			"scarfs down a mix of blood and pink meat." -- 652
		}, -- 655
		Precursor = { -- 656
			biomass = 1 -- 656
		} -- 640
	} -- 640
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 656
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 640
			_base_0[_key_0] = _val_0 -- 640
		end -- 640
	end -- 656
	if _base_0.__index == nil then -- 640
		_base_0.__index = _base_0 -- 640
	end -- 656
	setmetatable(_base_0, _parent_0.__base) -- 640
	_class_0 = setmetatable({ -- 640
		__init = function(self, ...) -- 640
			return _class_0.__parent.__init(self, ...) -- 640
		end, -- 640
		__base = _base_0, -- 640
		__name = "PinkSlop", -- 640
		__parent = _parent_0 -- 640
	}, { -- 640
		__index = function(cls, name) -- 640
			local val = rawget(_base_0, name) -- 640
			if val == nil then -- 640
				local parent = rawget(cls, "__parent") -- 640
				if parent then -- 640
					return parent[name] -- 640
				end -- 640
			else -- 640
				return val -- 640
			end -- 640
		end, -- 640
		__call = function(cls, ...) -- 640
			local _self_0 = setmetatable({ }, _base_0) -- 640
			cls.__init(_self_0, ...) -- 640
			return _self_0 -- 640
		end -- 640
	}) -- 640
	_base_0.__class = _class_0 -- 640
	if _parent_0.__inherited then -- 640
		_parent_0.__inherited(_parent_0, _class_0) -- 640
	end -- 640
	PinkSlop = _class_0 -- 640
end -- 656
local RatChunks -- 658
do -- 658
	local _class_0 -- 658
	local _parent_0 = Mincemeat -- 658
	local _base_0 = { -- 658
		PrintName = "Rat Chunks", -- 660
		Model = Model("models/gibs/antlion_gib_medium_1.mdl"), -- 661
		Hunger = -10, -- 662
		Description = "Stringy, mushy rat meat. There's still some fur in there.\nReady for canning.", -- 663
		RotTime = 120, -- 665
		Canned = "item/food/can/bug", -- 667
		UseText = { -- 668
			"chews on raw rat chunks.", -- 668
			"chokes on a fur tuft.", -- 669
			"eats a mix of blood, fur, and rat meat." -- 670
		}, -- 673
		Precursor = { -- 674
			biomass = 1 -- 674
		} -- 658
	} -- 658
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 674
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 658
			_base_0[_key_0] = _val_0 -- 658
		end -- 658
	end -- 674
	if _base_0.__index == nil then -- 658
		_base_0.__index = _base_0 -- 658
	end -- 674
	setmetatable(_base_0, _parent_0.__base) -- 658
	_class_0 = setmetatable({ -- 658
		__init = function(self, ...) -- 658
			return _class_0.__parent.__init(self, ...) -- 658
		end, -- 658
		__base = _base_0, -- 658
		__name = "RatChunks", -- 658
		__parent = _parent_0 -- 658
	}, { -- 658
		__index = function(cls, name) -- 658
			local val = rawget(_base_0, name) -- 658
			if val == nil then -- 658
				local parent = rawget(cls, "__parent") -- 658
				if parent then -- 658
					return parent[name] -- 658
				end -- 658
			else -- 658
				return val -- 658
			end -- 658
		end, -- 658
		__call = function(cls, ...) -- 658
			local _self_0 = setmetatable({ }, _base_0) -- 658
			cls.__init(_self_0, ...) -- 658
			return _self_0 -- 658
		end -- 658
	}) -- 658
	_base_0.__class = _class_0 -- 658
	if _parent_0.__inherited then -- 658
		_parent_0.__inherited(_parent_0, _class_0) -- 658
	end -- 658
	RatChunks = _class_0 -- 658
end -- 674
local Can -- 677
do -- 677
	local _class_0 -- 677
	local _parent_0 = Food -- 677
	local _base_0 = { -- 677
		Sound = "placenta/weapons/club.ogg" -- 677
	} -- 677
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 678
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 677
			_base_0[_key_0] = _val_0 -- 677
		end -- 677
	end -- 678
	if _base_0.__index == nil then -- 677
		_base_0.__index = _base_0 -- 677
	end -- 678
	setmetatable(_base_0, _parent_0.__base) -- 677
	_class_0 = setmetatable({ -- 677
		__init = function(self, ...) -- 677
			return _class_0.__parent.__init(self, ...) -- 677
		end, -- 677
		__base = _base_0, -- 677
		__name = "Can", -- 677
		__parent = _parent_0 -- 677
	}, { -- 677
		__index = function(cls, name) -- 677
			local val = rawget(_base_0, name) -- 677
			if val == nil then -- 677
				local parent = rawget(cls, "__parent") -- 677
				if parent then -- 677
					return parent[name] -- 677
				end -- 677
			else -- 677
				return val -- 677
			end -- 677
		end, -- 677
		__call = function(cls, ...) -- 677
			local _self_0 = setmetatable({ }, _base_0) -- 677
			cls.__init(_self_0, ...) -- 677
			return _self_0 -- 677
		end -- 677
	}) -- 677
	_base_0.__class = _class_0 -- 677
	if _parent_0.__inherited then -- 677
		_parent_0.__inherited(_parent_0, _class_0) -- 677
	end -- 677
	Can = _class_0 -- 677
end -- 678
local Bug -- 680
do -- 680
	local _class_0 -- 680
	local _parent_0 = Can -- 680
	local _base_0 = { -- 680
		PrintName = "Bug Soup", -- 682
		Model = Model("models/props_junk/food_pile_metalcan2.mdl"), -- 683
		Thirst = -10, -- 684
		Hunger = -20, -- 685
		Despair = 15, -- 686
		Description = "A can full of partially blended bug remains.\nIt's warm and chunky.", -- 688
		Price = 30, -- 690
		TrashClass = "metal/usedcan/usedbug", -- 692
		UseText = { -- 693
			"chokes down bug slurry.", -- 693
			"slurps up some bug juice.", -- 694
			"swigs blended bugs and shudders.", -- 695
			"shoots back a bad protein shake.", -- 696
			"guzzles a roach smoothie." -- 697
		} -- 680
	} -- 680
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 698
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 680
			_base_0[_key_0] = _val_0 -- 680
		end -- 680
	end -- 698
	if _base_0.__index == nil then -- 680
		_base_0.__index = _base_0 -- 680
	end -- 698
	setmetatable(_base_0, _parent_0.__base) -- 680
	_class_0 = setmetatable({ -- 680
		__init = function(self, ...) -- 680
			return _class_0.__parent.__init(self, ...) -- 680
		end, -- 680
		__base = _base_0, -- 680
		__name = "Bug", -- 680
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
	Bug = _class_0 -- 680
end -- 698
local Pink -- 700
do -- 700
	local _class_0 -- 700
	local _parent_0 = Can -- 700
	local _base_0 = { -- 700
		PrintName = "MYME Can", -- 702
		Model = Model("models/props_junk/food_pile_metalcan1.mdl"), -- 703
		Thirst = -5, -- 704
		Hunger = -30, -- 705
		Despair = 5, -- 706
		Description = "A can full of emulsified pink meat.\nIt smells familiar.", -- 708
		Price = 50, -- 710
		TrashClass = "metal/usedcan/usedbug", -- 712
		UseText = { -- 713
			"eats a slab of pink meat.", -- 713
			"chews on rubbery canned meat.", -- 714
			"gulps down a mix of meat and blood." -- 715
		} -- 700
	} -- 700
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 716
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 700
			_base_0[_key_0] = _val_0 -- 700
		end -- 700
	end -- 716
	if _base_0.__index == nil then -- 700
		_base_0.__index = _base_0 -- 700
	end -- 716
	setmetatable(_base_0, _parent_0.__base) -- 700
	_class_0 = setmetatable({ -- 700
		__init = function(self, ...) -- 700
			return _class_0.__parent.__init(self, ...) -- 700
		end, -- 700
		__base = _base_0, -- 700
		__name = "Pink", -- 700
		__parent = _parent_0 -- 700
	}, { -- 700
		__index = function(cls, name) -- 700
			local val = rawget(_base_0, name) -- 700
			if val == nil then -- 700
				local parent = rawget(cls, "__parent") -- 700
				if parent then -- 700
					return parent[name] -- 700
				end -- 700
			else -- 700
				return val -- 700
			end -- 700
		end, -- 700
		__call = function(cls, ...) -- 700
			local _self_0 = setmetatable({ }, _base_0) -- 700
			cls.__init(_self_0, ...) -- 700
			return _self_0 -- 700
		end -- 700
	}) -- 700
	_base_0.__class = _class_0 -- 700
	if _parent_0.__inherited then -- 700
		_parent_0.__inherited(_parent_0, _class_0) -- 700
	end -- 700
	Pink = _class_0 -- 700
end -- 716
local Rat -- 718
do -- 718
	local _class_0 -- 718
	local _parent_0 = Can -- 718
	local _base_0 = { -- 718
		PrintName = "Rat Stew", -- 720
		Model = Model("models/props_junk/food_pile_metalcan1.mdl"), -- 721
		Hunger = -40, -- 722
		Despair = 10, -- 723
		Description = "A can full of stewed rat meat.\nIt's... Beige.", -- 725
		Price = 40, -- 727
		TrashClass = "metal/usedcan/usedbug", -- 729
		UseText = { -- 730
			"bites down on a tough rat chunk.", -- 730
			"chews on grey rat meat.", -- 731
			"slurps up the fuzzy broth." -- 732
		} -- 718
	} -- 718
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 733
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 718
			_base_0[_key_0] = _val_0 -- 718
		end -- 718
	end -- 733
	if _base_0.__index == nil then -- 718
		_base_0.__index = _base_0 -- 718
	end -- 733
	setmetatable(_base_0, _parent_0.__base) -- 718
	_class_0 = setmetatable({ -- 718
		__init = function(self, ...) -- 718
			return _class_0.__parent.__init(self, ...) -- 718
		end, -- 718
		__base = _base_0, -- 718
		__name = "Rat", -- 718
		__parent = _parent_0 -- 718
	}, { -- 718
		__index = function(cls, name) -- 718
			local val = rawget(_base_0, name) -- 718
			if val == nil then -- 718
				local parent = rawget(cls, "__parent") -- 718
				if parent then -- 718
					return parent[name] -- 718
				end -- 718
			else -- 718
				return val -- 718
			end -- 718
		end, -- 718
		__call = function(cls, ...) -- 718
			local _self_0 = setmetatable({ }, _base_0) -- 718
			cls.__init(_self_0, ...) -- 718
			return _self_0 -- 718
		end -- 718
	}) -- 718
	_base_0.__class = _class_0 -- 718
	if _parent_0.__inherited then -- 718
		_parent_0.__inherited(_parent_0, _class_0) -- 718
	end -- 718
	Rat = _class_0 -- 718
	return _class_0 -- 733
end -- 733
