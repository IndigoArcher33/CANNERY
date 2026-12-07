-- [yue]: darkrp_modules\regurgitator\sh_regurgitator.yue
local noise = Material("models/props_lab/eyescanner_disp") -- 1
local Regurgitator -- 3
do -- 3
	local _class_0 -- 3
	local _parent_0 = ENTITY -- 3
	local _base_0 = { -- 3
		Base = "base_anim", -- 5
		Type = "anim", -- 6
		PrintName = "Regurgitator", -- 7
		Interesting = true, -- 9
		Spawnable = true, -- 10
		AdminSpawnable = true, -- 12
		Pocketable = false, -- 14
		Model = "models/props_silo/rocket_engine.mdl", -- 16
		ProgressPerSecond = 1, -- 17
		ProgressPerBiomass = 2, -- 18
		MaxFuel = 10, -- 19
		EmptyCan = "trash/fuel", -- 20
		FullCan = "fuel", -- 21
		EmptyBottle = "trash/bottle", -- 22
		FullBottle = "fuelbottle", -- 24
		SetupDataTables = function(self) -- 24
			self:NetworkVar("Float", "Progress") -- 25
			return self:NetworkVar("Int", "Fuel") -- 26
		end, -- 28
		Initialize = function(self) -- 28
			if CLIENT then -- 29
				return -- 29
			end -- 29
			self:SetUseType(SIMPLE_USE) -- 30
			self:SetModel(self.Model) -- 31
			self:PhysicsInit(SOLID_VPHYSICS) -- 32
			self:PhysWake() -- 33
			self:SetProgress(0) -- 34
			return self:SetFuel(0) -- 35
		end, -- 37
		IsFull = function(self) -- 37
			return self:GetFuel() >= self.MaxFuel -- 37
		end, -- 39
		AddProgress = function(self, amt) -- 39
			if self:IsFull() then -- 40
				return -- 40
			end -- 40
			local progress = self:GetProgress() + amt -- 41
			local made = 0 -- 42
			while progress >= 100 and (self:GetFuel() + made) < self.MaxFuel do -- 43
				progress = progress - 100 -- 44
				made = made + 1 -- 45
			end -- 45
			if made > 0 then -- 46
				self:SetFuel(self:GetFuel() + made) -- 47
				self:EmitSound("ambient/levels/canals/toxic_slime_sizzle1.wav") -- 48
			end -- 46
			if self:IsFull() then -- 49
				progress = 0 -- 49
			end -- 49
			return self:SetProgress(progress) -- 50
		end, -- 52
		UpdateLoop = function(self) -- 52
			if self:IsFull() then -- 53
				if self.loop then -- 54
					self:StopLoopingSound(self.loop) -- 55
					self.loop = nil -- 56
				end -- 54
			else -- 58
				self.loop = self.loop or self:StartLoopingSound("ambient/levels/citadel/datatransmission01_loop.wav") -- 58
			end -- 53
		end, -- 60
		Think = function(self) -- 60
			if CLIENT then -- 61
				return -- 61
			end -- 61
			self:AddProgress(self.ProgressPerSecond) -- 62
			self:UpdateLoop() -- 63
			self:NextThink(CurTime() + 1) -- 64
			return true -- 65
		end, -- 67
		OnRemove = function(self) -- 67
			if self.loop then -- 68
				return self:StopLoopingSound(self.loop) -- 68
			end -- 68
		end, -- 70
		IsEmptyBottle = function(self, what) -- 70
			local cls = what:GetClass() -- 71
			return cls == self.EmptyBottle or string.StartWith(cls, self.EmptyBottle .. "/") -- 72
		end, -- 74
		FillCan = function(self, can, result) -- 74
			if result == nil then -- 74
				result = self.FullCan -- 74
			end -- 74
			if can.Processed then -- 75
				return -- 75
			end -- 75
			if self:GetFuel() <= 0 then -- 76
				if (can.next_empty_notice or 0) > CurTime() then -- 77
					return -- 77
				end -- 77
				can.next_empty_notice = CurTime() + 2 -- 78
				local submitter = can:GetNWEntity("evilrp_submitter", NULL) -- 79
				if IsValid(submitter) and submitter:IsPlayer() then -- 80
					submitter:Notify("<c=200,0,0>The Regurgitator has nothing to give.") -- 80
				end -- 80
				return -- 81
			end -- 76
			can.Processed = true -- 82
			local submitter = can:GetNWEntity("evilrp_submitter", NULL) -- 83
			local pos, ang = can:GetPos(), can:GetAngles() -- 84
			local holding = IsValid(submitter) and submitter:IsPlayer() and can:IsPlayerHolding() -- 85
			can:Remove() -- 86
			local full = ents.Create(result) -- 87
			if not IsValid(full) then -- 88
				return -- 88
			end -- 88
			full:SetPos(pos) -- 90
			full:SetAngles(ang) -- 91
			full:Spawn() -- 92
			full:Activate() -- 93
			if IsValid(submitter) then -- 94
				full:SetNWEntity("evilrp_submitter", submitter) -- 94
			end -- 94
			if holding then -- 95
				submitter:PickupObject(full) -- 95
			end -- 95
			self:SetFuel(self:GetFuel() - 1) -- 96
			self:EmitSound("ambient/water/water_spray1.wav", 75, 80) -- 97
			if result == self.FullBottle then -- 98
				return full:EmitSound("physics/glass/glass_bottle_impact_hard" .. tostring(math.random(1, 3)) .. ".wav") -- 99
			else -- 101
				return full:EmitSound("physics/metal/metal_canister_impact_hard" .. tostring(math.random(1, 3)) .. ".wav") -- 101
			end -- 98
		end, -- 103
		Feed = function(self, what) -- 103
			if what.Processed then -- 104
				return -- 104
			end -- 104
			if not what.Precursor then -- 105
				return -- 105
			end -- 105
			local amt = what.Precursor.biomass -- 106
			if not amt then -- 107
				return -- 107
			end -- 107
			if isfunction(amt) then -- 108
				amt = amt(what) -- 108
			end -- 108
			if not (amt and amt > 0) then -- 109
				return -- 109
			end -- 109
			local submitter = what:GetNWEntity("evilrp_submitter", NULL) -- 110
			if not IsValid(submitter) then -- 111
				return -- 111
			end -- 111
			if self:IsFull() then -- 112
				if (what.next_full_notice or 0) > CurTime() then -- 113
					return -- 113
				end -- 113
				what.next_full_notice = CurTime() + 2 -- 114
				if submitter:IsPlayer() then -- 115
					submitter:Notify("<c=200,0,0>The Regurgitator is full. Drain it with a fluid container.") -- 115
				end -- 115
				return -- 116
			end -- 112
			what.Processed = true -- 117
			if what.Submitted then -- 118
				what:Submitted() -- 118
			end -- 118
			if what.SubmitSound then -- 119
				what:EmitSound(what.SubmitSound) -- 119
			end -- 119
			self:EmitSound("physics/flesh/flesh_bloody_break.wav", 75, math.random(70, 90)) -- 120
			self:AddProgress(amt * self.ProgressPerBiomass) -- 121
			return what:Remove() -- 122
		end, -- 124
		Touch = function(self, what) -- 124
			if not SERVER then -- 125
				return -- 125
			end -- 125
			if not IsValid(what) then -- 126
				return -- 126
			end -- 126
			if what:GetClass() == self.EmptyCan then -- 127
				return self:FillCan(what, self.FullCan) -- 128
			elseif self:IsEmptyBottle(what) then -- 129
				return self:FillCan(what, self.FullBottle) -- 130
			else -- 132
				return self:Feed(what) -- 132
			end -- 127
		end, -- 134
		Draw = function(self) -- 134
			self:DrawModel() -- 135
			return self:Render3D2D() -- 136
		end, -- 138
		HUDRender = function(self) -- 138
			local ct = { } -- 139
			ct[#ct + 1] = self.PrintName -- 140
			ct[#ct + 1] = { -- 142
				text = "It slowly digests filth into biofuel.\nIt's hungry.", -- 142
				font = "Spleen_Label_Small" -- 143
			} -- 141
			ct[#ct + 1] = { -- 146
				text = "Touch a fluid container to it to fill it.", -- 146
				font = "Spleen_Label_Small" -- 147
			} -- 145
			return ct -- 149
		end, -- 151
		Render3D2D = function(self) -- 151
			local dist_sqr = self:GetPos():DistToSqr(lp:GetPos()) -- 152
			if not (dist_sqr < 128 ^ 2) then -- 153
				return -- 153
			end -- 153
			local font = "Spleen_Label" -- 154
			local desp = lp:GetDespair() * 0.01 -- 155
			local ct = CurTime() -- 156
			local pos = self:GetPos() + (self:GetUp() * 80) + (self:GetForward() * 10) + (self:GetRight() * -70) -- 157
			local ang = self:GetAngles() -- 158
			ang:RotateAroundAxis(ang:Up(), -90) -- 160
			ang:RotateAroundAxis(ang:Forward(), 90) -- 161
			ang:RotateAroundAxis(ang:Right(), 90) -- 162
			cam.Start3D2D(pos, ang, 0.1) -- 164
			surface.SetMaterial(noise) -- 165
			surface.SetDrawColor(Color(255, 255, 255, 255)) -- 166
			surface.DrawTexturedRect(0, 0, 152, 38) -- 167
			local txt_obj = scribe.Parse("<stutter><rgb=1,1,30><wiggle=" .. tostring(8 * desp) .. "," .. tostring(10 * desp) .. "><f=" .. tostring(font) .. "><wave=" .. tostring(6 * desp) .. "," .. tostring(0.38 * desp) .. ",2><ol=2>" .. tostring(self.PrintName)) -- 168
			txt_obj:Draw(8, 6, 1, TEXT_ALIGN_LEFT) -- 169
			cam.End3D2D() -- 170
			pos = self:GetPos() + (self:GetUp() * 40) + (self:GetForward() * 8) + (self:GetRight() * -80) -- 172
			cam.Start3D2D(pos, ang, 0.1) -- 173
			local fuel = self:GetFuel() -- 174
			surface.SetDrawColor(0, 0, 0, 255) -- 175
			surface.DrawRect(0, 0, 152, 78) -- 176
			if self:IsFull() then -- 177
				local txt = "FULL" -- 178
				surface.SetDrawColor(150 + (100 * math.cos(ct * 4)), 0, 0, 255) -- 179
				surface.DrawRect(0, 0, 152, 78) -- 180
			else -- 182
				local progress = self:GetProgress() -- 182
				local txt = tostring(math.floor(progress)) .. "%" -- 183
				surface.SetDrawColor(90, 120 + (20 * math.cos(ct)), 20, 255) -- 184
				surface.DrawRect(0, 0, 152 * math.Clamp(progress / 100, 0, 1), 78) -- 185
			end -- 177
			return cam.End3D2D() -- 186
		end -- 3
	} -- 3
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 186
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 3
			_base_0[_key_0] = _val_0 -- 3
		end -- 3
	end -- 186
	if _base_0.__index == nil then -- 3
		_base_0.__index = _base_0 -- 3
	end -- 186
	setmetatable(_base_0, _parent_0.__base) -- 3
	_class_0 = setmetatable({ -- 3
		__init = function(self, ...) -- 3
			return _class_0.__parent.__init(self, ...) -- 3
		end, -- 3
		__base = _base_0, -- 3
		__name = "Regurgitator", -- 3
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
	Regurgitator = _class_0 -- 3
	return _class_0 -- 186
end -- 186
