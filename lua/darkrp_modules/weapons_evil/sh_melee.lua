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
local Shiv -- 61
do -- 61
	local _class_0 -- 61
	local _parent_0 = EvilRP_Melee -- 61
	local _base_0 = { -- 61
		PrintName = "Sharpened shiv", -- 63
		Description = "Not the best, but it can kill and cut now..", -- 65
		Slot = 0, -- 67
		Price = 150, -- 69
		SkinHarvest = true, -- 71
		Spawnable = true, -- 72
		UseHands = true, -- 74
		ViewModelFOV = 54, -- 76
		ViewModel = Model("models/tnb/weapons/c_shank.mdl"), -- 77
		WorldModel = Model("models/tnb/weapons/w_shank.mdl"), -- 79
		ViewModelAppearance = { -- 80
			Material = "metal/metalwall029a" -- 80
		}, -- 81
		WorldModelAppearance = { -- 82
			Material = "metal/metalwall029a" -- 82
		}, -- 85
		HoldType = "knife", -- 86
		LowerHoldType = "normal", -- 88
		Primary = { -- 89
			ChargeTime = 0.4, -- 89
			Light = { -- 92
				Damage = 5, -- 92
				DamageType = DMG_SLASH, -- 93
				Range = 50, -- 95
				Delay = 0.5, -- 96
				Act = ACT_VM_MISSCENTER, -- 98
				Sound = { -- 100
					"weapons/knife/knife_hit1.wav", -- 100
					"weapons/knife/knife_slash1.wav" -- 100
				} -- 100
			}, -- 91
			Heavy = { -- 104
				Damage = 8, -- 104
				DamageType = DMG_SLASH, -- 105
				Range = 50, -- 107
				Delay = 0.8, -- 108
				Act = ACT_VM_MISSCENTER, -- 110
				Sound = { -- 112
					"weapons/knife/knife_hit1.wav", -- 112
					"weapons/knife/knife_slash1.wav" -- 112
				} -- 112
			} -- 103
		}, -- 116
		ChargeOffset = { -- 117
			Pos = Vector(0, 0, 0), -- 117
			Ang = Angle(0, -35, 0) -- 118
		} -- 61
	} -- 61
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 119
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 61
			_base_0[_key_0] = _val_0 -- 61
		end -- 61
	end -- 119
	if _base_0.__index == nil then -- 61
		_base_0.__index = _base_0 -- 61
	end -- 119
	setmetatable(_base_0, _parent_0.__base) -- 61
	_class_0 = setmetatable({ -- 61
		__init = function(self, ...) -- 61
			return _class_0.__parent.__init(self, ...) -- 61
		end, -- 61
		__base = _base_0, -- 61
		__name = "Shiv", -- 61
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
	Shiv = _class_0 -- 61
end -- 119
local Hammer -- 121
do -- 121
	local _class_0 -- 121
	local _parent_0 = EvilRP_Melee -- 121
	local _base_0 = { -- 121
		PrintName = "Hammer", -- 123
		Description = "A handy blunt tool.\nThey were used to build, now they destroy.", -- 125
		Slot = 0, -- 127
		Price = 50, -- 129
		Spawnable = true, -- 130
		UseHands = true, -- 132
		ViewModelFOV = 54, -- 134
		ViewModel = Model("models/tnb/weapons/c_hammer.mdl"), -- 135
		WorldModel = Model("models/tnb/weapons/w_hammer.mdl"), -- 137
		ViewModelAppearance = { -- 138
			Material = "dev/dev_lowermetaldoor02a" -- 138
		}, -- 139
		WorldModelAppearance = { -- 140
			Material = "dev/dev_lowermetaldoor02a" -- 140
		}, -- 142
		HoldType = "melee", -- 143
		LowerHoldType = "normal", -- 145
		Primary = { -- 146
			ChargeTime = 0.4, -- 146
			Light = { -- 149
				Damage = 10, -- 149
				DamageType = DMG_CLUB, -- 150
				Range = 40, -- 152
				Delay = 0.4, -- 153
				Act = { -- 155
					ACT_VM_MISSCENTER, -- 155
					ACT_VM_MISSCENTER -- 155
				}, -- 155
				Sound = { -- 157
					"placenta/weapons/shovel_hit.ogg", -- 157
					"placenta/weapons/shovel_hit3.ogg" -- 157
				} -- 157
			}, -- 148
			Heavy = { -- 161
				Damage = 25, -- 161
				DamageType = DMG_CLUB, -- 162
				Range = 75, -- 164
				Delay = 1, -- 165
				Act = ACT_VM_MISSCENTER, -- 167
				Sound = { -- 169
					"placenta/weapons/melee_frying_pan_01.wav", -- 169
					"placenta/weapons/melee_frying_pan_04.wav" -- 169
				} -- 169
			} -- 160
		}, -- 173
		ChargeOffset = { -- 174
			Pos = Vector(-15, 0, -10), -- 174
			Ang = Angle(-35, 0, 0) -- 175
		} -- 121
	} -- 121
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 176
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 121
			_base_0[_key_0] = _val_0 -- 121
		end -- 121
	end -- 176
	if _base_0.__index == nil then -- 121
		_base_0.__index = _base_0 -- 121
	end -- 176
	setmetatable(_base_0, _parent_0.__base) -- 121
	_class_0 = setmetatable({ -- 121
		__init = function(self, ...) -- 121
			return _class_0.__parent.__init(self, ...) -- 121
		end, -- 121
		__base = _base_0, -- 121
		__name = "Hammer", -- 121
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
	Hammer = _class_0 -- 121
end -- 176
local Pipe -- 178
do -- 178
	local _class_0 -- 178
	local _parent_0 = EvilRP_Melee -- 178
	local _base_0 = { -- 178
		PrintName = "Pipe", -- 180
		Description = "Still bent.. but at least it can smash things now without breaking.", -- 182
		Slot = 0, -- 184
		Price = 100, -- 186
		Spawnable = true, -- 187
		UseHands = true, -- 189
		ViewModelFOV = 54, -- 191
		ViewModel = Model("models/tnb/weapons/c_pipe.mdl"), -- 192
		WorldModel = Model("models/props_canal/mattpipe.mdl"), -- 194
		ViewModelAppearance = { -- 195
			Material = "vehicle/metaltrain001d" -- 195
		}, -- 196
		WorldModelAppearance = { -- 197
			Material = "vehicle/metaltrain001d" -- 197
		}, -- 199
		HoldType = "melee", -- 200
		LowerHoldType = "normal", -- 202
		Primary = { -- 203
			ChargeTime = 1, -- 203
			Light = { -- 206
				Damage = 10, -- 206
				DamageType = DMG_CLUB, -- 207
				Range = 75, -- 209
				Delay = 0.8, -- 210
				Act = { -- 212
					ACT_VM_MISSCENTER, -- 212
					ACT_VM_MISSCENTER -- 212
				}, -- 212
				Sound = { -- 214
					"Weapon_Crowbar.Melee_Hit", -- 214
					"Weapon_Crowbar.Single" -- 214
				} -- 214
			}, -- 205
			Heavy = { -- 218
				Damage = 15, -- 218
				DamageType = DMG_CLUB, -- 219
				Range = 75, -- 221
				Delay = 1.2, -- 222
				Act = ACT_VM_MISSCENTER, -- 224
				Sound = { -- 226
					"Weapon_Crowbar.Melee_Hit", -- 226
					"Weapon_Crowbar.Single" -- 226
				} -- 226
			} -- 217
		}, -- 230
		ChargeOffset = { -- 231
			Pos = Vector(-15, 0, -10), -- 231
			Ang = Angle(-35, 0, 0) -- 232
		} -- 178
	} -- 178
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 233
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 178
			_base_0[_key_0] = _val_0 -- 178
		end -- 178
	end -- 233
	if _base_0.__index == nil then -- 178
		_base_0.__index = _base_0 -- 178
	end -- 233
	setmetatable(_base_0, _parent_0.__base) -- 178
	_class_0 = setmetatable({ -- 178
		__init = function(self, ...) -- 178
			return _class_0.__parent.__init(self, ...) -- 178
		end, -- 178
		__base = _base_0, -- 178
		__name = "Pipe", -- 178
		__parent = _parent_0 -- 178
	}, { -- 178
		__index = function(cls, name) -- 178
			local val = rawget(_base_0, name) -- 178
			if val == nil then -- 178
				local parent = rawget(cls, "__parent") -- 178
				if parent then -- 178
					return parent[name] -- 178
				end -- 178
			else -- 178
				return val -- 178
			end -- 178
		end, -- 178
		__call = function(cls, ...) -- 178
			local _self_0 = setmetatable({ }, _base_0) -- 178
			cls.__init(_self_0, ...) -- 178
			return _self_0 -- 178
		end -- 178
	}) -- 178
	_base_0.__class = _class_0 -- 178
	if _parent_0.__inherited then -- 178
		_parent_0.__inherited(_parent_0, _class_0) -- 178
	end -- 178
	Pipe = _class_0 -- 178
end -- 233
local Bat -- 235
do -- 235
	local _class_0 -- 235
	local _parent_0 = EvilRP_Melee -- 235
	local _base_0 = { -- 235
		PrintName = "Bat", -- 237
		Description = "An ancient tool for breaking things open.\nUsed to be part of a death game.", -- 239
		Slot = 0, -- 241
		Price = 150, -- 243
		Spawnable = true, -- 244
		UseHands = true, -- 246
		ViewModelFOV = 54, -- 248
		ViewModel = Model("models/tnb/weapons/c_baseballbat.mdl"), -- 249
		WorldModel = Model("models/tnb/weapons/w_bat.mdl"), -- 251
		ViewModelAppearance = { -- 252
			Material = "metal/citadel_tilefloor016a" -- 252
		}, -- 253
		WorldModelAppearance = { -- 254
			Material = "metal/citadel_tilefloor016a" -- 254
		}, -- 256
		HoldType = "melee2", -- 257
		LowerHoldType = "normal", -- 259
		Primary = { -- 260
			ChargeTime = 1, -- 260
			Light = { -- 263
				Damage = 20, -- 263
				DamageType = DMG_CLUB, -- 264
				Range = 75, -- 266
				Delay = 0.8, -- 267
				Act = { -- 269
					ACT_VM_MISSCENTER, -- 269
					ACT_VM_MISSCENTER -- 269
				}, -- 269
				Sound = { -- 271
					"placenta/weapons/pan_impact_world1.wav", -- 271
					"placenta/weapons/pan_impact_world2.wav" -- 271
				} -- 271
			}, -- 262
			Heavy = { -- 275
				Damage = 25, -- 275
				DamageType = DMG_CLUB, -- 276
				Range = 100, -- 278
				Delay = 1, -- 279
				Act = ACT_VM_MISSCENTER, -- 281
				Sound = { -- 283
					"placenta/weapons/melee_frying_pan_01.wav", -- 283
					"placenta/weapons/melee_frying_pan_04.wav" -- 283
				} -- 283
			} -- 274
		}, -- 287
		ChargeOffset = { -- 288
			Pos = Vector(-15, 0, -10), -- 288
			Ang = Angle(-35, 0, 0) -- 289
		} -- 235
	} -- 235
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 290
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 235
			_base_0[_key_0] = _val_0 -- 235
		end -- 235
	end -- 290
	if _base_0.__index == nil then -- 235
		_base_0.__index = _base_0 -- 235
	end -- 290
	setmetatable(_base_0, _parent_0.__base) -- 235
	_class_0 = setmetatable({ -- 235
		__init = function(self, ...) -- 235
			return _class_0.__parent.__init(self, ...) -- 235
		end, -- 235
		__base = _base_0, -- 235
		__name = "Bat", -- 235
		__parent = _parent_0 -- 235
	}, { -- 235
		__index = function(cls, name) -- 235
			local val = rawget(_base_0, name) -- 235
			if val == nil then -- 235
				local parent = rawget(cls, "__parent") -- 235
				if parent then -- 235
					return parent[name] -- 235
				end -- 235
			else -- 235
				return val -- 235
			end -- 235
		end, -- 235
		__call = function(cls, ...) -- 235
			local _self_0 = setmetatable({ }, _base_0) -- 235
			cls.__init(_self_0, ...) -- 235
			return _self_0 -- 235
		end -- 235
	}) -- 235
	_base_0.__class = _class_0 -- 235
	if _parent_0.__inherited then -- 235
		_parent_0.__inherited(_parent_0, _class_0) -- 235
	end -- 235
	Bat = _class_0 -- 235
end -- 290
local Shovel -- 292
do -- 292
	local _class_0 -- 292
	local _parent_0 = EvilRP_Melee -- 292
	local _base_0 = { -- 292
		PrintName = "Shovel", -- 294
		Description = "With this you could dig outta here!\nIf you weren't surrounded by layers of concrete and steel.", -- 295
		MineBonus = 2, -- 296
		Slot = 0, -- 298
		Price = 300, -- 300
		Spawnable = true, -- 301
		UseHands = true, -- 303
		ViewModelFOV = 54, -- 305
		ViewModel = Model("models/tnb/weapons/c_shovel.mdl"), -- 306
		WorldModel = Model("models/tnb/weapons/w_shovel.mdl"), -- 308
		ViewModelAppearance = { -- 309
			Material = "metal/metalpipe_vent001c" -- 309
		}, -- 310
		WorldModelAppearance = { -- 311
			Material = "metal/metalpipe_vent001c" -- 311
		}, -- 313
		HoldType = "melee2", -- 314
		LowerHoldType = "normal", -- 316
		Primary = { -- 317
			ChargeTime = 2, -- 317
			Light = { -- 320
				Damage = 20, -- 320
				DamageType = DMG_CLUB, -- 321
				Range = 120, -- 323
				Delay = 1, -- 324
				Act = { -- 326
					ACT_VM_MISSCENTER, -- 326
					ACT_VM_MISSCENTER -- 326
				}, -- 326
				Sound = { -- 328
					"Weapon_Crowbar.Melee_Hit", -- 328
					"Weapon_Crowbar.Single" -- 328
				} -- 328
			}, -- 319
			Heavy = { -- 332
				Damage = 30, -- 332
				DamageType = DMG_CLUB, -- 333
				Range = 120, -- 335
				Delay = 2, -- 336
				Act = ACT_VM_MISSCENTER, -- 338
				Sound = { -- 340
					"Weapon_Crowbar.Melee_Hit", -- 340
					"Weapon_Crowbar.Single" -- 340
				} -- 340
			} -- 331
		}, -- 344
		ChargeOffset = { -- 345
			Pos = Vector(-15, 0, -10), -- 345
			Ang = Angle(-35, 0, 0) -- 346
		} -- 292
	} -- 292
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 347
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 292
			_base_0[_key_0] = _val_0 -- 292
		end -- 292
	end -- 347
	if _base_0.__index == nil then -- 292
		_base_0.__index = _base_0 -- 292
	end -- 347
	setmetatable(_base_0, _parent_0.__base) -- 292
	_class_0 = setmetatable({ -- 292
		__init = function(self, ...) -- 292
			return _class_0.__parent.__init(self, ...) -- 292
		end, -- 292
		__base = _base_0, -- 292
		__name = "Shovel", -- 292
		__parent = _parent_0 -- 292
	}, { -- 292
		__index = function(cls, name) -- 292
			local val = rawget(_base_0, name) -- 292
			if val == nil then -- 292
				local parent = rawget(cls, "__parent") -- 292
				if parent then -- 292
					return parent[name] -- 292
				end -- 292
			else -- 292
				return val -- 292
			end -- 292
		end, -- 292
		__call = function(cls, ...) -- 292
			local _self_0 = setmetatable({ }, _base_0) -- 292
			cls.__init(_self_0, ...) -- 292
			return _self_0 -- 292
		end -- 292
	}) -- 292
	_base_0.__class = _class_0 -- 292
	if _parent_0.__inherited then -- 292
		_parent_0.__inherited(_parent_0, _class_0) -- 292
	end -- 292
	Shovel = _class_0 -- 292
end -- 347
local AxeSwing -- 349
do -- 349
	local _class_0 -- 349
	local _parent_0 = SOUND -- 349
	local _base_0 = { -- 349
		sound = "placenta/weapons/axe_swing.wav" -- 349
	} -- 349
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 350
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 349
			_base_0[_key_0] = _val_0 -- 349
		end -- 349
	end -- 350
	if _base_0.__index == nil then -- 349
		_base_0.__index = _base_0 -- 349
	end -- 350
	setmetatable(_base_0, _parent_0.__base) -- 349
	_class_0 = setmetatable({ -- 349
		__init = function(self, ...) -- 349
			return _class_0.__parent.__init(self, ...) -- 349
		end, -- 349
		__base = _base_0, -- 349
		__name = "AxeSwing", -- 349
		__parent = _parent_0 -- 349
	}, { -- 349
		__index = function(cls, name) -- 349
			local val = rawget(_base_0, name) -- 349
			if val == nil then -- 349
				local parent = rawget(cls, "__parent") -- 349
				if parent then -- 349
					return parent[name] -- 349
				end -- 349
			else -- 349
				return val -- 349
			end -- 349
		end, -- 349
		__call = function(cls, ...) -- 349
			local _self_0 = setmetatable({ }, _base_0) -- 349
			cls.__init(_self_0, ...) -- 349
			return _self_0 -- 349
		end -- 349
	}) -- 349
	_base_0.__class = _class_0 -- 349
	if _parent_0.__inherited then -- 349
		_parent_0.__inherited(_parent_0, _class_0) -- 349
	end -- 349
	AxeSwing = _class_0 -- 349
end -- 350
local AxeHitBody -- 351
do -- 351
	local _class_0 -- 351
	local _parent_0 = SOUND -- 351
	local _base_0 = { -- 351
		sound = "placenta/weapons/axe_hitbody.wav" -- 351
	} -- 351
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 352
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 351
			_base_0[_key_0] = _val_0 -- 351
		end -- 351
	end -- 352
	if _base_0.__index == nil then -- 351
		_base_0.__index = _base_0 -- 351
	end -- 352
	setmetatable(_base_0, _parent_0.__base) -- 351
	_class_0 = setmetatable({ -- 351
		__init = function(self, ...) -- 351
			return _class_0.__parent.__init(self, ...) -- 351
		end, -- 351
		__base = _base_0, -- 351
		__name = "AxeHitBody", -- 351
		__parent = _parent_0 -- 351
	}, { -- 351
		__index = function(cls, name) -- 351
			local val = rawget(_base_0, name) -- 351
			if val == nil then -- 351
				local parent = rawget(cls, "__parent") -- 351
				if parent then -- 351
					return parent[name] -- 351
				end -- 351
			else -- 351
				return val -- 351
			end -- 351
		end, -- 351
		__call = function(cls, ...) -- 351
			local _self_0 = setmetatable({ }, _base_0) -- 351
			cls.__init(_self_0, ...) -- 351
			return _self_0 -- 351
		end -- 351
	}) -- 351
	_base_0.__class = _class_0 -- 351
	if _parent_0.__inherited then -- 351
		_parent_0.__inherited(_parent_0, _class_0) -- 351
	end -- 351
	AxeHitBody = _class_0 -- 351
end -- 352
local AxeHitWall -- 353
do -- 353
	local _class_0 -- 353
	local _parent_0 = SOUND -- 353
	local _base_0 = { -- 353
		sound = "placenta/weapons/axe_hitwall.wav" -- 353
	} -- 353
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 354
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 353
			_base_0[_key_0] = _val_0 -- 353
		end -- 353
	end -- 354
	if _base_0.__index == nil then -- 353
		_base_0.__index = _base_0 -- 353
	end -- 354
	setmetatable(_base_0, _parent_0.__base) -- 353
	_class_0 = setmetatable({ -- 353
		__init = function(self, ...) -- 353
			return _class_0.__parent.__init(self, ...) -- 353
		end, -- 353
		__base = _base_0, -- 353
		__name = "AxeHitWall", -- 353
		__parent = _parent_0 -- 353
	}, { -- 353
		__index = function(cls, name) -- 353
			local val = rawget(_base_0, name) -- 353
			if val == nil then -- 353
				local parent = rawget(cls, "__parent") -- 353
				if parent then -- 353
					return parent[name] -- 353
				end -- 353
			else -- 353
				return val -- 353
			end -- 353
		end, -- 353
		__call = function(cls, ...) -- 353
			local _self_0 = setmetatable({ }, _base_0) -- 353
			cls.__init(_self_0, ...) -- 353
			return _self_0 -- 353
		end -- 353
	}) -- 353
	_base_0.__class = _class_0 -- 353
	if _parent_0.__inherited then -- 353
		_parent_0.__inherited(_parent_0, _class_0) -- 353
	end -- 353
	AxeHitWall = _class_0 -- 353
end -- 354
local Axe -- 355
do -- 355
	local _class_0 -- 355
	local _parent_0 = EvilRP_Melee -- 355
	local _base_0 = { -- 355
		PrintName = "Machete", -- 357
		Description = "A large blade for cutting foilage. Favored by killers.", -- 359
		TreeBonus = 2, -- 361
		Slot = 0, -- 363
		Price = 300, -- 365
		Spawnable = true, -- 366
		UseHands = true, -- 368
		ViewModelFOV = 54, -- 370
		ViewModel = Model("models/tnb/weapons/c_machete.mdl"), -- 371
		WorldModel = Model("models/tnb/weapons/w_machete.mdl"), -- 373
		ViewModelAppearance = { -- 374
			Material = "metal/metalwall029a" -- 374
		}, -- 375
		WorldModelAppearance = { -- 376
			Material = "metal/metalwall029a" -- 376
		}, -- 378
		HoldType = "melee", -- 379
		LowerHoldType = "normal", -- 381
		Primary = { -- 382
			ChargeTime = 2, -- 382
			Light = { -- 385
				Damage = 20, -- 385
				DamageType = DMG_SLASH, -- 386
				Range = 120, -- 388
				Delay = 1, -- 389
				Act = { -- 391
					ACT_VM_MISSCENTER, -- 391
					ACT_VM_MISSCENTER -- 391
				}, -- 391
				Sound = { -- 393
					"AxeHitBody", -- 393
					"AxeSwing", -- 393
					"AxeHitWall" -- 393
				} -- 393
			}, -- 384
			Heavy = { -- 397
				Damage = 30, -- 397
				DamageType = DMG_SLASH, -- 398
				Range = 120, -- 400
				Delay = 2, -- 401
				Act = ACT_VM_MISSCENTER, -- 403
				Sound = { -- 405
					"AxeHitBody", -- 405
					"AxeSwing", -- 405
					"AxeHitWall" -- 405
				} -- 405
			} -- 396
		}, -- 409
		ViewOffset = { -- 410
			Pos = Vector(-6, 0, 6) -- 410
		}, -- 413
		ChargeOffset = { -- 414
			Pos = Vector(-15, 0, -10), -- 414
			Ang = Angle(-35, 0, 0) -- 415
		} -- 355
	} -- 355
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 416
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 355
			_base_0[_key_0] = _val_0 -- 355
		end -- 355
	end -- 416
	if _base_0.__index == nil then -- 355
		_base_0.__index = _base_0 -- 355
	end -- 416
	setmetatable(_base_0, _parent_0.__base) -- 355
	_class_0 = setmetatable({ -- 355
		__init = function(self, ...) -- 355
			return _class_0.__parent.__init(self, ...) -- 355
		end, -- 355
		__base = _base_0, -- 355
		__name = "Axe", -- 355
		__parent = _parent_0 -- 355
	}, { -- 355
		__index = function(cls, name) -- 355
			local val = rawget(_base_0, name) -- 355
			if val == nil then -- 355
				local parent = rawget(cls, "__parent") -- 355
				if parent then -- 355
					return parent[name] -- 355
				end -- 355
			else -- 355
				return val -- 355
			end -- 355
		end, -- 355
		__call = function(cls, ...) -- 355
			local _self_0 = setmetatable({ }, _base_0) -- 355
			cls.__init(_self_0, ...) -- 355
			return _self_0 -- 355
		end -- 355
	}) -- 355
	_base_0.__class = _class_0 -- 355
	if _parent_0.__inherited then -- 355
		_parent_0.__inherited(_parent_0, _class_0) -- 355
	end -- 355
	Axe = _class_0 -- 355
	return _class_0 -- 416
end -- 416
