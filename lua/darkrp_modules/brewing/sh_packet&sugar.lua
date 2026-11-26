-- [yue]: darkrp_modules\brewing\sh_packet&sugar.yue
local Packet -- 2
do -- 2
	local _class_0 -- 2
	local _parent_0 = ENTITY -- 2
	local _base_0 = { -- 2
		Base = "base_anim", -- 4
		Type = "anim", -- 6
		Spawnable = true, -- 7
		AdminSpawnable = true, -- 9
		Category = "EvilRP: Booze", -- 11
		Interesting = true, -- 14
		Description = "Some mostly empty flavor packets, but hopefully it'll make something greater.", -- 16
		OnTakeDamage = function(self, dmg) -- 16
			return self:TakePhysicsDamage(dmg) -- 17
		end, -- 19
		PhysicsCollide = function(self, data, physobj) -- 19
			local prop1 = util.GetSurfaceData(data.OurSurfaceProps) -- 20
			local prop2 = util.GetSurfaceData(data.TheirSurfaceProps) -- 21
			if data.Speed >= 75 and ((self.LastImpact or 0) + 0.1 < CurTime()) then -- 22
				self.LastImpact = CurTime() -- 23
				local snd -- 24
				do -- 24
					local _exp_0 = type(self.ImpactSound) -- 24
					if "table" == _exp_0 then -- 25
						snd = self.ImpactSound.hard -- 26
					elseif "string" == _exp_0 then -- 27
						snd = self.ImpactSound -- 28
					elseif "nil" == _exp_0 then -- 29
						snd = prop1.impactHardSound -- 30
					end -- 30
				end -- 30
				return self:EmitSound(snd) -- 31
			elseif data.Speed >= 25 and ((self.LastImpact or 0) + 0.1 < CurTime()) then -- 33
				self.LastImpact = CurTime() -- 34
				local snd -- 35
				do -- 35
					local _exp_0 = type(self.ImpactSound) -- 35
					if "table" == _exp_0 then -- 36
						snd = self.ImpactSound.soft -- 37
					elseif "string" == _exp_0 then -- 38
						snd = self.ImpactSound -- 39
					elseif "nil" == _exp_0 then -- 40
						snd = prop1.impactSoftSound -- 41
					end -- 41
				end -- 41
				return self:EmitSound(snd) -- 42
			end -- 22
		end, -- 44
		SubmitSound = "Trash_Cardboard", -- 46
		Initialize = function(self) -- 46
			self:SetModel(self.Model) -- 47
			if SERVER then -- 48
				self:PhysicsInit(SOLID_VPHYSICS) -- 49
				self:SetMoveType(MOVETYPE_VPHYSICS) -- 50
				self:SetSolid(SOLID_VPHYSICS) -- 51
				self:SetUseType(SIMPLE_USE) -- 52
				return self:PhysWake() -- 53
			end -- 48
		end, -- 55
		Use = function(self, ply) -- 55
			if self:IsPlayerHolding() and ply == self.ply then -- 56
				return ply:DropObject() -- 57
			else -- 59
				self.ply = ply -- 59
				ply:PickupObject(self) -- 60
				return self:SetNWEntity("evilrp_submitter", ply) -- 61
			end -- 56
		end, -- 63
		PMRender = function(item) -- 63
			local ct = { } -- 64
			local wt = scripted_ents.Get(item.class) -- 65
			ct[#ct + 1] = wt.PrintName -- 66
			if wt.Description then -- 67
				ct[#ct + 1] = "" -- 68
				ct[#ct + 1] = { -- 69
					text = wt.Description, -- 69
					font = "Spleen_Label_Small" -- 69
				} -- 69
			end -- 67
			return ct -- 70
		end, -- 72
		HUDRender = function(self) -- 72
			local ct = { } -- 73
			ct[#ct + 1] = self.PrintName -- 74
			if self.Description then -- 75
				ct[#ct + 1] = "" -- 76
				ct[#ct + 1] = { -- 77
					text = self.Description, -- 77
					font = "Spleen_Label_Small" -- 77
				} -- 77
			end -- 75
			return ct -- 78
		end, -- 80
		Interactions = function(self, ply) -- 80
			local actions = { } -- 81
			if (self.Pocketable ~= false) then -- 82
				actions[#actions + 1] = { -- 83
					desc = "Pocket", -- 83
					func = (function() -- 83
						return netstream.Send("PocketItem", self) -- 83
					end) -- 83
				} -- 83
			end -- 82
			return actions -- 84
		end -- 2
	} -- 2
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 84
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 2
			_base_0[_key_0] = _val_0 -- 2
		end -- 2
	end -- 84
	if _base_0.__index == nil then -- 2
		_base_0.__index = _base_0 -- 2
	end -- 84
	setmetatable(_base_0, _parent_0.__base) -- 2
	_class_0 = setmetatable({ -- 2
		__init = function(self, ...) -- 2
			return _class_0.__parent.__init(self, ...) -- 2
		end, -- 2
		__base = _base_0, -- 2
		__name = "Packet", -- 2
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
	Packet = _class_0 -- 2
end -- 84
local Eyeight -- 87
do -- 87
	local _class_0 -- 87
	local _parent_0 = Packet -- 87
	local _base_0 = { -- 87
		PrintName = "Eyeight", -- 90
		Model = Model("models/props_junk/garbage_bag001a.mdl"), -- 91
		Description = "This cheap lil' packet is infected with.. eyes? \n It'll take a chunk of nutrients for a booze barrel to ferment this..", -- 92
		SubmitSound = "Trash_Metal", -- 94
		Brewing = { -- 95
			result = "item/booze/eyeshine", -- 95
			time = 40, -- 96
			hunger = -25 -- 97
		} -- 87
	} -- 87
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 97
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 87
			_base_0[_key_0] = _val_0 -- 87
		end -- 87
	end -- 97
	if _base_0.__index == nil then -- 87
		_base_0.__index = _base_0 -- 87
	end -- 97
	setmetatable(_base_0, _parent_0.__base) -- 87
	_class_0 = setmetatable({ -- 87
		__init = function(self, ...) -- 87
			return _class_0.__parent.__init(self, ...) -- 87
		end, -- 87
		__base = _base_0, -- 87
		__name = "Eyeight", -- 87
		__parent = _parent_0 -- 87
	}, { -- 87
		__index = function(cls, name) -- 87
			local val = rawget(_base_0, name) -- 87
			if val == nil then -- 87
				local parent = rawget(cls, "__parent") -- 87
				if parent then -- 87
					return parent[name] -- 87
				end -- 87
			else -- 87
				return val -- 87
			end -- 87
		end, -- 87
		__call = function(cls, ...) -- 87
			local _self_0 = setmetatable({ }, _base_0) -- 87
			cls.__init(_self_0, ...) -- 87
			return _self_0 -- 87
		end -- 87
	}) -- 87
	_base_0.__class = _class_0 -- 87
	if _parent_0.__inherited then -- 87
		_parent_0.__inherited(_parent_0, _class_0) -- 87
	end -- 87
	Eyeight = _class_0 -- 87
end -- 97
local Biougar -- 99
do -- 99
	local _class_0 -- 99
	local _parent_0 = Packet -- 99
	local _base_0 = { -- 99
		PrintName = "Biougar", -- 102
		Model = Model("models/props_junk/garbage_plasticbottle002a.mdl"), -- 103
		Description = "Cheap sugar made out of grinded up remains of.. bugs and corpses.", -- 104
		SubmitSound = "Trash_Metal", -- 106
		Brewing = { -- 107
			result = nil, -- 107
			time = 0, -- 108
			hunger = 25 -- 109
		} -- 99
	} -- 99
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 109
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 99
			_base_0[_key_0] = _val_0 -- 99
		end -- 99
	end -- 109
	if _base_0.__index == nil then -- 99
		_base_0.__index = _base_0 -- 99
	end -- 109
	setmetatable(_base_0, _parent_0.__base) -- 99
	_class_0 = setmetatable({ -- 99
		__init = function(self, ...) -- 99
			return _class_0.__parent.__init(self, ...) -- 99
		end, -- 99
		__base = _base_0, -- 99
		__name = "Biougar", -- 99
		__parent = _parent_0 -- 99
	}, { -- 99
		__index = function(cls, name) -- 99
			local val = rawget(_base_0, name) -- 99
			if val == nil then -- 99
				local parent = rawget(cls, "__parent") -- 99
				if parent then -- 99
					return parent[name] -- 99
				end -- 99
			else -- 99
				return val -- 99
			end -- 99
		end, -- 99
		__call = function(cls, ...) -- 99
			local _self_0 = setmetatable({ }, _base_0) -- 99
			cls.__init(_self_0, ...) -- 99
			return _self_0 -- 99
		end -- 99
	}) -- 99
	_base_0.__class = _class_0 -- 99
	if _parent_0.__inherited then -- 99
		_parent_0.__inherited(_parent_0, _class_0) -- 99
	end -- 99
	Biougar = _class_0 -- 99
	return _class_0 -- 109
end -- 109
