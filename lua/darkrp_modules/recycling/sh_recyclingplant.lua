-- [yue]: darkrp_modules\recycling\sh_recyclingplant.yue
local random = math.random -- 1
local DropperSound -- 3
do -- 3
	local _class_0 -- 3
	local _parent_0 = SOUND -- 3
	local _base_0 = { -- 3
		sound = { -- 5
			"physics/metal/metal_barrel_impact_hard1.wav", -- 5
			"physics/metal/metal_solid_impact_hard1.wav", -- 6
			"ambient/machines/thumper_hit.wav" -- 7
		} -- 3
	} -- 3
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 8
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 3
			_base_0[_key_0] = _val_0 -- 3
		end -- 3
	end -- 8
	if _base_0.__index == nil then -- 3
		_base_0.__index = _base_0 -- 3
	end -- 8
	setmetatable(_base_0, _parent_0.__base) -- 3
	_class_0 = setmetatable({ -- 3
		__init = function(self, ...) -- 3
			return _class_0.__parent.__init(self, ...) -- 3
		end, -- 3
		__base = _base_0, -- 3
		__name = "DropperSound", -- 3
		__parent = _parent_0 -- 3
	}, { -- 3
		__index = function(cls, name) -- 3
			local val = rawget(_base_0, name) -- 3
			if val == nil then -- 3
				local parent = rawget(cls, "__parent") -- 3
				if parent then -- 3
					return parent[name] -- 3
				end -- 3
			else -- 3
				return val -- 3
			end -- 3
		end, -- 3
		__call = function(cls, ...) -- 3
			local _self_0 = setmetatable({ }, _base_0) -- 3
			cls.__init(_self_0, ...) -- 3
			return _self_0 -- 3
		end -- 3
	}) -- 3
	_base_0.__class = _class_0 -- 3
	if _parent_0.__inherited then -- 3
		_parent_0.__inherited(_parent_0, _class_0) -- 3
	end -- 3
	DropperSound = _class_0 -- 3
end -- 8
local Dropper -- 10
do -- 10
	local _class_0 -- 10
	local _parent_0 = ENTITY -- 10
	local _base_0 = { -- 10
		Base = "base_anim", -- 14
		Type = "anim", -- 16
		PrintName = "Dropper", -- 18
		Spawnable = true, -- 19
		AdminSpawnable = true, -- 21
		Interesting = true, -- 23
		Category = "EvilRP: Droppers", -- 25
		Model = "models/props_junk/Shoe001a.mdl", -- 27
		MinInterval = 5, -- 28
		MaxInterval = 10, -- 30
		DropMin = 3, -- 31
		DropMax = 15, -- 33
		DropDelay = 0.6, -- 35
		DropTable = { -- 36
			"trash/bottle", -- 36
			"trash/plastic" -- 37
		}, -- 39
		Initialize = function(self) -- 39
			if CLIENT then -- 40
				return -- 40
			end -- 40
			self:SetModel(self.Model) -- 41
			self:SetUseType(SIMPLE_USE) -- 42
			self:PhysicsInit(SOLID_VPHYSICS) -- 43
			local phys = self:GetPhysicsObject() -- 44
			if phys and phys:IsValid() then -- 45
				return phys:Wake() -- 45
			end -- 45
		end, -- 47
		SpawnDrop = function(self) -- 47
			if not SERVER then -- 48
				return -- 48
			end -- 48
			local cls = self.DropTable[random(1, #self.DropTable)] -- 49
			local drop = ents.Create(cls) -- 50
			if not IsValid(drop) then -- 51
				return -- 51
			end -- 51
			drop:SetPos(self:LocalToWorld(Vector(random(-15, 15), random(-15, 15), 50))) -- 53
			drop:SetAngles(Angle(random(0, 360), random(0, 360), random(0, 360))) -- 54
			drop:Spawn() -- 55
			drop:Activate() -- 56
			local phys = drop:GetPhysicsObject() -- 57
			if phys and phys:IsValid() then -- 58
				phys:Wake() -- 59
				return phys:SetVelocity(VectorRand() * 150 + Vector(0, 0, 100)) -- 60
			end -- 58
		end, -- 62
		Drop = function(self) -- 62
			if not SERVER then -- 63
				return -- 63
			end -- 63
			self:EmitSound("DropperSound") -- 64
			local count = random(self.DropMin, self.DropMax) -- 65
			return timer.Simple(self.DropDelay, function() -- 66
				if not IsValid(self) then -- 67
					return -- 67
				end -- 67
				for i = 1, count do -- 68
					self:SpawnDrop() -- 68
				end -- 68
			end) -- 68
		end, -- 70
		Think = function(self) -- 70
			if CLIENT then -- 71
				return -- 71
			end -- 71
			local ct = CurTime() -- 72
			self.next_drop = self.next_drop or (ct + random(self.MinInterval, self.MaxInterval)) -- 73
			if ct >= self.next_drop then -- 74
				self.next_drop = ct + random(self.MinInterval, self.MaxInterval) -- 75
				self:Drop() -- 76
			end -- 74
			self:NextThink(ct + 0.25) -- 77
			return true -- 78
		end, -- 80
		Draw = function(self) -- 80
			return self:DrawModel() -- 80
		end, -- 82
		HUDRender = function(self) -- 82
			local ct = { } -- 83
			ct[#ct + 1] = self.PrintName -- 84
			if self.Description then -- 85
				ct[#ct + 1] = "" -- 86
				ct[#ct + 1] = { -- 87
					text = self.Description, -- 87
					font = "Spleen_Label_Small" -- 87
				} -- 87
				ct[#ct + 1] = { -- 88
					text = "It rattles every now and then.", -- 88
					font = "Spleen_Label_Small" -- 88
				} -- 88
			end -- 85
			return ct -- 89
		end, -- 91
		Interactions = { -- 92
			{ -- 92
				desc = "Huh?", -- 92
				func = (function() -- 92
					return lp:SendChat("GENERIC", "This is a source of endless, unwanted garbage.\n<f=Spleen_Chat_Small>Stand back when it starts rattling.") -- 93
				end) -- 92
			} -- 92
		} -- 10
	} -- 10
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 93
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 10
			_base_0[_key_0] = _val_0 -- 10
		end -- 10
	end -- 93
	if _base_0.__index == nil then -- 10
		_base_0.__index = _base_0 -- 10
	end -- 93
	setmetatable(_base_0, _parent_0.__base) -- 10
	_class_0 = setmetatable({ -- 10
		__init = function(self, ...) -- 10
			return _class_0.__parent.__init(self, ...) -- 10
		end, -- 10
		__base = _base_0, -- 10
		__name = "Dropper", -- 10
		__parent = _parent_0 -- 10
	}, { -- 10
		__index = function(cls, name) -- 10
			local val = rawget(_base_0, name) -- 10
			if val == nil then -- 10
				local parent = rawget(cls, "__parent") -- 10
				if parent then -- 10
					return parent[name] -- 10
				end -- 10
			else -- 10
				return val -- 10
			end -- 10
		end, -- 10
		__call = function(cls, ...) -- 10
			local _self_0 = setmetatable({ }, _base_0) -- 10
			cls.__init(_self_0, ...) -- 10
			return _self_0 -- 10
		end -- 10
	}) -- 10
	_base_0.__class = _class_0 -- 10
	local self = _class_0; -- 10
	self.__entity = "dropper" -- 11
	if _parent_0.__inherited then -- 10
		_parent_0.__inherited(_parent_0, _class_0) -- 10
	end -- 10
	Dropper = _class_0 -- 10
end -- 93
local Bin -- 95
do -- 95
	local _class_0 -- 95
	local _parent_0 = Dropper -- 95
	local _base_0 = { -- 95
		PrintName = "Recycling Plant", -- 98
		Description = "Something in there keeps making trash.", -- 100
		Model = "models/props_junk/Shoe001a.mdl", -- 102
		DropTable = { -- 103
			"trash/plastic/twitchel", -- 103
			"trash/plastic/twitchel", -- 104
			"trash/plastic/shake", -- 105
			"trash/plastic/shake", -- 106
			"trash/plastic/pills", -- 107
			"trash/plastic/pills", -- 108
			"trash/plastic/bleach", -- 109
			"trash/plastic/bleach", -- 110
			"trash/fuel", -- 111
			"trash/tech/switchboard", -- 112
			"trash/tech/reciever", -- 113
			"trash/tech/monitor", -- 114
			"trash/tech/blackbox", -- 115
			"item/food/ribbone", -- 116
			"item/food/ribbone", -- 117
			"item/food/ribbone", -- 118
			"item/food/boot", -- 119
			"item/food/boot", -- 120
			"item/food/skin", -- 121
			"item/food/skin" -- 122
		} -- 95
	} -- 95
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 122
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 95
			_base_0[_key_0] = _val_0 -- 95
		end -- 95
	end -- 122
	if _base_0.__index == nil then -- 95
		_base_0.__index = _base_0 -- 95
	end -- 122
	setmetatable(_base_0, _parent_0.__base) -- 95
	_class_0 = setmetatable({ -- 95
		__init = function(self, ...) -- 95
			return _class_0.__parent.__init(self, ...) -- 95
		end, -- 95
		__base = _base_0, -- 95
		__name = "Bin", -- 95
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
	Bin = _class_0 -- 95
	return _class_0 -- 122
end -- 122
