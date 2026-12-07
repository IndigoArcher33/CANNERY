-- [yue]: darkrp_modules\cloth\sh_cloth.yue
local Submit_Cloth -- 1
do -- 1
	local _class_0 -- 1
	local _parent_0 = SOUND -- 1
	local _base_0 = { -- 1
		sound = (function() -- 2
			local _accum_0 = { } -- 2
			local _len_0 = 1 -- 2
			for i = 1, 2 do -- 2
				_accum_0[_len_0] = "weapons/crowbar/crowbar_impact" .. tostring(i) .. ".wav" -- 2
				_len_0 = _len_0 + 1 -- 2
			end -- 2
			return _accum_0 -- 2
		end)() -- 1
	} -- 1
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 2
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 1
			_base_0[_key_0] = _val_0 -- 1
		end -- 1
	end -- 2
	if _base_0.__index == nil then -- 1
		_base_0.__index = _base_0 -- 1
	end -- 2
	setmetatable(_base_0, _parent_0.__base) -- 1
	_class_0 = setmetatable({ -- 1
		__init = function(self, ...) -- 1
			return _class_0.__parent.__init(self, ...) -- 1
		end, -- 1
		__base = _base_0, -- 1
		__name = "Submit_Cloth", -- 1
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
	Submit_Cloth = _class_0 -- 1
end -- 2
local Cloth -- 4
do -- 4
	local _class_0 -- 4
	local _parent_0 = ITEM -- 4
	local _base_0 = { -- 4
		Spawnable = true, -- 8
		Category = "EvilRP: Precursor", -- 10
		Sound = "npc/barnacle/neck_snap" .. tostring(math.random(1, 2)) .. ".wav", -- 12
		SubmitSound = "Submit_Cloth", -- 14
		Submitted = function(self) -- 14
			local pos = self:GetPos() -- 15
			local ed = EffectData() -- 16
			ed:SetOrigin(pos) -- 18
			ed:SetScale(1) -- 19
			ed:SetMagnitude(1) -- 20
			ed:SetRadius(3) -- 21
			return util.Effect("Sparks", ed) -- 22
		end, -- 24
		OnlyInventoryUse = false, -- 26
		OnUseFinish = function(self, ply) -- 26
			_class_0.__parent.__base.OnUseFinish(self, ply) -- 27
			local dmg = DamageInfo() -- 28
			dmg:SetDamage(self.BiteDamage) -- 30
			dmg:SetDamageType(DMG_SLASH) -- 31
			dmg:SetAttacker(ply) -- 32
			dmg:SetInflictor(self) -- 33
			dmg:SetDamagePosition(ply:EyePos()) -- 34
			ply:TakeDamageInfo(dmg) -- 35
			return self:Remove() -- 36
		end -- 4
	} -- 4
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 37
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 4
			_base_0[_key_0] = _val_0 -- 4
		end -- 4
	end -- 37
	if _base_0.__index == nil then -- 4
		_base_0.__index = _base_0 -- 4
	end -- 37
	setmetatable(_base_0, _parent_0.__base) -- 4
	_class_0 = setmetatable({ -- 4
		__init = function(self, ...) -- 4
			return _class_0.__parent.__init(self, ...) -- 4
		end, -- 4
		__base = _base_0, -- 4
		__name = "Cloth", -- 4
		__parent = _parent_0 -- 4
	}, { -- 4
		__index = function(cls, name) -- 4
			local val = rawget(_base_0, name) -- 4
			if val == nil then -- 4
				local parent = rawget(cls, "__parent") -- 4
				if parent then -- 4
					return parent[name] -- 4
				end -- 4
			else -- 4
				return val -- 4
			end -- 4
		end, -- 4
		__call = function(cls, ...) -- 4
			local _self_0 = setmetatable({ }, _base_0) -- 4
			cls.__init(_self_0, ...) -- 4
			return _self_0 -- 4
		end -- 4
	}) -- 4
	_base_0.__class = _class_0 -- 4
	local self = _class_0; -- 4
	self.__entity = "cloth" -- 5
	if _parent_0.__inherited then -- 4
		_parent_0.__inherited(_parent_0, _class_0) -- 4
	end -- 4
	Cloth = _class_0 -- 4
end -- 37
local RatFur -- 38
do -- 38
	local _class_0 -- 38
	local _parent_0 = Cloth -- 38
	local _base_0 = { -- 38
		Model = Model("models/mosi/fnv/props/junk/hide.mdl"), -- 41
		PrintName = "Rat Fur", -- 42
		Description = "A piece of rat flesh.\nRefine it or burn it.", -- 43
		UseText = { -- 44
			"Chews on a rat pelt." -- 44
		}, -- 47
		BiteDamage = 5, -- 49
		Refinement = { -- 50
			result = "cloth/scrap", -- 50
			time = 1 -- 51
		}, -- 53
		BurnResult = "cloth/leather", -- 54
		BurnTime = 3, -- 56
		OnTakeDamage = function(self, dmg) -- 56
			_class_0.__parent.__base.OnTakeDamage(self, dmg) -- 57
			if SERVER and dmg:IsDamageType(DMG_BURN) and not self:IsOnFire() then -- 59
				return self:Ignite(10) -- 59
			end -- 59
		end, -- 61
		Think = function(self) -- 61
			_class_0.__parent.__base.Think(self) -- 62
			if SERVER then -- 63
				if self:IsOnFire() then -- 64
					self.burn_start = self.burn_start or CurTime() -- 65
					if CurTime() - self.burn_start >= self.BurnTime then -- 66
						self:Tan() -- 66
					end -- 66
				else -- 68
					self.burn_start = nil -- 68
				end -- 64
			end -- 63
			return true -- 69
		end, -- 71
		Tan = function(self) -- 71
			if self.tanned then -- 72
				return -- 72
			end -- 72
			self.tanned = true -- 73
			local leather = ents.Create(self.BurnResult) -- 74
			if not IsValid(leather) then -- 75
				return -- 75
			end -- 75
			do -- 76
				leather:SetPos(self:GetPos()) -- 77
				leather:SetAngles(self:GetAngles()) -- 78
				leather:Spawn() -- 79
				leather:Activate() -- 80
				local submitter = self:GetNWEntity("evilrp_submitter") -- 81
				if IsValid(submitter) then -- 82
					leather:SetNWEntity("evilrp_submitter", submitter) -- 82
				end -- 82
				leather:EmitSound("ambient/fire/ignite.wav", 70, math.random(90, 110)) -- 83
			end -- 76
			local phys = leather:GetPhysicsObject() -- 84
			if IsValid(phys) then -- 85
				phys:SetVelocity(self:GetVelocity()) -- 85
			end -- 85
			self:Extinguish() -- 86
			return self:Remove() -- 87
		end -- 38
	} -- 38
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 87
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 38
			_base_0[_key_0] = _val_0 -- 38
		end -- 38
	end -- 87
	if _base_0.__index == nil then -- 38
		_base_0.__index = _base_0 -- 38
	end -- 87
	setmetatable(_base_0, _parent_0.__base) -- 38
	_class_0 = setmetatable({ -- 38
		__init = function(self, ...) -- 38
			return _class_0.__parent.__init(self, ...) -- 38
		end, -- 38
		__base = _base_0, -- 38
		__name = "RatFur", -- 38
		__parent = _parent_0 -- 38
	}, { -- 38
		__index = function(cls, name) -- 38
			local val = rawget(_base_0, name) -- 38
			if val == nil then -- 38
				local parent = rawget(cls, "__parent") -- 38
				if parent then -- 38
					return parent[name] -- 38
				end -- 38
			else -- 38
				return val -- 38
			end -- 38
		end, -- 38
		__call = function(cls, ...) -- 38
			local _self_0 = setmetatable({ }, _base_0) -- 38
			cls.__init(_self_0, ...) -- 38
			return _self_0 -- 38
		end -- 38
	}) -- 38
	_base_0.__class = _class_0 -- 38
	if _parent_0.__inherited then -- 38
		_parent_0.__inherited(_parent_0, _class_0) -- 38
	end -- 38
	RatFur = _class_0 -- 38
end -- 87
local Scrap -- 89
do -- 89
	local _class_0 -- 89
	local _parent_0 = Cloth -- 89
	local _base_0 = { -- 89
		Model = Model("models/props/cs_office/downspackage.mdl"), -- 92
		PrintName = "Scrap Cloth", -- 93
		Description = "A sheet of cloth.\nCan be sewn into clothing.", -- 94
		UseText = { -- 95
			"chokes on a wad of cloth." -- 95
		}, -- 98
		BiteDamage = 5 -- 89
	} -- 89
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 98
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 89
			_base_0[_key_0] = _val_0 -- 89
		end -- 89
	end -- 98
	if _base_0.__index == nil then -- 89
		_base_0.__index = _base_0 -- 89
	end -- 98
	setmetatable(_base_0, _parent_0.__base) -- 89
	_class_0 = setmetatable({ -- 89
		__init = function(self, ...) -- 89
			return _class_0.__parent.__init(self, ...) -- 89
		end, -- 89
		__base = _base_0, -- 89
		__name = "Scrap", -- 89
		__parent = _parent_0 -- 89
	}, { -- 89
		__index = function(cls, name) -- 89
			local val = rawget(_base_0, name) -- 89
			if val == nil then -- 89
				local parent = rawget(cls, "__parent") -- 89
				if parent then -- 89
					return parent[name] -- 89
				end -- 89
			else -- 89
				return val -- 89
			end -- 89
		end, -- 89
		__call = function(cls, ...) -- 89
			local _self_0 = setmetatable({ }, _base_0) -- 89
			cls.__init(_self_0, ...) -- 89
			return _self_0 -- 89
		end -- 89
	}) -- 89
	_base_0.__class = _class_0 -- 89
	if _parent_0.__inherited then -- 89
		_parent_0.__inherited(_parent_0, _class_0) -- 89
	end -- 89
	Scrap = _class_0 -- 89
end -- 98
local Leather -- 101
do -- 101
	local _class_0 -- 101
	local _parent_0 = Cloth -- 101
	local _base_0 = { -- 101
		Model = Model("models/gibs/antlion_gib_small_3.mdl"), -- 104
		PrintName = "Scrap Leather", -- 105
		Description = "A tanned slice of flesh.\nCan be sewn into clothing.", -- 106
		UseText = { -- 107
			"hurts their teeth tearing apart a strip of leather." -- 107
		}, -- 110
		BiteDamage = 5 -- 101
	} -- 101
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 110
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 101
			_base_0[_key_0] = _val_0 -- 101
		end -- 101
	end -- 110
	if _base_0.__index == nil then -- 101
		_base_0.__index = _base_0 -- 101
	end -- 110
	setmetatable(_base_0, _parent_0.__base) -- 101
	_class_0 = setmetatable({ -- 101
		__init = function(self, ...) -- 101
			return _class_0.__parent.__init(self, ...) -- 101
		end, -- 101
		__base = _base_0, -- 101
		__name = "Leather", -- 101
		__parent = _parent_0 -- 101
	}, { -- 101
		__index = function(cls, name) -- 101
			local val = rawget(_base_0, name) -- 101
			if val == nil then -- 101
				local parent = rawget(cls, "__parent") -- 101
				if parent then -- 101
					return parent[name] -- 101
				end -- 101
			else -- 101
				return val -- 101
			end -- 101
		end, -- 101
		__call = function(cls, ...) -- 101
			local _self_0 = setmetatable({ }, _base_0) -- 101
			cls.__init(_self_0, ...) -- 101
			return _self_0 -- 101
		end -- 101
	}) -- 101
	_base_0.__class = _class_0 -- 101
	if _parent_0.__inherited then -- 101
		_parent_0.__inherited(_parent_0, _class_0) -- 101
	end -- 101
	Leather = _class_0 -- 101
	return _class_0 -- 110
end -- 110
