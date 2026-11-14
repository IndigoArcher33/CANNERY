-- [yue]: darkrp_modules\cannery\sh_grinder.yue
local Grinder -- 1
do -- 1
	local _class_0 -- 1
	local _parent_0 = ENTITY -- 1
	local _base_0 = { -- 1
		Base = "base_anim", -- 3
		Type = "anim", -- 4
		PrintName = "Grinder", -- 5
		Interesting = true, -- 7
		Spawnable = true, -- 8
		AdminSpawnable = true, -- 10
		Pocketable = false, -- 12
		GrindCooldown = 0.12, -- 14
		SetupDataTables = function(self) -- 14
			self:NetworkVar("String", "Producing") -- 15
			self:NetworkVar("Int", "Grinds") -- 16
			self:NetworkVar("Int", "GrindsRequired") -- 17
			return self:NetworkVar("Entity", "Worker") -- 18
		end, -- 20
		Initialize = function(self) -- 20
			if CLIENT then -- 21
				return -- 21
			end -- 21
			self:SetUseType(SIMPLE_USE) -- 22
			self:SetModel("models/props_c17/grinderclamp01a.mdl") -- 23
			self:PhysicsInit(SOLID_VPHYSICS) -- 24
			self:PhysWake() -- 25
			self.NextGrind = 0 -- 26
		end, -- 28
		Use = function(self, ply) -- 28
			if not SERVER then -- 29
				return -- 29
			end -- 29
			if not (IsValid(ply) and ply:IsPlayer()) then -- 30
				return -- 30
			end -- 30
			if self:GetProducing() == "" then -- 31
				return -- 31
			end -- 31
			local ct = CurTime() -- 32
			if ct < self.NextGrind then -- 33
				return -- 33
			end -- 33
			self.NextGrind = ct + self.GrindCooldown -- 34
			local grinds = self:GetGrinds() + 1 -- 35
			self:SetGrinds(grinds) -- 36
			self:EmitSound("physics/flesh/flesh_squishy_impact_hard" .. tostring(math.random(1, 4)) .. ".wav", 70, math.random(85, 115)) -- 37
			local ed = EffectData() -- 38
			ed:SetStart(self:GetPos()) -- 40
			ed:SetOrigin(self:GetPos() + self:GetUp() * 8) -- 41
			ed:SetScale(1) -- 42
			util.Effect("StunstickImpact", ed, true, true) -- 43
			if grinds >= self:GetGrindsRequired() then -- 44
				return self:FinishGrind(ply) -- 44
			end -- 44
		end, -- 46
		FinishGrind = function(self, ply) -- 46
			local prod = scripted_ents.Get(self:GetProducing()) -- 47
			local mince = prod and prod.Mince -- 48
			self:StopSound("plats/crane/vertical_start.wav") -- 49
			self:EmitSound("plats/crane/vertical_stop.wav") -- 50
			if mince and mince.result then -- 51
				local start = self:GetPos() -- 52
				local endpos = start + (self:GetUp() * 128) + (self:GetForward() * 24) -- 53
				local tr = util.TraceLine({ -- 55
					start = start, -- 55
					endpos = endpos, -- 56
					filter = self, -- 57
					mask = MASK_NPCWORLDSTATIC -- 58
				}) -- 54
				local sp = ents.Create(mince.result) -- 60
				if IsValid(sp) then -- 61
					sp:SetPos(tr.HitPos - (self:GetUp() * 86) - (self:GetForward() * 38) - (self:GetRight() * 8)) -- 63
					sp:Spawn() -- 64
					sp:Activate() -- 65
				end -- 61
			end -- 51
			self:SetProducing("") -- 66
			self:SetGrinds(0) -- 67
			self:SetGrindsRequired(0) -- 68
			return self:SetWorker(nil) -- 69
		end, -- 71
		Touch = function(self, what) -- 71
			if not SERVER then -- 72
				return -- 72
			end -- 72
			if self:GetProducing() ~= "" then -- 73
				return -- 73
			end -- 73
			if not what.Mince then -- 74
				return -- 74
			end -- 74
			if what.Processed then -- 75
				return -- 75
			end -- 75
			local submitter = what:GetNWEntity("evilrp_submitter") -- 76
			if not (submitter and IsValid(submitter)) then -- 77
				return -- 77
			end -- 77
			what.Processed = true -- 78
			if what.Submitted then -- 79
				what:Submitted() -- 79
			end -- 79
			if what.SubmitSound then -- 80
				what:EmitSound(what.SubmitSound) -- 80
			end -- 80
			self:SetProducing(what:GetClass()) -- 81
			self:SetGrinds(0) -- 82
			self:SetGrindsRequired(math.max(1, what.Mince.grinds or 10)) -- 83
			self:SetWorker(submitter) -- 84
			self:EmitSound("plats/crane/vertical_start.wav") -- 85
			return what:Remove() -- 86
		end, -- 88
		OnRemove = function(self) -- 88
			return self:StopSound("plats/crane/vertical_start.wav") -- 89
		end, -- 91
		Draw = function(self) -- 91
			return self:DrawModel() -- 92
		end, -- 94
		HUDRender = function(self) -- 94
			local ct = { } -- 95
			ct[#ct + 1] = self.PrintName -- 96
			local producing = self:GetProducing() -- 97
			if producing ~= "" then -- 98
				local etab = scripted_ents.Get(producing) -- 99
				local name = (etab and etab.PrintName) or producing -- 100
				local req = math.max(1, self:GetGrindsRequired()) -- 101
				local frac = math.Clamp(self:GetGrinds() / req, 0, 1) -- 102
				local filled = math.floor(frac * 20) -- 103
				ct[#ct + 1] = { -- 105
					text = "Grinding: " .. tostring(name), -- 105
					font = "Spleen_Label_Small" -- 106
				} -- 104
				ct[#ct + 1] = { -- 109
					text = "[" .. tostring(string.rep("#", filled)) .. tostring(string.rep("-", 20 - filled)) .. "] " .. tostring(math.floor(frac * 100)) .. "%", -- 109
					font = "Spleen_Label_Small" -- 110
				} -- 108
				ct[#ct + 1] = { -- 113
					text = "Keep pressing E to grind it.", -- 113
					font = "Spleen_Label_Small" -- 114
				} -- 112
			else -- 117
				ct[#ct + 1] = { -- 118
					text = "Certain items can be minced into more useful things with this.", -- 118
					font = "Spleen_Label_Small" -- 119
				} -- 117
				ct[#ct + 1] = { -- 122
					text = "Put something in, then keep pressing E to grind it.", -- 122
					font = "Spleen_Label_Small" -- 123
				} -- 121
			end -- 98
			return ct -- 125
		end -- 1
	} -- 1
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 125
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 1
			_base_0[_key_0] = _val_0 -- 1
		end -- 1
	end -- 125
	if _base_0.__index == nil then -- 1
		_base_0.__index = _base_0 -- 1
	end -- 125
	setmetatable(_base_0, _parent_0.__base) -- 1
	_class_0 = setmetatable({ -- 1
		__init = function(self, ...) -- 1
			return _class_0.__parent.__init(self, ...) -- 1
		end, -- 1
		__base = _base_0, -- 1
		__name = "Grinder", -- 1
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
	Grinder = _class_0 -- 1
	return _class_0 -- 125
end -- 125
