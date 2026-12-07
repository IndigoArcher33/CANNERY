-- [yue]: darkrp_modules\cannery\sh_press.yue
local noise = Material("models/props_lab/eyescanner_disp") -- 1
local screen = Material("glass/glasswindow017a") -- 2
local Press -- 4
do -- 4
	local _class_0 -- 4
	local _parent_0 = ENTITY -- 4
	local _base_0 = { -- 4
		Base = "base_anim", -- 6
		Type = "anim", -- 7
		PrintName = "Press", -- 8
		Interesting = true, -- 10
		Spawnable = true, -- 11
		AdminSpawnable = true, -- 13
		Pocketable = false, -- 15
		Model = "models/props/de_nuke/equipment1.mdl", -- 17
		PressPrecursor = "biomass", -- 18
		PressRequired = 10, -- 19
		PressResult = "fuel", -- 20
		PressTime = 10, -- 21
		PressRust = nil, -- 22
		PressMaxStored = nil, -- 24
		SetupDataTables = function(self) -- 24
			self:NetworkVar("Int", "Stored") -- 25
			self:NetworkVar("Int", "ProductionStart") -- 26
			self:NetworkVar("Int", "ProductionEnd") -- 27
			self:NetworkVar("Int", "SoundLoop") -- 28
			self:NetworkVar("Int", "Rust") -- 29
			return self:NetworkVar("Entity", "Worker") -- 30
		end, -- 32
		Initialize = function(self) -- 32
			if CLIENT then -- 33
				return -- 33
			end -- 33
			self:SetUseType(SIMPLE_USE) -- 34
			self:SetModel(self.Model) -- 35
			self:PhysicsInit(SOLID_VPHYSICS) -- 36
			self:PhysWake() -- 37
			return self:SetStored(0) -- 38
		end, -- 40
		StartPress = function(self) -- 40
			local ct = CurTime() -- 41
			self:SetStored(math.max(0, self:GetStored() - self.PressRequired)) -- 42
			self:SetProductionStart(ct) -- 43
			self:SetProductionEnd(ct + self.PressTime * (1 + (self:GetRust() / 100))) -- 44
			self:EmitSound("ambient/machines/machine1_hit1.wav") -- 45
			self:SetSoundLoop(self:StartLoopingSound("ambient/machines/machine_whine1.wav")) -- 46
			local ed = EffectData() -- 47
			ed:SetStart(self:GetPos()) -- 49
			ed:SetOrigin(self:GetPos()) -- 50
			ed:SetScale(2) -- 51
			return util.Effect("StunstickImpact", ed, true, true) -- 52
		end, -- 54
		FinishPress = function(self) -- 54
			self:SetRust(math.min(100, self:GetRust() + (self.PressRust or self.PressTime))) -- 55
			self:EmitSound("buttons/lever6.wav") -- 56
			self:StopLoopingSound(self:GetSoundLoop()) -- 57
			if self.PressResult and self.PressResult ~= "" then -- 58
				local start = self:GetPos() -- 59
				local endpos = start + (self:GetUp() * 128) + (self:GetForward() * 24) -- 60
				local tr = util.TraceLine({ -- 62
					start = start, -- 62
					endpos = endpos, -- 63
					filter = self, -- 64
					mask = MASK_NPCWORLDSTATIC -- 65
				}) -- 61
				local sp = ents.Create(self.PressResult) -- 67
				if IsValid(sp) then -- 68
					sp:SetPos(tr.HitPos - (self:GetUp() * 86) - (self:GetForward() * 38) - (self:GetRight() * 8)) -- 70
					sp:Spawn() -- 71
					sp:Activate() -- 72
					self:OnPressed(sp, self:GetWorker()) -- 73
				end -- 68
			end -- 58
			self:SetWorker(nil) -- 74
			self:SetProductionStart(0) -- 75
			return self:SetProductionEnd(0) -- 76
		end, -- 79
		OnPressed = function(self, result, worker) end, -- 81
		Think = function(self) -- 81
			if CLIENT then -- 82
				return -- 82
			end -- 82
			local pend = self:GetProductionEnd() -- 83
			if pend > 0 then -- 84
				if CurTime() >= pend then -- 85
					return self:FinishPress() -- 85
				end -- 85
			elseif self:GetStored() >= self.PressRequired then -- 86
				return self:StartPress() -- 88
			end -- 84
		end, -- 90
		Touch = function(self, what) -- 90
			if not SERVER then -- 91
				return -- 91
			end -- 91
			if not what.Precursor then -- 92
				return -- 92
			end -- 92
			if what.Processed then -- 93
				return -- 93
			end -- 93
			local amt = what.Precursor[self.PressPrecursor] -- 94
			if not amt then -- 95
				return -- 95
			end -- 95
			if isfunction(amt) then -- 96
				amt = amt(self) -- 96
			end -- 96
			if not (amt and amt > 0) then -- 97
				return -- 97
			end -- 97
			local submitter = what:GetNWEntity("evilrp_submitter") -- 98
			if not (submitter and IsValid(submitter)) then -- 99
				return -- 99
			end -- 99
			local stored = self:GetStored() -- 100
			if stored >= (self.PressMaxStored or self.PressRequired * 2) then -- 101
				return -- 101
			end -- 101
			what.Processed = true -- 102
			if what.Submitted then -- 103
				what:Submitted() -- 103
			end -- 103
			if what.SubmitSound then -- 104
				what:EmitSound(what.SubmitSound) -- 104
			end -- 104
			self:SetStored(stored + math.floor(amt)) -- 105
			if not IsValid(self:GetWorker()) then -- 106
				self:SetWorker(submitter) -- 106
			end -- 106
			return what:Remove() -- 107
		end, -- 109
		OnTakeDamage = function(self, dmg) -- 109
			local attacker = dmg:GetAttacker() -- 110
			if attacker and IsValid(attacker) then -- 111
				if attacker:IsPlayer() then -- 112
					local _exp_0 = attacker:Team() -- 113
					if TEAM_SOCIOSEC == _exp_0 then -- 114
						local rust = self:GetRust() -- 115
						self:SetRust(math.max(0, rust - (dmg:GetDamage() * .2))) -- 116
						local reward = math.floor(math.abs(rust - self:GetRust()) * 2.3) -- 117
						if reward > 0 then -- 118
							return attacker:AddMoney(reward, "The Cleansing") -- 119
						end -- 118
					end -- 119
				end -- 112
			end -- 111
		end, -- 121
		Draw = function(self) -- 121
			self:DrawModel() -- 122
			return self:Render3D2D() -- 123
		end, -- 125
		HUDRender = function(self) -- 125
			local ct = { } -- 126
			ct[#ct + 1] = self.PrintName -- 127
			ct[#ct + 1] = { -- 129
				text = "Feed it " .. tostring(self.PressPrecursor) .. " and it will press something out once it has " .. tostring(self.PressRequired) .. ".", -- 129
				font = "Spleen_Label_Small" -- 130
			} -- 128
			ct[#ct + 1] = { -- 133
				text = "It currently holds " .. tostring(self:GetStored()) .. "/" .. tostring(self.PressRequired) .. " " .. tostring(self.PressPrecursor) .. ".", -- 133
				font = "Spleen_Label_Small" -- 134
			} -- 132
			ct[#ct + 1] = { -- 137
				text = "The rustier it is, the longer it will take.", -- 137
				font = "Spleen_Label_Small" -- 138
			} -- 136
			return ct -- 140
		end, -- 142
		Render3D2D = function(self) -- 142
			local dist_sqr = self:GetPos():DistToSqr(lp:GetPos()) -- 143
			if not (dist_sqr < 128 ^ 2) then -- 144
				return -- 144
			end -- 144
			local font = "Spleen_Label" -- 145
			local desp = lp:GetDespair() * 0.01 -- 146
			local ct = CurTime() -- 147
			local pos = self:GetPos() + (self:GetUp() * 80) + (self:GetForward() * 7.8) + (self:GetRight() * -8) -- 148
			local ang = self:GetAngles() -- 149
			ang:RotateAroundAxis(ang:Up(), -90) -- 151
			ang:RotateAroundAxis(ang:Forward(), 90) -- 152
			ang:RotateAroundAxis(ang:Right(), 90) -- 153
			cam.Start3D2D(pos, ang, 0.1) -- 155
			surface.SetMaterial(noise) -- 156
			surface.SetDrawColor(Color(255, 255, 255, 255)) -- 157
			surface.DrawTexturedRect(0, 0, 152, 38) -- 158
			local txt = self.PrintName -- 159
			local txt_obj = scribe.Parse("<stutter><rgb=1,1,30><wiggle=" .. tostring(8 * desp) .. "," .. tostring(10 * desp) .. "><f=" .. tostring(font) .. "><wave=" .. tostring(6 * desp) .. "," .. tostring(0.38 * desp) .. ",2><ol=2>" .. tostring(txt)) -- 160
			txt_obj:Draw(8, 6, 1, TEXT_ALIGN_LEFT) -- 161
			cam.End3D2D() -- 162
			pos = self:GetPos() + (self:GetUp() * 70) + (self:GetForward() * 7.8) + (self:GetRight() * -9) -- 164
			cam.Start3D2D(pos, ang, 0.1) -- 165
			local rust = self:GetRust() -- 166
			local stored = self:GetStored() -- 167
			local pend = self:GetProductionEnd() -- 168
			local pstart = self:GetProductionStart() -- 169
			surface.SetDrawColor(0, 0, 0, 255) -- 170
			surface.DrawRect(0, 0, 152, 78) -- 171
			if pend > 0 then -- 172
				txt = "PRESSING" -- 173
				local cur = ct - pstart -- 174
				surface.SetDrawColor(0, 150 + (100 * math.cos(ct)), 0, 255) -- 175
				surface.DrawRect(0, 0, 152 * math.Clamp(cur / (pend - pstart), 0, 1), 78) -- 176
			else -- 178
				txt = tostring(stored) .. "/" .. tostring(self.PressRequired) -- 178
				surface.SetDrawColor(147, 58 + (2 * math.cos(ct)), 22, 255) -- 179
				surface.DrawRect(0, 0, 152 * math.Clamp(stored / self.PressRequired, 0, 1), 78) -- 180
			end -- 172
			txt_obj = scribe.Parse("<stutter><rgb=1,1,30><wiggle=" .. tostring(8 * desp) .. "," .. tostring(10 * desp) .. "><f=" .. tostring(font) .. "><wave=" .. tostring(6 * desp) .. "," .. tostring(0.38 * desp) .. ",2><ol=2>" .. tostring(txt)) -- 181
			txt_obj:Draw(76, 12, 1, TEXT_ALIGN_CENTER) -- 182
			local rtxt = tostring(rust) .. "% rust" -- 183
			if rust >= 100 then -- 184
				rtxt = "100% ROTTEN" -- 184
			end -- 184
			local rtxt_obj = scribe.Parse("<stutter><rgb=1,1,30><f=Spleen_Label_Small><ol=2>" .. tostring(rtxt)) -- 185
			rtxt_obj:Draw(76, 48, 1, TEXT_ALIGN_CENTER) -- 186
			return cam.End3D2D() -- 187
		end -- 4
	} -- 4
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 187
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 4
			_base_0[_key_0] = _val_0 -- 4
		end -- 4
	end -- 187
	if _base_0.__index == nil then -- 4
		_base_0.__index = _base_0 -- 4
	end -- 187
	setmetatable(_base_0, _parent_0.__base) -- 4
	_class_0 = setmetatable({ -- 4
		__init = function(self, ...) -- 4
			return _class_0.__parent.__init(self, ...) -- 4
		end, -- 4
		__base = _base_0, -- 4
		__name = "Press", -- 4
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
	if _parent_0.__inherited then -- 4
		_parent_0.__inherited(_parent_0, _class_0) -- 4
	end -- 4
	Press = _class_0 -- 4
end -- 187
local SheetPress -- 189
do -- 189
	local _class_0 -- 189
	local _parent_0 = Press -- 189
	local _base_0 = { -- 189
		PrintName = "Sheet Press", -- 191
		PressPrecursor = "metal", -- 192
		PressRequired = 4, -- 193
		PressResult = "metal/sheet" -- 189
	} -- 189
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 193
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 189
			_base_0[_key_0] = _val_0 -- 189
		end -- 189
	end -- 193
	if _base_0.__index == nil then -- 189
		_base_0.__index = _base_0 -- 189
	end -- 193
	setmetatable(_base_0, _parent_0.__base) -- 189
	_class_0 = setmetatable({ -- 189
		__init = function(self, ...) -- 189
			return _class_0.__parent.__init(self, ...) -- 189
		end, -- 189
		__base = _base_0, -- 189
		__name = "SheetPress", -- 189
		__parent = _parent_0 -- 189
	}, { -- 189
		__index = function(cls, name) -- 189
			local val = rawget(_base_0, name) -- 189
			if val == nil then -- 189
				local parent = rawget(cls, "__parent") -- 189
				if parent then -- 189
					return parent[name] -- 189
				end -- 189
			else -- 189
				return val -- 189
			end -- 189
		end, -- 189
		__call = function(cls, ...) -- 189
			local _self_0 = setmetatable({ }, _base_0) -- 189
			cls.__init(_self_0, ...) -- 189
			return _self_0 -- 189
		end -- 189
	}) -- 189
	_base_0.__class = _class_0 -- 189
	if _parent_0.__inherited then -- 189
		_parent_0.__inherited(_parent_0, _class_0) -- 189
	end -- 189
	SheetPress = _class_0 -- 189
end -- 193
local CanPress -- 195
do -- 195
	local _class_0 -- 195
	local _parent_0 = Press -- 195
	local _base_0 = { -- 195
		PrintName = "Can Press", -- 197
		PressPrecursor = "refined", -- 198
		PressRequired = 1, -- 199
		PressTime = 5, -- 200
		PressResult = "metal/metalcan" -- 195
	} -- 195
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 200
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 195
			_base_0[_key_0] = _val_0 -- 195
		end -- 195
	end -- 200
	if _base_0.__index == nil then -- 195
		_base_0.__index = _base_0 -- 195
	end -- 200
	setmetatable(_base_0, _parent_0.__base) -- 195
	_class_0 = setmetatable({ -- 195
		__init = function(self, ...) -- 195
			return _class_0.__parent.__init(self, ...) -- 195
		end, -- 195
		__base = _base_0, -- 195
		__name = "CanPress", -- 195
		__parent = _parent_0 -- 195
	}, { -- 195
		__index = function(cls, name) -- 195
			local val = rawget(_base_0, name) -- 195
			if val == nil then -- 195
				local parent = rawget(cls, "__parent") -- 195
				if parent then -- 195
					return parent[name] -- 195
				end -- 195
			else -- 195
				return val -- 195
			end -- 195
		end, -- 195
		__call = function(cls, ...) -- 195
			local _self_0 = setmetatable({ }, _base_0) -- 195
			cls.__init(_self_0, ...) -- 195
			return _self_0 -- 195
		end -- 195
	}) -- 195
	_base_0.__class = _class_0 -- 195
	if _parent_0.__inherited then -- 195
		_parent_0.__inherited(_parent_0, _class_0) -- 195
	end -- 195
	CanPress = _class_0 -- 195
	return _class_0 -- 200
end -- 200
