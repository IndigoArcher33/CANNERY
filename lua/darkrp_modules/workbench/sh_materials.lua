-- [yue]: darkrp_modules\workbench\sh_materials.yue
local Material -- 2
do -- 2
	local _class_0 -- 2
	local _parent_0 = ENTITY -- 2
	local _base_0 = { -- 2
		Base = "base_anim", -- 4
		Type = "anim", -- 6
		Spawnable = true, -- 7
		AdminSpawnable = true, -- 9
		Category = "EvilRP: Materials", -- 11
		Interesting = true, -- 13
		PrintName = "Material", -- 15
		Description = "You shouldn't be seeing this", -- 17
		Submitted = function(self) -- 17
			local pos = self:GetPos() -- 18
			local ed = EffectData() -- 19
			ed:SetOrigin(pos) -- 21
			ed:SetScale(1) -- 22
			ed:SetMagnitude(1) -- 23
			ed:SetRadius(3) -- 24
			return util.Effect("Sparks", ed) -- 25
		end, -- 27
		OnTakeDamage = function(self, dmg) -- 27
			return self:TakePhysicsDamage(dmg) -- 28
		end, -- 30
		PhysicsCollide = function(self, data, physobj) -- 30
			local prop1 = util.GetSurfaceData(data.OurSurfaceProps) -- 31
			local prop2 = util.GetSurfaceData(data.TheirSurfaceProps) -- 32
			if data.Speed >= 75 and ((self.LastImpact or 0) + 0.1 < CurTime()) then -- 33
				self.LastImpact = CurTime() -- 34
				local snd -- 35
				do -- 35
					local _exp_0 = type(self.ImpactSound) -- 35
					if "table" == _exp_0 then -- 36
						snd = self.ImpactSound.hard -- 37
					elseif "string" == _exp_0 then -- 38
						snd = self.ImpactSound -- 39
					elseif "nil" == _exp_0 then -- 40
						snd = prop1.impactHardSound -- 41
					end -- 41
				end -- 41
				return self:EmitSound(snd) -- 42
			elseif data.Speed >= 25 and ((self.LastImpact or 0) + 0.1 < CurTime()) then -- 44
				self.LastImpact = CurTime() -- 45
				local snd -- 46
				do -- 46
					local _exp_0 = type(self.ImpactSound) -- 46
					if "table" == _exp_0 then -- 47
						snd = self.ImpactSound.soft -- 48
					elseif "string" == _exp_0 then -- 49
						snd = self.ImpactSound -- 50
					elseif "nil" == _exp_0 then -- 51
						snd = prop1.impactSoftSound -- 52
					end -- 52
				end -- 52
				return self:EmitSound(snd) -- 53
			end -- 33
		end, -- 55
		SubmitSound = "Trash_Cardboard", -- 57
		Initialize = function(self) -- 57
			self:SetModel(self.Model) -- 58
			if SERVER then -- 59
				self:PhysicsInit(SOLID_VPHYSICS) -- 60
				self:SetMoveType(MOVETYPE_VPHYSICS) -- 61
				self:SetSolid(SOLID_VPHYSICS) -- 62
				self:SetUseType(SIMPLE_USE) -- 63
				return self:PhysWake() -- 64
			end -- 59
		end, -- 66
		Use = function(self, ply) -- 66
			if self:IsPlayerHolding() and ply == self.ply then -- 67
				return ply:DropObject() -- 68
			else -- 70
				self.ply = ply -- 70
				ply:PickupObject(self) -- 71
				return self:SetNWEntity("evilrp_submitter", ply) -- 72
			end -- 67
		end, -- 74
		PMRender = function(item) -- 74
			local ct = { } -- 75
			local wt = scripted_ents.Get(item.class) -- 76
			ct[#ct + 1] = wt.PrintName -- 77
			if wt.Description then -- 78
				ct[#ct + 1] = "" -- 79
				ct[#ct + 1] = { -- 80
					text = wt.Description, -- 80
					font = "Spleen_Label_Small" -- 80
				} -- 80
			end -- 78
			return ct -- 81
		end, -- 83
		HUDRender = function(self) -- 83
			local ct = { } -- 84
			ct[#ct + 1] = self.PrintName -- 85
			if self.Description then -- 86
				ct[#ct + 1] = "" -- 87
				ct[#ct + 1] = { -- 88
					text = self.Description, -- 88
					font = "Spleen_Label_Small" -- 88
				} -- 88
			end -- 86
			return ct -- 89
		end, -- 91
		Interactions = function(self, ply) -- 91
			local actions = { } -- 92
			if (self.Pocketable ~= false) then -- 93
				actions[#actions + 1] = { -- 94
					desc = "Pocket", -- 94
					func = (function() -- 94
						return netstream.Send("PocketItem", self) -- 94
					end) -- 94
				} -- 94
			end -- 93
			return actions -- 95
		end -- 2
	} -- 2
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 95
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 2
			_base_0[_key_0] = _val_0 -- 2
		end -- 2
	end -- 95
	if _base_0.__index == nil then -- 2
		_base_0.__index = _base_0 -- 2
	end -- 95
	setmetatable(_base_0, _parent_0.__base) -- 2
	_class_0 = setmetatable({ -- 2
		__init = function(self, ...) -- 2
			return _class_0.__parent.__init(self, ...) -- 2
		end, -- 2
		__base = _base_0, -- 2
		__name = "Material", -- 2
		__parent = _parent_0 -- 2
	}, { -- 2
		__index = function(cls, name) -- 2
			local val = rawget(_base_0, name) -- 2
			if val == nil then -- 2
				local parent = rawget(cls, "__parent") -- 2
				if parent then -- 2
					return parent[name] -- 2
				end -- 2
			else -- 2
				return val -- 2
			end -- 2
		end, -- 2
		__call = function(cls, ...) -- 2
			local _self_0 = setmetatable({ }, _base_0) -- 2
			cls.__init(_self_0, ...) -- 2
			return _self_0 -- 2
		end -- 2
	}) -- 2
	_base_0.__class = _class_0 -- 2
	if _parent_0.__inherited then -- 2
		_parent_0.__inherited(_parent_0, _class_0) -- 2
	end -- 2
	Material = _class_0 -- 2
end -- 95
local Dullshiv -- 97
do -- 97
	local _class_0 -- 97
	local _parent_0 = Material -- 97
	local _base_0 = { -- 97
		PrintName = "Dull shiv", -- 100
		Description = "This shiv is too dull for any use, violence or work. Unfortunately, there doesn't seem to be any sharpeners around. \n but maybe you could just.. refine it and hope for the best.", -- 102
		Model = Model("models/tnb/weapons/w_shank.mdl"), -- 104
		SubmitSound = "Trash_Metal", -- 106
		Refinement = { -- 107
			result = "evilrp_melee/shiv", -- 107
			time = 5, -- 108
			rust = 3 -- 109
		} -- 97
	} -- 97
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 109
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 97
			_base_0[_key_0] = _val_0 -- 97
		end -- 97
	end -- 109
	if _base_0.__index == nil then -- 97
		_base_0.__index = _base_0 -- 97
	end -- 109
	setmetatable(_base_0, _parent_0.__base) -- 97
	_class_0 = setmetatable({ -- 97
		__init = function(self, ...) -- 97
			return _class_0.__parent.__init(self, ...) -- 97
		end, -- 97
		__base = _base_0, -- 97
		__name = "Dullshiv", -- 97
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
	Dullshiv = _class_0 -- 97
end -- 109
local Bentpipe -- 111
do -- 111
	local _class_0 -- 111
	local _parent_0 = Material -- 111
	local _base_0 = { -- 111
		PrintName = "Bent Pipe", -- 114
		Description = "A bent pipe salvaged from scrap metal but it's too fragile for bluntwork. \n Probably could shove it into one of those refineries to harden it, or could make a good barrel for a gun, but it'll need some compoments.", -- 116
		Model = Model("models/props_canal/mattpipe.mdl"), -- 118
		SubmitSound = "Trash_Metal", -- 120
		Refinement = { -- 121
			result = "evilrp_melee/pipe", -- 121
			time = 5, -- 122
			rust = 3 -- 123
		} -- 111
	} -- 111
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 123
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 111
			_base_0[_key_0] = _val_0 -- 111
		end -- 111
	end -- 123
	if _base_0.__index == nil then -- 111
		_base_0.__index = _base_0 -- 111
	end -- 123
	setmetatable(_base_0, _parent_0.__base) -- 111
	_class_0 = setmetatable({ -- 111
		__init = function(self, ...) -- 111
			return _class_0.__parent.__init(self, ...) -- 111
		end, -- 111
		__base = _base_0, -- 111
		__name = "Bentpipe", -- 111
		__parent = _parent_0 -- 111
	}, { -- 111
		__index = function(cls, name) -- 111
			local val = rawget(_base_0, name) -- 111
			if val == nil then -- 111
				local parent = rawget(cls, "__parent") -- 111
				if parent then -- 111
					return parent[name] -- 111
				end -- 111
			else -- 111
				return val -- 111
			end -- 111
		end, -- 111
		__call = function(cls, ...) -- 111
			local _self_0 = setmetatable({ }, _base_0) -- 111
			cls.__init(_self_0, ...) -- 111
			return _self_0 -- 111
		end -- 111
	}) -- 111
	_base_0.__class = _class_0 -- 111
	if _parent_0.__inherited then -- 111
		_parent_0.__inherited(_parent_0, _class_0) -- 111
	end -- 111
	Bentpipe = _class_0 -- 111
end -- 123
local Frame -- 125
do -- 125
	local _class_0 -- 125
	local _parent_0 = Material -- 125
	local _base_0 = { -- 125
		PrintName = "Makeshift Frame", -- 128
		Description = "A makeshift gun frame that can easily be formed into whatever shape a improvised weapon needs. \n Just shove whatever you can find onto it, something for the bullets to fly out of.", -- 130
		Model = Model("models/weapons/w_eq_eholster_elite.mdl"), -- 132
		SubmitSound = "Trash_Metal" -- 125
	} -- 125
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 132
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 125
			_base_0[_key_0] = _val_0 -- 125
		end -- 125
	end -- 132
	if _base_0.__index == nil then -- 125
		_base_0.__index = _base_0 -- 125
	end -- 132
	setmetatable(_base_0, _parent_0.__base) -- 125
	_class_0 = setmetatable({ -- 125
		__init = function(self, ...) -- 125
			return _class_0.__parent.__init(self, ...) -- 125
		end, -- 125
		__base = _base_0, -- 125
		__name = "Frame", -- 125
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
	Frame = _class_0 -- 125
end -- 132
local RemnChop -- 134
do -- 134
	local _class_0 -- 134
	local _parent_0 = Material -- 134
	local _base_0 = { -- 134
		PrintName = "Chopper Remnants", -- 137
		Description = "Remnants of a ''chopper'', it needs a proper cleaning from a refinery before it can be used.", -- 139
		Model = Model("models/weapons/w_eq_eholster_elite.mdl"), -- 141
		SubmitSound = "Trash_Metal", -- 143
		Refinement = { -- 144
			result = "evilrp_weapon/chopper", -- 144
			time = 5, -- 145
			rust = 3 -- 146
		} -- 134
	} -- 134
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 146
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 134
			_base_0[_key_0] = _val_0 -- 134
		end -- 134
	end -- 146
	if _base_0.__index == nil then -- 134
		_base_0.__index = _base_0 -- 134
	end -- 146
	setmetatable(_base_0, _parent_0.__base) -- 134
	_class_0 = setmetatable({ -- 134
		__init = function(self, ...) -- 134
			return _class_0.__parent.__init(self, ...) -- 134
		end, -- 134
		__base = _base_0, -- 134
		__name = "RemnChop", -- 134
		__parent = _parent_0 -- 134
	}, { -- 134
		__index = function(cls, name) -- 134
			local val = rawget(_base_0, name) -- 134
			if val == nil then -- 134
				local parent = rawget(cls, "__parent") -- 134
				if parent then -- 134
					return parent[name] -- 134
				end -- 134
			else -- 134
				return val -- 134
			end -- 134
		end, -- 134
		__call = function(cls, ...) -- 134
			local _self_0 = setmetatable({ }, _base_0) -- 134
			cls.__init(_self_0, ...) -- 134
			return _self_0 -- 134
		end -- 134
	}) -- 134
	_base_0.__class = _class_0 -- 134
	if _parent_0.__inherited then -- 134
		_parent_0.__inherited(_parent_0, _class_0) -- 134
	end -- 134
	RemnChop = _class_0 -- 134
end -- 146
local RemnPop -- 148
do -- 148
	local _class_0 -- 148
	local _parent_0 = Material -- 148
	local _base_0 = { -- 148
		PrintName = "Popper Remnants", -- 151
		Description = "Remnants of a ''popper'', it'll need some proper refined rifling before it can be used.", -- 153
		Model = Model("models/weapons/w_eq_eholster.mdl"), -- 155
		SubmitSound = "Trash_Metal", -- 157
		Refinement = { -- 158
			result = "evilrp_weapon/popper", -- 158
			time = 5, -- 159
			rust = 3 -- 160
		} -- 148
	} -- 148
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 160
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 148
			_base_0[_key_0] = _val_0 -- 148
		end -- 148
	end -- 160
	if _base_0.__index == nil then -- 148
		_base_0.__index = _base_0 -- 148
	end -- 160
	setmetatable(_base_0, _parent_0.__base) -- 148
	_class_0 = setmetatable({ -- 148
		__init = function(self, ...) -- 148
			return _class_0.__parent.__init(self, ...) -- 148
		end, -- 148
		__base = _base_0, -- 148
		__name = "RemnPop", -- 148
		__parent = _parent_0 -- 148
	}, { -- 148
		__index = function(cls, name) -- 148
			local val = rawget(_base_0, name) -- 148
			if val == nil then -- 148
				local parent = rawget(cls, "__parent") -- 148
				if parent then -- 148
					return parent[name] -- 148
				end -- 148
			else -- 148
				return val -- 148
			end -- 148
		end, -- 148
		__call = function(cls, ...) -- 148
			local _self_0 = setmetatable({ }, _base_0) -- 148
			cls.__init(_self_0, ...) -- 148
			return _self_0 -- 148
		end -- 148
	}) -- 148
	_base_0.__class = _class_0 -- 148
	if _parent_0.__inherited then -- 148
		_parent_0.__inherited(_parent_0, _class_0) -- 148
	end -- 148
	RemnPop = _class_0 -- 148
end -- 160
local ImpHosepipe -- 162
do -- 162
	local _class_0 -- 162
	local _parent_0 = Material -- 162
	local _base_0 = { -- 162
		PrintName = "Fragmented Hosepipe", -- 165
		Description = "This hosepipe doesn't even have any ports for the ammo.. and just doesn't even work. \n Probably throw it into the river or the trash, not a refinery since that would be highly illegal.", -- 167
		Model = Model("models/tnb/weapons/w_sawnoff.mdl"), -- 169
		SubmitSound = "Trash_Metal", -- 171
		Refinement = { -- 172
			result = "evilrp_weapon/hosepipe", -- 172
			time = 5, -- 173
			rust = 3 -- 174
		} -- 162
	} -- 162
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 174
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 162
			_base_0[_key_0] = _val_0 -- 162
		end -- 162
	end -- 174
	if _base_0.__index == nil then -- 162
		_base_0.__index = _base_0 -- 162
	end -- 174
	setmetatable(_base_0, _parent_0.__base) -- 162
	_class_0 = setmetatable({ -- 162
		__init = function(self, ...) -- 162
			return _class_0.__parent.__init(self, ...) -- 162
		end, -- 162
		__base = _base_0, -- 162
		__name = "ImpHosepipe", -- 162
		__parent = _parent_0 -- 162
	}, { -- 162
		__index = function(cls, name) -- 162
			local val = rawget(_base_0, name) -- 162
			if val == nil then -- 162
				local parent = rawget(cls, "__parent") -- 162
				if parent then -- 162
					return parent[name] -- 162
				end -- 162
			else -- 162
				return val -- 162
			end -- 162
		end, -- 162
		__call = function(cls, ...) -- 162
			local _self_0 = setmetatable({ }, _base_0) -- 162
			cls.__init(_self_0, ...) -- 162
			return _self_0 -- 162
		end -- 162
	}) -- 162
	_base_0.__class = _class_0 -- 162
	if _parent_0.__inherited then -- 162
		_parent_0.__inherited(_parent_0, _class_0) -- 162
	end -- 162
	ImpHosepipe = _class_0 -- 162
end -- 174
local Impstirner -- 176
do -- 176
	local _class_0 -- 176
	local _parent_0 = Material -- 176
	local _base_0 = { -- 176
		PrintName = "Bent Stirner", -- 179
		Description = "Well.. it's all bent to shit so its useless, but maybe something could refine it into not being so bent up. ", -- 181
		Model = Model("models/tnb/weapons/w_winchester.mdl"), -- 183
		SubmitSound = "Trash_Metal", -- 185
		Refinement = { -- 186
			result = "evilrp_weapon/stirner", -- 186
			time = 5, -- 187
			rust = 3 -- 188
		} -- 176
	} -- 176
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 188
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 176
			_base_0[_key_0] = _val_0 -- 176
		end -- 176
	end -- 188
	if _base_0.__index == nil then -- 176
		_base_0.__index = _base_0 -- 176
	end -- 188
	setmetatable(_base_0, _parent_0.__base) -- 176
	_class_0 = setmetatable({ -- 176
		__init = function(self, ...) -- 176
			return _class_0.__parent.__init(self, ...) -- 176
		end, -- 176
		__base = _base_0, -- 176
		__name = "Impstirner", -- 176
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
	Impstirner = _class_0 -- 176
end -- 188
local WoodenBoard -- 190
do -- 190
	local _class_0 -- 190
	local _parent_0 = Material -- 190
	local _base_0 = { -- 190
		PrintName = "Wooden 2x4", -- 193
		Description = "Some scrap wood nailed together to make some sort of 2x4. \n Could probably make a good stock on a gun.. just need all the other stuff in a gun.. like a barrel.", -- 195
		Model = Model("models/props_debris/wood_board04a.mdl"), -- 197
		SubmitSound = "Submit_Wood", -- 199
		Precursor = { -- 200
			wood = 3 -- 200
		} -- 190
	} -- 190
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 200
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 190
			_base_0[_key_0] = _val_0 -- 190
		end -- 190
	end -- 200
	if _base_0.__index == nil then -- 190
		_base_0.__index = _base_0 -- 190
	end -- 200
	setmetatable(_base_0, _parent_0.__base) -- 190
	_class_0 = setmetatable({ -- 190
		__init = function(self, ...) -- 190
			return _class_0.__parent.__init(self, ...) -- 190
		end, -- 190
		__base = _base_0, -- 190
		__name = "WoodenBoard", -- 190
		__parent = _parent_0 -- 190
	}, { -- 190
		__index = function(cls, name) -- 190
			local val = rawget(_base_0, name) -- 190
			if val == nil then -- 190
				local parent = rawget(cls, "__parent") -- 190
				if parent then -- 190
					return parent[name] -- 190
				end -- 190
			else -- 190
				return val -- 190
			end -- 190
		end, -- 190
		__call = function(cls, ...) -- 190
			local _self_0 = setmetatable({ }, _base_0) -- 190
			cls.__init(_self_0, ...) -- 190
			return _self_0 -- 190
		end -- 190
	}) -- 190
	_base_0.__class = _class_0 -- 190
	if _parent_0.__inherited then -- 190
		_parent_0.__inherited(_parent_0, _class_0) -- 190
	end -- 190
	WoodenBoard = _class_0 -- 190
	return _class_0 -- 200
end -- 200
