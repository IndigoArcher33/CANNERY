-- [yue]: darkrp_modules\constructs\sh_construct.yue
local Equip_Weapon -- 1
do -- 1
	local _class_0 -- 1
	local _parent_0 = SOUND -- 1
	local _base_0 = { -- 1
		sound = (function() -- 2
			local _accum_0 = { } -- 2
			local _len_0 = 1 -- 2
			for i = 1, 3 do -- 2
				_accum_0[_len_0] = "dysphoria/weapons/wield_gun" .. tostring(i) .. ".ogg" -- 2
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
		__name = "Equip_Weapon", -- 1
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
	Equip_Weapon = _class_0 -- 1
end -- 2
local noise = Material("effects/tvscreen_noise001a") -- 4
local entity_cost = { -- 8
	{ -- 9
		cls = "bbarrel", -- 9
		precursors = { -- 11
			metal = 5 -- 11
		} -- 10
	}, -- 8
	{ -- 14
		cls = "trash/fuel", -- 14
		precursors = { -- 16
			metal = 2 -- 16
		} -- 15
	} -- 13
} -- 7
local getCostFromCls -- 20
getCostFromCls = function(cls, precursor) -- 20
	if not (cls and cls ~= "") then -- 21
		return 0 -- 21
	end -- 21
	for _index_0 = 1, #entity_cost do -- 22
		local ent = entity_cost[_index_0] -- 22
		if ent.cls == cls then -- 23
			return ent.precursors[precursor] or 0 -- 24
		end -- 23
	end -- 24
	return 0 -- 25
end -- 20
local Construct -- 28
do -- 28
	local _class_0 -- 28
	local _parent_0 = ITEM -- 28
	local _base_0 = { -- 28
		PrintName = "Construct", -- 31
		Spawnable = true, -- 32
		Model = Model("models/props_c17/consolebox05a.mdl"), -- 33
		AdminSpawnable = true, -- 34
		Interesting = true, -- 36
		Precursors = { -- 37
			{ -- 37
				name = "biomass" -- 37
			}, -- 37
			{ -- 38
				name = "fluid" -- 38
			}, -- 38
			{ -- 39
				name = "metal" -- 39
			}, -- 39
			{ -- 40
				name = "wood" -- 40
			} -- 40
		}, -- 42
		ImpactSound = { -- 43
			soft = "weapon.ImpactSoft", -- 43
			hard = "weapon.ImpactHard" -- 44
		}, -- 46
		BasePay = 5, -- 48
		SetupDataTables = function(self) -- 48
			_class_0.__parent.__base.SetupDataTables(self) -- 49
			self:NetworkVar("String", "EntityClass") -- 50
			self:NetworkVar("Bool", "Started") -- 51
			local _list_0 = self.Precursors -- 53
			for _index_0 = 1, #_list_0 do -- 53
				local p = _list_0[_index_0] -- 53
				local name = tostring(p.name:sub(1, 1):upper()) .. tostring(p.name:sub(2, -1)) -- 54
				self:NetworkVar("Int", "Precursor" .. tostring(name)) -- 55
			end -- 55
			return self:NetworkVar("Entity", "Worker") -- 56
		end, -- 58
		AddPrecursor = function(self, pre, amt) -- 58
			local cls = self:GetEntityClass() -- 59
			if not (cls and cls ~= "") then -- 60
				return false -- 60
			end -- 60
			local cost = getCostFromCls(cls, pre) -- 61
			if cost <= 0 then -- 62
				return false -- 62
			end -- 62
			local name = tostring(pre:sub(1, 1):upper()) .. tostring(pre:sub(2, -1)) -- 63
			local current = self["GetPrecursor" .. tostring(name)](self) -- 68
			if current >= cost then -- 69
				return false -- 69
			end -- 69
			self["SetPrecursor" .. tostring(name)](self, math.min(current + amt, cost)) -- 70
			if not self:GetStarted() then -- 71
				self:SetStarted(true) -- 71
			end -- 71
			return true -- 72
		end, -- 74
		Touch = function(self, what) -- 74
			if SERVER then -- 75
				if not what.Precursor then -- 76
					return -- 76
				end -- 76
				if what.Processed then -- 77
					return -- 77
				end -- 77
				local pre, amt -- 79
				local _list_0 = self.Precursors -- 80
				for _index_0 = 1, #_list_0 do -- 80
					local p = _list_0[_index_0] -- 80
					for k, v in pairs(what.Precursor) do -- 81
						if p.name == k then -- 82
							pre = k -- 83
							amt = v -- 84
							if isfunction(amt) then -- 85
								amt = amt(self) -- 85
							end -- 85
							break -- 86
						end -- 82
					end -- 86
				end -- 86
				if not (pre and amt) then -- 87
					return -- 87
				end -- 87
				if not self:AddPrecursor(pre, amt) then -- 89
					return -- 89
				end -- 89
				what.Processed = true -- 91
				if what.SubmitSound then -- 92
					what:EmitSound(what.SubmitSound) -- 92
				end -- 92
				if what.Submitted then -- 93
					what.Submitted(what) -- 93
				end -- 93
				local submitter = what:GetNWEntity("evilrp_submitter", NULL) -- 95
				local reward = math.random(10, 15) * amt -- 96
				local rate = GAMEMODE.taxes.labor / 100 -- 97
				local taxed = math.floor(reward * rate) -- 98
				reward = reward - taxed -- 99
				if taxed > 0 then -- 100
					local _obj_0 = GAMEMODE.taxes_stored -- 100
					_obj_0.labor = _obj_0.labor + taxed -- 100
				end -- 100
				reward = math.ceil(reward) -- 101
				if submitter and IsValid(submitter) and submitter:IsPlayer() and submitter:Alive() then -- 103
					submitter:AddMoney(reward, "The Operation") -- 104
				else -- 106
					if reward > 0 then -- 106
						local _obj_0 = GAMEMODE.taxes_stored -- 106
						_obj_0.labor = _obj_0.labor + reward -- 106
					end -- 106
				end -- 103
				what:Remove() -- 108
				if submitter and IsValid(submitter) and submitter:IsPlayer() and submitter:Team() == TEAM_PRIVATE then -- 110
					submitter.precursor_supplied = submitter.precursor_supplied or 0 -- 111
					submitter.precursor_supplied = submitter.precursor_supplied + amt -- 112
					if submitter.precursor_supplied_difference and (submitter.precursor_supplied % 50) < submitter.precursor_supplied_difference then -- 113
						submitter:Notify("<c=0,200,0>Your work ethic makes Liver Failure proud.") -- 114
						submitter:AddStemCells(1) -- 115
					end -- 113
					submitter.precursor_supplied_difference = submitter.precursor_supplied % 50 -- 116
				end -- 110
			end -- 75
		end, -- 118
		HUDRender = function(self) -- 118
			local ct = { } -- 119
			local cls = self:GetEntityClass() -- 120
			local ent -- 121
			if cls and cls ~= "" then -- 121
				ent = scripted_ents.Get(cls) -- 121
			end -- 121
			local printName = "" -- 122
			if ent and ent.PrintName then -- 123
				printName = ent.PrintName -- 123
			end -- 123
			ct[#ct + 1] = "Constructing... " .. tostring(printName) -- 124
			ct[#ct + 1] = "" -- 125
			ct[#ct + 1] = { -- 126
				text = "Supply the necessary materials.", -- 126
				font = "Spleen_Label_Small" -- 126
			} -- 126
			return ct -- 127
		end, -- 129
		Draw = function(self) -- 129
			self:DrawModel() -- 130
			return self:Render3D2D() -- 131
		end, -- 133
		Render3D2D = function(self) -- 133
			local cls = self:GetEntityClass() -- 134
			local ent -- 135
			if cls and cls ~= "" then -- 135
				ent = scripted_ents.Get(cls) -- 135
			end -- 135
			local printName = ent and ent.PrintName or self.PrintName -- 136
			local dist_sqr = self:GetPos():DistToSqr(lp:GetPos()) -- 138
			if not (dist_sqr < 128 ^ 2) then -- 139
				return -- 139
			end -- 139
			local font = "Spleen_Label" -- 140
			local desp = lp:GetDespair() * 0.01 -- 141
			local ct = CurTime() -- 142
			local pos = self:GetPos() + (self:GetUp() * 6) - (self:GetForward() * 18) + (self:GetRight() * 13) -- 143
			local ang = self:GetAngles() -- 144
			ang:RotateAroundAxis(ang:Up(), 90) -- 146
			ang:RotateAroundAxis(ang:Forward(), 0) -- 147
			ang:RotateAroundAxis(ang:Right(), 0) -- 148
			cam.Start3D2D(pos, ang, 0.1) -- 150
			surface.SetMaterial(noise) -- 152
			surface.SetDrawColor(Color(255, 255, 255, 255)) -- 153
			surface.DrawTexturedRect(0, 0, 265, 38) -- 154
			local txt = tostring(printName) -- 156
			local txt_obj = scribe.Parse("<stutter><rgb=1,1,30><wiggle=" .. tostring(8 * desp) .. "," .. tostring(10 * desp) .. "><f=" .. tostring(font) .. "><wave=" .. tostring(6 * desp) .. "," .. tostring(0.38 * desp) .. ",2><ol=2>" .. tostring(txt)) -- 157
			txt_obj:Draw(8, 6, 1, TEXT_ALIGN_LEFT) -- 158
			cam.End3D2D() -- 160
			pos = self:GetPos() + (self:GetUp() * 6) - (self:GetForward() * 7) + (self:GetRight() * 11) -- 162
			local _list_0 = self.Precursors -- 164
			for _index_0 = 1, #_list_0 do -- 164
				local p = _list_0[_index_0] -- 164
				local _continue_0 = false -- 165
				repeat -- 165
					if p and p.name and getCostFromCls(cls, p.name) <= 0 then -- 166
						_continue_0 = true -- 166
						break -- 166
					end -- 166
					pos = pos + (-self:GetForward() * 3) -- 167
					cam.Start3D2D(pos, ang, 0.1) -- 168
					local name = tostring(p.name:sub(1, 1):upper()) .. tostring(p.name:sub(2, -1)) -- 169
					local amt = self["GetPrecursor" .. tostring(name)](self) -- 170
					local cost = getCostFromCls(cls, p.name) -- 171
					local amt_str -- 172
					if amt < cost then -- 172
						amt_str = "<c=200,0,0>" .. tostring(amt) -- 172
					end -- 172
					amt_str = amt_str or "<c=0,200,0>" .. tostring(amt) -- 173
					txt = tostring(p.name:sub(1, 1):upper()) .. tostring(p.name:sub(2, -1)) .. ": " .. tostring(amt_str) .. "/" .. tostring(cost) -- 174
					txt_obj = scribe.Parse("<stutter><rgb=1,1,30><wiggle=" .. tostring(8 * desp) .. "," .. tostring(10 * desp) .. "><f=" .. tostring(font) .. "><wave=" .. tostring(6 * desp) .. "," .. tostring(0.38 * desp) .. ",2><ol=2>" .. tostring(txt)) -- 175
					txt_obj:Draw(8, 6, 1, TEXT_ALIGN_LEFT) -- 176
					cam.End3D2D() -- 177
					_continue_0 = true -- 165
				until true -- 178
				if not _continue_0 then -- 178
					break -- 178
				end -- 178
			end -- 178
		end, -- 180
		Sound = "Equip_Weapon", -- 182
		IsFinished = function(self) -- 182
			local cls = self:GetEntityClass() -- 183
			if not (cls and cls ~= "") then -- 184
				return false -- 184
			end -- 184
			local _list_0 = self.Precursors -- 186
			for _index_0 = 1, #_list_0 do -- 186
				local p = _list_0[_index_0] -- 186
				local cost = getCostFromCls(cls, p.name) -- 187
				if cost > 0 then -- 188
					local name = tostring(p.name:sub(1, 1):upper()) .. tostring(p.name:sub(2, -1)) -- 189
					local amt = self["GetPrecursor" .. tostring(name)](self) -- 190
					if not amt or amt < cost then -- 191
						return false -- 192
					end -- 191
				end -- 188
			end -- 192
			return true -- 193
		end, -- 195
		Initialize = function(self) -- 195
			self:SetModel(self.Model) -- 196
			if SERVER then -- 197
				self:PhysicsInit(SOLID_VPHYSICS) -- 198
				self:SetMoveType(MOVETYPE_VPHYSICS) -- 199
				self:SetSolid(SOLID_VPHYSICS) -- 200
				self:PhysWake() -- 201
			end -- 197
			return self:SetStarted(false) -- 202
		end, -- 204
		OnTakeDamage = function(self, dmg) -- 204
			return self:TakePhysicsDamage(dmg) -- 204
		end, -- 206
		SetConstruct = function(self, cls) -- 206
			self:SetEntityClass(cls) -- 207
			local _list_0 = self.Precursors -- 208
			for _index_0 = 1, #_list_0 do -- 208
				local p = _list_0[_index_0] -- 208
				local name = tostring(p.name:sub(1, 1):upper()) .. tostring(p.name:sub(2, -1)) -- 209
				local set = self["SetPrecursor" .. tostring(name)] -- 210
				if set then -- 211
					set(self, 0) -- 211
				end -- 211
			end -- 211
		end, -- 213
		OnUseFinish = function(self, ply) -- 213
			self.index = self.index or 1 -- 214
			if not self:GetStarted() then -- 215
				if self.index >= #entity_cost then -- 216
					self.index = 1 -- 217
				else -- 219
					self.index = self.index + 1 -- 219
				end -- 216
				self:SetConstruct(entity_cost[self.index].cls) -- 220
				return -- 221
			end -- 215
			if not self:IsFinished() then -- 223
				return -- 223
			end -- 223
			_class_0.__parent.__base.OnUseFinish(self, ply) -- 225
			if SERVER then -- 227
				local cls = self:GetEntityClass() -- 228
				local ent = ents.Create(cls) -- 229
				if IsValid(ent) then -- 230
					ent:SetPos(self:GetPos()) -- 232
					ent:SetAngles(self:GetAngles()) -- 233
					ent:Spawn() -- 234
					ent:CPPISetOwner(ply) -- 235
					ent:Activate() -- 236
					return self:Remove() -- 237
				end -- 230
			end -- 227
		end -- 28
	} -- 28
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 237
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 28
			_base_0[_key_0] = _val_0 -- 28
		end -- 28
	end -- 237
	if _base_0.__index == nil then -- 28
		_base_0.__index = _base_0 -- 28
	end -- 237
	setmetatable(_base_0, _parent_0.__base) -- 28
	_class_0 = setmetatable({ -- 28
		__init = function(self, ...) -- 28
			return _class_0.__parent.__init(self, ...) -- 28
		end, -- 28
		__base = _base_0, -- 28
		__name = "Construct", -- 28
		__parent = _parent_0 -- 28
	}, { -- 28
		__index = function(cls, name) -- 28
			local val = rawget(_base_0, name) -- 28
			if val == nil then -- 28
				local parent = rawget(cls, "__parent") -- 28
				if parent then -- 28
					return parent[name] -- 28
				end -- 28
			else -- 28
				return val -- 28
			end -- 28
		end, -- 28
		__call = function(cls, ...) -- 28
			local _self_0 = setmetatable({ }, _base_0) -- 28
			cls.__init(_self_0, ...) -- 28
			return _self_0 -- 28
		end -- 28
	}) -- 28
	_base_0.__class = _class_0 -- 28
	local self = _class_0; -- 28
	self.__entity = "evilrp/spawned/construct" -- 29
	if _parent_0.__inherited then -- 28
		_parent_0.__inherited(_parent_0, _class_0) -- 28
	end -- 28
	Construct = _class_0 -- 28
end -- 237
if SERVER then -- 239
	local block_types = { -- 240
		"Physgun1", -- 240
		"Spawning1", -- 240
		"Toolgun1" -- 240
	} -- 240
	FPP.AddDefaultBlocked(block_types, "evilrp/spawned/weapon") -- 241
	return FPP.AddDefaultBlocked(block_types, "evilrp_weapon") -- 242
end -- 239
