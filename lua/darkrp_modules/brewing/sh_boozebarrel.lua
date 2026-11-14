-- [yue]: darkrp_modules\brewing\sh_boozebarrel.yue
local noise = Material("models/props_lab/eyescanner_disp") -- 1
local screen = Material("glass/glasswindow017a") -- 2
local Bbarrel -- 4
do -- 4
	local _class_0 -- 4
	local _parent_0 = ENTITY -- 4
	local _base_0 = { -- 4
		Base = "base_anim", -- 6
		Type = "anim", -- 7
		PrintName = "Booze Barrel", -- 8
		Interesting = true, -- 9
		Category = "EvilRP: Booze", -- 10
		Spawnable = true, -- 11
		AdminSpawnable = true, -- 13
		Pocketable = false, -- 15
		SetupDataTables = function(self) -- 15
			self:NetworkVar("String", "Producing") -- 16
			self:NetworkVar("Int", "ProductionStart") -- 17
			self:NetworkVar("Int", "ProductionEnd") -- 18
			self:NetworkVar("Int", "SoundLoop") -- 19
			self:NetworkVar("Int", "Hunger") -- 20
			self:NetworkVar("Int", "Precursor" .. tostring(name)) -- 21
			return self:NetworkVar("Entity", "Worker") -- 22
		end, -- 26
		Initialize = function(self) -- 26
			if CLIENT then -- 27
				return -- 27
			end -- 27
			self:SetUseType(SIMPLE_USE) -- 28
			self:SetModel("models/props_c17/oildrum001.mdl") -- 29
			self:PhysicsInit(SOLID_VPHYSICS) -- 30
			self:PhysWake() -- 31
			return self:SetHunger(0) -- 32
		end, -- 34
		Think = function(self) -- 34
			if CLIENT then -- 35
				return -- 35
			end -- 35
			local pend = self:GetProductionEnd() -- 36
			local ct = CurTime() -- 37
			local hunger = self:GetHunger() -- 38
			if pend > 0 and ct >= pend then -- 39
				local prod = scripted_ents.Get(self:GetProducing()).Brewing -- 40
				self:SetHunger(math.min(0, hunger + (prod.hunger or prod.time))) -- 41
				self:SetHunger(math.min(100, hunger + (prod.hunger or prod.time))) -- 42
				self:EmitSound("buttons/lever6.wav") -- 43
				self:StopLoopingSound(self:GetSoundLoop()) -- 44
				local worker = self:GetWorker() -- 45
				if worker and IsValid(worker) then -- 46
					local start = self:GetPos() -- 47
					local endpos = start + (self:GetUp() * 128) + (self:GetForward() * 24) -- 48
					local tr = util.TraceLine({ -- 50
						start = start, -- 50
						endpos = endpos, -- 51
						filter = self, -- 52
						mask = MASK_NPCWORLDSTATIC -- 53
					}) -- 49
					if self:GetHunger() < 0 then -- 55
						local ply = worker -- 56
						ply:TakeDamage(math.random(6, 12)) -- 57
						ply:Notify("<c=250,0,0>The YEAST spores you inhaled attack your insides..") -- 58
						net.Start("evilrp_jumpscare") -- 59
						net.Send(ply) -- 60
						prod.result = nil -- 61
						self:SetWorker(nil) -- 62
						self:SetHunger(0) -- 63
					end -- 55
					if prod.result then -- 64
						local sp = ents.Create(prod.result) -- 65
						sp:SetPos(tr.HitPos - (self:GetUp() * 86) - (self:GetForward() * 38) - (self:GetRight() * 8)) -- 67
						sp:Spawn() -- 68
						sp:Activate() -- 69
					end -- 64
					self:SetWorker(nil) -- 70
				end -- 46
				self:SetProducing("") -- 71
				self:SetProductionStart(0) -- 72
				return self:SetProductionEnd(0) -- 73
			end -- 39
		end, -- 76
		Touch = function(self, what) -- 76
			if SERVER then -- 77
				if self:GetProductionEnd() > 0 then -- 78
					return -- 78
				end -- 78
				if not what.Brewing then -- 79
					return -- 79
				end -- 79
				local prod = what.Brewing -- 80
				local submitter = what:GetNWEntity("evilrp_submitter") -- 81
				if not (submitter and IsValid(submitter)) then -- 82
					return -- 82
				end -- 82
				if what.Processed then -- 83
					return -- 83
				end -- 83
				what.Processed = true -- 84
				if what.Submitted then -- 85
					what:Submitted() -- 85
				end -- 85
				if what.SubmitSound then -- 86
					what:EmitSound(what.SubmitSound) -- 86
				end -- 86
				self:SetProducing(what:GetClass()) -- 87
				local ct = CurTime() -- 88
				self:SetProductionStart(ct) -- 89
				local wait = prod.time * (3 - (self:GetHunger() / 100)) -- 90
				self:SetProductionEnd(ct + wait) -- 91
				self:SetWorker(submitter) -- 92
				self:EmitSound("npc/antlion_guard/antlion_guard_shellcrack1.wav") -- 93
				self:SetSoundLoop(self:StartLoopingSound("ambient/weather/water_run1.wav")) -- 94
				local ed = EffectData() -- 95
				ed:SetStart(self:GetPos()) -- 97
				ed:SetOrigin(self:GetPos()) -- 98
				ed:SetScale(2) -- 99
				util.Effect("StunstickImpact", ed, true, rue) -- 100
				return what:Remove() -- 101
			end -- 77
		end, -- 103
		HUDRender = function(self) -- 103
			local ct = { } -- 104
			ct[#ct + 1] = self.PrintName -- 105
			ct[#ct + 1] = { -- 107
				text = "A barrel infected with some sentient yeast, you definitely inhaled their spores.\n they'll make booze for you, if you provide them with some tasty sugar.", -- 107
				font = "Spleen_Label_Small" -- 108
			} -- 106
			local hunger = self:GetHunger() -- 110
			ct[#ct + 1] = { -- 112
				text = "our stomach is " .. tostring(hunger) .. "% filled.", -- 112
				font = "Spleen_Label_Small" -- 113
			} -- 111
			return ct -- 115
		end -- 4
	} -- 4
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 115
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 4
			_base_0[_key_0] = _val_0 -- 4
		end -- 4
	end -- 115
	if _base_0.__index == nil then -- 4
		_base_0.__index = _base_0 -- 4
	end -- 115
	setmetatable(_base_0, _parent_0.__base) -- 4
	_class_0 = setmetatable({ -- 4
		__init = function(self, ...) -- 4
			return _class_0.__parent.__init(self, ...) -- 4
		end, -- 4
		__base = _base_0, -- 4
		__name = "Bbarrel", -- 4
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
	Bbarrel = _class_0 -- 4
	return _class_0 -- 115
end -- 115
