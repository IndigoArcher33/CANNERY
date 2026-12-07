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
			self:OnDeposited(what, submitter) -- 56
			return what:Remove() -- 57
		end, -- 60
		OnDeposited = function(self, what, submitter) end, -- 62
		Draw = function(self) -- 62
			self:DrawModel() -- 63
			return self:Render3D2D() -- 64
		end, -- 66
		HUDRender = function(self) -- 66
			local ct = { } -- 67
			ct[#ct + 1] = self.PrintName -- 68
			if self.Description then -- 69
				ct[#ct + 1] = { -- 70
					text = self.Description, -- 70
					font = "Spleen_Label_Small" -- 70
				} -- 70
			end -- 69
			ct[#ct + 1] = { -- 71
				text = "Pays $" .. tostring(self.Rate) .. " per item, minus labor tax.", -- 71
				font = "Spleen_Label_Small" -- 71
			} -- 71
			return ct -- 72
		end, -- 74
		Render3D2D = function(self) -- 74
			local lp = LocalPlayer() -- 75
			if not (self:GetPos():DistToSqr(lp:GetPos()) < 128 ^ 2) then -- 76
				return -- 76
			end -- 76
			local ct = CurTime() -- 77
			local pos = self:GetPos() + self:GetUp() * 13 + self:GetForward() * 22 + self:GetRight() * 12 -- 78
			local ang = self:GetAngles() -- 79
			ang:RotateAroundAxis(ang:Up(), -90) -- 81
			ang:RotateAroundAxis(ang:Forward(), 90) -- 82
			ang:RotateAroundAxis(ang:Right(), -180) -- 83
			local desp = (lp:GetDespair() * 0.01) -- 84
			local font = "Spleen_Label" -- 85
			cam.Start3D2D(pos, ang, 0.1) -- 86
			surface.SetDrawColor(255, 255, 255, 255) -- 87
			surface.SetMaterial(noise) -- 88
			surface.DrawTexturedRect(0, 0, 236, 78) -- 89
			local txt_obj = scribe.Parse("<stutter><rgb=1,1,30><wiggle=" .. tostring(8 * desp) .. "," .. tostring(10 * desp) .. "><f=" .. tostring(font) .. "><wave=" .. tostring(6 * desp) .. "," .. tostring(0.38 * desp) .. ",2><ol=2>" .. tostring(self.PrintName)) -- 90
			txt_obj:Draw(118, 24, 1, TEXT_ALIGN_CENTER) -- 91
			return cam.End3D2D() -- 92
		end -- 3
	} -- 3
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 92
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 3
			_base_0[_key_0] = _val_0 -- 3
		end -- 3
	end -- 92
	if _base_0.__index == nil then -- 3
		_base_0.__index = _base_0 -- 3
	end -- 92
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
end -- 92
local Plastic -- 94
do -- 94
	local _class_0 -- 94
	local _parent_0 = Dropbox -- 94
	local _base_0 = { -- 94
		PrintName = "Plastic Waste", -- 96
		Description = "Feed me soulless plastic.", -- 97
		Spawnable = true, -- 98
		AdminSpawnable = true, -- 99
		Accepts = { -- 99
			"trash/plastic" -- 99
		}, -- 100
		Rate = 2 -- 94
	} -- 94
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 100
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 94
			_base_0[_key_0] = _val_0 -- 94
		end -- 94
	end -- 100
	if _base_0.__index == nil then -- 94
		_base_0.__index = _base_0 -- 94
	end -- 100
	setmetatable(_base_0, _parent_0.__base) -- 94
	_class_0 = setmetatable({ -- 94
		__init = function(self, ...) -- 94
			return _class_0.__parent.__init(self, ...) -- 94
		end, -- 94
		__base = _base_0, -- 94
		__name = "Plastic", -- 94
		__parent = _parent_0 -- 94
	}, { -- 94
		__index = function(cls, name) -- 94
			local val = rawget(_base_0, name) -- 94
			if val == nil then -- 94
				local parent = rawget(cls, "__parent") -- 94
				if parent then -- 94
					return parent[name] -- 94
				end -- 94
			else -- 94
				return val -- 94
			end -- 94
		end, -- 94
		__call = function(cls, ...) -- 94
			local _self_0 = setmetatable({ }, _base_0) -- 94
			cls.__init(_self_0, ...) -- 94
			return _self_0 -- 94
		end -- 94
	}) -- 94
	_base_0.__class = _class_0 -- 94
	if _parent_0.__inherited then -- 94
		_parent_0.__inherited(_parent_0, _class_0) -- 94
	end -- 94
	Plastic = _class_0 -- 94
end -- 100
local Glass -- 102
do -- 102
	local _class_0 -- 102
	local _parent_0 = Dropbox -- 102
	local _base_0 = { -- 102
		PrintName = "Biowaste", -- 104
		Description = "Feed me remnants of life.", -- 105
		Spawnable = true, -- 106
		AdminSpawnable = true, -- 107
		Accepts = { -- 107
			"item/food" -- 107
		}, -- 108
		Rate = 6 -- 102
	} -- 102
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 108
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 102
			_base_0[_key_0] = _val_0 -- 102
		end -- 102
	end -- 108
	if _base_0.__index == nil then -- 102
		_base_0.__index = _base_0 -- 102
	end -- 108
	setmetatable(_base_0, _parent_0.__base) -- 102
	_class_0 = setmetatable({ -- 102
		__init = function(self, ...) -- 102
			return _class_0.__parent.__init(self, ...) -- 102
		end, -- 102
		__base = _base_0, -- 102
		__name = "Glass", -- 102
		__parent = _parent_0 -- 102
	}, { -- 102
		__index = function(cls, name) -- 102
			local val = rawget(_base_0, name) -- 102
			if val == nil then -- 102
				local parent = rawget(cls, "__parent") -- 102
				if parent then -- 102
					return parent[name] -- 102
				end -- 102
			else -- 102
				return val -- 102
			end -- 102
		end, -- 102
		__call = function(cls, ...) -- 102
			local _self_0 = setmetatable({ }, _base_0) -- 102
			cls.__init(_self_0, ...) -- 102
			return _self_0 -- 102
		end -- 102
	}) -- 102
	_base_0.__class = _class_0 -- 102
	if _parent_0.__inherited then -- 102
		_parent_0.__inherited(_parent_0, _class_0) -- 102
	end -- 102
	Glass = _class_0 -- 102
end -- 108
local Tech -- 110
do -- 110
	local _class_0 -- 110
	local _parent_0 = Dropbox -- 110
	local _base_0 = { -- 110
		PrintName = "Tech Trash", -- 112
		Description = "Feed me rotting technology.", -- 113
		Spawnable = true, -- 114
		AdminSpawnable = true, -- 115
		Accepts = { -- 115
			"trash/tech" -- 115
		}, -- 116
		Rate = 18 -- 110
	} -- 110
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 116
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 110
			_base_0[_key_0] = _val_0 -- 110
		end -- 110
	end -- 116
	if _base_0.__index == nil then -- 110
		_base_0.__index = _base_0 -- 110
	end -- 116
	setmetatable(_base_0, _parent_0.__base) -- 110
	_class_0 = setmetatable({ -- 110
		__init = function(self, ...) -- 110
			return _class_0.__parent.__init(self, ...) -- 110
		end, -- 110
		__base = _base_0, -- 110
		__name = "Tech", -- 110
		__parent = _parent_0 -- 110
	}, { -- 110
		__index = function(cls, name) -- 110
			local val = rawget(_base_0, name) -- 110
			if val == nil then -- 110
				local parent = rawget(cls, "__parent") -- 110
				if parent then -- 110
					return parent[name] -- 110
				end -- 110
			else -- 110
				return val -- 110
			end -- 110
		end, -- 110
		__call = function(cls, ...) -- 110
			local _self_0 = setmetatable({ }, _base_0) -- 110
			cls.__init(_self_0, ...) -- 110
			return _self_0 -- 110
		end -- 110
	}) -- 110
	_base_0.__class = _class_0 -- 110
	if _parent_0.__inherited then -- 110
		_parent_0.__inherited(_parent_0, _class_0) -- 110
	end -- 110
	Tech = _class_0 -- 110
end -- 116
local Canned -- 118
do -- 118
	local _class_0 -- 118
	local _parent_0 = Dropbox -- 118
	local _base_0 = { -- 118
		PrintName = "Canned Goods", -- 120
		Description = "Feed me sealed cans. They go straight to the shelves.", -- 121
		Spawnable = true, -- 122
		AdminSpawnable = true, -- 123
		Accepts = { -- 123
			"item/food/can" -- 123
		}, -- 124
		Rate = 30, -- 127
		OnDeposited = function(self, what, submitter) -- 127
			return GAMEMODE:AddStock(what:GetClass()) -- 128
		end -- 118
	} -- 118
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 128
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 118
			_base_0[_key_0] = _val_0 -- 118
		end -- 118
	end -- 128
	if _base_0.__index == nil then -- 118
		_base_0.__index = _base_0 -- 118
	end -- 128
	setmetatable(_base_0, _parent_0.__base) -- 118
	_class_0 = setmetatable({ -- 118
		__init = function(self, ...) -- 118
			return _class_0.__parent.__init(self, ...) -- 118
		end, -- 118
		__base = _base_0, -- 118
		__name = "Canned", -- 118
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
	Canned = _class_0 -- 118
end -- 128
local Clothes -- 130
do -- 130
	local _class_0 -- 130
	local _parent_0 = Dropbox -- 130
	local _base_0 = { -- 130
		PrintName = "Clothes", -- 132
		Description = "Feed me new clothes. Ready for distribution.", -- 133
		Spawnable = true, -- 134
		AdminSpawnable = true, -- 135
		Accepts = { -- 135
			"eq/torso/jacket", -- 135
			"eq/head/hat" -- 135
		}, -- 136
		Rate = 30, -- 138
		Rates = { -- 139
			{ -- 139
				prefix = "eq/torso/jacket", -- 139
				rate = 60, -- 139
				name = "jacket" -- 139
			}, -- 139
			{ -- 140
				prefix = "eq/head/hat", -- 140
				rate = 30, -- 140
				name = "hat" -- 140
			} -- 140
		}, -- 143
		ValueOf = function(self, what) -- 143
			local cls = what:GetClass() -- 144
			local _list_0 = self.Rates -- 145
			for _index_0 = 1, #_list_0 do -- 145
				local r = _list_0[_index_0] -- 145
				if cls == r.prefix or cls:sub(1, #r.prefix + 1) == tostring(r.prefix) .. "/" then -- 146
					return r.rate -- 146
				end -- 146
			end -- 146
			return _class_0.__parent.__base.ValueOf(self, what) -- 147
		end, -- 149
		HUDRender = function(self) -- 149
			local ct = { } -- 150
			ct[#ct + 1] = self.PrintName -- 151
			ct[#ct + 1] = { -- 152
				text = self.Description, -- 152
				font = "Spleen_Label_Small" -- 152
			} -- 152
			local rates -- 153
			do -- 153
				local _accum_0 = { } -- 153
				local _len_0 = 1 -- 153
				local _list_0 = self.Rates -- 153
				for _index_0 = 1, #_list_0 do -- 153
					local r = _list_0[_index_0] -- 153
					_accum_0[_len_0] = "$" .. tostring(r.rate) .. " per " .. tostring(r.name) -- 153
					_len_0 = _len_0 + 1 -- 153
				end -- 153
				rates = _accum_0 -- 153
			end -- 153
			ct[#ct + 1] = { -- 154
				text = "Pays " .. tostring(table.concat(rates, ', ')) .. ", minus labor tax.", -- 154
				font = "Spleen_Label_Small" -- 154
			} -- 154
			return ct -- 155
		end, -- 158
		OnDeposited = function(self, what, submitter) -- 158
			return GAMEMODE:AddStock(what:GetClass()) -- 159
		end -- 130
	} -- 130
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 159
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 130
			_base_0[_key_0] = _val_0 -- 130
		end -- 130
	end -- 159
	if _base_0.__index == nil then -- 130
		_base_0.__index = _base_0 -- 130
	end -- 159
	setmetatable(_base_0, _parent_0.__base) -- 130
	_class_0 = setmetatable({ -- 130
		__init = function(self, ...) -- 130
			return _class_0.__parent.__init(self, ...) -- 130
		end, -- 130
		__base = _base_0, -- 130
		__name = "Clothes", -- 130
		__parent = _parent_0 -- 130
	}, { -- 130
		__index = function(cls, name) -- 130
			local val = rawget(_base_0, name) -- 130
			if val == nil then -- 130
				local parent = rawget(cls, "__parent") -- 130
				if parent then -- 130
					return parent[name] -- 130
				end -- 130
			else -- 130
				return val -- 130
			end -- 130
		end, -- 130
		__call = function(cls, ...) -- 130
			local _self_0 = setmetatable({ }, _base_0) -- 130
			cls.__init(_self_0, ...) -- 130
			return _self_0 -- 130
		end -- 130
	}) -- 130
	_base_0.__class = _class_0 -- 130
	if _parent_0.__inherited then -- 130
		_parent_0.__inherited(_parent_0, _class_0) -- 130
	end -- 130
	Clothes = _class_0 -- 130
	return _class_0 -- 159
end -- 159
