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
		Model = Model("models/Gibs/HGIBS.mdl"), -- 98
		Hunger = -10, -- 99
		Description = "A bloody, festering human skull.\nThe brain is still largely intact.", -- 100
		RotTime = 120, -- 102
		UseText = { -- 103
			"munches and crunches on a slop skull.", -- 103
			"slurps the brain matter out of a slop skull.", -- 104
			"digs around in a slop skull with their tongue.", -- 105
			"ravenously consumes a slop skull.", -- 106
			"gets pink sludge everywhere while eating a slop skull.", -- 107
			"scours a slop skull for brainmeat.", -- 108
			"cracks open a slop skull and slurps the brains out." -- 109
		}, -- 112
		Precursor = { -- 113
			biomass = 1 -- 113
		} -- 95
	} -- 95
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 113
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 95
			_base_0[_key_0] = _val_0 -- 95
		end -- 95
	end -- 113
	if _base_0.__index == nil then -- 95
		_base_0.__index = _base_0 -- 95
	end -- 113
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
end -- 113
local Paper -- 115
do -- 115
	local _class_0 -- 115
	local _parent_0 = Food -- 115
	local _base_0 = { -- 115
		PrintName = "Paper", -- 117
		Model = Model("models/props_lab/papersheet001a.mdl"), -- 118
		Hunger = -7, -- 119
		Thirst = 10, -- 120
		Description = "A dirty scrap of used paper.\nThe writing is too faint to make out.", -- 122
		UseText = { -- 123
			"chokes down a sheet of paper.", -- 123
			"tears up and eats a sheet of paper.", -- 124
			"chews the paper into a stiff pulp and swallows.", -- 125
			"struggles to swallow a dry sheet of paper.", -- 126
			"eats paper.", -- 127
			"crumples up some paper and struggles to chew it.", -- 128
			"munches on a piece of paper." -- 129
		} -- 115
	} -- 115
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 130
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 115
			_base_0[_key_0] = _val_0 -- 115
		end -- 115
	end -- 130
	if _base_0.__index == nil then -- 115
		_base_0.__index = _base_0 -- 115
	end -- 130
	setmetatable(_base_0, _parent_0.__base) -- 115
	_class_0 = setmetatable({ -- 115
		__init = function(self, ...) -- 115
			return _class_0.__parent.__init(self, ...) -- 115
		end, -- 115
		__base = _base_0, -- 115
		__name = "Paper", -- 115
		__parent = _parent_0 -- 115
	}, { -- 115
		__index = function(cls, name) -- 115
			local val = rawget(_base_0, name) -- 115
			if val == nil then -- 115
				local parent = rawget(cls, "__parent") -- 115
				if parent then -- 115
					return parent[name] -- 115
				end -- 115
			else -- 115
				return val -- 115
			end -- 115
		end, -- 115
		__call = function(cls, ...) -- 115
			local _self_0 = setmetatable({ }, _base_0) -- 115
			cls.__init(_self_0, ...) -- 115
			return _self_0 -- 115
		end -- 115
	}) -- 115
	_base_0.__class = _class_0 -- 115
	if _parent_0.__inherited then -- 115
		_parent_0.__inherited(_parent_0, _class_0) -- 115
	end -- 115
	Paper = _class_0 -- 115
end -- 130
local RibBone -- 132
do -- 132
	local _class_0 -- 132
	local _parent_0 = Food -- 132
	local _base_0 = { -- 132
		PrintName = "Dry Rib", -- 134
		Model = Model("models/Gibs/hgibs_rib.mdl"), -- 135
		Hunger = -8, -- 136
		HealthAdd = -7, -- 137
		RotTime = 240, -- 138
		Description = "A lone human rib.\nYou could chew the marrow out, but it'd probably hurt.", -- 140
		UseText = { -- 141
			"breaks a tooth chewing on a rib bone.", -- 141
			"sucks marrow and bone shards from the rib.", -- 142
			"cuts up their throat eating a rib bone.", -- 143
			"bleeds from the mouth as they eat a rib bone.", -- 144
			"eats a bone, like a vulture.", -- 145
			"chokes on the broken points of a rib bone." -- 146
		}, -- 149
		Precursor = { -- 150
			biomass = 1 -- 150
		} -- 132
	} -- 132
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 150
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 132
			_base_0[_key_0] = _val_0 -- 132
		end -- 132
	end -- 150
	if _base_0.__index == nil then -- 132
		_base_0.__index = _base_0 -- 132
	end -- 150
	setmetatable(_base_0, _parent_0.__base) -- 132
	_class_0 = setmetatable({ -- 132
		__init = function(self, ...) -- 132
			return _class_0.__parent.__init(self, ...) -- 132
		end, -- 132
		__base = _base_0, -- 132
		__name = "RibBone", -- 132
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
	RibBone = _class_0 -- 132
end -- 150
local Skin -- 152
do -- 152
	local _class_0 -- 152
	local _parent_0 = Food -- 152
	local _base_0 = { -- 152
		PrintName = "Skin", -- 154
		Description = "A greasy patch of some kind of hide.\nIt would probably taste nasty.", -- 155
		Model = Model("models/gibs/antlion_gib_small_2.mdl"), -- 156
		HealthAdd = function(self) -- 156
			return math.random(10, 20) -- 156
		end -- 152
	} -- 152
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 156
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 152
			_base_0[_key_0] = _val_0 -- 152
		end -- 152
	end -- 156
	if _base_0.__index == nil then -- 152
		_base_0.__index = _base_0 -- 152
	end -- 156
	setmetatable(_base_0, _parent_0.__base) -- 152
	_class_0 = setmetatable({ -- 152
		__init = function(self, ...) -- 152
			return _class_0.__parent.__init(self, ...) -- 152
		end, -- 152
		__base = _base_0, -- 152
		__name = "Skin", -- 152
		__parent = _parent_0 -- 152
	}, { -- 152
		__index = function(cls, name) -- 152
			local val = rawget(_base_0, name) -- 152
			if val == nil then -- 152
				local parent = rawget(cls, "__parent") -- 152
				if parent then -- 152
					return parent[name] -- 152
				end -- 152
			else -- 152
				return val -- 152
			end -- 152
		end, -- 152
		__call = function(cls, ...) -- 152
			local _self_0 = setmetatable({ }, _base_0) -- 152
			cls.__init(_self_0, ...) -- 152
			return _self_0 -- 152
		end -- 152
	}) -- 152
	_base_0.__class = _class_0 -- 152
	if _parent_0.__inherited then -- 152
		_parent_0.__inherited(_parent_0, _class_0) -- 152
	end -- 152
	Skin = _class_0 -- 152
end -- 156
local Abortion -- 158
do -- 158
	local _class_0 -- 158
	local _parent_0 = Food -- 158
	local _base_0 = { -- 158
		PrintName = "Abortion", -- 160
		Model = Model("models/props_c17/doll01.mdl"), -- 161
		Hunger = -23, -- 162
		Thirst = -20, -- 163
		HealthAdd = 20, -- 164
		RotTime = 240, -- 165
		Description = "An artificial baby that never got the chance to be born.\nDelicious.", -- 167
		UseText = { -- 168
			"eats a baby.", -- 168
			"rips apart an abortion and eats the pieces.", -- 169
			"bites the head off an abortion and swallows the rest.", -- 170
			"chews an abortion into pink paste.", -- 171
			"tears chunks off an abortion until it's all gone.", -- 172
			"eats an abortion, baby blood dribbling down their neck.", -- 173
			"eats an abortion legs-first." -- 174
		}, -- 177
		Eat = function(self, ply) -- 177
			_class_0.__parent.__base.Eat(self, ply) -- 178
			if CLIENT then -- 179
				return -- 179
			end -- 179
			return ply:AddStemCells(1) -- 180
		end -- 158
	} -- 158
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 180
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 158
			_base_0[_key_0] = _val_0 -- 158
		end -- 158
	end -- 180
	if _base_0.__index == nil then -- 158
		_base_0.__index = _base_0 -- 158
	end -- 180
	setmetatable(_base_0, _parent_0.__base) -- 158
	_class_0 = setmetatable({ -- 158
		__init = function(self, ...) -- 158
			return _class_0.__parent.__init(self, ...) -- 158
		end, -- 158
		__base = _base_0, -- 158
		__name = "Abortion", -- 158
		__parent = _parent_0 -- 158
	}, { -- 158
		__index = function(cls, name) -- 158
			local val = rawget(_base_0, name) -- 158
			if val == nil then -- 158
				local parent = rawget(cls, "__parent") -- 158
				if parent then -- 158
					return parent[name] -- 158
				end -- 158
			else -- 158
				return val -- 158
			end -- 158
		end, -- 158
		__call = function(cls, ...) -- 158
			local _self_0 = setmetatable({ }, _base_0) -- 158
			cls.__init(_self_0, ...) -- 158
			return _self_0 -- 158
		end -- 158
	}) -- 158
	_base_0.__class = _class_0 -- 158
	if _parent_0.__inherited then -- 158
		_parent_0.__inherited(_parent_0, _class_0) -- 158
	end -- 158
	Abortion = _class_0 -- 158
end -- 180
local LiveBaby -- 182
do -- 182
	local _class_0 -- 182
	local _parent_0 = Food -- 182
	local _base_0 = { -- 182
		PrintName = "Live baby", -- 184
		Model = Model("models/props_c17/doll01.mdl"), -- 185
		Hunger = -52, -- 186
		Thirst = -47, -- 187
		HealthAdd = 40, -- 188
		RotTime = 480, -- 189
		Description = "An artifical baby, born paralyzed below the eyes.\nIt will know nothing but fear and pain.", -- 191
		UseText = { -- 192
			"eats a living infant.", -- 192
			"chews the head off a live baby and drinks its blood.", -- 193
			"eats a baby alive.", -- 194
			"eats a live baby and tastes its tears.", -- 195
			"rips apart a living baby and eats the pieces.", -- 196
			"tears open a live baby and feeds on its entrails.", -- 197
			"eats a live baby as it cries silently." -- 198
		} -- 182
	} -- 182
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 199
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 182
			_base_0[_key_0] = _val_0 -- 182
		end -- 182
	end -- 199
	if _base_0.__index == nil then -- 182
		_base_0.__index = _base_0 -- 182
	end -- 199
	setmetatable(_base_0, _parent_0.__base) -- 182
	_class_0 = setmetatable({ -- 182
		__init = function(self, ...) -- 182
			return _class_0.__parent.__init(self, ...) -- 182
		end, -- 182
		__base = _base_0, -- 182
		__name = "LiveBaby", -- 182
		__parent = _parent_0 -- 182
	}, { -- 182
		__index = function(cls, name) -- 182
			local val = rawget(_base_0, name) -- 182
			if val == nil then -- 182
				local parent = rawget(cls, "__parent") -- 182
				if parent then -- 182
					return parent[name] -- 182
				end -- 182
			else -- 182
				return val -- 182
			end -- 182
		end, -- 182
		__call = function(cls, ...) -- 182
			local _self_0 = setmetatable({ }, _base_0) -- 182
			cls.__init(_self_0, ...) -- 182
			return _self_0 -- 182
		end -- 182
	}) -- 182
	_base_0.__class = _class_0 -- 182
	if _parent_0.__inherited then -- 182
		_parent_0.__inherited(_parent_0, _class_0) -- 182
	end -- 182
	LiveBaby = _class_0 -- 182
end -- 199
local SoyLoaf -- 201
do -- 201
	local _class_0 -- 201
	local _parent_0 = Food -- 201
	local _base_0 = { -- 201
		PrintName = "Soylent Loaf", -- 203
		Model = Model("models/leakgibs/antlion_gib_small_3.mdl"), -- 204
		Hunger = -15, -- 205
		Thirst = 3, -- 206
		Despair = 5, -- 207
		Description = "A chewy loaf of dried Long Pig byproducts.\nLoathsome food, but it'll keep for a century.", -- 209
		Price = 20, -- 211
		UseText = { -- 212
			"gnaws at a soylent loaf.", -- 212
			"chokes down a soylent loaf.", -- 213
			"struggles to eat a soylent loaf.", -- 214
			"chomps on a loaf of mummified meat.", -- 215
			"grinds their teeth on a soylent loaf.", -- 216
			"chews off a chunk from a soylent loaf.", -- 217
			"eats some soylent, like a good citizen should." -- 218
		} -- 201
	} -- 201
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 219
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 201
			_base_0[_key_0] = _val_0 -- 201
		end -- 201
	end -- 219
	if _base_0.__index == nil then -- 201
		_base_0.__index = _base_0 -- 201
	end -- 219
	setmetatable(_base_0, _parent_0.__base) -- 201
	_class_0 = setmetatable({ -- 201
		__init = function(self, ...) -- 201
			return _class_0.__parent.__init(self, ...) -- 201
		end, -- 201
		__base = _base_0, -- 201
		__name = "SoyLoaf", -- 201
		__parent = _parent_0 -- 201
	}, { -- 201
		__index = function(cls, name) -- 201
			local val = rawget(_base_0, name) -- 201
			if val == nil then -- 201
				local parent = rawget(cls, "__parent") -- 201
				if parent then -- 201
					return parent[name] -- 201
				end -- 201
			else -- 201
				return val -- 201
			end -- 201
		end, -- 201
		__call = function(cls, ...) -- 201
			local _self_0 = setmetatable({ }, _base_0) -- 201
			cls.__init(_self_0, ...) -- 201
			return _self_0 -- 201
		end -- 201
	}) -- 201
	_base_0.__class = _class_0 -- 201
	if _parent_0.__inherited then -- 201
		_parent_0.__inherited(_parent_0, _class_0) -- 201
	end -- 201
	SoyLoaf = _class_0 -- 201
end -- 219
local Boot -- 221
do -- 221
	local _class_0 -- 221
	local _parent_0 = Food -- 221
	local _base_0 = { -- 221
		PrintName = "Boot", -- 223
		Model = Model("models/props_junk/Shoe001a.mdl"), -- 224
		AddHealth = -4, -- 225
		Hunger = -5, -- 226
		Thirst = 40, -- 227
		Despair = 40, -- 228
		Description = "A dirty old boot, nearly fallen apart.", -- 230
		UseText = { -- 231
			"chews on a nasty boot!", -- 231
			"chokes on an old boot.", -- 232
			"gnaws a boot to shreds.", -- 233
			"shoves a boot in their mouth!", -- 234
			"eats a rotten leather boot.", -- 235
			"devours a dirty old boot!", -- 236
			"eats a boot." -- 237
		} -- 221
	} -- 221
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 238
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 221
			_base_0[_key_0] = _val_0 -- 221
		end -- 221
	end -- 238
	if _base_0.__index == nil then -- 221
		_base_0.__index = _base_0 -- 221
	end -- 238
	setmetatable(_base_0, _parent_0.__base) -- 221
	_class_0 = setmetatable({ -- 221
		__init = function(self, ...) -- 221
			return _class_0.__parent.__init(self, ...) -- 221
		end, -- 221
		__base = _base_0, -- 221
		__name = "Boot", -- 221
		__parent = _parent_0 -- 221
	}, { -- 221
		__index = function(cls, name) -- 221
			local val = rawget(_base_0, name) -- 221
			if val == nil then -- 221
				local parent = rawget(cls, "__parent") -- 221
				if parent then -- 221
					return parent[name] -- 221
				end -- 221
			else -- 221
				return val -- 221
			end -- 221
		end, -- 221
		__call = function(cls, ...) -- 221
			local _self_0 = setmetatable({ }, _base_0) -- 221
			cls.__init(_self_0, ...) -- 221
			return _self_0 -- 221
		end -- 221
	}) -- 221
	_base_0.__class = _class_0 -- 221
	if _parent_0.__inherited then -- 221
		_parent_0.__inherited(_parent_0, _class_0) -- 221
	end -- 221
	Boot = _class_0 -- 221
end -- 238
local MoldMelon -- 240
do -- 240
	local _class_0 -- 240
	local _parent_0 = Food -- 240
	local _base_0 = { -- 240
		PrintName = "Mold Melon", -- 242
		Model = Model("models/gibs/antlionegg01_chunk01c.mdl"), -- 243
		AddHealth = 5, -- 244
		Hunger = function(self) -- 244
			return math.random(-10, -18) -- 244
		end, -- 245
		Description = "A pithy husk of fruit, fully colonized by white mold.", -- 247
		Price = 25, -- 249
		UseText = { -- 250
			"eats a moldy melon.", -- 250
			"devours a moldy chunk of melon.", -- 251
			"munches on a mold melon.", -- 252
			"feasts on a fungus fruit.", -- 253
			"tears into some mold melon.", -- 254
			"crunches up a mold melon.", -- 255
			"chows down on a mold melon." -- 256
		} -- 240
	} -- 240
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 257
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 240
			_base_0[_key_0] = _val_0 -- 240
		end -- 240
	end -- 257
	if _base_0.__index == nil then -- 240
		_base_0.__index = _base_0 -- 240
	end -- 257
	setmetatable(_base_0, _parent_0.__base) -- 240
	_class_0 = setmetatable({ -- 240
		__init = function(self, ...) -- 240
			return _class_0.__parent.__init(self, ...) -- 240
		end, -- 240
		__base = _base_0, -- 240
		__name = "MoldMelon", -- 240
		__parent = _parent_0 -- 240
	}, { -- 240
		__index = function(cls, name) -- 240
			local val = rawget(_base_0, name) -- 240
			if val == nil then -- 240
				local parent = rawget(cls, "__parent") -- 240
				if parent then -- 240
					return parent[name] -- 240
				end -- 240
			else -- 240
				return val -- 240
			end -- 240
		end, -- 240
		__call = function(cls, ...) -- 240
			local _self_0 = setmetatable({ }, _base_0) -- 240
			cls.__init(_self_0, ...) -- 240
			return _self_0 -- 240
		end -- 240
	}) -- 240
	_base_0.__class = _class_0 -- 240
	if _parent_0.__inherited then -- 240
		_parent_0.__inherited(_parent_0, _class_0) -- 240
	end -- 240
	MoldMelon = _class_0 -- 240
end -- 257
local DrinkFluid -- 259
do -- 259
	local _class_0 -- 259
	local _parent_0 = SOUND -- 259
	local _base_0 = { -- 259
		sound = (function() -- 260
			local _accum_0 = { } -- 260
			local _len_0 = 1 -- 260
			for i = 1, 2 do -- 260
				_accum_0[_len_0] = "npc/barnacle/barnacle_gulp" .. tostring(i) .. ".wav" -- 260
				_len_0 = _len_0 + 1 -- 260
			end -- 260
			return _accum_0 -- 260
		end)(), -- 261
		level = SNDLVL_65DB -- 259
	} -- 259
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 261
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 259
			_base_0[_key_0] = _val_0 -- 259
		end -- 259
	end -- 261
	if _base_0.__index == nil then -- 259
		_base_0.__index = _base_0 -- 259
	end -- 261
	setmetatable(_base_0, _parent_0.__base) -- 259
	_class_0 = setmetatable({ -- 259
		__init = function(self, ...) -- 259
			return _class_0.__parent.__init(self, ...) -- 259
		end, -- 259
		__base = _base_0, -- 259
		__name = "DrinkFluid", -- 259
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
	DrinkFluid = _class_0 -- 259
end -- 261
local Drink -- 263
do -- 263
	local _class_0 -- 263
	local _parent_0 = Food -- 263
	local _base_0 = { -- 263
		Sound = "DrinkFluid" -- 263
	} -- 263
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 264
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 263
			_base_0[_key_0] = _val_0 -- 263
		end -- 263
	end -- 264
	if _base_0.__index == nil then -- 263
		_base_0.__index = _base_0 -- 263
	end -- 264
	setmetatable(_base_0, _parent_0.__base) -- 263
	_class_0 = setmetatable({ -- 263
		__init = function(self, ...) -- 263
			return _class_0.__parent.__init(self, ...) -- 263
		end, -- 263
		__base = _base_0, -- 263
		__name = "Drink", -- 263
		__parent = _parent_0 -- 263
	}, { -- 263
		__index = function(cls, name) -- 263
			local val = rawget(_base_0, name) -- 263
			if val == nil then -- 263
				local parent = rawget(cls, "__parent") -- 263
				if parent then -- 263
					return parent[name] -- 263
				end -- 263
			else -- 263
				return val -- 263
			end -- 263
		end, -- 263
		__call = function(cls, ...) -- 263
			local _self_0 = setmetatable({ }, _base_0) -- 263
			cls.__init(_self_0, ...) -- 263
			return _self_0 -- 263
		end -- 263
	}) -- 263
	_base_0.__class = _class_0 -- 263
	if _parent_0.__inherited then -- 263
		_parent_0.__inherited(_parent_0, _class_0) -- 263
	end -- 263
	Drink = _class_0 -- 263
end -- 264
local FearBeer -- 266
do -- 266
	local _class_0 -- 266
	local _parent_0 = Drink -- 266
	local _base_0 = { -- 266
		PrintName = "Fear Beer", -- 268
		Model = Model("models/props_junk/garbage_glassbottle001a.mdl"), -- 269
		Thirst = -12, -- 270
		Despair = -15, -- 271
		Description = "A bottle of foul off-yellow liquid.\n'BEER' is hand-written on the label.", -- 273
		Price = 60, -- 275
		TrashClass = "trash/bottle/fearbeer", -- 277
		ImpactThreshold = 256, -- 279
		UseText = { -- 280
			"chugs a fear beer.", -- 280
			"downs a bottle of piss beer.", -- 281
			"drinks a ratty bottle of brew.", -- 282
			"quaffs a beer and grimaces.", -- 283
			"takes a swig of fear beer and shivers.", -- 284
			"guzzles a fear beer.", -- 285
			"chokes down some piss beer." -- 286
		}, -- 289
		Initialize = function(self) -- 289
			_class_0.__parent.__base.Initialize(self) -- 290
			if SERVER then -- 291
				return self:PrecacheGibs() -- 291
			end -- 291
		end, -- 293
		OnTakeDamage = function(self, dmg) -- 293
			_class_0.__parent.__base.OnTakeDamage(self, dmg) -- 294
			local types = DMG_CLUB + DMG_SLASH + DMG_BULLET + DMG_CRUSH -- 295
			if dmg:GetDamage() > 10 and dmg:IsDamageType(types) then -- 296
				self:Shatter(dmg:GetDamageForce()) -- 296
			end -- 296
			if attacker and IsValid(attacker) and attacker:IsPlayer() then -- 297
				if attacker:HasOddity(ODDITY_DELINQUENCY) then -- 298
					return attacker:AddDespair(-math.random(2, 4)) -- 299
				end -- 298
			end -- 297
		end, -- 301
		PhysicsCollide = function(self, data) -- 301
			_class_0.__parent.__base.PhysicsCollide(self, data) -- 302
			if CLIENT then -- 303
				return -- 303
			end -- 303
			if data.Speed > self.ImpactThreshold then -- 304
				if data.HitEntity and IsValid(data.HitEntity) then -- 305
					local attacker = self:GetNWEntity("evilrp_submitter") -- 306
					do -- 307
						local dmg = DamageInfo() -- 307
						dmg:SetDamage(25) -- 308
						if IsValid(attacker) then -- 309
							dmg:SetAttacker(attacker) -- 309
						end -- 309
						dmg:SetInflictor(self) -- 310
						dmg:SetDamageType(DMG_SLASH) -- 311
						dmg:SetDamagePosition(data.HitPos) -- 312
						data.HitEntity:TakeDamageInfo(dmg) -- 313
					end -- 307
				end -- 305
				local force = data.OurNewVelocity -- 314
				return self:Shatter(force) -- 315
			end -- 304
		end, -- 317
		Shatter = function(self, force) -- 317
			if self.broken then -- 318
				return -- 318
			end -- 318
			self.broken = true -- 319
			local pos = self:GetPos() -- 320
			local _list_0 = player.GetAll() -- 321
			for _index_0 = 1, #_list_0 do -- 321
				local ply = _list_0[_index_0] -- 321
				local _continue_0 = false -- 322
				repeat -- 322
					if not ply:HasOddity(ODDITY_DELINQUENCY) then -- 322
						_continue_0 = true -- 322
						break -- 322
					end -- 322
					if ply:CanSee(self) and ply:LookingInDirection(pos) then -- 323
						ply:AddDespair(-math.random(2, 4)) -- 324
					end -- 323
					_continue_0 = true -- 322
				until true -- 324
				if not _continue_0 then -- 324
					break -- 324
				end -- 324
			end -- 324
			do -- 325
				local ed = EffectData() -- 325
				ed:SetStart(pos) -- 326
				ed:SetOrigin(pos) -- 327
				ed:SetScale(8) -- 328
				util.Effect("GlassImpact", ed, true, true) -- 329
			end -- 325
			self:EmitSound("BottleSmash") -- 330
			self:GibBreakServer(force) -- 331
			return self:Remove() -- 332
		end -- 266
	} -- 266
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 332
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 266
			_base_0[_key_0] = _val_0 -- 266
		end -- 266
	end -- 332
	if _base_0.__index == nil then -- 266
		_base_0.__index = _base_0 -- 266
	end -- 332
	setmetatable(_base_0, _parent_0.__base) -- 266
	_class_0 = setmetatable({ -- 266
		__init = function(self, ...) -- 266
			return _class_0.__parent.__init(self, ...) -- 266
		end, -- 266
		__base = _base_0, -- 266
		__name = "FearBeer", -- 266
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
	FearBeer = _class_0 -- 266
end -- 332
local SmearBeer -- 334
do -- 334
	local _class_0 -- 334
	local _parent_0 = Drink -- 334
	local _base_0 = { -- 334
		PrintName = "Smear Beer", -- 336
		Model = Model("models/props_junk/garbage_glassbottle003a.mdl"), -- 337
		Thirst = -12, -- 338
		Despair = -35, -- 339
		Description = "A bottle of cloudy, greyish red booze.\nThe label is obscured with a smear of old blood.", -- 341
		Price = 95, -- 343
		TrashClass = "trash/bottle", -- 345
		ImpactThreshold = 256, -- 347
		UseText = { -- 348
			"chugs a smear beer.", -- 348
			"downs a bottle of red brew.", -- 349
			"drinks a cloudy bottle of beer.", -- 350
			"quaffs a smear beer and shivers.", -- 351
			"takes a swig of smear beer.", -- 352
			"guzzles a bloody beer.", -- 353
			"nurses a bottle of blood beer." -- 354
		}, -- 357
		Initialize = function(self) -- 357
			_class_0.__parent.__base.Initialize(self) -- 358
			if SERVER then -- 359
				return self:PrecacheGibs() -- 359
			end -- 359
		end, -- 361
		OnTakeDamage = function(self, dmg) -- 361
			_class_0.__parent.__base.OnTakeDamage(self, dmg) -- 362
			local types = DMG_CLUB + DMG_SLASH + DMG_BULLET + DMG_CRUSH -- 363
			if dmg:GetDamage() > 10 and dmg:IsDamageType(types) then -- 364
				self:Shatter(dmg:GetDamageForce()) -- 364
			end -- 364
			if attacker and IsValid(attacker) and attacker:IsPlayer() then -- 365
				if attacker:HasOddity(ODDITY_DELINQUENCY) then -- 366
					return attacker:AddDespair(-math.random(2, 4)) -- 367
				end -- 366
			end -- 365
		end, -- 369
		PhysicsCollide = function(self, data) -- 369
			_class_0.__parent.__base.PhysicsCollide(self, data) -- 370
			if CLIENT then -- 371
				return -- 371
			end -- 371
			if data.Speed > self.ImpactThreshold then -- 372
				if data.HitEntity and IsValid(data.HitEntity) then -- 373
					local attacker = self:GetNWEntity("evilrp_submitter") -- 374
					do -- 375
						local dmg = DamageInfo() -- 375
						dmg:SetDamage(25) -- 376
						if IsValid(attacker) then -- 377
							dmg:SetAttacker(attacker) -- 377
						end -- 377
						dmg:SetInflictor(self) -- 378
						dmg:SetDamageType(DMG_SLASH) -- 379
						dmg:SetDamagePosition(data.HitPos) -- 380
						data.HitEntity:TakeDamageInfo(dmg) -- 381
					end -- 375
				end -- 373
				local force = data.OurNewVelocity -- 382
				return self:Shatter(force) -- 383
			end -- 372
		end, -- 385
		Shatter = function(self, force) -- 385
			if self.broken then -- 386
				return -- 386
			end -- 386
			self.broken = true -- 387
			local pos = self:GetPos() -- 388
			local _list_0 = player.GetAll() -- 389
			for _index_0 = 1, #_list_0 do -- 389
				local ply = _list_0[_index_0] -- 389
				local _continue_0 = false -- 390
				repeat -- 390
					if not ply:HasOddity(ODDITY_DELINQUENCY) then -- 390
						_continue_0 = true -- 390
						break -- 390
					end -- 390
					if ply:CanSee(self) and ply:LookingInDirection(pos) then -- 391
						ply:AddDespair(-math.random(2, 4)) -- 392
					end -- 391
					_continue_0 = true -- 390
				until true -- 392
				if not _continue_0 then -- 392
					break -- 392
				end -- 392
			end -- 392
			do -- 393
				local ed = EffectData() -- 393
				ed:SetStart(pos) -- 394
				ed:SetOrigin(pos) -- 395
				ed:SetScale(8) -- 396
				util.Effect("GlassImpact", ed, true, true) -- 397
			end -- 393
			self:EmitSound("BottleSmash") -- 398
			self:GibBreakServer(force) -- 399
			return self:Remove() -- 400
		end -- 334
	} -- 334
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 400
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 334
			_base_0[_key_0] = _val_0 -- 334
		end -- 334
	end -- 400
	if _base_0.__index == nil then -- 334
		_base_0.__index = _base_0 -- 334
	end -- 400
	setmetatable(_base_0, _parent_0.__base) -- 334
	_class_0 = setmetatable({ -- 334
		__init = function(self, ...) -- 334
			return _class_0.__parent.__init(self, ...) -- 334
		end, -- 334
		__base = _base_0, -- 334
		__name = "SmearBeer", -- 334
		__parent = _parent_0 -- 334
	}, { -- 334
		__index = function(cls, name) -- 334
			local val = rawget(_base_0, name) -- 334
			if val == nil then -- 334
				local parent = rawget(cls, "__parent") -- 334
				if parent then -- 334
					return parent[name] -- 334
				end -- 334
			else -- 334
				return val -- 334
			end -- 334
		end, -- 334
		__call = function(cls, ...) -- 334
			local _self_0 = setmetatable({ }, _base_0) -- 334
			cls.__init(_self_0, ...) -- 334
			return _self_0 -- 334
		end -- 334
	}) -- 334
	_base_0.__class = _class_0 -- 334
	if _parent_0.__inherited then -- 334
		_parent_0.__inherited(_parent_0, _class_0) -- 334
	end -- 334
	SmearBeer = _class_0 -- 334
end -- 400
local Shake -- 402
do -- 402
	local _class_0 -- 402
	local _parent_0 = Drink -- 402
	local _base_0 = { -- 402
		PrintName = "Soylent Shake", -- 404
		Model = Model("models/props_junk/garbage_milkcarton001a.mdl"), -- 405
		Thirst = -40, -- 406
		Hunger = -40, -- 407
		Despair = 30, -- 408
		Description = "A jug full of partially blended human remains.\nIt's warm and chunky.", -- 410
		Price = 120, -- 412
		TrashClass = "trash/plastic/shake", -- 414
		UseText = { -- 415
			"chokes down a soylent shake.", -- 415
			"slurps up a soylent shake.", -- 416
			"swigs blended peoplemeat and shudders.", -- 417
			"struggles down a jug of human sludge.", -- 418
			"shoots back a bad protein shake.", -- 419
			"guzzles a meat smoothie.", -- 420
			"quaffs an entire soylent shake." -- 421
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
		__name = "Shake", -- 402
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
	Shake = _class_0 -- 402
end -- 422
local Twitchel -- 424
do -- 424
	local _class_0 -- 424
	local _parent_0 = Drink -- 424
	local _base_0 = { -- 424
		PrintName = "Twitchel", -- 426
		Model = Model("models/props_junk/garbage_plasticbottle003a.mdl"), -- 427
		Thirst = -44, -- 428
		Hunger = 6, -- 429
		Despair = 6, -- 430
		Description = "A bottle of refreshingly lukewarm, cloudy green drink.", -- 432
		Price = 80, -- 434
		TrashClass = "trash/plastic/twitchel", -- 436
		UseText = { -- 437
			"necks a bottle of twitchel.", -- 437
			"can't get enough of that green stuff.", -- 438
			"sucks down a bottle of twitchel.", -- 439
			"sips up their twitchel.", -- 440
			"pours twitchel down their throat.", -- 441
			"drinks a bottle of twitchel.", -- 442
			"slurps up a green drink." -- 443
		} -- 424
	} -- 424
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 444
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 424
			_base_0[_key_0] = _val_0 -- 424
		end -- 424
	end -- 444
	if _base_0.__index == nil then -- 424
		_base_0.__index = _base_0 -- 424
	end -- 444
	setmetatable(_base_0, _parent_0.__base) -- 424
	_class_0 = setmetatable({ -- 424
		__init = function(self, ...) -- 424
			return _class_0.__parent.__init(self, ...) -- 424
		end, -- 424
		__base = _base_0, -- 424
		__name = "Twitchel", -- 424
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
	Twitchel = _class_0 -- 424
end -- 444
local TakeMeds -- 446
do -- 446
	local _class_0 -- 446
	local _parent_0 = SOUND -- 446
	local _base_0 = { -- 446
		sound = (function() -- 447
			local _accum_0 = { } -- 447
			local _len_0 = 1 -- 447
			for i = 1, 3 do -- 447
				_accum_0[_len_0] = "npc/zombie/zombie_pain" .. tostring(i) .. ".wav" -- 447
				_len_0 = _len_0 + 1 -- 447
			end -- 447
			return _accum_0 -- 447
		end)() -- 446
	} -- 446
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 447
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 446
			_base_0[_key_0] = _val_0 -- 446
		end -- 446
	end -- 447
	if _base_0.__index == nil then -- 446
		_base_0.__index = _base_0 -- 446
	end -- 447
	setmetatable(_base_0, _parent_0.__base) -- 446
	_class_0 = setmetatable({ -- 446
		__init = function(self, ...) -- 446
			return _class_0.__parent.__init(self, ...) -- 446
		end, -- 446
		__base = _base_0, -- 446
		__name = "TakeMeds", -- 446
		__parent = _parent_0 -- 446
	}, { -- 446
		__index = function(cls, name) -- 446
			local val = rawget(_base_0, name) -- 446
			if val == nil then -- 446
				local parent = rawget(cls, "__parent") -- 446
				if parent then -- 446
					return parent[name] -- 446
				end -- 446
			else -- 446
				return val -- 446
			end -- 446
		end, -- 446
		__call = function(cls, ...) -- 446
			local _self_0 = setmetatable({ }, _base_0) -- 446
			cls.__init(_self_0, ...) -- 446
			return _self_0 -- 446
		end -- 446
	}) -- 446
	_base_0.__class = _class_0 -- 446
	if _parent_0.__inherited then -- 446
		_parent_0.__inherited(_parent_0, _class_0) -- 446
	end -- 446
	TakeMeds = _class_0 -- 446
end -- 447
local Medicine -- 449
do -- 449
	local _class_0 -- 449
	local _parent_0 = Food -- 449
	local _base_0 = { -- 449
		Sound = "TakeMeds" -- 449
	} -- 449
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 450
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 449
			_base_0[_key_0] = _val_0 -- 449
		end -- 449
	end -- 450
	if _base_0.__index == nil then -- 449
		_base_0.__index = _base_0 -- 449
	end -- 450
	setmetatable(_base_0, _parent_0.__base) -- 449
	_class_0 = setmetatable({ -- 449
		__init = function(self, ...) -- 449
			return _class_0.__parent.__init(self, ...) -- 449
		end, -- 449
		__base = _base_0, -- 449
		__name = "Medicine", -- 449
		__parent = _parent_0 -- 449
	}, { -- 449
		__index = function(cls, name) -- 449
			local val = rawget(_base_0, name) -- 449
			if val == nil then -- 449
				local parent = rawget(cls, "__parent") -- 449
				if parent then -- 449
					return parent[name] -- 449
				end -- 449
			else -- 449
				return val -- 449
			end -- 449
		end, -- 449
		__call = function(cls, ...) -- 449
			local _self_0 = setmetatable({ }, _base_0) -- 449
			cls.__init(_self_0, ...) -- 449
			return _self_0 -- 449
		end -- 449
	}) -- 449
	_base_0.__class = _class_0 -- 449
	if _parent_0.__inherited then -- 449
		_parent_0.__inherited(_parent_0, _class_0) -- 449
	end -- 449
	Medicine = _class_0 -- 449
end -- 450
local Pills -- 452
do -- 452
	local _class_0 -- 452
	local _parent_0 = Medicine -- 452
	local _base_0 = { -- 452
		PrintName = "Pills", -- 454
		Model = Model("models/props_lab/jar01b.mdl"), -- 455
		AddHealth = function(self) -- 455
			return math.random(-15, -30) -- 455
		end, -- 456
		Hunger = function(self) -- 456
			return math.random(30, 50) -- 456
		end, -- 457
		Thirst = function(self) -- 457
			return math.random(30, 60) -- 457
		end, -- 458
		Despair = function(self) -- 458
			return math.random(-60, -100) -- 458
		end, -- 460
		Description = "A white plastic bottle, full of random pills.", -- 462
		Price = 125, -- 464
		TrashClass = "trash/plastic/pills", -- 466
		UseText = { -- 467
			"throws a mess of pills into eir mouth.", -- 467
			"consumes the whole contents of a pill bottle.", -- 468
			"devours handfuls of scary-looking pills.", -- 469
			"chokes down some strange pills.", -- 470
			"takes eir medicine, like a good citizen should.", -- 471
			"swallows a mouthful of pills.", -- 472
			"takes an excessive dose of colorful pills.", -- 473
			"tosses back an entire bottle of pills.", -- 474
			"throws back a bottle of mystery pills." -- 475
		} -- 452
	} -- 452
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 476
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 452
			_base_0[_key_0] = _val_0 -- 452
		end -- 452
	end -- 476
	if _base_0.__index == nil then -- 452
		_base_0.__index = _base_0 -- 452
	end -- 476
	setmetatable(_base_0, _parent_0.__base) -- 452
	_class_0 = setmetatable({ -- 452
		__init = function(self, ...) -- 452
			return _class_0.__parent.__init(self, ...) -- 452
		end, -- 452
		__base = _base_0, -- 452
		__name = "Pills", -- 452
		__parent = _parent_0 -- 452
	}, { -- 452
		__index = function(cls, name) -- 452
			local val = rawget(_base_0, name) -- 452
			if val == nil then -- 452
				local parent = rawget(cls, "__parent") -- 452
				if parent then -- 452
					return parent[name] -- 452
				end -- 452
			else -- 452
				return val -- 452
			end -- 452
		end, -- 452
		__call = function(cls, ...) -- 452
			local _self_0 = setmetatable({ }, _base_0) -- 452
			cls.__init(_self_0, ...) -- 452
			return _self_0 -- 452
		end -- 452
	}) -- 452
	_base_0.__class = _class_0 -- 452
	if _parent_0.__inherited then -- 452
		_parent_0.__inherited(_parent_0, _class_0) -- 452
	end -- 452
	Pills = _class_0 -- 452
end -- 476
local TimeGas -- 478
do -- 478
	local _class_0 -- 478
	local _parent_0 = Medicine -- 478
	local _base_0 = { -- 478
		PrintName = "Time Gas", -- 480
		Model = Model("models/props_wasteland/prison_sinkchunk001e.mdl"), -- 481
		Sound = (function() -- 481
			local _accum_0 = { } -- 481
			local _len_0 = 1 -- 481
			for i = 2, 3 do -- 481
				_accum_0[_len_0] = "npc/fast_zombie/idle" .. tostring(i) -- 481
				_len_0 = _len_0 + 1 -- 481
			end -- 481
			return _accum_0 -- 481
		end)(), -- 482
		AddHealth = function(self) -- 482
			return math.random(20, 40) -- 482
		end, -- 483
		Hunger = function(self) -- 483
			return math.random(10, 20) -- 483
		end, -- 484
		Thirst = function(self) -- 484
			return math.random(20, 30) -- 484
		end, -- 485
		Despair = function(self) -- 485
			return math.random(0, 10) -- 485
		end, -- 487
		Description = "An inhaler of time acceleration gas.\nSpeeds up healing, and dying.", -- 489
		Price = 100, -- 491
		TrashClass = "trash/inhaler", -- 493
		UseText = { -- 494
			"breathes in some time gas.", -- 494
			"huffs a healing gas.", -- 495
			"isn't yet tired of the time gas.", -- 496
			"inhales a big cloud of time gas.", -- 497
			"takes a deep breath of time gas.", -- 498
			"drags in a lungful of time gas.", -- 499
			"sniffs up a cloud of time gas.", -- 500
			"huffs time gas from the rusty inhaler." -- 501
		} -- 478
	} -- 478
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 502
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 478
			_base_0[_key_0] = _val_0 -- 478
		end -- 478
	end -- 502
	if _base_0.__index == nil then -- 478
		_base_0.__index = _base_0 -- 478
	end -- 502
	setmetatable(_base_0, _parent_0.__base) -- 478
	_class_0 = setmetatable({ -- 478
		__init = function(self, ...) -- 478
			return _class_0.__parent.__init(self, ...) -- 478
		end, -- 478
		__base = _base_0, -- 478
		__name = "TimeGas", -- 478
		__parent = _parent_0 -- 478
	}, { -- 478
		__index = function(cls, name) -- 478
			local val = rawget(_base_0, name) -- 478
			if val == nil then -- 478
				local parent = rawget(cls, "__parent") -- 478
				if parent then -- 478
					return parent[name] -- 478
				end -- 478
			else -- 478
				return val -- 478
			end -- 478
		end, -- 478
		__call = function(cls, ...) -- 478
			local _self_0 = setmetatable({ }, _base_0) -- 478
			cls.__init(_self_0, ...) -- 478
			return _self_0 -- 478
		end -- 478
	}) -- 478
	_base_0.__class = _class_0 -- 478
	if _parent_0.__inherited then -- 478
		_parent_0.__inherited(_parent_0, _class_0) -- 478
	end -- 478
	TimeGas = _class_0 -- 478
end -- 502
local Bleach -- 504
do -- 504
	local _class_0 -- 504
	local _parent_0 = Medicine -- 504
	local _base_0 = { -- 504
		PrintName = "Chlorine", -- 506
		Model = Model("models/props_junk/garbage_plasticbottle002a"), -- 507
		Sound = "DrinkFluid", -- 508
		AddHealth = function(self) -- 508
			return math.random(75, 99) -- 508
		end, -- 509
		Hunger = 70, -- 510
		Thirst = 70, -- 511
		Despair = 70, -- 513
		Description = "A jug full of bleach.", -- 515
		Price = 100, -- 517
		TrashClass = "trash/plastic/bleach", -- 519
		UseText = { -- 520
			"drinks bleach.", -- 520
			"chugs an entire fucking jug of chlorine.", -- 521
			"unscrews a jug of bleach and pours it down the hatch.", -- 522
			"chokes down gulp after gulp of chlorine bleach." -- 523
		} -- 504
	} -- 504
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 524
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 504
			_base_0[_key_0] = _val_0 -- 504
		end -- 504
	end -- 524
	if _base_0.__index == nil then -- 504
		_base_0.__index = _base_0 -- 504
	end -- 524
	setmetatable(_base_0, _parent_0.__base) -- 504
	_class_0 = setmetatable({ -- 504
		__init = function(self, ...) -- 504
			return _class_0.__parent.__init(self, ...) -- 504
		end, -- 504
		__base = _base_0, -- 504
		__name = "Bleach", -- 504
		__parent = _parent_0 -- 504
	}, { -- 504
		__index = function(cls, name) -- 504
			local val = rawget(_base_0, name) -- 504
			if val == nil then -- 504
				local parent = rawget(cls, "__parent") -- 504
				if parent then -- 504
					return parent[name] -- 504
				end -- 504
			else -- 504
				return val -- 504
			end -- 504
		end, -- 504
		__call = function(cls, ...) -- 504
			local _self_0 = setmetatable({ }, _base_0) -- 504
			cls.__init(_self_0, ...) -- 504
			return _self_0 -- 504
		end -- 504
	}) -- 504
	_base_0.__class = _class_0 -- 504
	if _parent_0.__inherited then -- 504
		_parent_0.__inherited(_parent_0, _class_0) -- 504
	end -- 504
	Bleach = _class_0 -- 504
	return _class_0 -- 524
end -- 524
