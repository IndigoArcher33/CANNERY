-- [yue]: darkrp_modules\cannery\sh_grinder.yue
local corpse_yield = { -- 2
	4, -- 2
	3, -- 2
	1, -- 2
	0 -- 2
} -- 2
local corpse_mince -- 4
corpse_mince = function(rag) -- 4
	return { -- 5
		name = "Corpse", -- 5
		result = "item/food/mysterymeat", -- 6
		amount = corpse_yield[rag:GetNWInt("decomp_stage", 1)] or 0, -- 7
		grinds = 20 -- 8
	} -- 9
end -- 4
local Grinder -- 11
do -- 11
	local _class_0 -- 11
	local _parent_0 = ENTITY -- 11
	local _base_0 = { -- 11
		Base = "base_anim", -- 13
		Type = "anim", -- 14
		PrintName = "Grinder", -- 15
		Interesting = true, -- 17
		Spawnable = true, -- 18
		AdminSpawnable = true, -- 20
		Pocketable = false, -- 22
		GrindCooldown = 0.12, -- 24
		SetupDataTables = function(self) -- 24
			self:NetworkVar("String", "Producing") -- 25
			self:NetworkVar("Int", "Grinds") -- 26
			self:NetworkVar("Int", "GrindsRequired") -- 27
			return self:NetworkVar("Entity", "Worker") -- 28
		end, -- 30
		Initialize = function(self) -- 30
			if CLIENT then -- 31
				return -- 31
			end -- 31
			self:SetUseType(SIMPLE_USE) -- 32
			self:SetModel("models/props_c17/grinderclamp01a.mdl") -- 33
			self:PhysicsInit(SOLID_VPHYSICS) -- 34
			self:PhysWake() -- 35
			self.NextGrind = 0 -- 36
		end, -- 38
		Use = function(self, ply) -- 38
			if not SERVER then -- 39
				return -- 39
			end -- 39
			if not (IsValid(ply) and ply:IsPlayer()) then -- 40
				return -- 40
			end -- 40
			if self:GetProducing() == "" then -- 41
				return -- 41
			end -- 41
			local ct = CurTime() -- 42
			if ct < self.NextGrind then -- 43
				return -- 43
			end -- 43
			self.NextGrind = ct + self.GrindCooldown -- 44
			local grinds = self:GetGrinds() + 1 -- 45
			self:SetGrinds(grinds) -- 46
			self:EmitSound("physics/flesh/flesh_squishy_impact_hard" .. tostring(math.random(1, 4)) .. ".wav", 70, math.random(85, 115)) -- 47
			local ed = EffectData() -- 48
			ed:SetStart(self:GetPos()) -- 50
			ed:SetOrigin(self:GetPos() + self:GetUp() * 8) -- 51
			ed:SetScale(1) -- 52
			util.Effect("blood_advisor_puncture", ed, true, true) -- 53
			if grinds >= self:GetGrindsRequired() then -- 54
				return self:FinishGrind(ply) -- 54
			end -- 54
		end, -- 56
		FinishGrind = function(self, ply) -- 56
			local mince = self.CurrentMince -- 57
			if not mince then -- 58
				local prod = scripted_ents.Get(self:GetProducing()) -- 59
				mince = prod and prod.Mince -- 60
			end -- 58
			self.CurrentMince = nil -- 61
			self:StopSound("plats/crane/vertical_start.wav") -- 62
			self:EmitSound("plats/crane/vertical_stop.wav") -- 63
			if mince and mince.result then -- 64
				local start = self:GetPos() -- 65
				local endpos = start + (self:GetUp() * 128) + (self:GetForward() * 24) -- 66
				local tr = util.TraceLine({ -- 68
					start = start, -- 68
					endpos = endpos, -- 69
					filter = self, -- 70
					mask = MASK_NPCWORLDSTATIC -- 71
				}) -- 67
				local pos = tr.HitPos - (self:GetUp() * 86) - (self:GetForward() * 38) - (self:GetRight() * 8) -- 73
				for i = 1, (mince.amount or 1) do -- 74
					local sp = ents.Create(mince.result) -- 75
					if IsValid(sp) then -- 76
						sp:SetPos(pos + (self:GetUp() * 6 * (i - 1))) -- 79
						sp:Spawn() -- 80
						sp:Activate() -- 81
					end -- 76
				end -- 81
			end -- 64
			self:SetProducing("") -- 82
			self:SetGrinds(0) -- 83
			self:SetGrindsRequired(0) -- 84
			return self:SetWorker(nil) -- 85
		end, -- 87
		Touch = function(self, what) -- 87
			if not SERVER then -- 88
				return -- 88
			end -- 88
			if self:GetProducing() ~= "" then -- 89
				return -- 89
			end -- 89
			local mince = what.Mince -- 90
			if not mince and what:GetClass() == "prop_ragdoll" and what:GetNWBool("corpse") then -- 91
				mince = corpse_mince(what) -- 92
			end -- 91
			if not mince then -- 93
				return -- 93
			end -- 93
			if what.Processed then -- 94
				return -- 94
			end -- 94
			local submitter = what:GetNWEntity("evilrp_submitter") -- 95
			if not (submitter and IsValid(submitter)) then -- 96
				return -- 96
			end -- 96
			what.Processed = true -- 97
			if what.Submitted then -- 98
				what:Submitted() -- 98
			end -- 98
			if what.SubmitSound then -- 99
				what:EmitSound(what.SubmitSound) -- 99
			end -- 99
			self.CurrentMince = mince -- 100
			self:SetProducing(mince.name or what:GetClass()) -- 101
			self:SetGrinds(0) -- 102
			self:SetGrindsRequired(math.max(1, mince.grinds or 10)) -- 103
			self:SetWorker(submitter) -- 104
			self:EmitSound("plats/crane/vertical_start.wav") -- 105
			return what:Remove() -- 106
		end, -- 108
		OnRemove = function(self) -- 108
			return self:StopSound("plats/crane/vertical_start.wav") -- 109
		end, -- 111
		Draw = function(self) -- 111
			return self:DrawModel() -- 112
		end, -- 114
		HUDRender = function(self) -- 114
			local ct = { } -- 115
			ct[#ct + 1] = self.PrintName -- 116
			local producing = self:GetProducing() -- 117
			if producing ~= "" then -- 118
				local etab = scripted_ents.Get(producing) -- 119
				local name = (etab and etab.PrintName) or producing -- 120
				local req = math.max(1, self:GetGrindsRequired()) -- 121
				local frac = math.Clamp(self:GetGrinds() / req, 0, 1) -- 122
				local filled = math.floor(frac * 20) -- 123
				ct[#ct + 1] = { -- 125
					text = "Grinding: " .. tostring(name), -- 125
					font = "Spleen_Label_Small" -- 126
				} -- 124
				ct[#ct + 1] = { -- 129
					text = "[" .. tostring(string.rep("#", filled)) .. tostring(string.rep("-", 20 - filled)) .. "] " .. tostring(math.floor(frac * 100)) .. "%", -- 129
					font = "Spleen_Label_Small" -- 130
				} -- 128
				ct[#ct + 1] = { -- 133
					text = "Keep pressing E to grind it.", -- 133
					font = "Spleen_Label_Small" -- 134
				} -- 132
			else -- 137
				ct[#ct + 1] = { -- 138
					text = "Certain items can be minced into more useful things with this.", -- 138
					font = "Spleen_Label_Small" -- 139
				} -- 137
				ct[#ct + 1] = { -- 142
					text = "Put something in, then keep pressing E to grind it.", -- 142
					font = "Spleen_Label_Small" -- 143
				} -- 141
			end -- 118
			return ct -- 145
		end -- 11
	} -- 11
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 145
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 11
			_base_0[_key_0] = _val_0 -- 11
		end -- 11
	end -- 145
	if _base_0.__index == nil then -- 11
		_base_0.__index = _base_0 -- 11
	end -- 145
	setmetatable(_base_0, _parent_0.__base) -- 11
	_class_0 = setmetatable({ -- 11
		__init = function(self, ...) -- 11
			return _class_0.__parent.__init(self, ...) -- 11
		end, -- 11
		__base = _base_0, -- 11
		__name = "Grinder", -- 11
		__parent = _parent_0 -- 11
	}, { -- 11
		__index = function(cls, name) -- 11
			local val = rawget(_base_0, name) -- 11
			if val == nil then -- 11
				local parent = rawget(cls, "__parent") -- 11
				if parent then -- 11
					return parent[name] -- 11
				end -- 11
			else -- 11
				return val -- 11
			end -- 11
		end, -- 11
		__call = function(cls, ...) -- 11
			local _self_0 = setmetatable({ }, _base_0) -- 11
			cls.__init(_self_0, ...) -- 11
			return _self_0 -- 11
		end -- 11
	}) -- 11
	_base_0.__class = _class_0 -- 11
	if _parent_0.__inherited then -- 11
		_parent_0.__inherited(_parent_0, _class_0) -- 11
	end -- 11
	Grinder = _class_0 -- 11
	return _class_0 -- 145
end -- 145
