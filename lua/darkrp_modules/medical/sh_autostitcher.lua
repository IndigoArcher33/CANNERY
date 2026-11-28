-- [yue]: darkrp_modules\medical\sh_autostitcher.yue
local cable = Material("cable/hydra") -- 1
local noise = Material("effects/tvscreen_noise001a") -- 2
local screen = Material("glass/glasswindow017a") -- 3
if SERVER then -- 7
	util.AddNetworkString("evilrp_autostitcher") -- 8
end -- 7
if CLIENT then -- 9
	net.Receive("evilrp_autostitcher", function(len) -- 10
		print("FUCK") -- 11
		AMBIENCE_COOLDOWN = CurTime() -- 12
	end) -- 10
end -- 9
local Autostitcher -- 14
do -- 14
	local _class_0 -- 14
	local _parent_0 = ENTITY -- 14
	local _base_0 = { -- 14
		Base = "base_anim", -- 16
		Type = "anim", -- 18
		PrintName = "Autostitcher", -- 19
		Category = "EvilRP: Devices", -- 20
		Spawnable = true, -- 21
		AdminSpawnable = true, -- 22
		Interesting = true, -- 24
		MaxCharges = 3, -- 26
		SetupDataTables = function(self) -- 26
			self:NetworkVar("Int", "Charges") -- 27
			return self:NetworkVar("Entity", "Patient") -- 28
		end, -- 30
		Initialize = function(self) -- 30
			if CLIENT then -- 31
				return -- 31
			end -- 31
			self:SetUseType(SIMPLE_USE) -- 32
			self:SetModel("models/props_combine/health_charger001.mdl") -- 33
			self:PhysicsInit(SOLID_VPHYSICS) -- 34
			self:PhysWake() -- 35
			return self:SetCharges(math.random(0, 1)) -- 36
		end, -- 38
		Think = function(self) -- 38
			if CLIENT then -- 39
				return -- 39
			end -- 39
			local patient = self:GetPatient() -- 41
			if IsValid(patient) then -- 42
				if (not patient:CanSee(self)) or patient:Health() >= patient:GetMaxHealth() then -- 43
					patient:SendChat("NOTICE", "You feel better but not much.") -- 44
					patient:SetNWEntity("evilrp_autostitcher", nil) -- 45
					self:SetPatient(nil) -- 46
					self:EmitSound("npc/turret_floor/die.wav", 75, 70) -- 47
					local ed = EffectData() -- 48
					local where = self:GetPos() + (self:GetForward() * 6) + (self:GetRight() * 2.4) -- 49
					ed:SetStart(where) -- 51
					ed:SetOrigin(where) -- 52
					ed:SetScale(2) -- 53
					util.Effect("StunstickImpact", ed, true, true) -- 54
					return -- 55
				end -- 43
				if not self.next_beep then -- 56
					self.next_beep = CurTime() + 5 -- 56
				end -- 56
				if CurTime() >= self.next_beep then -- 57
					self.next_beep = CurTime() + 5 -- 58
					self:EmitSound("items/medshot4.wav", 50, 50 + (50 * (patient:Health() / 100))) -- 59
					local ed = EffectData() -- 60
					local where = self:GetPos() + (self:GetForward() * 6) + (self:GetRight() * 2.4) + (self:GetUp() * -1) -- 61
					ed:SetStart(where) -- 63
					ed:SetOrigin(where) -- 64
					ed:SetScale(2) -- 65
					util.Effect("GunshipImpact", ed, true, true) -- 66
					local nh = math.min(patient:Health() + 3, patient:GetMaxHealth()) -- 67
					return patient:SetHealth(nh) -- 68
				end -- 57
			end -- 42
		end, -- 70
		CostFor = function(self, ply) -- 70
			local cost = 100 -- 71
			if ply:Team() == TEAM_SURGEON then -- 72
				cost = cost / 2 -- 72
			end -- 72
			return cost -- 73
		end, -- 75
		Use = function(self, ply) -- 75
			local korpsman = ply:Team() == TEAM_SURGEON -- 76
			local wep = ply:GetActiveWeapon() -- 77
			if korpsman then -- 78
				if wep and IsValid(wep) and wep.Medkit then -- 79
					if self:GetCharges() >= self.MaxCharges then -- 80
						self:EmitSound("items/medshotno1.wav") -- 81
						ply:Notify("<c=200,0,0>It can't hold any more charges.") -- 82
						net.Start("evilrp_frighten") -- 83
						net.Send(ply) -- 84
						return -- 85
					end -- 80
					local patient = self:GetPatient() -- 86
					if IsValid(patient) and patient == ply then -- 87
						local dmg = DamageInfo() -- 88
						dmg:SetAttacker(ply) -- 90
						dmg:SetDamage(15) -- 91
						dmg:SetInflictor(self) -- 92
						dmg:SetDamageType(DMG_SLASH) -- 93
						ply:TakeDamageInfo(dmg) -- 94
						ply:Notify("<c=200,0,0>Nice try, freak.") -- 95
						self:EmitSound("items/medshotno1.wav") -- 96
						net.Start("evilrp_frighten") -- 97
						net.Send(ply) -- 98
						return -- 99
					end -- 87
					ply:EmitSound("items/gift_drop.wav", 75, math.random(70, 90)) -- 101
					local dmg = DamageInfo() -- 102
					dmg:SetAttacker(ply) -- 104
					dmg:SetDamage(20) -- 105
					dmg:SetInflictor(self) -- 106
					dmg:SetDamageType(DMG_SLASH) -- 107
					ply:TakeDamageInfo(dmg) -- 108
					self:SetCharges(self:GetCharges() + 1) -- 109
					local reward = math.random(15, 30) -- 110
					ply:AddMoney(reward, compassion) -- 111
					return -- 112
				end -- 79
			end -- 78
			if self:GetCharges() <= 0 then -- 114
				ply:Notify("<c=200,0,0>No healing charges remain.") -- 116
				net.Start("evilrp_frighten") -- 117
				net.Send(ply) -- 118
				self:EmitSound("items/medshotno1.wav") -- 119
				return -- 120
			end -- 114
			local patient = self:GetPatient() -- 121
			if IsValid(patient) and patient == ply then -- 123
				return -- 123
			end -- 123
			local cost = self:CostFor(ply) -- 124
			if (ply:getDarkRPVar("money") or 0) < cost then -- 125
				ply:Notify("<c=200,0,0>It sucks to be poor. A healing trip costs $" .. tostring(cost) .. ".") -- 127
				net.Start("evilrp_frighten") -- 128
				net.Send(ply) -- 129
				self:EmitSound("items/medshotno1.wav") -- 130
				return -- 131
			end -- 125
			if IsValid(patient) and patient ~= ply then -- 132
				ply:Notify("<c=200,0,0>Wait your turn.") -- 134
				net.Start("evilrp_frighten") -- 135
				net.Send(ply) -- 136
				self:EmitSound("items/medshotno1.wav") -- 137
				return -- 138
			end -- 132
			self:SetCharges(self:GetCharges() - 1) -- 141
			self:SetPatient(ply) -- 142
			ply:SetNWEntity("evilrp_autostitcher", self) -- 143
			ply:AddMoney(-cost, "Masshiroi mezame") -- 144
			self:EmitSound("items/medshot4.wav") -- 145
			net.Start("evilrp_autostitcher") -- 146
			net.Send(ply) -- 147
			net.Start("evilrp_music_start") -- 148
			return net.Send(ply) -- 149
		end, -- 151
		Draw = function(self) -- 151
			self:DrawModel() -- 152
			local patient = self:GetPatient() -- 153
			if patient and IsValid(patient) then -- 154
				render.SetMaterial(cable) -- 155
				local pos_start = patient:EyePos() + (patient:GetForward() * 2) + (patient:GetUp() * -16) + (self:GetUp() * 1) -- 156
				local pos_end = self:GetPos() + (self:GetForward() * 6) + (self:GetRight() * 2.4) -- 157
				local ct = CurTime() -- 158
				return render.DrawBeam(pos_start, pos_end, 2 + (1 * math.cos(ct)), math.abs(12 * math.sin(ct * .3)), math.abs(10 * math.cos(ct * .2)), Color(255, 255, 255, 255)) -- 164
			end -- 154
		end, -- 166
		HUDRender = function(self) -- 166
			local ct = { } -- 167
			local patient = self:GetPatient() -- 168
			if lp == patient then -- 169
				ct[#ct + 1] = "Ohh YES!..." -- 170
			else -- 172
				ct[#ct + 1] = "Autostitcher" -- 172
				ct[#ct + 1] = "Charges: " .. tostring(self:GetCharges()) .. "/" .. tostring(self.MaxCharges) -- 173
				if lp:Team() == TEAM_SURGEON then -- 174
					ct[#ct + 1] = { -- 175
						text = "Use it with your L.R.D. equipped to recharge it.", -- 175
						font = "Spleen_Label_Small" -- 176
					} -- 175
				else -- 178
					ct[#ct + 1] = { -- 178
						text = "This will heal you for the low price of $" .. tostring(self:CostFor(lp)) .. ".", -- 178
						font = "Spleen_Label_Small" -- 179
					} -- 178
					if self:GetCharges() >= 0 then -- 180
						ct[#ct + 1] = { -- 181
							text = "...or rather, it would heal you if it weren't EMPTY.", -- 181
							font = "Spleen_Label_Small" -- 182
						} -- 181
					end -- 180
				end -- 174
			end -- 169
			return ct -- 183
		end -- 14
	} -- 14
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 183
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 14
			_base_0[_key_0] = _val_0 -- 14
		end -- 14
	end -- 183
	if _base_0.__index == nil then -- 14
		_base_0.__index = _base_0 -- 14
	end -- 183
	setmetatable(_base_0, _parent_0.__base) -- 14
	_class_0 = setmetatable({ -- 14
		__init = function(self, ...) -- 14
			return _class_0.__parent.__init(self, ...) -- 14
		end, -- 14
		__base = _base_0, -- 14
		__name = "Autostitcher", -- 14
		__parent = _parent_0 -- 14
	}, { -- 14
		__index = function(cls, name) -- 14
			local val = rawget(_base_0, name) -- 14
			if val == nil then -- 14
				local parent = rawget(cls, "__parent") -- 14
				if parent then -- 14
					return parent[name] -- 14
				end -- 14
			else -- 14
				return val -- 14
			end -- 14
		end, -- 14
		__call = function(cls, ...) -- 14
			local _self_0 = setmetatable({ }, _base_0) -- 14
			cls.__init(_self_0, ...) -- 14
			return _self_0 -- 14
		end -- 14
	}) -- 14
	_base_0.__class = _class_0 -- 14
	if _parent_0.__inherited then -- 14
		_parent_0.__inherited(_parent_0, _class_0) -- 14
	end -- 14
	Autostitcher = _class_0 -- 14
	return _class_0 -- 183
end -- 183
