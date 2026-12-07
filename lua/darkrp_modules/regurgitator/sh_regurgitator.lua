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
				if IsValid(submitter) and submitter:IsPlayer() then -- 100
					CRIMES.misappropriation:CommittedBy(submitter) -- 100
				end -- 100
				return full:EmitSound("physics/glass/glass_bottle_impact_hard" .. tostring(math.random(1, 3)) .. ".wav") -- 101
			else -- 103
				return full:EmitSound("physics/metal/metal_canister_impact_hard" .. tostring(math.random(1, 3)) .. ".wav") -- 103
			end -- 98
		end, -- 105
		Feed = function(self, what) -- 105
			if what.Processed then -- 106
				return -- 106
			end -- 106
			if not what.Precursor then -- 107
				return -- 107
			end -- 107
			local amt = what.Precursor.biomass -- 108
			if not amt then -- 109
				return -- 109
			end -- 109
			if isfunction(amt) then -- 110
				amt = amt(what) -- 110
			end -- 110
			if not (amt and amt > 0) then -- 111
				return -- 111
			end -- 111
			local submitter = what:GetNWEntity("evilrp_submitter", NULL) -- 112
			if not IsValid(submitter) then -- 113
				return -- 113
			end -- 113
			if self:IsFull() then -- 114
				if (what.next_full_notice or 0) > CurTime() then -- 115
					return -- 115
				end -- 115
				what.next_full_notice = CurTime() + 2 -- 116
				if submitter:IsPlayer() then -- 117
					submitter:Notify("<c=200,0,0>The Regurgitator is full. Drain it with a fluid container.") -- 117
				end -- 117
				return -- 118
			end -- 114
			what.Processed = true -- 119
			if what.Submitted then -- 120
				what:Submitted() -- 120
			end -- 120
			if what.SubmitSound then -- 121
				what:EmitSound(what.SubmitSound) -- 121
			end -- 121
			self:EmitSound("physics/flesh/flesh_bloody_break.wav", 75, math.random(70, 90)) -- 122
			self:AddProgress(amt * self.ProgressPerBiomass) -- 123
			return what:Remove() -- 124
		end, -- 126
		Touch = function(self, what) -- 126
			if not SERVER then -- 127
				return -- 127
			end -- 127
			if not IsValid(what) then -- 128
				return -- 128
			end -- 128
			if what:GetClass() == self.EmptyCan then -- 129
				return self:FillCan(what, self.FullCan) -- 130
			elseif self:IsEmptyBottle(what) then -- 131
				return self:FillCan(what, self.FullBottle) -- 132
			else -- 134
				return self:Feed(what) -- 134
			end -- 129
		end, -- 136
		Draw = function(self) -- 136
			self:DrawModel() -- 137
			return self:Render3D2D() -- 138
		end, -- 140
		HUDRender = function(self) -- 140
			local ct = { } -- 141
			ct[#ct + 1] = self.PrintName -- 142
			ct[#ct + 1] = { -- 144
				text = "It slowly digests filth into biofuel.\nIt's hungry.", -- 144
				font = "Spleen_Label_Small" -- 145
			} -- 143
			ct[#ct + 1] = { -- 148
				text = "Touch a fluid container to it to fill it.", -- 148
				font = "Spleen_Label_Small" -- 149
			} -- 147
			return ct -- 151
		end, -- 153
		Render3D2D = function(self) -- 153
			local dist_sqr = self:GetPos():DistToSqr(lp:GetPos()) -- 154
			if not (dist_sqr < 128 ^ 2) then -- 155
				return -- 155
			end -- 155
			local font = "Spleen_Label" -- 156
			local desp = lp:GetDespair() * 0.01 -- 157
			local ct = CurTime() -- 158
			local pos = self:GetPos() + (self:GetUp() * 80) + (self:GetForward() * 10) + (self:GetRight() * -70) -- 159
			local ang = self:GetAngles() -- 160
			ang:RotateAroundAxis(ang:Up(), -90) -- 162
			ang:RotateAroundAxis(ang:Forward(), 90) -- 163
			ang:RotateAroundAxis(ang:Right(), 90) -- 164
			cam.Start3D2D(pos, ang, 0.1) -- 166
			surface.SetMaterial(noise) -- 167
			surface.SetDrawColor(Color(255, 255, 255, 255)) -- 168
			surface.DrawTexturedRect(0, 0, 152, 38) -- 169
			local txt_obj = scribe.Parse("<stutter><rgb=1,1,30><wiggle=" .. tostring(8 * desp) .. "," .. tostring(10 * desp) .. "><f=" .. tostring(font) .. "><wave=" .. tostring(6 * desp) .. "," .. tostring(0.38 * desp) .. ",2><ol=2>" .. tostring(self.PrintName)) -- 170
			txt_obj:Draw(8, 6, 1, TEXT_ALIGN_LEFT) -- 171
			cam.End3D2D() -- 172
			pos = self:GetPos() + (self:GetUp() * 40) + (self:GetForward() * 8) + (self:GetRight() * -80) -- 174
			cam.Start3D2D(pos, ang, 0.1) -- 175
			local fuel = self:GetFuel() -- 176
			surface.SetDrawColor(0, 0, 0, 255) -- 177
			surface.DrawRect(0, 0, 152, 78) -- 178
			if self:IsFull() then -- 179
				local txt = "FULL" -- 180
				surface.SetDrawColor(150 + (100 * math.cos(ct * 4)), 0, 0, 255) -- 181
				surface.DrawRect(0, 0, 152, 78) -- 182
			else -- 184
				local progress = self:GetProgress() -- 184
				local txt = tostring(math.floor(progress)) .. "%" -- 185
				surface.SetDrawColor(90, 120 + (20 * math.cos(ct)), 20, 255) -- 186
				surface.DrawRect(0, 0, 152 * math.Clamp(progress / 100, 0, 1), 78) -- 187
			end -- 179
			return cam.End3D2D() -- 188
		end -- 3
	} -- 3
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 188
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 3
			_base_0[_key_0] = _val_0 -- 3
		end -- 3
	end -- 188
	if _base_0.__index == nil then -- 3
		_base_0.__index = _base_0 -- 3
	end -- 188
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
	return _class_0 -- 188
end -- 188
