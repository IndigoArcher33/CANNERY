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
					submitter:AddMoney(reward, "The Deposit") -- 53
				end -- 53
			elseif reward > 0 then -- 54
				local _obj_0 = GAMEMODE.taxes_stored -- 55
				_obj_0.labor = _obj_0.labor + reward -- 55
			end -- 52
			self:OnDeposited(what, submitter) -- 56
			hook.Run("EvilRP_Deposited", self, what, submitter) -- 57
			return what:Remove() -- 58
		end, -- 61
		OnDeposited = function(self, what, submitter) end, -- 63
		Draw = function(self) -- 63
			self:DrawModel() -- 64
			return self:Render3D2D() -- 65
		end, -- 67
		HUDRender = function(self) -- 67
			local ct = { } -- 68
			ct[#ct + 1] = self.PrintName -- 69
			if self.Description then -- 70
				ct[#ct + 1] = { -- 71
					text = self.Description, -- 71
					font = "Spleen_Label_Small" -- 71
				} -- 71
			end -- 70
			ct[#ct + 1] = { -- 72
				text = "Pays $" .. tostring(self.Rate) .. " per item, minus labor tax.", -- 72
				font = "Spleen_Label_Small" -- 72
			} -- 72
			return ct -- 73
		end, -- 75
		Render3D2D = function(self) -- 75
			local lp = LocalPlayer() -- 76
			if not (self:GetPos():DistToSqr(lp:GetPos()) < 128 ^ 2) then -- 77
				return -- 77
			end -- 77
			local ct = CurTime() -- 78
			local pos = self:GetPos() + self:GetUp() * 13 + self:GetForward() * 22 + self:GetRight() * 12 -- 79
			local ang = self:GetAngles() -- 80
			ang:RotateAroundAxis(ang:Up(), -90) -- 82
			ang:RotateAroundAxis(ang:Forward(), 90) -- 83
			ang:RotateAroundAxis(ang:Right(), -180) -- 84
			local desp = (lp:GetDespair() * 0.01) -- 85
			local font = "Spleen_Label" -- 86
			cam.Start3D2D(pos, ang, 0.1) -- 87
			surface.SetDrawColor(255, 255, 255, 255) -- 88
			surface.SetMaterial(noise) -- 89
			surface.DrawTexturedRect(0, 0, 236, 78) -- 90
			local txt_obj = scribe.Parse("<stutter><rgb=1,1,30><wiggle=" .. tostring(8 * desp) .. "," .. tostring(10 * desp) .. "><f=" .. tostring(font) .. "><wave=" .. tostring(6 * desp) .. "," .. tostring(0.38 * desp) .. ",2><ol=2>" .. tostring(self.PrintName)) -- 91
			txt_obj:Draw(118, 24, 1, TEXT_ALIGN_CENTER) -- 92
			return cam.End3D2D() -- 93
		end -- 3
	} -- 3
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 93
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 3
			_base_0[_key_0] = _val_0 -- 3
		end -- 3
	end -- 93
	if _base_0.__index == nil then -- 3
		_base_0.__index = _base_0 -- 3
	end -- 93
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
end -- 93
local Plastic -- 95
do -- 95
	local _class_0 -- 95
	local _parent_0 = Dropbox -- 95
	local _base_0 = { -- 95
		PrintName = "Plastic Waste", -- 97
		Description = "Feed me soulless plastic.", -- 98
		Spawnable = true, -- 99
		AdminSpawnable = true, -- 100
		Accepts = { -- 100
			"trash/plastic" -- 100
		}, -- 101
		RecyclingPlant = true, -- 102
		Rate = 2 -- 95
	} -- 95
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 102
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 95
			_base_0[_key_0] = _val_0 -- 95
		end -- 95
	end -- 102
	if _base_0.__index == nil then -- 95
		_base_0.__index = _base_0 -- 95
	end -- 102
	setmetatable(_base_0, _parent_0.__base) -- 95
	_class_0 = setmetatable({ -- 95
		__init = function(self, ...) -- 95
			return _class_0.__parent.__init(self, ...) -- 95
		end, -- 95
		__base = _base_0, -- 95
		__name = "Plastic", -- 95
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
	Plastic = _class_0 -- 95
end -- 102
local Glass -- 104
do -- 104
	local _class_0 -- 104
	local _parent_0 = Dropbox -- 104
	local _base_0 = { -- 104
		PrintName = "Biowaste", -- 106
		Description = "Feed me remnants of life.", -- 107
		Spawnable = true, -- 108
		AdminSpawnable = true, -- 109
		Accepts = { -- 109
			"item/food" -- 109
		}, -- 110
		RecyclingPlant = true, -- 111
		Rate = 6 -- 104
	} -- 104
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 111
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 104
			_base_0[_key_0] = _val_0 -- 104
		end -- 104
	end -- 111
	if _base_0.__index == nil then -- 104
		_base_0.__index = _base_0 -- 104
	end -- 111
	setmetatable(_base_0, _parent_0.__base) -- 104
	_class_0 = setmetatable({ -- 104
		__init = function(self, ...) -- 104
			return _class_0.__parent.__init(self, ...) -- 104
		end, -- 104
		__base = _base_0, -- 104
		__name = "Glass", -- 104
		__parent = _parent_0 -- 104
	}, { -- 104
		__index = function(cls, name) -- 104
			local val = rawget(_base_0, name) -- 104
			if val == nil then -- 104
				local parent = rawget(cls, "__parent") -- 104
				if parent then -- 104
					return parent[name] -- 104
				end -- 104
			else -- 104
				return val -- 104
			end -- 104
		end, -- 104
		__call = function(cls, ...) -- 104
			local _self_0 = setmetatable({ }, _base_0) -- 104
			cls.__init(_self_0, ...) -- 104
			return _self_0 -- 104
		end -- 104
	}) -- 104
	_base_0.__class = _class_0 -- 104
	if _parent_0.__inherited then -- 104
		_parent_0.__inherited(_parent_0, _class_0) -- 104
	end -- 104
	Glass = _class_0 -- 104
end -- 111
local Tech -- 113
do -- 113
	local _class_0 -- 113
	local _parent_0 = Dropbox -- 113
	local _base_0 = { -- 113
		PrintName = "Tech Trash", -- 115
		Description = "Feed me rotting technology.", -- 116
		Spawnable = true, -- 117
		AdminSpawnable = true, -- 118
		Accepts = { -- 118
			"trash/tech" -- 118
		}, -- 119
		RecyclingPlant = true, -- 120
		Rate = 18 -- 113
	} -- 113
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 120
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 113
			_base_0[_key_0] = _val_0 -- 113
		end -- 113
	end -- 120
	if _base_0.__index == nil then -- 113
		_base_0.__index = _base_0 -- 113
	end -- 120
	setmetatable(_base_0, _parent_0.__base) -- 113
	_class_0 = setmetatable({ -- 113
		__init = function(self, ...) -- 113
			return _class_0.__parent.__init(self, ...) -- 113
		end, -- 113
		__base = _base_0, -- 113
		__name = "Tech", -- 113
		__parent = _parent_0 -- 113
	}, { -- 113
		__index = function(cls, name) -- 113
			local val = rawget(_base_0, name) -- 113
			if val == nil then -- 113
				local parent = rawget(cls, "__parent") -- 113
				if parent then -- 113
					return parent[name] -- 113
				end -- 113
			else -- 113
				return val -- 113
			end -- 113
		end, -- 113
		__call = function(cls, ...) -- 113
			local _self_0 = setmetatable({ }, _base_0) -- 113
			cls.__init(_self_0, ...) -- 113
			return _self_0 -- 113
		end -- 113
	}) -- 113
	_base_0.__class = _class_0 -- 113
	if _parent_0.__inherited then -- 113
		_parent_0.__inherited(_parent_0, _class_0) -- 113
	end -- 113
	Tech = _class_0 -- 113
end -- 120
local Canned -- 122
do -- 122
	local _class_0 -- 122
	local _parent_0 = Dropbox -- 122
	local _base_0 = { -- 122
		PrintName = "Canned Goods", -- 124
		Description = "Feed me sealed cans. They go straight to the shelves.", -- 125
		Spawnable = true, -- 126
		AdminSpawnable = true, -- 127
		Accepts = { -- 127
			"item/food/can" -- 127
		}, -- 128
		Rate = 30, -- 131
		OnDeposited = function(self, what, submitter) -- 131
			return GAMEMODE:AddStock(what:GetClass()) -- 132
		end -- 122
	} -- 122
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 132
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 122
			_base_0[_key_0] = _val_0 -- 122
		end -- 122
	end -- 132
	if _base_0.__index == nil then -- 122
		_base_0.__index = _base_0 -- 122
	end -- 132
	setmetatable(_base_0, _parent_0.__base) -- 122
	_class_0 = setmetatable({ -- 122
		__init = function(self, ...) -- 122
			return _class_0.__parent.__init(self, ...) -- 122
		end, -- 122
		__base = _base_0, -- 122
		__name = "Canned", -- 122
		__parent = _parent_0 -- 122
	}, { -- 122
		__index = function(cls, name) -- 122
			local val = rawget(_base_0, name) -- 122
			if val == nil then -- 122
				local parent = rawget(cls, "__parent") -- 122
				if parent then -- 122
					return parent[name] -- 122
				end -- 122
			else -- 122
				return val -- 122
			end -- 122
		end, -- 122
		__call = function(cls, ...) -- 122
			local _self_0 = setmetatable({ }, _base_0) -- 122
			cls.__init(_self_0, ...) -- 122
			return _self_0 -- 122
		end -- 122
	}) -- 122
	_base_0.__class = _class_0 -- 122
	if _parent_0.__inherited then -- 122
		_parent_0.__inherited(_parent_0, _class_0) -- 122
	end -- 122
	Canned = _class_0 -- 122
end -- 132
local Clothes -- 134
do -- 134
	local _class_0 -- 134
	local _parent_0 = Dropbox -- 134
	local _base_0 = { -- 134
		PrintName = "Clothes", -- 136
		Description = "Feed me new clothes. Ready for distribution.", -- 137
		Spawnable = true, -- 138
		AdminSpawnable = true, -- 139
		Accepts = { -- 139
			"eq/torso/jacket", -- 139
			"eq/head/hat" -- 139
		}, -- 140
		Rate = 30, -- 142
		Rates = { -- 143
			{ -- 143
				prefix = "eq/torso/jacket", -- 143
				rate = 60, -- 143
				name = "jacket" -- 143
			}, -- 143
			{ -- 144
				prefix = "eq/head/hat", -- 144
				rate = 30, -- 144
				name = "hat" -- 144
			} -- 144
		}, -- 147
		ValueOf = function(self, what) -- 147
			local cls = what:GetClass() -- 148
			local _list_0 = self.Rates -- 149
			for _index_0 = 1, #_list_0 do -- 149
				local r = _list_0[_index_0] -- 149
				if cls == r.prefix or cls:sub(1, #r.prefix + 1) == tostring(r.prefix) .. "/" then -- 150
					return r.rate -- 150
				end -- 150
			end -- 150
			return _class_0.__parent.__base.ValueOf(self, what) -- 151
		end, -- 153
		HUDRender = function(self) -- 153
			local ct = { } -- 154
			ct[#ct + 1] = self.PrintName -- 155
			ct[#ct + 1] = { -- 156
				text = self.Description, -- 156
				font = "Spleen_Label_Small" -- 156
			} -- 156
			local rates -- 157
			do -- 157
				local _accum_0 = { } -- 157
				local _len_0 = 1 -- 157
				local _list_0 = self.Rates -- 157
				for _index_0 = 1, #_list_0 do -- 157
					local r = _list_0[_index_0] -- 157
					_accum_0[_len_0] = "$" .. tostring(r.rate) .. " per " .. tostring(r.name) -- 157
					_len_0 = _len_0 + 1 -- 157
				end -- 157
				rates = _accum_0 -- 157
			end -- 157
			ct[#ct + 1] = { -- 158
				text = "Pays " .. tostring(table.concat(rates, ', ')) .. ", minus labor tax.", -- 158
				font = "Spleen_Label_Small" -- 158
			} -- 158
			return ct -- 159
		end, -- 162
		OnDeposited = function(self, what, submitter) -- 162
			return GAMEMODE:AddStock(what:GetClass()) -- 163
		end -- 134
	} -- 134
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 163
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 134
			_base_0[_key_0] = _val_0 -- 134
		end -- 134
	end -- 163
	if _base_0.__index == nil then -- 134
		_base_0.__index = _base_0 -- 134
	end -- 163
	setmetatable(_base_0, _parent_0.__base) -- 134
	_class_0 = setmetatable({ -- 134
		__init = function(self, ...) -- 134
			return _class_0.__parent.__init(self, ...) -- 134
		end, -- 134
		__base = _base_0, -- 134
		__name = "Clothes", -- 134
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
	Clothes = _class_0 -- 134
	return _class_0 -- 163
end -- 163
