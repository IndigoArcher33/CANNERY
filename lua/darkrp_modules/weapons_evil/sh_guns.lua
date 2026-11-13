-- [yue]: darkrp_modules\weapons_evil\sh_guns.yue
local Hosepipe -- 1
do -- 1
	local _class_0 -- 1
	local _parent_0 = EvilRP_Weapon -- 1
	local _base_0 = { -- 1
		PrintName = "Hosepipe", -- 3
		Description = "An ersatz rifle make from poorly carved wood and a thick pipe.\nYou don't need to aim with guns like these.", -- 5
		Slot = 1, -- 7
		Spawnable = true, -- 9
		Price = 2468, -- 11
		UseHands = true, -- 12
		ViewModelTargetFOV = 54, -- 13
		ViewModel = Model("models/tnb/weapons/c_sawnoff.mdl"), -- 14
		WorldModel = Model("models/tnb/weapons/w_sawnoff.mdl"), -- 16
		ViewModelAppearance = { -- 17
			Bodygroups = { -- 17
				upgrades = 2 -- 17
			}, -- 17
			Material = "metal/forest_metal01f" -- 18
		}, -- 19
		WorldModelAppearance = { -- 20
			Bodygroups = { -- 20
				upgrades = 2 -- 20
			}, -- 20
			Material = "metal/forest_metal01f" -- 21
		}, -- 23
		HoldType = "shotgun", -- 24
		LowerHoldType = "passive", -- 26
		Firemode = 0, -- 27
		Primary = { -- 28
			Ammo = "Buckshot", -- 28
			ClipSize = 1, -- 30
			DefaultClip = 1, -- 31
			Damage = 17, -- 33
			Count = 14, -- 34
			Delay = 0.4, -- 35
			Range = 250, -- 37
			Accuracy = 24, -- 38
			RangeModifier = 0.7, -- 40
			Recoil = { -- 43
				MinAng = Angle(17, -7, 0), -- 43
				MaxAng = Angle(20, 7, 0), -- 44
				Punch = 1, -- 45
				Ratio = 0.8 -- 46
			}, -- 42
			Reload = { -- 50
				Sound = "Weapon_Shotgun.Reload" -- 50
			}, -- 49
			Sound = "tekka/weapons/weapon_warhammer.wav", -- 53
			TracerName = "Tracer" -- 54
		} -- 1
	} -- 1
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 55
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 1
			_base_0[_key_0] = _val_0 -- 1
		end -- 1
	end -- 55
	if _base_0.__index == nil then -- 1
		_base_0.__index = _base_0 -- 1
	end -- 55
	setmetatable(_base_0, _parent_0.__base) -- 1
	_class_0 = setmetatable({ -- 1
		__init = function(self, ...) -- 1
			return _class_0.__parent.__init(self, ...) -- 1
		end, -- 1
		__base = _base_0, -- 1
		__name = "Hosepipe", -- 1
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
	Hosepipe = _class_0 -- 1
end -- 55
local Reload_Shell -- 57
do -- 57
	local _class_0 -- 57
	local _parent_0 = SOUND -- 57
	local _base_0 = { -- 57
		sound = (function() -- 58
			local _accum_0 = { } -- 58
			local _len_0 = 1 -- 58
			for i = 1, 3 do -- 58
				_accum_0[_len_0] = "weapons/shotgun/shotgun_reload" .. tostring(i) .. ".wav" -- 58
				_len_0 = _len_0 + 1 -- 58
			end -- 58
			return _accum_0 -- 58
		end)() -- 57
	} -- 57
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 58
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 57
			_base_0[_key_0] = _val_0 -- 57
		end -- 57
	end -- 58
	if _base_0.__index == nil then -- 57
		_base_0.__index = _base_0 -- 57
	end -- 58
	setmetatable(_base_0, _parent_0.__base) -- 57
	_class_0 = setmetatable({ -- 57
		__init = function(self, ...) -- 57
			return _class_0.__parent.__init(self, ...) -- 57
		end, -- 57
		__base = _base_0, -- 57
		__name = "Reload_Shell", -- 57
		__parent = _parent_0 -- 57
	}, { -- 57
		__index = function(cls, name) -- 57
			local val = rawget(_base_0, name) -- 57
			if val == nil then -- 57
				local parent = rawget(cls, "__parent") -- 57
				if parent then -- 57
					return parent[name] -- 57
				end -- 57
			else -- 57
				return val -- 57
			end -- 57
		end, -- 57
		__call = function(cls, ...) -- 57
			local _self_0 = setmetatable({ }, _base_0) -- 57
			cls.__init(_self_0, ...) -- 57
			return _self_0 -- 57
		end -- 57
	}) -- 57
	_base_0.__class = _class_0 -- 57
	if _parent_0.__inherited then -- 57
		_parent_0.__inherited(_parent_0, _class_0) -- 57
	end -- 57
	Reload_Shell = _class_0 -- 57
end -- 58
local Candlewood_Fire -- 60
do -- 60
	local _class_0 -- 60
	local _parent_0 = SOUND -- 60
	local _base_0 = { -- 60
		sound = "tekka/weapons/weapon_warhammer.wav", -- 62
		chan = CHAN_WEAPON -- 60
	} -- 60
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 62
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 60
			_base_0[_key_0] = _val_0 -- 60
		end -- 60
	end -- 62
	if _base_0.__index == nil then -- 60
		_base_0.__index = _base_0 -- 60
	end -- 62
	setmetatable(_base_0, _parent_0.__base) -- 60
	_class_0 = setmetatable({ -- 60
		__init = function(self, ...) -- 60
			return _class_0.__parent.__init(self, ...) -- 60
		end, -- 60
		__base = _base_0, -- 60
		__name = "Candlewood_Fire", -- 60
		__parent = _parent_0 -- 60
	}, { -- 60
		__index = function(cls, name) -- 60
			local val = rawget(_base_0, name) -- 60
			if val == nil then -- 60
				local parent = rawget(cls, "__parent") -- 60
				if parent then -- 60
					return parent[name] -- 60
				end -- 60
			else -- 60
				return val -- 60
			end -- 60
		end, -- 60
		__call = function(cls, ...) -- 60
			local _self_0 = setmetatable({ }, _base_0) -- 60
			cls.__init(_self_0, ...) -- 60
			return _self_0 -- 60
		end -- 60
	}) -- 60
	_base_0.__class = _class_0 -- 60
	if _parent_0.__inherited then -- 60
		_parent_0.__inherited(_parent_0, _class_0) -- 60
	end -- 60
	Candlewood_Fire = _class_0 -- 60
end -- 62
local SuperDuper -- 64
do -- 64
	local _class_0 -- 64
	local _parent_0 = EvilRP_Weapon -- 64
	local _base_0 = { -- 64
		PrintName = "Super Duper", -- 66
		Description = "A mass-produced consumer-grade shotgun.\nSuper short, super strong, Super Duper!", -- 68
		Slot = 1, -- 70
		Spawnable = true, -- 72
		UseHands = true, -- 73
		ViewModelTargetFOV = 54, -- 74
		ViewModel = Model("models/tnb/weapons/c_shorty.mdl"), -- 75
		WorldModel = Model("models/tnb/weapons/w_shorty.mdl"), -- 77
		ViewModelAppearance = { -- 78
			Material = "plaster/plasterwall034e" -- 78
		}, -- 79
		WorldModelAppearance = { -- 80
			Material = "plaster/plasterwall034e" -- 80
		}, -- 82
		HoldType = "shotgun", -- 83
		LowerHoldType = "passive", -- 85
		Firemode = 0, -- 86
		Primary = { -- 87
			Ammo = "Buckshot", -- 87
			ClipSize = 3, -- 89
			DefaultClip = 6, -- 90
			Damage = 8, -- 92
			PumpAction = false, -- 93
			Pump = { -- 96
				Delay = 0.4, -- 96
				Sound = "weapons/shotgun/shotgun_cock.wav", -- 97
				FromEmpty = true -- 98
			}, -- 95
			Count = 7, -- 100
			Delay = -1, -- 101
			Range = 150, -- 103
			Accuracy = 8, -- 104
			RangeModifier = 0.7, -- 106
			Recoil = { -- 109
				MinAng = Angle(10, -2, 0), -- 109
				MaxAng = Angle(14, 2, 0), -- 110
				Punch = 0.9, -- 111
				Ratio = 0.8 -- 112
			}, -- 108
			Reload = { -- 116
				Amount = 1, -- 116
				Sound = "Reload_Shell", -- 117
				Shotgun = true -- 118
			}, -- 115
			Sound = "Candlewood_Fire", -- 121
			TracerName = "Tracer" -- 122
		} -- 64
	} -- 64
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 123
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 64
			_base_0[_key_0] = _val_0 -- 64
		end -- 64
	end -- 123
	if _base_0.__index == nil then -- 64
		_base_0.__index = _base_0 -- 64
	end -- 123
	setmetatable(_base_0, _parent_0.__base) -- 64
	_class_0 = setmetatable({ -- 64
		__init = function(self, ...) -- 64
			return _class_0.__parent.__init(self, ...) -- 64
		end, -- 64
		__base = _base_0, -- 64
		__name = "SuperDuper", -- 64
		__parent = _parent_0 -- 64
	}, { -- 64
		__index = function(cls, name) -- 64
			local val = rawget(_base_0, name) -- 64
			if val == nil then -- 64
				local parent = rawget(cls, "__parent") -- 64
				if parent then -- 64
					return parent[name] -- 64
				end -- 64
			else -- 64
				return val -- 64
			end -- 64
		end, -- 64
		__call = function(cls, ...) -- 64
			local _self_0 = setmetatable({ }, _base_0) -- 64
			cls.__init(_self_0, ...) -- 64
			return _self_0 -- 64
		end -- 64
	}) -- 64
	_base_0.__class = _class_0 -- 64
	if _parent_0.__inherited then -- 64
		_parent_0.__inherited(_parent_0, _class_0) -- 64
	end -- 64
	SuperDuper = _class_0 -- 64
end -- 123
local Bulldog -- 125
do -- 125
	local _class_0 -- 125
	local _parent_0 = EvilRP_Weapon -- 125
	local _base_0 = { -- 125
		PrintName = "Bulldog", -- 127
		Description = "An ancient rifle adopted by SocioSec.\nGiven to people who lose their guns frequently.", -- 129
		Slot = 2, -- 131
		Spawnable = true, -- 133
		UseHands = true, -- 134
		ViewModelTargetFOV = 54, -- 135
		ViewModel = Model("models/tnb/weapons/c_famas.mdl"), -- 136
		WorldModel = Model("models/tnb/weapons/w_famas.mdl"), -- 138
		ViewModelAppearance = { -- 139
			Material = "plaster/plasterwall051b" -- 139
		}, -- 140
		WorldModelAppearance = { -- 141
			Material = "plaster/plasterwall051b" -- 141
		}, -- 143
		HoldType = "ar2", -- 144
		LowerHoldType = "passive", -- 146
		Firemode = 3, -- 147
		Primary = { -- 148
			Ammo = "AR2", -- 148
			ClipSize = 9, -- 150
			DefaultClip = 18, -- 151
			Damage = 10, -- 153
			Delay = 0.1, -- 154
			Range = 1000, -- 156
			Accuracy = 15, -- 157
			RangeModifier = 0.95, -- 159
			Recoil = { -- 162
				MinAng = Angle(3, -0.8, 0), -- 162
				MaxAng = Angle(4, 0.8, 0), -- 163
				Punch = 0.9, -- 164
				Ratio = 0.2 -- 165
			}, -- 161
			Reload = { -- 169
				Sound = "Weapon_SMG1.Reload" -- 169
			}, -- 168
			Sound = "placenta/weapons/enforcer.wav", -- 172
			TracerName = "Tracer" -- 173
		} -- 125
	} -- 125
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 174
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 125
			_base_0[_key_0] = _val_0 -- 125
		end -- 125
	end -- 174
	if _base_0.__index == nil then -- 125
		_base_0.__index = _base_0 -- 125
	end -- 174
	setmetatable(_base_0, _parent_0.__base) -- 125
	_class_0 = setmetatable({ -- 125
		__init = function(self, ...) -- 125
			return _class_0.__parent.__init(self, ...) -- 125
		end, -- 125
		__base = _base_0, -- 125
		__name = "Bulldog", -- 125
		__parent = _parent_0 -- 125
	}, { -- 125
		__index = function(cls, name) -- 125
			local val = rawget(_base_0, name) -- 125
			if val == nil then -- 125
				local parent = rawget(cls, "__parent") -- 125
				if parent then -- 125
					return parent[name] -- 125
				end -- 125
			else -- 125
				return val -- 125
			end -- 125
		end, -- 125
		__call = function(cls, ...) -- 125
			local _self_0 = setmetatable({ }, _base_0) -- 125
			cls.__init(_self_0, ...) -- 125
			return _self_0 -- 125
		end -- 125
	}) -- 125
	_base_0.__class = _class_0 -- 125
	if _parent_0.__inherited then -- 125
		_parent_0.__inherited(_parent_0, _class_0) -- 125
	end -- 125
	Bulldog = _class_0 -- 125
end -- 174
local Popper -- 176
do -- 176
	local _class_0 -- 176
	local _parent_0 = EvilRP_Weapon -- 176
	local _base_0 = { -- 176
		PrintName = "Popper", -- 178
		Description = "A cousin of the Chopper.\nStep away, or get popped.", -- 180
		Slot = 3, -- 182
		Spawnable = true, -- 184
		UseHands = true, -- 185
		ViewModelTargetFOV = 54, -- 186
		ViewModel = Model("models/tnb/weapons/c_tec9.mdl"), -- 187
		WorldModel = Model("models/tnb/weapons/w_tec9.mdl"), -- 189
		ViewModelAppearance = { -- 190
			Bodygroups = { -- 190
				upgrades = 1 -- 190
			}, -- 190
			Material = "metal/forest_metal_05b" -- 191
		}, -- 192
		WorldModelAppearance = { -- 193
			Bodygroups = { -- 193
				upgrades = 1 -- 193
			}, -- 193
			Material = "metal/forest_metal_05b" -- 194
		}, -- 196
		HoldType = "pistol", -- 197
		LowerHoldType = "normal", -- 199
		Firemode = 5, -- 200
		Primary = { -- 201
			Ammo = "SMG1", -- 201
			ClipSize = 16, -- 203
			DefaultClip = 32, -- 204
			Damage = 9, -- 206
			Delay = 60 / 340, -- 207
			Range = 250, -- 209
			Accuracy = 8, -- 210
			RangeModifier = 0.75, -- 212
			Recoil = { -- 215
				MinAng = Angle(3, -0.8, 0), -- 215
				MaxAng = Angle(4, 0.8, 0), -- 216
				Punch = 0.6, -- 217
				Ratio = 0.8 -- 218
			}, -- 214
			Reload = { -- 222
				Sound = "Weapon_Pistol.Reload" -- 222
			}, -- 221
			Sound = "tekka/weapons/weapon_mg.wav", -- 225
			TracerName = "Tracer" -- 226
		} -- 176
	} -- 176
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 227
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 176
			_base_0[_key_0] = _val_0 -- 176
		end -- 176
	end -- 227
	if _base_0.__index == nil then -- 176
		_base_0.__index = _base_0 -- 176
	end -- 227
	setmetatable(_base_0, _parent_0.__base) -- 176
	_class_0 = setmetatable({ -- 176
		__init = function(self, ...) -- 176
			return _class_0.__parent.__init(self, ...) -- 176
		end, -- 176
		__base = _base_0, -- 176
		__name = "Popper", -- 176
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
	Popper = _class_0 -- 176
end -- 227
local Stirner -- 229
do -- 229
	local _class_0 -- 229
	local _parent_0 = EvilRP_Weapon -- 229
	local _base_0 = { -- 229
		PrintName = "Stirner Rifle", -- 231
		Description = "A marksman rifle fit for assassination.\nDisassembled, it looks like 2 pipes.", -- 233
		Slot = 1, -- 235
		Spawnable = true, -- 237
		UseHands = true, -- 238
		ViewModelTargetFOV = 54, -- 239
		ViewModel = Model("models/tnb/weapons/c_winchester.mdl"), -- 240
		WorldModel = Model("models/tnb/weapons/w_winchester.mdl"), -- 242
		ViewModelAppearance = { -- 243
			Material = "metal/metalpipe007a" -- 243
		}, -- 244
		WorldModelAppearance = { -- 245
			Material = "metal/metalpipe007a" -- 245
		}, -- 247
		HoldType = "ar2", -- 248
		LowerHoldType = "passive", -- 250
		Firemode = 0, -- 251
		Primary = { -- 252
			Ammo = "AR2", -- 252
			ClipSize = 1, -- 254
			DefaultClip = 3, -- 255
			Damage = 50, -- 257
			Delay = 3, -- 258
			Range = 300, -- 260
			Accuracy = 24, -- 261
			RangeModifier = 0.95, -- 263
			Recoil = { -- 266
				MinAng = Angle(8, -6.2, 0), -- 266
				MaxAng = Angle(16, 6.2, 0), -- 267
				Punch = 0.95, -- 268
				Ratio = 0.2 -- 269
			}, -- 265
			Reload = { -- 273
				Sound = "Weapon_SMG1.Reload" -- 273
			}, -- 272
			Sound = "tekka/weapons/weapon_western.wav", -- 276
			TracerName = "Tracer" -- 277
		} -- 229
	} -- 229
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 278
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 229
			_base_0[_key_0] = _val_0 -- 229
		end -- 229
	end -- 278
	if _base_0.__index == nil then -- 229
		_base_0.__index = _base_0 -- 229
	end -- 278
	setmetatable(_base_0, _parent_0.__base) -- 229
	_class_0 = setmetatable({ -- 229
		__init = function(self, ...) -- 229
			return _class_0.__parent.__init(self, ...) -- 229
		end, -- 229
		__base = _base_0, -- 229
		__name = "Stirner", -- 229
		__parent = _parent_0 -- 229
	}, { -- 229
		__index = function(cls, name) -- 229
			local val = rawget(_base_0, name) -- 229
			if val == nil then -- 229
				local parent = rawget(cls, "__parent") -- 229
				if parent then -- 229
					return parent[name] -- 229
				end -- 229
			else -- 229
				return val -- 229
			end -- 229
		end, -- 229
		__call = function(cls, ...) -- 229
			local _self_0 = setmetatable({ }, _base_0) -- 229
			cls.__init(_self_0, ...) -- 229
			return _self_0 -- 229
		end -- 229
	}) -- 229
	_base_0.__class = _class_0 -- 229
	if _parent_0.__inherited then -- 229
		_parent_0.__inherited(_parent_0, _class_0) -- 229
	end -- 229
	Stirner = _class_0 -- 229
end -- 278
local Chopper -- 280
do -- 280
	local _class_0 -- 280
	local _parent_0 = EvilRP_Weapon -- 280
	local _base_0 = { -- 280
		PrintName = "Chopper", -- 282
		Description = "A cheap scrap SMG favored by the skumborn.\nKnown for its collateral damage and fire rate.", -- 284
		Slot = 2, -- 286
		Spawnable = true, -- 288
		UseHands = true, -- 289
		ViewModelTargetFOV = 54, -- 290
		ViewModel = Model("models/tnb/weapons/c_uzi.mdl"), -- 291
		WorldModel = Model("models/tnb/weapons/w_uzi.mdl"), -- 293
		ViewModelAppearance = { -- 294
			Bodygroups = { -- 294
				upgrades = 3 -- 294
			}, -- 294
			Material = "models/props_debris/rebar_medthin02" -- 295
		}, -- 296
		WorldModelAppearance = { -- 297
			Bodygroups = { -- 297
				upgrades = 3 -- 297
			}, -- 297
			Material = "models/props_debris/rebar_medthin02" -- 298
		}, -- 300
		HoldType = "pistol", -- 301
		LowerHoldType = "normal", -- 303
		Firemode = -1, -- 304
		Primary = { -- 305
			Ammo = "SMG1", -- 305
			ClipSize = 20, -- 307
			DefaultClip = 40, -- 308
			Damage = 8, -- 310
			Delay = 20 / 1000, -- 311
			BurstDelay = 60 / 1000, -- 313
			BurstEndDelay = 300 / 1000, -- 314
			Range = 25, -- 316
			Accuracy = 6, -- 317
			RangeModifier = 0.55, -- 319
			Recoil = { -- 322
				MinAng = Angle(2, -5, 0), -- 322
				MaxAng = Angle(-2, 5, 0), -- 323
				Punch = 0.6, -- 324
				Ratio = 0.8 -- 325
			}, -- 321
			Reload = { -- 329
				Sound = "Weapon_Pistol.Reload" -- 329
			}, -- 328
			Sound = "tekka/weapons/weapon_mp40.wav", -- 332
			TracerName = "Tracer" -- 333
		} -- 280
	} -- 280
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 334
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 280
			_base_0[_key_0] = _val_0 -- 280
		end -- 280
	end -- 334
	if _base_0.__index == nil then -- 280
		_base_0.__index = _base_0 -- 280
	end -- 334
	setmetatable(_base_0, _parent_0.__base) -- 280
	_class_0 = setmetatable({ -- 280
		__init = function(self, ...) -- 280
			return _class_0.__parent.__init(self, ...) -- 280
		end, -- 280
		__base = _base_0, -- 280
		__name = "Chopper", -- 280
		__parent = _parent_0 -- 280
	}, { -- 280
		__index = function(cls, name) -- 280
			local val = rawget(_base_0, name) -- 280
			if val == nil then -- 280
				local parent = rawget(cls, "__parent") -- 280
				if parent then -- 280
					return parent[name] -- 280
				end -- 280
			else -- 280
				return val -- 280
			end -- 280
		end, -- 280
		__call = function(cls, ...) -- 280
			local _self_0 = setmetatable({ }, _base_0) -- 280
			cls.__init(_self_0, ...) -- 280
			return _self_0 -- 280
		end -- 280
	}) -- 280
	_base_0.__class = _class_0 -- 280
	if _parent_0.__inherited then -- 280
		_parent_0.__inherited(_parent_0, _class_0) -- 280
	end -- 280
	Chopper = _class_0 -- 280
end -- 334
local Block -- 336
do -- 336
	local _class_0 -- 336
	local _parent_0 = EvilRP_Weapon -- 336
	local _base_0 = { -- 336
		PrintName = "Block", -- 338
		Description = "A surplus version of a widely used pistol.\nGiven to SocioSec recruits and fuckups.", -- 340
		Slot = 1, -- 342
		Spawnable = true, -- 344
		UseHands = true, -- 345
		ViewModelTargetFOV = 54, -- 346
		ViewModel = Model("models/tnb/weapons/c_glock.mdl"), -- 347
		WorldModel = Model("models/tnb/weapons/w_glock.mdl"), -- 349
		ViewModelAppearance = { -- 350
			Material = "plaster/plasterwall051b" -- 350
		}, -- 351
		WorldModelAppearance = { -- 352
			Material = "plaster/plasterwall051b" -- 352
		}, -- 354
		HoldType = "pistol", -- 355
		LowerHoldType = "normal", -- 357
		Firemode = 0, -- 358
		Primary = { -- 359
			Ammo = "Pistol", -- 359
			ClipSize = 8, -- 361
			DefaultClip = 16, -- 362
			Damage = 8, -- 364
			Delay = 60 / 400, -- 365
			Range = 750, -- 367
			Accuracy = 12, -- 368
			RangeModifier = 0.85, -- 370
			Recoil = { -- 373
				MinAng = Angle(6.4, -0.3, 0), -- 373
				MaxAng = Angle(8, 0.3, 0), -- 374
				Punch = 0.8, -- 375
				Ratio = 0.6 -- 376
			}, -- 372
			Reload = { -- 380
				Sound = "Weapon_Pistol.Reload" -- 380
			}, -- 379
			Sound = "tekka/weapons/weapon_m92.wav", -- 383
			TracerName = "Tracer", -- 384
			AltFire = function(self) -- 386
				self.Primary.Automatic = false -- 387
				self:SetFiremode((self:GetFiremode() == 0) and 3 or 0) -- 388
				return self:EmitSound("Weapon_SMG1.Special1") -- 389
			end -- 386
		} -- 336
	} -- 336
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 390
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 336
			_base_0[_key_0] = _val_0 -- 336
		end -- 336
	end -- 390
	if _base_0.__index == nil then -- 336
		_base_0.__index = _base_0 -- 336
	end -- 390
	setmetatable(_base_0, _parent_0.__base) -- 336
	_class_0 = setmetatable({ -- 336
		__init = function(self, ...) -- 336
			return _class_0.__parent.__init(self, ...) -- 336
		end, -- 336
		__base = _base_0, -- 336
		__name = "Block", -- 336
		__parent = _parent_0 -- 336
	}, { -- 336
		__index = function(cls, name) -- 336
			local val = rawget(_base_0, name) -- 336
			if val == nil then -- 336
				local parent = rawget(cls, "__parent") -- 336
				if parent then -- 336
					return parent[name] -- 336
				end -- 336
			else -- 336
				return val -- 336
			end -- 336
		end, -- 336
		__call = function(cls, ...) -- 336
			local _self_0 = setmetatable({ }, _base_0) -- 336
			cls.__init(_self_0, ...) -- 336
			return _self_0 -- 336
		end -- 336
	}) -- 336
	_base_0.__class = _class_0 -- 336
	if _parent_0.__inherited then -- 336
		_parent_0.__inherited(_parent_0, _class_0) -- 336
	end -- 336
	Block = _class_0 -- 336
end -- 390
local Sputnik -- 392
do -- 392
	local _class_0 -- 392
	local _parent_0 = EvilRP_Weapon -- 392
	local _base_0 = { -- 392
		PrintName = "Sputnik", -- 394
		Description = "A gun that shoots self-propelled bullets.\nFavored by Kommunauts.", -- 396
		Slot = 1, -- 398
		Spawnable = true, -- 400
		UseHands = true, -- 401
		ViewModelTargetFOV = 54, -- 402
		ViewModel = Model("models/tnb/weapons/c_automag.mdl"), -- 403
		WorldModel = Model("models/tnb/weapons/w_automag.mdl"), -- 405
		ViewModelAppearance = { -- 406
			Material = "concrete/concretestair004a" -- 406
		}, -- 407
		WorldModelAppearance = { -- 408
			Material = "concrete/concretestair004a" -- 408
		}, -- 410
		HoldType = "pistol", -- 411
		LowerHoldType = "normal", -- 413
		Firemode = 0, -- 414
		Primary = { -- 415
			Ammo = "Pistol", -- 415
			ClipSize = 3, -- 417
			DefaultClip = 10, -- 418
			Damage = 30, -- 420
			Delay = 180 / 360, -- 421
			Range = 1200, -- 423
			Accuracy = 12, -- 424
			RangeModifier = 0.90, -- 426
			Recoil = { -- 429
				MinAng = Angle(8.2, -1.6, 0), -- 429
				MaxAng = Angle(11.2, 1.6, 0), -- 430
				Punch = 0.9, -- 431
				Ratio = 0.1 -- 432
			}, -- 428
			Reload = { -- 436
				Sound = "Weapon_Pistol.Reload" -- 436
			}, -- 435
			Sound = "tekka/weapons/weapon_50cal.wav", -- 439
			TracerName = "Tracer" -- 440
		} -- 392
	} -- 392
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 442
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 392
			_base_0[_key_0] = _val_0 -- 392
		end -- 392
	end -- 442
	if _base_0.__index == nil then -- 392
		_base_0.__index = _base_0 -- 392
	end -- 442
	setmetatable(_base_0, _parent_0.__base) -- 392
	_class_0 = setmetatable({ -- 392
		__init = function(self, ...) -- 392
			return _class_0.__parent.__init(self, ...) -- 392
		end, -- 392
		__base = _base_0, -- 392
		__name = "Sputnik", -- 392
		__parent = _parent_0 -- 392
	}, { -- 392
		__index = function(cls, name) -- 392
			local val = rawget(_base_0, name) -- 392
			if val == nil then -- 392
				local parent = rawget(cls, "__parent") -- 392
				if parent then -- 392
					return parent[name] -- 392
				end -- 392
			else -- 392
				return val -- 392
			end -- 392
		end, -- 392
		__call = function(cls, ...) -- 392
			local _self_0 = setmetatable({ }, _base_0) -- 392
			cls.__init(_self_0, ...) -- 392
			return _self_0 -- 392
		end -- 392
	}) -- 392
	_base_0.__class = _class_0 -- 392
	if _parent_0.__inherited then -- 392
		_parent_0.__inherited(_parent_0, _class_0) -- 392
	end -- 392
	Sputnik = _class_0 -- 392
end -- 442
local Bickle -- 444
do -- 444
	local _class_0 -- 444
	local _parent_0 = EvilRP_Weapon -- 444
	local _base_0 = { -- 444
		PrintName = "Bickle", -- 446
		Description = "A common self-defence gun.\nSo tiny, even a child could use it.", -- 448
		Slot = 1, -- 450
		Spawnable = true, -- 452
		UseHands = true, -- 453
		ViewModelTargetFOV = 54, -- 454
		ViewModel = Model("models/tnb/weapons/c_browning.mdl"), -- 455
		WorldModel = Model("models/tnb/weapons/w_browning.mdl"), -- 457
		ViewModelAppearance = { -- 458
			Material = "concrete/concretestair004a" -- 458
		}, -- 459
		WorldModelAppearance = { -- 460
			Material = "concrete/concretestair004a" -- 460
		}, -- 462
		HoldType = "pistol", -- 463
		LowerHoldType = "normal", -- 465
		Firemode = 0, -- 466
		Primary = { -- 467
			Ammo = "Pistol", -- 467
			ClipSize = 4, -- 469
			DefaultClip = 8, -- 470
			Damage = 9, -- 472
			Delay = 60 / 400, -- 473
			Range = 250, -- 475
			Accuracy = 12, -- 476
			RangeModifier = 0.85, -- 478
			Recoil = { -- 481
				MinAng = Angle(2, -0.1, 0), -- 481
				MaxAng = Angle(4, 0.1, 0), -- 482
				Punch = 0.6, -- 483
				Ratio = 0.8 -- 484
			}, -- 480
			Reload = { -- 488
				Sound = "Weapon_Pistol.Reload" -- 488
			}, -- 487
			Sound = "tekka/weapons/weapon_pistolsmall.wav", -- 491
			TracerName = "Tracer" -- 492
		} -- 444
	} -- 444
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 494
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 444
			_base_0[_key_0] = _val_0 -- 444
		end -- 444
	end -- 494
	if _base_0.__index == nil then -- 444
		_base_0.__index = _base_0 -- 444
	end -- 494
	setmetatable(_base_0, _parent_0.__base) -- 444
	_class_0 = setmetatable({ -- 444
		__init = function(self, ...) -- 444
			return _class_0.__parent.__init(self, ...) -- 444
		end, -- 444
		__base = _base_0, -- 444
		__name = "Bickle", -- 444
		__parent = _parent_0 -- 444
	}, { -- 444
		__index = function(cls, name) -- 444
			local val = rawget(_base_0, name) -- 444
			if val == nil then -- 444
				local parent = rawget(cls, "__parent") -- 444
				if parent then -- 444
					return parent[name] -- 444
				end -- 444
			else -- 444
				return val -- 444
			end -- 444
		end, -- 444
		__call = function(cls, ...) -- 444
			local _self_0 = setmetatable({ }, _base_0) -- 444
			cls.__init(_self_0, ...) -- 444
			return _self_0 -- 444
		end -- 444
	}) -- 444
	_base_0.__class = _class_0 -- 444
	if _parent_0.__inherited then -- 444
		_parent_0.__inherited(_parent_0, _class_0) -- 444
	end -- 444
	Bickle = _class_0 -- 444
end -- 494
local Insourcerator -- 496
do -- 496
	local _class_0 -- 496
	local _parent_0 = EvilRP_Weapon -- 496
	local _base_0 = { -- 496
		PrintName = "Insourcerator", -- 498
		Description = "A cheap plastic rifle made from stolen schematics.\nThe side still bears the name FAIRWEATHER.", -- 500
		Slot = 2, -- 502
		Spawnable = true, -- 504
		UseHands = true, -- 505
		ViewModelTargetFOV = 54, -- 506
		ViewModel = Model("models/tnb/weapons/c_groza.mdl"), -- 507
		WorldModel = Model("models/tnb/weapons/w_groza.mdl"), -- 509
		ViewModelAppearance = { -- 510
			Material = "plaster/plasterwall034e" -- 510
		}, -- 511
		WorldModelAppearance = { -- 512
			Material = "plaster/plasterwall034e" -- 512
		}, -- 514
		HoldType = "ar2", -- 515
		LowerHoldType = "passive", -- 517
		Firemode = -1, -- 518
		Primary = { -- 519
			Ammo = "AR2", -- 519
			ClipSize = 8, -- 521
			DefaultClip = 16, -- 522
			Damage = 18, -- 524
			Delay = 1, -- 525
			Range = 1500, -- 527
			Accuracy = 12, -- 528
			RangeModifier = 0.99, -- 530
			Recoil = { -- 533
				MinAng = Angle(10, -0.9, 0), -- 533
				MaxAng = Angle(14, 0.9, 0), -- 534
				Punch = 0.9, -- 535
				Ratio = 0.2 -- 536
			}, -- 532
			Reload = { -- 540
				Sound = "Weapon_Pistol.Reload" -- 540
			}, -- 539
			Sound = "tekka/weapons/weapon_mossberg.wav", -- 543
			TracerName = "Tracer" -- 544
		} -- 496
	} -- 496
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 546
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 496
			_base_0[_key_0] = _val_0 -- 496
		end -- 496
	end -- 546
	if _base_0.__index == nil then -- 496
		_base_0.__index = _base_0 -- 496
	end -- 546
	setmetatable(_base_0, _parent_0.__base) -- 496
	_class_0 = setmetatable({ -- 496
		__init = function(self, ...) -- 496
			return _class_0.__parent.__init(self, ...) -- 496
		end, -- 496
		__base = _base_0, -- 496
		__name = "Insourcerator", -- 496
		__parent = _parent_0 -- 496
	}, { -- 496
		__index = function(cls, name) -- 496
			local val = rawget(_base_0, name) -- 496
			if val == nil then -- 496
				local parent = rawget(cls, "__parent") -- 496
				if parent then -- 496
					return parent[name] -- 496
				end -- 496
			else -- 496
				return val -- 496
			end -- 496
		end, -- 496
		__call = function(cls, ...) -- 496
			local _self_0 = setmetatable({ }, _base_0) -- 496
			cls.__init(_self_0, ...) -- 496
			return _self_0 -- 496
		end -- 496
	}) -- 496
	_base_0.__class = _class_0 -- 496
	if _parent_0.__inherited then -- 496
		_parent_0.__inherited(_parent_0, _class_0) -- 496
	end -- 496
	Insourcerator = _class_0 -- 496
	return _class_0 -- 546
end -- 546
