-- [yue]: darkrp_modules\recycling\sh_dropbox.yue
local noise = Material("effects/tvscreen_noise001a") -- 1
local Dropbox -- 3
do -- 3
	local _class_0 -- 3
	local _parent_0 = ENTITY -- 3
	local _base_0 = { -- 3
		Base = "base_anim", -- 5
		Type = "anim", -- 6
		PrintName = "Dropbox", -- 7
		Category = "EvilRP: Dropboxes", -- 8
		Spawnable = false, -- 9
		AdminSpawnable = false, -- 10
		Interesting = true, -- 12
		Pocketable = false, -- 14
		Model = "models/props_junk/TrashDumpster01a.mdl", -- 17
		Accepts = { }, -- 20
		Rate = 1, -- 22
		AcceptsClass = function(self, cls) -- 22
			local _list_0 = self.Accepts -- 23
			for _index_0 = 1, #_list_0 do -- 23
				local prefix = _list_0[_index_0] -- 23
				if cls == prefix or cls:sub(1, #prefix + 1) == tostring(prefix) .. "/" then -- 24
					return true -- 24
				end -- 24
			end -- 24
			return false -- 25
		end, -- 27
		ValueOf = function(self, what) -- 27
			local val = what.RecycleValue -- 28
			if isfunction(val) then -- 29
				val = val(what, self) -- 29
			end -- 29
			return val or self.Rate -- 30
		end, -- 32
		Initialize = function(self) -- 32
			self:SetModel(self.Model) -- 33
			if CLIENT then -- 34
				return -- 34
			end -- 34
			self:SetUseType(SIMPLE_USE) -- 35
			self:PhysicsInit(SOLID_VPHYSICS) -- 36
			return self:PhysWake() -- 37
		end, -- 39
		Touch = function(self, what) -- 39
			if CLIENT then -- 40
				return -- 40
			end -- 40
			if not (IsValid(what) and self:AcceptsClass(what:GetClass())) then -- 41
				return -- 41
			end -- 41
			if what.Processed then -- 42
				return -- 42
			end -- 42
			what.Processed = true -- 43
			if what.SubmitSound then -- 44
				what:EmitSound(what.SubmitSound) -- 44
			end -- 44
			if what.Submitted then -- 45
				what:Submitted() -- 45
			end -- 45
			local reward = self:ValueOf(what) -- 46
			local rate = GAMEMODE.taxes.labor / 100 -- 47
			local taxed = math.floor(reward * rate) -- 48
			reward = math.ceil(reward - taxed) -- 49
			if taxed > 0 then -- 50
				local _obj_0 = GAMEMODE.taxes_stored -- 50
				_obj_0.labor = _obj_0.labor + taxed -- 50
			end -- 50
			local submitter = what:GetNWEntity("evilrp_submitter", NULL) -- 51
			if IsValid(submitter) and submitter:IsPlayer() and submitter:Alive() then -- 52
				if reward > 0 then -- 53
					submitter:AddMoney(reward, "The Operation") -- 53
				end -- 53
			elseif reward > 0 then -- 54
				local _obj_0 = GAMEMODE.taxes_stored -- 55
				_obj_0.labor = _obj_0.labor + reward -- 55
			end -- 52
			return what:Remove() -- 56
		end, -- 58
		Draw = function(self) -- 58
			self:DrawModel() -- 59
			return self:Render3D2D() -- 60
		end, -- 62
		HUDRender = function(self) -- 62
			local ct = { } -- 63
			ct[#ct + 1] = self.PrintName -- 64
			if self.Description then -- 65
				ct[#ct + 1] = { -- 66
					text = self.Description, -- 66
					font = "Spleen_Label_Small" -- 66
				} -- 66
			end -- 65
			ct[#ct + 1] = { -- 67
				text = "Pays $" .. tostring(self.Rate) .. " per item, minus labor tax.", -- 67
				font = "Spleen_Label_Small" -- 67
			} -- 67
			return ct -- 68
		end, -- 70
		Render3D2D = function(self) -- 70
			local lp = LocalPlayer() -- 71
			if not (self:GetPos():DistToSqr(lp:GetPos()) < 128 ^ 2) then -- 72
				return -- 72
			end -- 72
			local ct = CurTime() -- 73
			local pos = self:GetPos() + self:GetUp() * 13 + self:GetForward() * 22 + self:GetRight() * 12 -- 74
			local ang = self:GetAngles() -- 75
			ang:RotateAroundAxis(ang:Up(), -90) -- 77
			ang:RotateAroundAxis(ang:Forward(), 90) -- 78
			ang:RotateAroundAxis(ang:Right(), -180) -- 79
			local desp = (lp:GetDespair() * 0.01) -- 80
			local font = "Spleen_Label" -- 81
			cam.Start3D2D(pos, ang, 0.1) -- 82
			surface.SetDrawColor(255, 255, 255, 255) -- 83
			surface.SetMaterial(noise) -- 84
			surface.DrawTexturedRect(0, 0, 236, 78) -- 85
			local txt_obj = scribe.Parse("<stutter><rgb=1,1,30><wiggle=" .. tostring(8 * desp) .. "," .. tostring(10 * desp) .. "><f=" .. tostring(font) .. "><wave=" .. tostring(6 * desp) .. "," .. tostring(0.38 * desp) .. ",2><ol=2>" .. tostring(self.PrintName)) -- 86
			txt_obj:Draw(118, 24, 1, TEXT_ALIGN_CENTER) -- 87
			return cam.End3D2D() -- 88
		end -- 3
	} -- 3
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 88
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 3
			_base_0[_key_0] = _val_0 -- 3
		end -- 3
	end -- 88
	if _base_0.__index == nil then -- 3
		_base_0.__index = _base_0 -- 3
	end -- 88
	setmetatable(_base_0, _parent_0.__base) -- 3
	_class_0 = setmetatable({ -- 3
		__init = function(self, ...) -- 3
			return _class_0.__parent.__init(self, ...) -- 3
		end, -- 3
		__base = _base_0, -- 3
		__name = "Dropbox", -- 3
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
	Dropbox = _class_0 -- 3
end -- 88
local Plastic -- 90
do -- 90
	local _class_0 -- 90
	local _parent_0 = Dropbox -- 90
	local _base_0 = { -- 90
		PrintName = "Plastic Waste", -- 92
		Description = "Feed me soulless plastic.", -- 93
		Spawnable = true, -- 94
		AdminSpawnable = true, -- 95
		Accepts = { -- 95
			"trash/plastic" -- 95
		}, -- 96
		Rate = 2 -- 90
	} -- 90
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 96
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 90
			_base_0[_key_0] = _val_0 -- 90
		end -- 90
	end -- 96
	if _base_0.__index == nil then -- 90
		_base_0.__index = _base_0 -- 90
	end -- 96
	setmetatable(_base_0, _parent_0.__base) -- 90
	_class_0 = setmetatable({ -- 90
		__init = function(self, ...) -- 90
			return _class_0.__parent.__init(self, ...) -- 90
		end, -- 90
		__base = _base_0, -- 90
		__name = "Plastic", -- 90
		__parent = _parent_0 -- 90
	}, { -- 90
		__index = function(cls, name) -- 90
			local val = rawget(_base_0, name) -- 90
			if val == nil then -- 90
				local parent = rawget(cls, "__parent") -- 90
				if parent then -- 90
					return parent[name] -- 90
				end -- 90
			else -- 90
				return val -- 90
			end -- 90
		end, -- 90
		__call = function(cls, ...) -- 90
			local _self_0 = setmetatable({ }, _base_0) -- 90
			cls.__init(_self_0, ...) -- 90
			return _self_0 -- 90
		end -- 90
	}) -- 90
	_base_0.__class = _class_0 -- 90
	if _parent_0.__inherited then -- 90
		_parent_0.__inherited(_parent_0, _class_0) -- 90
	end -- 90
	Plastic = _class_0 -- 90
end -- 96
local Glass -- 98
do -- 98
	local _class_0 -- 98
	local _parent_0 = Dropbox -- 98
	local _base_0 = { -- 98
		PrintName = "Biowaste", -- 100
		Description = "Feed me remnants of life.", -- 101
		Spawnable = true, -- 102
		AdminSpawnable = true, -- 103
		Accepts = { -- 103
			"item/food" -- 103
		}, -- 104
		Rate = 6 -- 98
	} -- 98
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 104
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 98
			_base_0[_key_0] = _val_0 -- 98
		end -- 98
	end -- 104
	if _base_0.__index == nil then -- 98
		_base_0.__index = _base_0 -- 98
	end -- 104
	setmetatable(_base_0, _parent_0.__base) -- 98
	_class_0 = setmetatable({ -- 98
		__init = function(self, ...) -- 98
			return _class_0.__parent.__init(self, ...) -- 98
		end, -- 98
		__base = _base_0, -- 98
		__name = "Glass", -- 98
		__parent = _parent_0 -- 98
	}, { -- 98
		__index = function(cls, name) -- 98
			local val = rawget(_base_0, name) -- 98
			if val == nil then -- 98
				local parent = rawget(cls, "__parent") -- 98
				if parent then -- 98
					return parent[name] -- 98
				end -- 98
			else -- 98
				return val -- 98
			end -- 98
		end, -- 98
		__call = function(cls, ...) -- 98
			local _self_0 = setmetatable({ }, _base_0) -- 98
			cls.__init(_self_0, ...) -- 98
			return _self_0 -- 98
		end -- 98
	}) -- 98
	_base_0.__class = _class_0 -- 98
	if _parent_0.__inherited then -- 98
		_parent_0.__inherited(_parent_0, _class_0) -- 98
	end -- 98
	Glass = _class_0 -- 98
end -- 104
local Tech -- 106
do -- 106
	local _class_0 -- 106
	local _parent_0 = Dropbox -- 106
	local _base_0 = { -- 106
		PrintName = "Tech Trash", -- 108
		Description = "Feed me rotting technology.", -- 109
		Spawnable = true, -- 110
		AdminSpawnable = true, -- 111
		Accepts = { -- 111
			"trash/tech" -- 111
		}, -- 112
		Rate = 18 -- 106
	} -- 106
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 112
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 106
			_base_0[_key_0] = _val_0 -- 106
		end -- 106
	end -- 112
	if _base_0.__index == nil then -- 106
		_base_0.__index = _base_0 -- 106
	end -- 112
	setmetatable(_base_0, _parent_0.__base) -- 106
	_class_0 = setmetatable({ -- 106
		__init = function(self, ...) -- 106
			return _class_0.__parent.__init(self, ...) -- 106
		end, -- 106
		__base = _base_0, -- 106
		__name = "Tech", -- 106
		__parent = _parent_0 -- 106
	}, { -- 106
		__index = function(cls, name) -- 106
			local val = rawget(_base_0, name) -- 106
			if val == nil then -- 106
				local parent = rawget(cls, "__parent") -- 106
				if parent then -- 106
					return parent[name] -- 106
				end -- 106
			else -- 106
				return val -- 106
			end -- 106
		end, -- 106
		__call = function(cls, ...) -- 106
			local _self_0 = setmetatable({ }, _base_0) -- 106
			cls.__init(_self_0, ...) -- 106
			return _self_0 -- 106
		end -- 106
	}) -- 106
	_base_0.__class = _class_0 -- 106
	if _parent_0.__inherited then -- 106
		_parent_0.__inherited(_parent_0, _class_0) -- 106
	end -- 106
	Tech = _class_0 -- 106
	return _class_0 -- 112
end -- 112
