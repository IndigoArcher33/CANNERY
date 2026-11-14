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
local SlopSkull -- 70
do -- 70
	local _class_0 -- 70
	local _parent_0 = Food -- 70
	local _base_0 = { -- 70
		PrintName = "Slop Skull", -- 72
		Model = Model("models/Gibs/HGIBS.mdl"), -- 73
		Hunger = -10, -- 74
		Description = "A bloody, festering human skull.\nThe brain is still largely intact.", -- 75
		RotTime = 120, -- 77
		UseText = { -- 78
			"munches and crunches on a slop skull.", -- 78
			"slurps the brain matter out of a slop skull.", -- 79
			"digs around in a slop skull with their tongue.", -- 80
			"ravenously consumes a slop skull.", -- 81
			"gets pink sludge everywhere while eating a slop skull.", -- 82
			"scours a slop skull for brainmeat.", -- 83
			"cracks open a slop skull and slurps the brains out." -- 84
		}, -- 87
		Precursor = { -- 88
			biomass = 1 -- 88
		}, -- 89
		Mince = { -- 90
			result = "item/food/mincemeat/bugguts", -- 90
			grinds = 6 -- 91
		} -- 70
	} -- 70
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 91
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 70
			_base_0[_key_0] = _val_0 -- 70
		end -- 70
	end -- 91
	if _base_0.__index == nil then -- 70
		_base_0.__index = _base_0 -- 70
	end -- 91
	setmetatable(_base_0, _parent_0.__base) -- 70
	_class_0 = setmetatable({ -- 70
		__init = function(self, ...) -- 70
			return _class_0.__parent.__init(self, ...) -- 70
		end, -- 70
		__base = _base_0, -- 70
		__name = "SlopSkull", -- 70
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
	SlopSkull = _class_0 -- 70
end -- 91
local Paper -- 93
do -- 93
	local _class_0 -- 93
	local _parent_0 = Food -- 93
	local _base_0 = { -- 93
		PrintName = "Paper", -- 95
		Model = Model("models/props_lab/papersheet001a.mdl"), -- 96
		Hunger = -7, -- 97
		Thirst = 10, -- 98
		Description = "A dirty scrap of used paper.\nThe writing is too faint to make out.", -- 100
		UseText = { -- 101
			"chokes down a sheet of paper.", -- 101
			"tears up and eats a sheet of paper.", -- 102
			"chews the paper into a stiff pulp and swallows.", -- 103
			"struggles to swallow a dry sheet of paper.", -- 104
			"eats paper.", -- 105
			"crumples up some paper and struggles to chew it.", -- 106
			"munches on a piece of paper." -- 107
		} -- 93
	} -- 93
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 108
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 93
			_base_0[_key_0] = _val_0 -- 93
		end -- 93
	end -- 108
	if _base_0.__index == nil then -- 93
		_base_0.__index = _base_0 -- 93
	end -- 108
	setmetatable(_base_0, _parent_0.__base) -- 93
	_class_0 = setmetatable({ -- 93
		__init = function(self, ...) -- 93
			return _class_0.__parent.__init(self, ...) -- 93
		end, -- 93
		__base = _base_0, -- 93
		__name = "Paper", -- 93
		__parent = _parent_0 -- 93
	}, { -- 93
		__index = function(cls, name) -- 93
			local val = rawget(_base_0, name) -- 93
			if val == nil then -- 93
				local parent = rawget(cls, "__parent") -- 93
				if parent then -- 93
					return parent[name] -- 93
				end -- 93
			else -- 93
				return val -- 93
			end -- 93
		end, -- 93
		__call = function(cls, ...) -- 93
			local _self_0 = setmetatable({ }, _base_0) -- 93
			cls.__init(_self_0, ...) -- 93
			return _self_0 -- 93
		end -- 93
	}) -- 93
	_base_0.__class = _class_0 -- 93
	if _parent_0.__inherited then -- 93
		_parent_0.__inherited(_parent_0, _class_0) -- 93
	end -- 93
	Paper = _class_0 -- 93
end -- 108
local RibBone -- 110
do -- 110
	local _class_0 -- 110
	local _parent_0 = Food -- 110
	local _base_0 = { -- 110
		PrintName = "Dry Rib", -- 112
		Model = Model("models/Gibs/hgibs_rib.mdl"), -- 113
		Hunger = -8, -- 114
		HealthAdd = -7, -- 115
		RotTime = 240, -- 116
		Description = "A lone human rib.\nYou could chew the marrow out, but it'd probably hurt.", -- 118
		UseText = { -- 119
			"breaks a tooth chewing on a rib bone.", -- 119
			"sucks marrow and bone shards from the rib.", -- 120
			"cuts up their throat eating a rib bone.", -- 121
			"bleeds from the mouth as they eat a rib bone.", -- 122
			"eats a bone, like a vulture.", -- 123
			"chokes on the broken points of a rib bone." -- 124
		}, -- 127
		Precursor = { -- 128
			biomass = 1 -- 128
		} -- 110
	} -- 110
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 128
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 110
			_base_0[_key_0] = _val_0 -- 110
		end -- 110
	end -- 128
	if _base_0.__index == nil then -- 110
		_base_0.__index = _base_0 -- 110
	end -- 128
	setmetatable(_base_0, _parent_0.__base) -- 110
	_class_0 = setmetatable({ -- 110
		__init = function(self, ...) -- 110
			return _class_0.__parent.__init(self, ...) -- 110
		end, -- 110
		__base = _base_0, -- 110
		__name = "RibBone", -- 110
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
	RibBone = _class_0 -- 110
end -- 128
local Skin -- 130
do -- 130
	local _class_0 -- 130
	local _parent_0 = Food -- 130
	local _base_0 = { -- 130
		PrintName = "Skin", -- 132
		Description = "A greasy patch of some kind of hide.\nIt would probably taste nasty.", -- 133
		Model = Model("models/gibs/antlion_gib_small_2.mdl"), -- 134
		HealthAdd = function(self) -- 134
			return math.random(10, 20) -- 134
		end -- 130
	} -- 130
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 134
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 130
			_base_0[_key_0] = _val_0 -- 130
		end -- 130
	end -- 134
	if _base_0.__index == nil then -- 130
		_base_0.__index = _base_0 -- 130
	end -- 134
	setmetatable(_base_0, _parent_0.__base) -- 130
	_class_0 = setmetatable({ -- 130
		__init = function(self, ...) -- 130
			return _class_0.__parent.__init(self, ...) -- 130
		end, -- 130
		__base = _base_0, -- 130
		__name = "Skin", -- 130
		__parent = _parent_0 -- 130
	}, { -- 130
		__index = function(cls, name) -- 130
			local val = rawget(_base_0, name) -- 130
			if val == nil then -- 130
				local parent = rawget(cls, "__parent") -- 130
				if parent then -- 130
					return parent[name] -- 130
				end -- 130
			else -- 130
				return val -- 130
			end -- 130
		end, -- 130
		__call = function(cls, ...) -- 130
			local _self_0 = setmetatable({ }, _base_0) -- 130
			cls.__init(_self_0, ...) -- 130
			return _self_0 -- 130
		end -- 130
	}) -- 130
	_base_0.__class = _class_0 -- 130
	if _parent_0.__inherited then -- 130
		_parent_0.__inherited(_parent_0, _class_0) -- 130
	end -- 130
	Skin = _class_0 -- 130
end -- 134
local Abortion -- 136
do -- 136
	local _class_0 -- 136
	local _parent_0 = Food -- 136
	local _base_0 = { -- 136
		PrintName = "Abortion", -- 138
		Model = Model("models/props_c17/doll01.mdl"), -- 139
		Hunger = -23, -- 140
		Thirst = -20, -- 141
		HealthAdd = 20, -- 142
		RotTime = 240, -- 143
		Description = "An artificial baby that never got the chance to be born.\nDelicious.", -- 145
		UseText = { -- 146
			"eats a baby.", -- 146
			"rips apart an abortion and eats the pieces.", -- 147
			"bites the head off an abortion and swallows the rest.", -- 148
			"chews an abortion into pink paste.", -- 149
			"tears chunks off an abortion until it's all gone.", -- 150
			"eats an abortion, baby blood dribbling down their neck.", -- 151
			"eats an abortion legs-first." -- 152
		}, -- 155
		Eat = function(self, ply) -- 155
			_class_0.__parent.__base.Eat(self, ply) -- 156
			if CLIENT then -- 157
				return -- 157
			end -- 157
			return ply:AddStemCells(1) -- 158
		end -- 136
	} -- 136
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 158
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 136
			_base_0[_key_0] = _val_0 -- 136
		end -- 136
	end -- 158
	if _base_0.__index == nil then -- 136
		_base_0.__index = _base_0 -- 136
	end -- 158
	setmetatable(_base_0, _parent_0.__base) -- 136
	_class_0 = setmetatable({ -- 136
		__init = function(self, ...) -- 136
			return _class_0.__parent.__init(self, ...) -- 136
		end, -- 136
		__base = _base_0, -- 136
		__name = "Abortion", -- 136
		__parent = _parent_0 -- 136
	}, { -- 136
		__index = function(cls, name) -- 136
			local val = rawget(_base_0, name) -- 136
			if val == nil then -- 136
				local parent = rawget(cls, "__parent") -- 136
				if parent then -- 136
					return parent[name] -- 136
				end -- 136
			else -- 136
				return val -- 136
			end -- 136
		end, -- 136
		__call = function(cls, ...) -- 136
			local _self_0 = setmetatable({ }, _base_0) -- 136
			cls.__init(_self_0, ...) -- 136
			return _self_0 -- 136
		end -- 136
	}) -- 136
	_base_0.__class = _class_0 -- 136
	if _parent_0.__inherited then -- 136
		_parent_0.__inherited(_parent_0, _class_0) -- 136
	end -- 136
	Abortion = _class_0 -- 136
end -- 158
local LiveBaby -- 160
do -- 160
	local _class_0 -- 160
	local _parent_0 = Food -- 160
	local _base_0 = { -- 160
		PrintName = "Live baby", -- 162
		Model = Model("models/props_c17/doll01.mdl"), -- 163
		Hunger = -52, -- 164
		Thirst = -47, -- 165
		HealthAdd = 40, -- 166
		RotTime = 480, -- 167
		Description = "An artifical baby, born paralyzed below the eyes.\nIt will know nothing but fear and pain.", -- 169
		UseText = { -- 170
			"eats a living infant.", -- 170
			"chews the head off a live baby and drinks its blood.", -- 171
			"eats a baby alive.", -- 172
			"eats a live baby and tastes its tears.", -- 173
			"rips apart a living baby and eats the pieces.", -- 174
			"tears open a live baby and feeds on its entrails.", -- 175
			"eats a live baby as it cries silently." -- 176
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
		__name = "LiveBaby", -- 160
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
	LiveBaby = _class_0 -- 160
end -- 177
local SoyLoaf -- 179
do -- 179
	local _class_0 -- 179
	local _parent_0 = Food -- 179
	local _base_0 = { -- 179
		PrintName = "Soylent Loaf", -- 181
		Model = Model("models/leakgibs/antlion_gib_small_3.mdl"), -- 182
		Hunger = -15, -- 183
		Thirst = 3, -- 184
		Despair = 5, -- 185
		Description = "A chewy loaf of dried Long Pig byproducts.\nLoathsome food, but it'll keep for a century.", -- 187
		Price = 20, -- 189
		UseText = { -- 190
			"gnaws at a soylent loaf.", -- 190
			"chokes down a soylent loaf.", -- 191
			"struggles to eat a soylent loaf.", -- 192
			"chomps on a loaf of mummified meat.", -- 193
			"grinds their teeth on a soylent loaf.", -- 194
			"chews off a chunk from a soylent loaf.", -- 195
			"eats some soylent, like a good citizen should." -- 196
		} -- 179
	} -- 179
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 197
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 179
			_base_0[_key_0] = _val_0 -- 179
		end -- 179
	end -- 197
	if _base_0.__index == nil then -- 179
		_base_0.__index = _base_0 -- 179
	end -- 197
	setmetatable(_base_0, _parent_0.__base) -- 179
	_class_0 = setmetatable({ -- 179
		__init = function(self, ...) -- 179
			return _class_0.__parent.__init(self, ...) -- 179
		end, -- 179
		__base = _base_0, -- 179
		__name = "SoyLoaf", -- 179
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
	SoyLoaf = _class_0 -- 179
end -- 197
local Boot -- 199
do -- 199
	local _class_0 -- 199
	local _parent_0 = Food -- 199
	local _base_0 = { -- 199
		PrintName = "Boot", -- 201
		Model = Model("models/props_junk/Shoe001a.mdl"), -- 202
		AddHealth = -4, -- 203
		Hunger = -5, -- 204
		Thirst = 40, -- 205
		Despair = 40, -- 206
		Description = "A dirty old boot, nearly fallen apart.", -- 208
		UseText = { -- 209
			"chews on a nasty boot!", -- 209
			"chokes on an old boot.", -- 210
			"gnaws a boot to shreds.", -- 211
			"shoves a boot in their mouth!", -- 212
			"eats a rotten leather boot.", -- 213
			"devours a dirty old boot!", -- 214
			"eats a boot." -- 215
		} -- 199
	} -- 199
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 216
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 199
			_base_0[_key_0] = _val_0 -- 199
		end -- 199
	end -- 216
	if _base_0.__index == nil then -- 199
		_base_0.__index = _base_0 -- 199
	end -- 216
	setmetatable(_base_0, _parent_0.__base) -- 199
	_class_0 = setmetatable({ -- 199
		__init = function(self, ...) -- 199
			return _class_0.__parent.__init(self, ...) -- 199
		end, -- 199
		__base = _base_0, -- 199
		__name = "Boot", -- 199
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
	Boot = _class_0 -- 199
end -- 216
local MoldMelon -- 218
do -- 218
	local _class_0 -- 218
	local _parent_0 = Food -- 218
	local _base_0 = { -- 218
		PrintName = "Mold Melon", -- 220
		Model = Model("models/gibs/antlionegg01_chunk01c.mdl"), -- 221
		AddHealth = 5, -- 222
		Hunger = function(self) -- 222
			return math.random(-10, -18) -- 222
		end, -- 223
		Description = "A pithy husk of fruit, fully colonized by white mold.", -- 225
		Price = 25, -- 227
		UseText = { -- 228
			"eats a moldy melon.", -- 228
			"devours a moldy chunk of melon.", -- 229
			"munches on a mold melon.", -- 230
			"feasts on a fungus fruit.", -- 231
			"tears into some mold melon.", -- 232
			"crunches up a mold melon.", -- 233
			"chows down on a mold melon." -- 234
		} -- 218
	} -- 218
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 235
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 218
			_base_0[_key_0] = _val_0 -- 218
		end -- 218
	end -- 235
	if _base_0.__index == nil then -- 218
		_base_0.__index = _base_0 -- 218
	end -- 235
	setmetatable(_base_0, _parent_0.__base) -- 218
	_class_0 = setmetatable({ -- 218
		__init = function(self, ...) -- 218
			return _class_0.__parent.__init(self, ...) -- 218
		end, -- 218
		__base = _base_0, -- 218
		__name = "MoldMelon", -- 218
		__parent = _parent_0 -- 218
	}, { -- 218
		__index = function(cls, name) -- 218
			local val = rawget(_base_0, name) -- 218
			if val == nil then -- 218
				local parent = rawget(cls, "__parent") -- 218
				if parent then -- 218
					return parent[name] -- 218
				end -- 218
			else -- 218
				return val -- 218
			end -- 218
		end, -- 218
		__call = function(cls, ...) -- 218
			local _self_0 = setmetatable({ }, _base_0) -- 218
			cls.__init(_self_0, ...) -- 218
			return _self_0 -- 218
		end -- 218
	}) -- 218
	_base_0.__class = _class_0 -- 218
	if _parent_0.__inherited then -- 218
		_parent_0.__inherited(_parent_0, _class_0) -- 218
	end -- 218
	MoldMelon = _class_0 -- 218
end -- 235
local DrinkFluid -- 237
do -- 237
	local _class_0 -- 237
	local _parent_0 = SOUND -- 237
	local _base_0 = { -- 237
		sound = (function() -- 238
			local _accum_0 = { } -- 238
			local _len_0 = 1 -- 238
			for i = 1, 2 do -- 238
				_accum_0[_len_0] = "npc/barnacle/barnacle_gulp" .. tostring(i) .. ".wav" -- 238
				_len_0 = _len_0 + 1 -- 238
			end -- 238
			return _accum_0 -- 238
		end)(), -- 239
		level = SNDLVL_65DB -- 237
	} -- 237
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 239
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 237
			_base_0[_key_0] = _val_0 -- 237
		end -- 237
	end -- 239
	if _base_0.__index == nil then -- 237
		_base_0.__index = _base_0 -- 237
	end -- 239
	setmetatable(_base_0, _parent_0.__base) -- 237
	_class_0 = setmetatable({ -- 237
		__init = function(self, ...) -- 237
			return _class_0.__parent.__init(self, ...) -- 237
		end, -- 237
		__base = _base_0, -- 237
		__name = "DrinkFluid", -- 237
		__parent = _parent_0 -- 237
	}, { -- 237
		__index = function(cls, name) -- 237
			local val = rawget(_base_0, name) -- 237
			if val == nil then -- 237
				local parent = rawget(cls, "__parent") -- 237
				if parent then -- 237
					return parent[name] -- 237
				end -- 237
			else -- 237
				return val -- 237
			end -- 237
		end, -- 237
		__call = function(cls, ...) -- 237
			local _self_0 = setmetatable({ }, _base_0) -- 237
			cls.__init(_self_0, ...) -- 237
			return _self_0 -- 237
		end -- 237
	}) -- 237
	_base_0.__class = _class_0 -- 237
	if _parent_0.__inherited then -- 237
		_parent_0.__inherited(_parent_0, _class_0) -- 237
	end -- 237
	DrinkFluid = _class_0 -- 237
end -- 239
local Drink -- 241
do -- 241
	local _class_0 -- 241
	local _parent_0 = Food -- 241
	local _base_0 = { -- 241
		Sound = "DrinkFluid" -- 241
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
		__name = "Drink", -- 241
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
	Drink = _class_0 -- 241
end -- 242
local FearBeer -- 244
do -- 244
	local _class_0 -- 244
	local _parent_0 = Drink -- 244
	local _base_0 = { -- 244
		PrintName = "Fear Beer", -- 246
		Model = Model("models/props_junk/garbage_glassbottle001a.mdl"), -- 247
		Thirst = -12, -- 248
		Despair = -15, -- 249
		Description = "A bottle of foul off-yellow liquid.\n'BEER' is hand-written on the label.", -- 251
		Price = 60, -- 253
		TrashClass = "trash/bottle/fearbeer", -- 255
		ImpactThreshold = 256, -- 257
		UseText = { -- 258
			"chugs a fear beer.", -- 258
			"downs a bottle of piss beer.", -- 259
			"drinks a ratty bottle of brew.", -- 260
			"quaffs a beer and grimaces.", -- 261
			"takes a swig of fear beer and shivers.", -- 262
			"guzzles a fear beer.", -- 263
			"chokes down some piss beer." -- 264
		}, -- 267
		Initialize = function(self) -- 267
			_class_0.__parent.__base.Initialize(self) -- 268
			if SERVER then -- 269
				return self:PrecacheGibs() -- 269
			end -- 269
		end, -- 271
		OnTakeDamage = function(self, dmg) -- 271
			_class_0.__parent.__base.OnTakeDamage(self, dmg) -- 272
			local types = DMG_CLUB + DMG_SLASH + DMG_BULLET + DMG_CRUSH -- 273
			if dmg:GetDamage() > 10 and dmg:IsDamageType(types) then -- 274
				self:Shatter(dmg:GetDamageForce()) -- 274
			end -- 274
			if attacker and IsValid(attacker) and attacker:IsPlayer() then -- 275
				if attacker:HasOddity(ODDITY_DELINQUENCY) then -- 276
					return attacker:AddDespair(-math.random(2, 4)) -- 277
				end -- 276
			end -- 275
		end, -- 279
		PhysicsCollide = function(self, data) -- 279
			_class_0.__parent.__base.PhysicsCollide(self, data) -- 280
			if CLIENT then -- 281
				return -- 281
			end -- 281
			if data.Speed > self.ImpactThreshold then -- 282
				if data.HitEntity and IsValid(data.HitEntity) then -- 283
					local attacker = self:GetNWEntity("evilrp_submitter") -- 284
					do -- 285
						local dmg = DamageInfo() -- 285
						dmg:SetDamage(25) -- 286
						if IsValid(attacker) then -- 287
							dmg:SetAttacker(attacker) -- 287
						end -- 287
						dmg:SetInflictor(self) -- 288
						dmg:SetDamageType(DMG_SLASH) -- 289
						dmg:SetDamagePosition(data.HitPos) -- 290
						data.HitEntity:TakeDamageInfo(dmg) -- 291
					end -- 285
				end -- 283
				local force = data.OurNewVelocity -- 292
				return self:Shatter(force) -- 293
			end -- 282
		end, -- 295
		Shatter = function(self, force) -- 295
			if self.broken then -- 296
				return -- 296
			end -- 296
			self.broken = true -- 297
			local pos = self:GetPos() -- 298
			local _list_0 = player.GetAll() -- 299
			for _index_0 = 1, #_list_0 do -- 299
				local ply = _list_0[_index_0] -- 299
				local _continue_0 = false -- 300
				repeat -- 300
					if not ply:HasOddity(ODDITY_DELINQUENCY) then -- 300
						_continue_0 = true -- 300
						break -- 300
					end -- 300
					if ply:CanSee(self) and ply:LookingInDirection(pos) then -- 301
						ply:AddDespair(-math.random(2, 4)) -- 302
					end -- 301
					_continue_0 = true -- 300
				until true -- 302
				if not _continue_0 then -- 302
					break -- 302
				end -- 302
			end -- 302
			do -- 303
				local ed = EffectData() -- 303
				ed:SetStart(pos) -- 304
				ed:SetOrigin(pos) -- 305
				ed:SetScale(8) -- 306
				util.Effect("GlassImpact", ed, true, true) -- 307
			end -- 303
			self:EmitSound("BottleSmash") -- 308
			self:GibBreakServer(force) -- 309
			return self:Remove() -- 310
		end -- 244
	} -- 244
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 310
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 244
			_base_0[_key_0] = _val_0 -- 244
		end -- 244
	end -- 310
	if _base_0.__index == nil then -- 244
		_base_0.__index = _base_0 -- 244
	end -- 310
	setmetatable(_base_0, _parent_0.__base) -- 244
	_class_0 = setmetatable({ -- 244
		__init = function(self, ...) -- 244
			return _class_0.__parent.__init(self, ...) -- 244
		end, -- 244
		__base = _base_0, -- 244
		__name = "FearBeer", -- 244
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
	FearBeer = _class_0 -- 244
end -- 310
local SmearBeer -- 312
do -- 312
	local _class_0 -- 312
	local _parent_0 = Drink -- 312
	local _base_0 = { -- 312
		PrintName = "Smear Beer", -- 314
		Model = Model("models/props_junk/garbage_glassbottle003a.mdl"), -- 315
		Thirst = -12, -- 316
		Despair = -35, -- 317
		Description = "A bottle of cloudy, greyish red booze.\nThe label is obscured with a smear of old blood.", -- 319
		Price = 95, -- 321
		TrashClass = "trash/bottle", -- 323
		ImpactThreshold = 256, -- 325
		UseText = { -- 326
			"chugs a smear beer.", -- 326
			"downs a bottle of red brew.", -- 327
			"drinks a cloudy bottle of beer.", -- 328
			"quaffs a smear beer and shivers.", -- 329
			"takes a swig of smear beer.", -- 330
			"guzzles a bloody beer.", -- 331
			"nurses a bottle of blood beer." -- 332
		}, -- 335
		Initialize = function(self) -- 335
			_class_0.__parent.__base.Initialize(self) -- 336
			if SERVER then -- 337
				return self:PrecacheGibs() -- 337
			end -- 337
		end, -- 339
		OnTakeDamage = function(self, dmg) -- 339
			_class_0.__parent.__base.OnTakeDamage(self, dmg) -- 340
			local types = DMG_CLUB + DMG_SLASH + DMG_BULLET + DMG_CRUSH -- 341
			if dmg:GetDamage() > 10 and dmg:IsDamageType(types) then -- 342
				self:Shatter(dmg:GetDamageForce()) -- 342
			end -- 342
			if attacker and IsValid(attacker) and attacker:IsPlayer() then -- 343
				if attacker:HasOddity(ODDITY_DELINQUENCY) then -- 344
					return attacker:AddDespair(-math.random(2, 4)) -- 345
				end -- 344
			end -- 343
		end, -- 347
		PhysicsCollide = function(self, data) -- 347
			_class_0.__parent.__base.PhysicsCollide(self, data) -- 348
			if CLIENT then -- 349
				return -- 349
			end -- 349
			if data.Speed > self.ImpactThreshold then -- 350
				if data.HitEntity and IsValid(data.HitEntity) then -- 351
					local attacker = self:GetNWEntity("evilrp_submitter") -- 352
					do -- 353
						local dmg = DamageInfo() -- 353
						dmg:SetDamage(25) -- 354
						if IsValid(attacker) then -- 355
							dmg:SetAttacker(attacker) -- 355
						end -- 355
						dmg:SetInflictor(self) -- 356
						dmg:SetDamageType(DMG_SLASH) -- 357
						dmg:SetDamagePosition(data.HitPos) -- 358
						data.HitEntity:TakeDamageInfo(dmg) -- 359
					end -- 353
				end -- 351
				local force = data.OurNewVelocity -- 360
				return self:Shatter(force) -- 361
			end -- 350
		end, -- 363
		Shatter = function(self, force) -- 363
			if self.broken then -- 364
				return -- 364
			end -- 364
			self.broken = true -- 365
			local pos = self:GetPos() -- 366
			local _list_0 = player.GetAll() -- 367
			for _index_0 = 1, #_list_0 do -- 367
				local ply = _list_0[_index_0] -- 367
				local _continue_0 = false -- 368
				repeat -- 368
					if not ply:HasOddity(ODDITY_DELINQUENCY) then -- 368
						_continue_0 = true -- 368
						break -- 368
					end -- 368
					if ply:CanSee(self) and ply:LookingInDirection(pos) then -- 369
						ply:AddDespair(-math.random(2, 4)) -- 370
					end -- 369
					_continue_0 = true -- 368
				until true -- 370
				if not _continue_0 then -- 370
					break -- 370
				end -- 370
			end -- 370
			do -- 371
				local ed = EffectData() -- 371
				ed:SetStart(pos) -- 372
				ed:SetOrigin(pos) -- 373
				ed:SetScale(8) -- 374
				util.Effect("GlassImpact", ed, true, true) -- 375
			end -- 371
			self:EmitSound("BottleSmash") -- 376
			self:GibBreakServer(force) -- 377
			return self:Remove() -- 378
		end -- 312
	} -- 312
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 378
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 312
			_base_0[_key_0] = _val_0 -- 312
		end -- 312
	end -- 378
	if _base_0.__index == nil then -- 312
		_base_0.__index = _base_0 -- 312
	end -- 378
	setmetatable(_base_0, _parent_0.__base) -- 312
	_class_0 = setmetatable({ -- 312
		__init = function(self, ...) -- 312
			return _class_0.__parent.__init(self, ...) -- 312
		end, -- 312
		__base = _base_0, -- 312
		__name = "SmearBeer", -- 312
		__parent = _parent_0 -- 312
	}, { -- 312
		__index = function(cls, name) -- 312
			local val = rawget(_base_0, name) -- 312
			if val == nil then -- 312
				local parent = rawget(cls, "__parent") -- 312
				if parent then -- 312
					return parent[name] -- 312
				end -- 312
			else -- 312
				return val -- 312
			end -- 312
		end, -- 312
		__call = function(cls, ...) -- 312
			local _self_0 = setmetatable({ }, _base_0) -- 312
			cls.__init(_self_0, ...) -- 312
			return _self_0 -- 312
		end -- 312
	}) -- 312
	_base_0.__class = _class_0 -- 312
	if _parent_0.__inherited then -- 312
		_parent_0.__inherited(_parent_0, _class_0) -- 312
	end -- 312
	SmearBeer = _class_0 -- 312
end -- 378
local Shake -- 380
do -- 380
	local _class_0 -- 380
	local _parent_0 = Drink -- 380
	local _base_0 = { -- 380
		PrintName = "Soylent Shake", -- 382
		Model = Model("models/props_junk/garbage_milkcarton001a.mdl"), -- 383
		Thirst = -40, -- 384
		Hunger = -40, -- 385
		Despair = 30, -- 386
		Description = "A jug full of partially blended human remains.\nIt's warm and chunky.", -- 388
		Price = 120, -- 390
		TrashClass = "trash/plastic/shake", -- 392
		UseText = { -- 393
			"chokes down a soylent shake.", -- 393
			"slurps up a soylent shake.", -- 394
			"swigs blended peoplemeat and shudders.", -- 395
			"struggles down a jug of human sludge.", -- 396
			"shoots back a bad protein shake.", -- 397
			"guzzles a meat smoothie.", -- 398
			"quaffs an entire soylent shake." -- 399
		} -- 380
	} -- 380
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 400
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 380
			_base_0[_key_0] = _val_0 -- 380
		end -- 380
	end -- 400
	if _base_0.__index == nil then -- 380
		_base_0.__index = _base_0 -- 380
	end -- 400
	setmetatable(_base_0, _parent_0.__base) -- 380
	_class_0 = setmetatable({ -- 380
		__init = function(self, ...) -- 380
			return _class_0.__parent.__init(self, ...) -- 380
		end, -- 380
		__base = _base_0, -- 380
		__name = "Shake", -- 380
		__parent = _parent_0 -- 380
	}, { -- 380
		__index = function(cls, name) -- 380
			local val = rawget(_base_0, name) -- 380
			if val == nil then -- 380
				local parent = rawget(cls, "__parent") -- 380
				if parent then -- 380
					return parent[name] -- 380
				end -- 380
			else -- 380
				return val -- 380
			end -- 380
		end, -- 380
		__call = function(cls, ...) -- 380
			local _self_0 = setmetatable({ }, _base_0) -- 380
			cls.__init(_self_0, ...) -- 380
			return _self_0 -- 380
		end -- 380
	}) -- 380
	_base_0.__class = _class_0 -- 380
	if _parent_0.__inherited then -- 380
		_parent_0.__inherited(_parent_0, _class_0) -- 380
	end -- 380
	Shake = _class_0 -- 380
end -- 400
local Twitchel -- 402
do -- 402
	local _class_0 -- 402
	local _parent_0 = Drink -- 402
	local _base_0 = { -- 402
		PrintName = "Twitchel", -- 404
		Model = Model("models/props_junk/garbage_plasticbottle003a.mdl"), -- 405
		Thirst = -44, -- 406
		Hunger = 6, -- 407
		Despair = 6, -- 408
		Description = "A bottle of refreshingly lukewarm, cloudy green drink.", -- 410
		Price = 80, -- 412
		TrashClass = "trash/plastic/twitchel", -- 414
		UseText = { -- 415
			"necks a bottle of twitchel.", -- 415
			"can't get enough of that green stuff.", -- 416
			"sucks down a bottle of twitchel.", -- 417
			"sips up their twitchel.", -- 418
			"pours twitchel down their throat.", -- 419
			"drinks a bottle of twitchel.", -- 420
			"slurps up a green drink." -- 421
		} -- 402
	} -- 402
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 422
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 402
			_base_0[_key_0] = _val_0 -- 402
		end -- 402
	end -- 422
	if _base_0.__index == nil then -- 402
		_base_0.__index = _base_0 -- 402
	end -- 422
	setmetatable(_base_0, _parent_0.__base) -- 402
	_class_0 = setmetatable({ -- 402
		__init = function(self, ...) -- 402
			return _class_0.__parent.__init(self, ...) -- 402
		end, -- 402
		__base = _base_0, -- 402
		__name = "Twitchel", -- 402
		__parent = _parent_0 -- 402
	}, { -- 402
		__index = function(cls, name) -- 402
			local val = rawget(_base_0, name) -- 402
			if val == nil then -- 402
				local parent = rawget(cls, "__parent") -- 402
				if parent then -- 402
					return parent[name] -- 402
				end -- 402
			else -- 402
				return val -- 402
			end -- 402
		end, -- 402
		__call = function(cls, ...) -- 402
			local _self_0 = setmetatable({ }, _base_0) -- 402
			cls.__init(_self_0, ...) -- 402
			return _self_0 -- 402
		end -- 402
	}) -- 402
	_base_0.__class = _class_0 -- 402
	if _parent_0.__inherited then -- 402
		_parent_0.__inherited(_parent_0, _class_0) -- 402
	end -- 402
	Twitchel = _class_0 -- 402
end -- 422
local TakeMeds -- 424
do -- 424
	local _class_0 -- 424
	local _parent_0 = SOUND -- 424
	local _base_0 = { -- 424
		sound = (function() -- 425
			local _accum_0 = { } -- 425
			local _len_0 = 1 -- 425
			for i = 1, 3 do -- 425
				_accum_0[_len_0] = "npc/zombie/zombie_pain" .. tostring(i) .. ".wav" -- 425
				_len_0 = _len_0 + 1 -- 425
			end -- 425
			return _accum_0 -- 425
		end)() -- 424
	} -- 424
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 425
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 424
			_base_0[_key_0] = _val_0 -- 424
		end -- 424
	end -- 425
	if _base_0.__index == nil then -- 424
		_base_0.__index = _base_0 -- 424
	end -- 425
	setmetatable(_base_0, _parent_0.__base) -- 424
	_class_0 = setmetatable({ -- 424
		__init = function(self, ...) -- 424
			return _class_0.__parent.__init(self, ...) -- 424
		end, -- 424
		__base = _base_0, -- 424
		__name = "TakeMeds", -- 424
		__parent = _parent_0 -- 424
	}, { -- 424
		__index = function(cls, name) -- 424
			local val = rawget(_base_0, name) -- 424
			if val == nil then -- 424
				local parent = rawget(cls, "__parent") -- 424
				if parent then -- 424
					return parent[name] -- 424
				end -- 424
			else -- 424
				return val -- 424
			end -- 424
		end, -- 424
		__call = function(cls, ...) -- 424
			local _self_0 = setmetatable({ }, _base_0) -- 424
			cls.__init(_self_0, ...) -- 424
			return _self_0 -- 424
		end -- 424
	}) -- 424
	_base_0.__class = _class_0 -- 424
	if _parent_0.__inherited then -- 424
		_parent_0.__inherited(_parent_0, _class_0) -- 424
	end -- 424
	TakeMeds = _class_0 -- 424
end -- 425
local Medicine -- 427
do -- 427
	local _class_0 -- 427
	local _parent_0 = Food -- 427
	local _base_0 = { -- 427
		Sound = "TakeMeds" -- 427
	} -- 427
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 428
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 427
			_base_0[_key_0] = _val_0 -- 427
		end -- 427
	end -- 428
	if _base_0.__index == nil then -- 427
		_base_0.__index = _base_0 -- 427
	end -- 428
	setmetatable(_base_0, _parent_0.__base) -- 427
	_class_0 = setmetatable({ -- 427
		__init = function(self, ...) -- 427
			return _class_0.__parent.__init(self, ...) -- 427
		end, -- 427
		__base = _base_0, -- 427
		__name = "Medicine", -- 427
		__parent = _parent_0 -- 427
	}, { -- 427
		__index = function(cls, name) -- 427
			local val = rawget(_base_0, name) -- 427
			if val == nil then -- 427
				local parent = rawget(cls, "__parent") -- 427
				if parent then -- 427
					return parent[name] -- 427
				end -- 427
			else -- 427
				return val -- 427
			end -- 427
		end, -- 427
		__call = function(cls, ...) -- 427
			local _self_0 = setmetatable({ }, _base_0) -- 427
			cls.__init(_self_0, ...) -- 427
			return _self_0 -- 427
		end -- 427
	}) -- 427
	_base_0.__class = _class_0 -- 427
	if _parent_0.__inherited then -- 427
		_parent_0.__inherited(_parent_0, _class_0) -- 427
	end -- 427
	Medicine = _class_0 -- 427
end -- 428
local Pills -- 430
do -- 430
	local _class_0 -- 430
	local _parent_0 = Medicine -- 430
	local _base_0 = { -- 430
		PrintName = "Pills", -- 432
		Model = Model("models/props_lab/jar01b.mdl"), -- 433
		AddHealth = function(self) -- 433
			return math.random(-15, -30) -- 433
		end, -- 434
		Hunger = function(self) -- 434
			return math.random(30, 50) -- 434
		end, -- 435
		Thirst = function(self) -- 435
			return math.random(30, 60) -- 435
		end, -- 436
		Despair = function(self) -- 436
			return math.random(-60, -100) -- 436
		end, -- 438
		Description = "A white plastic bottle, full of random pills.", -- 440
		Price = 125, -- 442
		TrashClass = "trash/plastic/pills", -- 444
		UseText = { -- 445
			"throws a mess of pills into eir mouth.", -- 445
			"consumes the whole contents of a pill bottle.", -- 446
			"devours handfuls of scary-looking pills.", -- 447
			"chokes down some strange pills.", -- 448
			"takes eir medicine, like a good citizen should.", -- 449
			"swallows a mouthful of pills.", -- 450
			"takes an excessive dose of colorful pills.", -- 451
			"tosses back an entire bottle of pills.", -- 452
			"throws back a bottle of mystery pills." -- 453
		} -- 430
	} -- 430
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 454
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 430
			_base_0[_key_0] = _val_0 -- 430
		end -- 430
	end -- 454
	if _base_0.__index == nil then -- 430
		_base_0.__index = _base_0 -- 430
	end -- 454
	setmetatable(_base_0, _parent_0.__base) -- 430
	_class_0 = setmetatable({ -- 430
		__init = function(self, ...) -- 430
			return _class_0.__parent.__init(self, ...) -- 430
		end, -- 430
		__base = _base_0, -- 430
		__name = "Pills", -- 430
		__parent = _parent_0 -- 430
	}, { -- 430
		__index = function(cls, name) -- 430
			local val = rawget(_base_0, name) -- 430
			if val == nil then -- 430
				local parent = rawget(cls, "__parent") -- 430
				if parent then -- 430
					return parent[name] -- 430
				end -- 430
			else -- 430
				return val -- 430
			end -- 430
		end, -- 430
		__call = function(cls, ...) -- 430
			local _self_0 = setmetatable({ }, _base_0) -- 430
			cls.__init(_self_0, ...) -- 430
			return _self_0 -- 430
		end -- 430
	}) -- 430
	_base_0.__class = _class_0 -- 430
	if _parent_0.__inherited then -- 430
		_parent_0.__inherited(_parent_0, _class_0) -- 430
	end -- 430
	Pills = _class_0 -- 430
end -- 454
local TimeGas -- 456
do -- 456
	local _class_0 -- 456
	local _parent_0 = Medicine -- 456
	local _base_0 = { -- 456
		PrintName = "Time Gas", -- 458
		Model = Model("models/props_wasteland/prison_sinkchunk001e.mdl"), -- 459
		Sound = (function() -- 459
			local _accum_0 = { } -- 459
			local _len_0 = 1 -- 459
			for i = 2, 3 do -- 459
				_accum_0[_len_0] = "npc/fast_zombie/idle" .. tostring(i) -- 459
				_len_0 = _len_0 + 1 -- 459
			end -- 459
			return _accum_0 -- 459
		end)(), -- 460
		AddHealth = function(self) -- 460
			return math.random(20, 40) -- 460
		end, -- 461
		Hunger = function(self) -- 461
			return math.random(10, 20) -- 461
		end, -- 462
		Thirst = function(self) -- 462
			return math.random(20, 30) -- 462
		end, -- 463
		Despair = function(self) -- 463
			return math.random(0, 10) -- 463
		end, -- 465
		Description = "An inhaler of time acceleration gas.\nSpeeds up healing, and dying.", -- 467
		Price = 100, -- 469
		TrashClass = "trash/inhaler", -- 471
		UseText = { -- 472
			"breathes in some time gas.", -- 472
			"huffs a healing gas.", -- 473
			"isn't yet tired of the time gas.", -- 474
			"inhales a big cloud of time gas.", -- 475
			"takes a deep breath of time gas.", -- 476
			"drags in a lungful of time gas.", -- 477
			"sniffs up a cloud of time gas.", -- 478
			"huffs time gas from the rusty inhaler." -- 479
		} -- 456
	} -- 456
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 480
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 456
			_base_0[_key_0] = _val_0 -- 456
		end -- 456
	end -- 480
	if _base_0.__index == nil then -- 456
		_base_0.__index = _base_0 -- 456
	end -- 480
	setmetatable(_base_0, _parent_0.__base) -- 456
	_class_0 = setmetatable({ -- 456
		__init = function(self, ...) -- 456
			return _class_0.__parent.__init(self, ...) -- 456
		end, -- 456
		__base = _base_0, -- 456
		__name = "TimeGas", -- 456
		__parent = _parent_0 -- 456
	}, { -- 456
		__index = function(cls, name) -- 456
			local val = rawget(_base_0, name) -- 456
			if val == nil then -- 456
				local parent = rawget(cls, "__parent") -- 456
				if parent then -- 456
					return parent[name] -- 456
				end -- 456
			else -- 456
				return val -- 456
			end -- 456
		end, -- 456
		__call = function(cls, ...) -- 456
			local _self_0 = setmetatable({ }, _base_0) -- 456
			cls.__init(_self_0, ...) -- 456
			return _self_0 -- 456
		end -- 456
	}) -- 456
	_base_0.__class = _class_0 -- 456
	if _parent_0.__inherited then -- 456
		_parent_0.__inherited(_parent_0, _class_0) -- 456
	end -- 456
	TimeGas = _class_0 -- 456
end -- 480
local Bleach -- 482
do -- 482
	local _class_0 -- 482
	local _parent_0 = Medicine -- 482
	local _base_0 = { -- 482
		PrintName = "Chlorine", -- 484
		Model = Model("models/props_junk/garbage_plasticbottle002a"), -- 485
		Sound = "DrinkFluid", -- 486
		AddHealth = function(self) -- 486
			return math.random(75, 99) -- 486
		end, -- 487
		Hunger = 70, -- 488
		Thirst = 70, -- 489
		Despair = 70, -- 491
		Description = "A jug full of bleach.", -- 493
		Price = 100, -- 495
		TrashClass = "trash/plastic/bleach", -- 497
		UseText = { -- 498
			"drinks bleach.", -- 498
			"chugs an entire fucking jug of chlorine.", -- 499
			"unscrews a jug of bleach and pours it down the hatch.", -- 500
			"chokes down gulp after gulp of chlorine bleach." -- 501
		} -- 482
	} -- 482
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 502
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 482
			_base_0[_key_0] = _val_0 -- 482
		end -- 482
	end -- 502
	if _base_0.__index == nil then -- 482
		_base_0.__index = _base_0 -- 482
	end -- 502
	setmetatable(_base_0, _parent_0.__base) -- 482
	_class_0 = setmetatable({ -- 482
		__init = function(self, ...) -- 482
			return _class_0.__parent.__init(self, ...) -- 482
		end, -- 482
		__base = _base_0, -- 482
		__name = "Bleach", -- 482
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
	Bleach = _class_0 -- 482
end -- 502
local Mincemeat -- 506
do -- 506
	local _class_0 -- 506
	local _parent_0 = Food -- 506
	local _base_0 = { -- 506
		Sound = Sound("npc/barnacle/barnacle_crunch2.wav"), -- 509
		CanClass = "metal/metalcan", -- 510
		Canned = nil, -- 512
		PhysicsCollide = function(self, data, physobj) -- 512
			_class_0.__parent.__base.PhysicsCollide(self, data, physobj) -- 513
			if CLIENT then -- 514
				return -- 514
			end -- 514
			if not self.Canned then -- 515
				return -- 515
			end -- 515
			local can = data.HitEntity -- 516
			if not (IsValid(can) and can:GetClass() == self.CanClass) then -- 517
				return -- 517
			end -- 517
			if self.Processed or can.Processed then -- 518
				return -- 518
			end -- 518
			self.Processed = true -- 519
			can.Processed = true -- 520
			return timer.Simple(0, function() -- 523
				if not (IsValid(self) and IsValid(can)) then -- 524
					return -- 524
				end -- 524
				local pos = (self:GetPos() + can:GetPos()) / 2 -- 525
				local ang = can:GetAngles() -- 526
				local submitter = self:GetNWEntity("evilrp_submitter", NULL) -- 527
				self:Remove() -- 528
				can:Remove() -- 529
				local canned = ents.Create(self.Canned) -- 530
				if not IsValid(canned) then -- 531
					return -- 531
				end -- 531
				canned:SetPos(pos) -- 533
				canned:SetAngles(ang) -- 534
				canned:Spawn() -- 535
				canned:Activate() -- 536
				if IsValid(submitter) then -- 537
					canned:SetNWEntity("evilrp_submitter", submitter) -- 537
				end -- 537
				canned:EmitSound("physics/metal/metal_canister_impact_hard" .. tostring(math.random(1, 3)) .. ".wav") -- 538
				return canned -- 532
			end) -- 538
		end -- 506
	} -- 506
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 538
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 506
			_base_0[_key_0] = _val_0 -- 506
		end -- 506
	end -- 538
	if _base_0.__index == nil then -- 506
		_base_0.__index = _base_0 -- 506
	end -- 538
	setmetatable(_base_0, _parent_0.__base) -- 506
	_class_0 = setmetatable({ -- 506
		__init = function(self, ...) -- 506
			return _class_0.__parent.__init(self, ...) -- 506
		end, -- 506
		__base = _base_0, -- 506
		__name = "Mincemeat", -- 506
		__parent = _parent_0 -- 506
	}, { -- 506
		__index = function(cls, name) -- 506
			local val = rawget(_base_0, name) -- 506
			if val == nil then -- 506
				local parent = rawget(cls, "__parent") -- 506
				if parent then -- 506
					return parent[name] -- 506
				end -- 506
			else -- 506
				return val -- 506
			end -- 506
		end, -- 506
		__call = function(cls, ...) -- 506
			local _self_0 = setmetatable({ }, _base_0) -- 506
			cls.__init(_self_0, ...) -- 506
			return _self_0 -- 506
		end -- 506
	}) -- 506
	_base_0.__class = _class_0 -- 506
	if _parent_0.__inherited then -- 506
		_parent_0.__inherited(_parent_0, _class_0) -- 506
	end -- 506
	Mincemeat = _class_0 -- 506
end -- 538
local BugGuts -- 540
do -- 540
	local _class_0 -- 540
	local _parent_0 = Mincemeat -- 540
	local _base_0 = { -- 540
		PrintName = "Bug Guts", -- 542
		Model = Model("models/gibs/antlion_gib_medium_1.mdl"), -- 543
		Hunger = -10, -- 544
		Description = "Mashed up bug carcasses.\nReady for canning.", -- 545
		RotTime = 120, -- 547
		Canned = "item/food/can/bug", -- 549
		UseText = { -- 550
			"munches and crunches on a slop skull.", -- 550
			"slurps the brain matter out of a slop skull.", -- 551
			"digs around in a slop skull with their tongue.", -- 552
			"ravenously consumes a slop skull.", -- 553
			"gets pink sludge everywhere while eating a slop skull.", -- 554
			"scours a slop skull for brainmeat.", -- 555
			"cracks open a slop skull and slurps the brains out." -- 556
		}, -- 559
		Precursor = { -- 560
			biomass = 1 -- 560
		} -- 540
	} -- 540
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 560
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 540
			_base_0[_key_0] = _val_0 -- 540
		end -- 540
	end -- 560
	if _base_0.__index == nil then -- 540
		_base_0.__index = _base_0 -- 540
	end -- 560
	setmetatable(_base_0, _parent_0.__base) -- 540
	_class_0 = setmetatable({ -- 540
		__init = function(self, ...) -- 540
			return _class_0.__parent.__init(self, ...) -- 540
		end, -- 540
		__base = _base_0, -- 540
		__name = "BugGuts", -- 540
		__parent = _parent_0 -- 540
	}, { -- 540
		__index = function(cls, name) -- 540
			local val = rawget(_base_0, name) -- 540
			if val == nil then -- 540
				local parent = rawget(cls, "__parent") -- 540
				if parent then -- 540
					return parent[name] -- 540
				end -- 540
			else -- 540
				return val -- 540
			end -- 540
		end, -- 540
		__call = function(cls, ...) -- 540
			local _self_0 = setmetatable({ }, _base_0) -- 540
			cls.__init(_self_0, ...) -- 540
			return _self_0 -- 540
		end -- 540
	}) -- 540
	_base_0.__class = _class_0 -- 540
	if _parent_0.__inherited then -- 540
		_parent_0.__inherited(_parent_0, _class_0) -- 540
	end -- 540
	BugGuts = _class_0 -- 540
end -- 560
local Can -- 562
do -- 562
	local _class_0 -- 562
	local _parent_0 = Food -- 562
	local _base_0 = { -- 562
		Sound = "placenta/weapons/club.ogg" -- 562
	} -- 562
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 563
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 562
			_base_0[_key_0] = _val_0 -- 562
		end -- 562
	end -- 563
	if _base_0.__index == nil then -- 562
		_base_0.__index = _base_0 -- 562
	end -- 563
	setmetatable(_base_0, _parent_0.__base) -- 562
	_class_0 = setmetatable({ -- 562
		__init = function(self, ...) -- 562
			return _class_0.__parent.__init(self, ...) -- 562
		end, -- 562
		__base = _base_0, -- 562
		__name = "Can", -- 562
		__parent = _parent_0 -- 562
	}, { -- 562
		__index = function(cls, name) -- 562
			local val = rawget(_base_0, name) -- 562
			if val == nil then -- 562
				local parent = rawget(cls, "__parent") -- 562
				if parent then -- 562
					return parent[name] -- 562
				end -- 562
			else -- 562
				return val -- 562
			end -- 562
		end, -- 562
		__call = function(cls, ...) -- 562
			local _self_0 = setmetatable({ }, _base_0) -- 562
			cls.__init(_self_0, ...) -- 562
			return _self_0 -- 562
		end -- 562
	}) -- 562
	_base_0.__class = _class_0 -- 562
	if _parent_0.__inherited then -- 562
		_parent_0.__inherited(_parent_0, _class_0) -- 562
	end -- 562
	Can = _class_0 -- 562
end -- 563
local Bug -- 565
do -- 565
	local _class_0 -- 565
	local _parent_0 = Can -- 565
	local _base_0 = { -- 565
		PrintName = "Bug Soup", -- 567
		Model = Model("models/props_junk/food_pile_metalcan2.mdl"), -- 568
		Thirst = -10, -- 569
		Hunger = -20, -- 570
		Despair = 10, -- 571
		Description = "A jug full of partially blended bug remains.\nIt's warm and chunky.", -- 573
		Price = 30, -- 575
		TrashClass = "metal/usedcan/usedbug", -- 577
		UseText = { -- 578
			"chokes down bug slurry.", -- 578
			"slurps up some bug juice.", -- 579
			"swigs blended bugs and shudders.", -- 580
			"shoots back a bad protein shake.", -- 581
			"guzzles a roach smoothie." -- 582
		} -- 565
	} -- 565
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 583
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 565
			_base_0[_key_0] = _val_0 -- 565
		end -- 565
	end -- 583
	if _base_0.__index == nil then -- 565
		_base_0.__index = _base_0 -- 565
	end -- 583
	setmetatable(_base_0, _parent_0.__base) -- 565
	_class_0 = setmetatable({ -- 565
		__init = function(self, ...) -- 565
			return _class_0.__parent.__init(self, ...) -- 565
		end, -- 565
		__base = _base_0, -- 565
		__name = "Bug", -- 565
		__parent = _parent_0 -- 565
	}, { -- 565
		__index = function(cls, name) -- 565
			local val = rawget(_base_0, name) -- 565
			if val == nil then -- 565
				local parent = rawget(cls, "__parent") -- 565
				if parent then -- 565
					return parent[name] -- 565
				end -- 565
			else -- 565
				return val -- 565
			end -- 565
		end, -- 565
		__call = function(cls, ...) -- 565
			local _self_0 = setmetatable({ }, _base_0) -- 565
			cls.__init(_self_0, ...) -- 565
			return _self_0 -- 565
		end -- 565
	}) -- 565
	_base_0.__class = _class_0 -- 565
	if _parent_0.__inherited then -- 565
		_parent_0.__inherited(_parent_0, _class_0) -- 565
	end -- 565
	Bug = _class_0 -- 565
	return _class_0 -- 583
end -- 583
