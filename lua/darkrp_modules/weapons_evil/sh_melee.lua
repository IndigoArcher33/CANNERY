-- [yue]: darkrp_modules\weapons_evil\sh_melee.yue
local Knife -- 1
do -- 1
	local _class_0 -- 1
	local _parent_0 = EvilRP_Melee -- 1
	local _base_0 = { -- 1
		PrintName = "Knife", -- 3
		Description = "Forged for precise cutting.", -- 5
		Slot = 0, -- 7
		Price = 150, -- 9
		SkinHarvest = true, -- 11
		Spawnable = true, -- 12
		UseHands = true, -- 14
		ViewModelFOV = 54, -- 16
		ViewModel = Model("models/weapons/cstrike/c_knife_t.mdl"), -- 17
		WorldModel = Model("models/weapons/w_knife_t.mdl"), -- 19
		ViewModelAppearance = { -- 20
			Material = "metal/citadel_metalwall090a" -- 20
		}, -- 21
		WorldModelAppearance = { -- 22
			Material = "metal/citadel_metalwall090a" -- 22
		}, -- 25
		HoldType = "knife", -- 26
		LowerHoldType = "normal", -- 28
		Primary = { -- 29
			ChargeTime = 0.4, -- 29
			Light = { -- 32
				Damage = 8, -- 32
				DamageType = DMG_SLASH, -- 33
				Range = 50, -- 35
				Delay = 0.3, -- 36
				Act = ACT_VM_MISSCENTER, -- 38
				Sound = { -- 40
					"weapons/knife/knife_hit1.wav", -- 40
					"weapons/knife/knife_slash1.wav" -- 40
				} -- 40
			}, -- 31
			Heavy = { -- 44
				Damage = 10, -- 44
				DamageType = DMG_SLASH, -- 45
				Range = 50, -- 47
				Delay = 0.5, -- 48
				Act = ACT_VM_MISSCENTER, -- 50
				Sound = { -- 52
					"weapons/knife/knife_hit1.wav", -- 52
					"weapons/knife/knife_slash1.wav" -- 52
				} -- 52
			} -- 43
		}, -- 56
		ChargeOffset = { -- 57
			Pos = Vector(0, 0, 0), -- 57
			Ang = Angle(0, -35, 0) -- 58
		} -- 1
	} -- 1
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 59
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 1
			_base_0[_key_0] = _val_0 -- 1
		end -- 1
	end -- 59
	if _base_0.__index == nil then -- 1
		_base_0.__index = _base_0 -- 1
	end -- 59
	setmetatable(_base_0, _parent_0.__base) -- 1
	_class_0 = setmetatable({ -- 1
		__init = function(self, ...) -- 1
			return _class_0.__parent.__init(self, ...) -- 1
		end, -- 1
		__base = _base_0, -- 1
		__name = "Knife", -- 1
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
	Knife = _class_0 -- 1
end -- 59
local Hammer -- 61
do -- 61
	local _class_0 -- 61
	local _parent_0 = EvilRP_Melee -- 61
	local _base_0 = { -- 61
		PrintName = "Hammer", -- 63
		Description = "A handy blunt tool.\nThey were used to build, now they destroy.", -- 65
		Slot = 0, -- 67
		Price = 50, -- 69
		Spawnable = true, -- 70
		UseHands = true, -- 72
		ViewModelFOV = 54, -- 74
		ViewModel = Model("models/tnb/weapons/c_hammer.mdl"), -- 75
		WorldModel = Model("models/tnb/weapons/w_hammer.mdl"), -- 77
		ViewModelAppearance = { -- 78
			Material = "dev/dev_lowermetaldoor02a" -- 78
		}, -- 79
		WorldModelAppearance = { -- 80
			Material = "dev/dev_lowermetaldoor02a" -- 80
		}, -- 82
		HoldType = "melee", -- 83
		LowerHoldType = "normal", -- 85
		Primary = { -- 86
			ChargeTime = 0.4, -- 86
			Light = { -- 89
				Damage = 10, -- 89
				DamageType = DMG_CLUB, -- 90
				Range = 40, -- 92
				Delay = 0.4, -- 93
				Act = { -- 95
					ACT_VM_MISSCENTER, -- 95
					ACT_VM_MISSCENTER -- 95
				}, -- 95
				Sound = { -- 97
					"placenta/weapons/shovel_hit.ogg", -- 97
					"placenta/weapons/shovel_hit3.ogg" -- 97
				} -- 97
			}, -- 88
			Heavy = { -- 101
				Damage = 25, -- 101
				DamageType = DMG_CLUB, -- 102
				Range = 75, -- 104
				Delay = 1, -- 105
				Act = ACT_VM_MISSCENTER, -- 107
				Sound = { -- 109
					"placenta/weapons/melee_frying_pan_01.wav", -- 109
					"placenta/weapons/melee_frying_pan_04.wav" -- 109
				} -- 109
			} -- 100
		}, -- 113
		ChargeOffset = { -- 114
			Pos = Vector(-15, 0, -10), -- 114
			Ang = Angle(-35, 0, 0) -- 115
		} -- 61
	} -- 61
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 116
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 61
			_base_0[_key_0] = _val_0 -- 61
		end -- 61
	end -- 116
	if _base_0.__index == nil then -- 61
		_base_0.__index = _base_0 -- 61
	end -- 116
	setmetatable(_base_0, _parent_0.__base) -- 61
	_class_0 = setmetatable({ -- 61
		__init = function(self, ...) -- 61
			return _class_0.__parent.__init(self, ...) -- 61
		end, -- 61
		__base = _base_0, -- 61
		__name = "Hammer", -- 61
		__parent = _parent_0 -- 61
	}, { -- 61
		__index = function(cls, name) -- 61
			local val = rawget(_base_0, name) -- 61
			if val == nil then -- 61
				local parent = rawget(cls, "__parent") -- 61
				if parent then -- 61
					return parent[name] -- 61
				end -- 61
			else -- 61
				return val -- 61
			end -- 61
		end, -- 61
		__call = function(cls, ...) -- 61
			local _self_0 = setmetatable({ }, _base_0) -- 61
			cls.__init(_self_0, ...) -- 61
			return _self_0 -- 61
		end -- 61
	}) -- 61
	_base_0.__class = _class_0 -- 61
	if _parent_0.__inherited then -- 61
		_parent_0.__inherited(_parent_0, _class_0) -- 61
	end -- 61
	Hammer = _class_0 -- 61
end -- 116
local Pipe -- 118
do -- 118
	local _class_0 -- 118
	local _parent_0 = EvilRP_Melee -- 118
	local _base_0 = { -- 118
		PrintName = "Pipe", -- 120
		Description = "Still bent.. but at least it can smash things now without breaking.", -- 122
		Slot = 0, -- 124
		Price = 100, -- 126
		Spawnable = true, -- 127
		UseHands = true, -- 129
		ViewModelFOV = 54, -- 131
		ViewModel = Model("models/tnb/weapons/c_pipe.mdl"), -- 132
		WorldModel = Model("models/props_canal/mattpipe.mdl"), -- 134
		ViewModelAppearance = { -- 135
			Material = "vehicle/metaltrain001d" -- 135
		}, -- 136
		WorldModelAppearance = { -- 137
			Material = "vehicle/metaltrain001d" -- 137
		}, -- 139
		HoldType = "melee", -- 140
		LowerHoldType = "normal", -- 142
		Primary = { -- 143
			ChargeTime = 1, -- 143
			Light = { -- 146
				Damage = 10, -- 146
				DamageType = DMG_CLUB, -- 147
				Range = 75, -- 149
				Delay = 0.8, -- 150
				Act = { -- 152
					ACT_VM_MISSCENTER, -- 152
					ACT_VM_MISSCENTER -- 152
				}, -- 152
				Sound = { -- 154
					"Weapon_Crowbar.Melee_Hit", -- 154
					"Weapon_Crowbar.Single" -- 154
				} -- 154
			}, -- 145
			Heavy = { -- 158
				Damage = 15, -- 158
				DamageType = DMG_CLUB, -- 159
				Range = 75, -- 161
				Delay = 1.2, -- 162
				Act = ACT_VM_MISSCENTER, -- 164
				Sound = { -- 166
					"Weapon_Crowbar.Melee_Hit", -- 166
					"Weapon_Crowbar.Single" -- 166
				} -- 166
			} -- 157
		}, -- 170
		ChargeOffset = { -- 171
			Pos = Vector(-15, 0, -10), -- 171
			Ang = Angle(-35, 0, 0) -- 172
		} -- 118
	} -- 118
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 173
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 118
			_base_0[_key_0] = _val_0 -- 118
		end -- 118
	end -- 173
	if _base_0.__index == nil then -- 118
		_base_0.__index = _base_0 -- 118
	end -- 173
	setmetatable(_base_0, _parent_0.__base) -- 118
	_class_0 = setmetatable({ -- 118
		__init = function(self, ...) -- 118
			return _class_0.__parent.__init(self, ...) -- 118
		end, -- 118
		__base = _base_0, -- 118
		__name = "Pipe", -- 118
		__parent = _parent_0 -- 118
	}, { -- 118
		__index = function(cls, name) -- 118
			local val = rawget(_base_0, name) -- 118
			if val == nil then -- 118
				local parent = rawget(cls, "__parent") -- 118
				if parent then -- 118
					return parent[name] -- 118
				end -- 118
			else -- 118
				return val -- 118
			end -- 118
		end, -- 118
		__call = function(cls, ...) -- 118
			local _self_0 = setmetatable({ }, _base_0) -- 118
			cls.__init(_self_0, ...) -- 118
			return _self_0 -- 118
		end -- 118
	}) -- 118
	_base_0.__class = _class_0 -- 118
	if _parent_0.__inherited then -- 118
		_parent_0.__inherited(_parent_0, _class_0) -- 118
	end -- 118
	Pipe = _class_0 -- 118
end -- 173
local Bat -- 175
do -- 175
	local _class_0 -- 175
	local _parent_0 = EvilRP_Melee -- 175
	local _base_0 = { -- 175
		PrintName = "Bat", -- 177
		Description = "An ancient tool for breaking things open.\nUsed to be part of a death game.", -- 179
		Slot = 0, -- 181
		Price = 150, -- 183
		Spawnable = true, -- 184
		UseHands = true, -- 186
		ViewModelFOV = 54, -- 188
		ViewModel = Model("models/tnb/weapons/c_baseballbat.mdl"), -- 189
		WorldModel = Model("models/tnb/weapons/w_bat.mdl"), -- 191
		ViewModelAppearance = { -- 192
			Material = "metal/citadel_tilefloor016a" -- 192
		}, -- 193
		WorldModelAppearance = { -- 194
			Material = "metal/citadel_tilefloor016a" -- 194
		}, -- 196
		HoldType = "melee2", -- 197
		LowerHoldType = "normal", -- 199
		Primary = { -- 200
			ChargeTime = 1, -- 200
			Light = { -- 203
				Damage = 20, -- 203
				DamageType = DMG_CLUB, -- 204
				Range = 75, -- 206
				Delay = 0.8, -- 207
				Act = { -- 209
					ACT_VM_MISSCENTER, -- 209
					ACT_VM_MISSCENTER -- 209
				}, -- 209
				Sound = { -- 211
					"placenta/weapons/pan_impact_world1.wav", -- 211
					"placenta/weapons/pan_impact_world2.wav" -- 211
				} -- 211
			}, -- 202
			Heavy = { -- 215
				Damage = 25, -- 215
				DamageType = DMG_CLUB, -- 216
				Range = 100, -- 218
				Delay = 1, -- 219
				Act = ACT_VM_MISSCENTER, -- 221
				Sound = { -- 223
					"placenta/weapons/melee_frying_pan_01.wav", -- 223
					"placenta/weapons/melee_frying_pan_04.wav" -- 223
				} -- 223
			} -- 214
		}, -- 227
		ChargeOffset = { -- 228
			Pos = Vector(-15, 0, -10), -- 228
			Ang = Angle(-35, 0, 0) -- 229
		} -- 175
	} -- 175
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 230
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 175
			_base_0[_key_0] = _val_0 -- 175
		end -- 175
	end -- 230
	if _base_0.__index == nil then -- 175
		_base_0.__index = _base_0 -- 175
	end -- 230
	setmetatable(_base_0, _parent_0.__base) -- 175
	_class_0 = setmetatable({ -- 175
		__init = function(self, ...) -- 175
			return _class_0.__parent.__init(self, ...) -- 175
		end, -- 175
		__base = _base_0, -- 175
		__name = "Bat", -- 175
		__parent = _parent_0 -- 175
	}, { -- 175
		__index = function(cls, name) -- 175
			local val = rawget(_base_0, name) -- 175
			if val == nil then -- 175
				local parent = rawget(cls, "__parent") -- 175
				if parent then -- 175
					return parent[name] -- 175
				end -- 175
			else -- 175
				return val -- 175
			end -- 175
		end, -- 175
		__call = function(cls, ...) -- 175
			local _self_0 = setmetatable({ }, _base_0) -- 175
			cls.__init(_self_0, ...) -- 175
			return _self_0 -- 175
		end -- 175
	}) -- 175
	_base_0.__class = _class_0 -- 175
	if _parent_0.__inherited then -- 175
		_parent_0.__inherited(_parent_0, _class_0) -- 175
	end -- 175
	Bat = _class_0 -- 175
end -- 230
local Shovel -- 232
do -- 232
	local _class_0 -- 232
	local _parent_0 = EvilRP_Melee -- 232
	local _base_0 = { -- 232
		PrintName = "Shovel", -- 234
		Description = "With this you could dig outta here!\nIf you weren't surrounded by layers of concrete and steel.", -- 235
		MineBonus = 2, -- 236
		Slot = 0, -- 238
		Price = 300, -- 240
		Spawnable = true, -- 241
		UseHands = true, -- 243
		ViewModelFOV = 54, -- 245
		ViewModel = Model("models/tnb/weapons/c_shovel.mdl"), -- 246
		WorldModel = Model("models/tnb/weapons/w_shovel.mdl"), -- 248
		ViewModelAppearance = { -- 249
			Material = "metal/metalpipe_vent001c" -- 249
		}, -- 250
		WorldModelAppearance = { -- 251
			Material = "metal/metalpipe_vent001c" -- 251
		}, -- 253
		HoldType = "melee2", -- 254
		LowerHoldType = "normal", -- 256
		Primary = { -- 257
			ChargeTime = 2, -- 257
			Light = { -- 260
				Damage = 20, -- 260
				DamageType = DMG_CLUB, -- 261
				Range = 120, -- 263
				Delay = 1, -- 264
				Act = { -- 266
					ACT_VM_MISSCENTER, -- 266
					ACT_VM_MISSCENTER -- 266
				}, -- 266
				Sound = { -- 268
					"Weapon_Crowbar.Melee_Hit", -- 268
					"Weapon_Crowbar.Single" -- 268
				} -- 268
			}, -- 259
			Heavy = { -- 272
				Damage = 30, -- 272
				DamageType = DMG_CLUB, -- 273
				Range = 120, -- 275
				Delay = 2, -- 276
				Act = ACT_VM_MISSCENTER, -- 278
				Sound = { -- 280
					"Weapon_Crowbar.Melee_Hit", -- 280
					"Weapon_Crowbar.Single" -- 280
				} -- 280
			} -- 271
		}, -- 284
		ChargeOffset = { -- 285
			Pos = Vector(-15, 0, -10), -- 285
			Ang = Angle(-35, 0, 0) -- 286
		} -- 232
	} -- 232
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 287
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 232
			_base_0[_key_0] = _val_0 -- 232
		end -- 232
	end -- 287
	if _base_0.__index == nil then -- 232
		_base_0.__index = _base_0 -- 232
	end -- 287
	setmetatable(_base_0, _parent_0.__base) -- 232
	_class_0 = setmetatable({ -- 232
		__init = function(self, ...) -- 232
			return _class_0.__parent.__init(self, ...) -- 232
		end, -- 232
		__base = _base_0, -- 232
		__name = "Shovel", -- 232
		__parent = _parent_0 -- 232
	}, { -- 232
		__index = function(cls, name) -- 232
			local val = rawget(_base_0, name) -- 232
			if val == nil then -- 232
				local parent = rawget(cls, "__parent") -- 232
				if parent then -- 232
					return parent[name] -- 232
				end -- 232
			else -- 232
				return val -- 232
			end -- 232
		end, -- 232
		__call = function(cls, ...) -- 232
			local _self_0 = setmetatable({ }, _base_0) -- 232
			cls.__init(_self_0, ...) -- 232
			return _self_0 -- 232
		end -- 232
	}) -- 232
	_base_0.__class = _class_0 -- 232
	if _parent_0.__inherited then -- 232
		_parent_0.__inherited(_parent_0, _class_0) -- 232
	end -- 232
	Shovel = _class_0 -- 232
end -- 287
local AxeSwing -- 289
do -- 289
	local _class_0 -- 289
	local _parent_0 = SOUND -- 289
	local _base_0 = { -- 289
		sound = "placenta/weapons/axe_swing.wav" -- 289
	} -- 289
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 290
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 289
			_base_0[_key_0] = _val_0 -- 289
		end -- 289
	end -- 290
	if _base_0.__index == nil then -- 289
		_base_0.__index = _base_0 -- 289
	end -- 290
	setmetatable(_base_0, _parent_0.__base) -- 289
	_class_0 = setmetatable({ -- 289
		__init = function(self, ...) -- 289
			return _class_0.__parent.__init(self, ...) -- 289
		end, -- 289
		__base = _base_0, -- 289
		__name = "AxeSwing", -- 289
		__parent = _parent_0 -- 289
	}, { -- 289
		__index = function(cls, name) -- 289
			local val = rawget(_base_0, name) -- 289
			if val == nil then -- 289
				local parent = rawget(cls, "__parent") -- 289
				if parent then -- 289
					return parent[name] -- 289
				end -- 289
			else -- 289
				return val -- 289
			end -- 289
		end, -- 289
		__call = function(cls, ...) -- 289
			local _self_0 = setmetatable({ }, _base_0) -- 289
			cls.__init(_self_0, ...) -- 289
			return _self_0 -- 289
		end -- 289
	}) -- 289
	_base_0.__class = _class_0 -- 289
	if _parent_0.__inherited then -- 289
		_parent_0.__inherited(_parent_0, _class_0) -- 289
	end -- 289
	AxeSwing = _class_0 -- 289
end -- 290
local AxeHitBody -- 291
do -- 291
	local _class_0 -- 291
	local _parent_0 = SOUND -- 291
	local _base_0 = { -- 291
		sound = "placenta/weapons/axe_hitbody.wav" -- 291
	} -- 291
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 292
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 291
			_base_0[_key_0] = _val_0 -- 291
		end -- 291
	end -- 292
	if _base_0.__index == nil then -- 291
		_base_0.__index = _base_0 -- 291
	end -- 292
	setmetatable(_base_0, _parent_0.__base) -- 291
	_class_0 = setmetatable({ -- 291
		__init = function(self, ...) -- 291
			return _class_0.__parent.__init(self, ...) -- 291
		end, -- 291
		__base = _base_0, -- 291
		__name = "AxeHitBody", -- 291
		__parent = _parent_0 -- 291
	}, { -- 291
		__index = function(cls, name) -- 291
			local val = rawget(_base_0, name) -- 291
			if val == nil then -- 291
				local parent = rawget(cls, "__parent") -- 291
				if parent then -- 291
					return parent[name] -- 291
				end -- 291
			else -- 291
				return val -- 291
			end -- 291
		end, -- 291
		__call = function(cls, ...) -- 291
			local _self_0 = setmetatable({ }, _base_0) -- 291
			cls.__init(_self_0, ...) -- 291
			return _self_0 -- 291
		end -- 291
	}) -- 291
	_base_0.__class = _class_0 -- 291
	if _parent_0.__inherited then -- 291
		_parent_0.__inherited(_parent_0, _class_0) -- 291
	end -- 291
	AxeHitBody = _class_0 -- 291
end -- 292
local AxeHitWall -- 293
do -- 293
	local _class_0 -- 293
	local _parent_0 = SOUND -- 293
	local _base_0 = { -- 293
		sound = "placenta/weapons/axe_hitwall.wav" -- 293
	} -- 293
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 294
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 293
			_base_0[_key_0] = _val_0 -- 293
		end -- 293
	end -- 294
	if _base_0.__index == nil then -- 293
		_base_0.__index = _base_0 -- 293
	end -- 294
	setmetatable(_base_0, _parent_0.__base) -- 293
	_class_0 = setmetatable({ -- 293
		__init = function(self, ...) -- 293
			return _class_0.__parent.__init(self, ...) -- 293
		end, -- 293
		__base = _base_0, -- 293
		__name = "AxeHitWall", -- 293
		__parent = _parent_0 -- 293
	}, { -- 293
		__index = function(cls, name) -- 293
			local val = rawget(_base_0, name) -- 293
			if val == nil then -- 293
				local parent = rawget(cls, "__parent") -- 293
				if parent then -- 293
					return parent[name] -- 293
				end -- 293
			else -- 293
				return val -- 293
			end -- 293
		end, -- 293
		__call = function(cls, ...) -- 293
			local _self_0 = setmetatable({ }, _base_0) -- 293
			cls.__init(_self_0, ...) -- 293
			return _self_0 -- 293
		end -- 293
	}) -- 293
	_base_0.__class = _class_0 -- 293
	if _parent_0.__inherited then -- 293
		_parent_0.__inherited(_parent_0, _class_0) -- 293
	end -- 293
	AxeHitWall = _class_0 -- 293
end -- 294
local Axe -- 295
do -- 295
	local _class_0 -- 295
	local _parent_0 = EvilRP_Melee -- 295
	local _base_0 = { -- 295
		PrintName = "Machete", -- 297
		Description = "A large blade for cutting foilage. Favored by killers.", -- 299
		TreeBonus = 2, -- 301
		Slot = 0, -- 303
		Price = 300, -- 305
		Spawnable = true, -- 306
		UseHands = true, -- 308
		ViewModelFOV = 54, -- 310
		ViewModel = Model("models/tnb/weapons/c_machete.mdl"), -- 311
		WorldModel = Model("models/tnb/weapons/w_machete.mdl"), -- 313
		ViewModelAppearance = { -- 314
			Material = "metal/metalwall029a" -- 314
		}, -- 315
		WorldModelAppearance = { -- 316
			Material = "metal/metalwall029a" -- 316
		}, -- 318
		HoldType = "melee", -- 319
		LowerHoldType = "normal", -- 321
		Primary = { -- 322
			ChargeTime = 2, -- 322
			Light = { -- 325
				Damage = 20, -- 325
				DamageType = DMG_SLASH, -- 326
				Range = 120, -- 328
				Delay = 1, -- 329
				Act = { -- 331
					ACT_VM_MISSCENTER, -- 331
					ACT_VM_MISSCENTER -- 331
				}, -- 331
				Sound = { -- 333
					"AxeHitBody", -- 333
					"AxeSwing", -- 333
					"AxeHitWall" -- 333
				} -- 333
			}, -- 324
			Heavy = { -- 337
				Damage = 30, -- 337
				DamageType = DMG_SLASH, -- 338
				Range = 120, -- 340
				Delay = 2, -- 341
				Act = ACT_VM_MISSCENTER, -- 343
				Sound = { -- 345
					"AxeHitBody", -- 345
					"AxeSwing", -- 345
					"AxeHitWall" -- 345
				} -- 345
			} -- 336
		}, -- 349
		ViewOffset = { -- 350
			Pos = Vector(-6, 0, 6) -- 350
		}, -- 353
		ChargeOffset = { -- 354
			Pos = Vector(-15, 0, -10), -- 354
			Ang = Angle(-35, 0, 0) -- 355
		} -- 295
	} -- 295
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 356
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 295
			_base_0[_key_0] = _val_0 -- 295
		end -- 295
	end -- 356
	if _base_0.__index == nil then -- 295
		_base_0.__index = _base_0 -- 295
	end -- 356
	setmetatable(_base_0, _parent_0.__base) -- 295
	_class_0 = setmetatable({ -- 295
		__init = function(self, ...) -- 295
			return _class_0.__parent.__init(self, ...) -- 295
		end, -- 295
		__base = _base_0, -- 295
		__name = "Axe", -- 295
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
	Axe = _class_0 -- 295
	return _class_0 -- 356
end -- 356
