-- [yue]: darkrp_modules\tech\sh_tech.yue
local Submit_Tech -- 1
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
		__name = "Submit_Tech", -- 1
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
	Submit_Tech = _class_0 -- 1
end -- 2
local Tech -- 4
do -- 4
	local _class_0 -- 4
	local _parent_0 = ITEM -- 4
	local _base_0 = { -- 4
		Spawnable = true, -- 8
		Category = "EvilRP: Precursor", -- 10
		Sound = "npc/barnacle/neck_snap" .. tostring(math.random(1, 2)) .. ".wav", -- 12
		SubmitSound = "Submit_Tech", -- 14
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
		__name = "Tech", -- 4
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
	self.__entity = "tech" -- 5
	if _parent_0.__inherited then -- 4
		_parent_0.__inherited(_parent_0, _class_0) -- 4
	end -- 4
	Tech = _class_0 -- 4
end -- 37
local ScrapTech -- 38
do -- 38
	local _class_0 -- 38
	local _parent_0 = Tech -- 38
	local _base_0 = { -- 38
		Model = Model("models/gibs/manhack_gib01.mdl"), -- 41
		PrintName = "Techanical Bits", -- 42
		Description = "Loose bits of electrical scrap.", -- 43
		UseText = { -- 44
			"zaps their tongue eating the techno bits." -- 44
		}, -- 47
		BiteDamage = 25, -- 49
		Precursor = { -- 50
			tech = 1 -- 50
		} -- 38
	} -- 38
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 50
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 38
			_base_0[_key_0] = _val_0 -- 38
		end -- 38
	end -- 50
	if _base_0.__index == nil then -- 38
		_base_0.__index = _base_0 -- 38
	end -- 50
	setmetatable(_base_0, _parent_0.__base) -- 38
	_class_0 = setmetatable({ -- 38
		__init = function(self, ...) -- 38
			return _class_0.__parent.__init(self, ...) -- 38
		end, -- 38
		__base = _base_0, -- 38
		__name = "ScrapTech", -- 38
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
	ScrapTech = _class_0 -- 38
	return _class_0 -- 50
end -- 50
