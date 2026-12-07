-- [yue]: darkrp_modules\airexchange\sh_airexchange.yue
local AIR_TOXIC_INTERVAL = 60 -- 2
local AIR_TOXIC_DAMAGE = 10 -- 3
local AIR_FOG_RAMP = 10 -- 4
local AIR_FOG_COLOR = Color(22, 26, 20) -- 5
local AIR_FOG_END = 250 -- 6
local AIR_FOG_DENSITY = 0.97 -- 7
AirExchangeBroken = function() -- 10
	return GetGlobalBool("evilrp_air_broken", false) -- 10
end -- 10
local AirExchange -- 12
do -- 12
	local _class_0 -- 12
	local _parent_0 = ENTITY -- 12
	local _base_0 = { -- 12
		Base = "base_anim", -- 15
		Type = "anim", -- 16
		PrintName = "Air Exchange", -- 17
		Category = "EvilRP: Devices", -- 18
		Spawnable = true, -- 19
		AdminSpawnable = true, -- 20
		Interesting = true, -- 21
		Pocketable = false, -- 23
		Model = "models/props/cs_assault/acunit01.mdl", -- 24
		LoopSound = "ambient/machines/city_ventpump_loop1.wav", -- 26
		MaxHealth = 200, -- 27
		FirebombDamage = 75, -- 28
		FirebombRadius = 128, -- 31
		RepairCost = { -- 32
			tech = 5, -- 32
			refined = 5 -- 33
		}, -- 35
		SetupDataTables = function(self) -- 35
			self:NetworkVar("Bool", "Broken") -- 36
			self:NetworkVar("Int", "SoundLoop") -- 37
			self:NetworkVar("Int", "RepairTech") -- 38
			self:NetworkVar("Int", "RepairRefined") -- 39
			return self:NetworkVar("Int", "HP") -- 40
		end, -- 42
		Initialize = function(self) -- 42
			if CLIENT then -- 43
				return -- 43
			end -- 43
			self:SetUseType(SIMPLE_USE) -- 44
			self:SetModel(self.Model) -- 45
			self:PhysicsInit(SOLID_VPHYSICS) -- 46
			self:SetMoveType(MOVETYPE_NONE) -- 47
			local phys = self:GetPhysicsObject() -- 48
			if IsValid(phys) then -- 49
				phys:EnableMotion(false) -- 49
			end -- 49
			return self:TurnOn() -- 50
		end, -- 52
		OnRemove = function(self) -- 52
			if CLIENT then -- 53
				return -- 53
			end -- 53
			self:StopLoop() -- 54
			return timer.Simple(0, function() -- 55
				return AirExchange.UpdateGlobal() -- 55
			end) -- 55
		end, -- 57
		StartLoop = function(self) -- 57
			if self:GetSoundLoop() > 0 then -- 58
				return -- 58
			end -- 58
			return self:SetSoundLoop(self:StartLoopingSound(self.LoopSound)) -- 59
		end, -- 61
		StopLoop = function(self) -- 61
			local loop = self:GetSoundLoop() -- 62
			if not (loop > 0) then -- 63
				return -- 63
			end -- 63
			self:StopLoopingSound(loop) -- 64
			return self:SetSoundLoop(0) -- 65
		end, -- 67
		TurnOn = function(self) -- 67
			self:SetBroken(false) -- 68
			self:SetHP(self.MaxHealth) -- 69
			self:SetRepairTech(0) -- 70
			self:SetRepairRefined(0) -- 71
			self:StartLoop() -- 72
			return AirExchange.UpdateGlobal() -- 73
		end, -- 75
		Break = function(self, attacker) -- 75
			if self:GetBroken() then -- 76
				return -- 76
			end -- 76
			self:SetBroken(true) -- 77
			self:SetHP(0) -- 78
			self:StopLoop() -- 79
			self:EmitSound("ambient/machines/thumper_shutdown1.wav", 90) -- 80
			self:EmitSound("ambient/explosions/explode_7.wav", 80) -- 81
			do -- 82
				local ed = EffectData() -- 82
				ed:SetOrigin(self:WorldSpaceCenter()) -- 83
				ed:SetMagnitude(4) -- 84
				ed:SetScale(2) -- 85
				ed:SetRadius(8) -- 86
				util.Effect("Sparks", ed, true, true) -- 87
			end -- 82
			local _list_0 = player.GetAll() -- 88
			for _index_0 = 1, #_list_0 do -- 88
				local ply = _list_0[_index_0] -- 88
				ply:Notify("<c=200,0,0>The air exchange has failed. The air grows thick.") -- 89
			end -- 89
			AirExchange.UpdateGlobal() -- 90
			return hook.Run("EvilRP_AirExchangeBroken", self, attacker) -- 91
		end, -- 93
		Repair = function(self, ply) -- 93
			self:EmitSound("buttons/lever7.wav") -- 94
			self:EmitSound("ambient/machines/thumper_startup1.wav", 90) -- 95
			self:TurnOn() -- 96
			local _list_0 = player.GetAll() -- 97
			for _index_0 = 1, #_list_0 do -- 97
				local p = _list_0[_index_0] -- 97
				p:Notify("<c=0,200,0>The air exchange is running again.") -- 98
			end -- 98
			return hook.Run("EvilRP_AirExchangeRepaired", self, ply) -- 99
		end, -- 102
		OnTakeDamage = function(self, dmg) -- 102
			if self:GetBroken() then -- 103
				return -- 103
			end -- 103
			local attacker = dmg:GetAttacker() -- 105
			if IsValid(attacker) and attacker:IsPlayer() and not (attacker:Wanted() and attacker:WantedLength() >= CRIMES.destruction.duration) then -- 106
				CRIMES.destruction:CommittedBy(attacker, self) -- 107
			end -- 106
			local inflictor = dmg:GetInflictor() -- 108
			local from_bottle = IsValid(inflictor) and inflictor:GetClass() == "fuelbottle" -- 109
			if not (from_bottle or dmg:IsDamageType(DMG_BURN)) then -- 110
				return -- 110
			end -- 110
			self:SetHP(math.max(0, self:GetHP() - math.ceil(dmg:GetDamage()))) -- 111
			self:EmitSound("physics/metal/metal_box_impact_hard" .. tostring(math.random(1, 3)) .. ".wav") -- 112
			if self:GetHP() <= 0 then -- 113
				return self:Break(dmg:GetAttacker()) -- 113
			end -- 113
		end, -- 115
		Touch = function(self, what) -- 115
			if not SERVER then -- 116
				return -- 116
			end -- 116
			if not self:GetBroken() then -- 117
				return -- 117
			end -- 117
			if not what.Precursor then -- 118
				return -- 118
			end -- 118
			if what.Processed then -- 119
				return -- 119
			end -- 119
			local submitter = what:GetNWEntity("evilrp_submitter") -- 120
			if not IsValid(submitter) then -- 121
				return -- 121
			end -- 121
			for key, need in pairs(self.RepairCost) do -- 122
				local _continue_0 = false -- 123
				repeat -- 123
					local amt = what.Precursor[key] -- 123
					if not amt then -- 124
						_continue_0 = true -- 124
						break -- 124
					end -- 124
					if isfunction(amt) then -- 125
						amt = amt(self) -- 125
					end -- 125
					if not (amt and amt > 0) then -- 126
						_continue_0 = true -- 126
						break -- 126
					end -- 126
					local var = key == "tech" and "RepairTech" or "RepairRefined" -- 127
					local have = self["Get" .. tostring(var)](self) -- 128
					if have >= need then -- 129
						_continue_0 = true -- 129
						break -- 129
					end -- 129
					what.Processed = true -- 130
					if what.Submitted then -- 131
						what:Submitted() -- 131
					end -- 131
					if what.SubmitSound then -- 132
						what:EmitSound(what.SubmitSound) -- 132
					end -- 132
					self["Set" .. tostring(var)](self, math.min(need, have + math.floor(amt))) -- 133
					what:Remove() -- 134
					if self:GetRepairTech() >= self.RepairCost.tech and self:GetRepairRefined() >= self.RepairCost.refined then -- 135
						self:Repair(submitter) -- 136
					end -- 135
					do -- 137
						return -- 137
					end -- 137
					_continue_0 = true -- 123
				until true -- 137
				if not _continue_0 then -- 137
					break -- 137
				end -- 137
			end -- 137
		end, -- 149
		Draw = function(self) -- 149
			return self:DrawModel() -- 150
		end, -- 152
		HUDRender = function(self) -- 152
			local ct = { } -- 153
			ct[#ct + 1] = self.PrintName -- 154
			if self:GetBroken() then -- 155
				ct[#ct + 1] = { -- 156
					text = "It's broken. The air is turning to poison.", -- 156
					font = "Spleen_Label_Small" -- 156
				} -- 156
				ct[#ct + 1] = { -- 158
					text = "Repair it: " .. tostring(self:GetRepairTech()) .. "/" .. tostring(self.RepairCost.tech) .. " tech, " .. tostring(self:GetRepairRefined()) .. "/" .. tostring(self.RepairCost.refined) .. " refined.", -- 158
					font = "Spleen_Label_Small" -- 159
				} -- 157
			else -- 162
				ct[#ct + 1] = { -- 162
					text = "Keeps the station's air breathable.", -- 162
					font = "Spleen_Label_Small" -- 162
				} -- 162
				ct[#ct + 1] = { -- 163
					text = "Condition: " .. tostring(math.ceil(100 * self:GetHP() / self.MaxHealth)) .. "%", -- 163
					font = "Spleen_Label_Small" -- 163
				} -- 163
			end -- 155
			return ct -- 164
		end -- 12
	} -- 12
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 164
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 12
			_base_0[_key_0] = _val_0 -- 12
		end -- 12
	end -- 164
	if _base_0.__index == nil then -- 12
		_base_0.__index = _base_0 -- 12
	end -- 164
	setmetatable(_base_0, _parent_0.__base) -- 12
	_class_0 = setmetatable({ -- 12
		__init = function(self, ...) -- 12
			return _class_0.__parent.__init(self, ...) -- 12
		end, -- 12
		__base = _base_0, -- 12
		__name = "AirExchange", -- 12
		__parent = _parent_0 -- 12
	}, { -- 12
		__index = function(cls, name) -- 12
			local val = rawget(_base_0, name) -- 12
			if val == nil then -- 12
				local parent = rawget(cls, "__parent") -- 12
				if parent then -- 12
					return parent[name] -- 12
				end -- 12
			else -- 12
				return val -- 12
			end -- 12
		end, -- 12
		__call = function(cls, ...) -- 12
			local _self_0 = setmetatable({ }, _base_0) -- 12
			cls.__init(_self_0, ...) -- 12
			return _self_0 -- 12
		end -- 12
	}) -- 12
	_base_0.__class = _class_0 -- 12
	local self = _class_0; -- 12
	self.__entity = "airexchange" -- 13
	self.UpdateGlobal = function() -- 140
		if not SERVER then -- 141
			return -- 141
		end -- 141
		local broken = false -- 142
		local _list_0 = ents.FindByClass("airexchange") -- 143
		for _index_0 = 1, #_list_0 do -- 143
			local ent = _list_0[_index_0] -- 143
			if ent.GetBroken and ent:GetBroken() then -- 144
				broken = true -- 145
				break -- 146
			end -- 144
		end -- 146
		return SetGlobalBool("evilrp_air_broken", broken) -- 147
	end -- 140
	if _parent_0.__inherited then -- 12
		_parent_0.__inherited(_parent_0, _class_0) -- 12
	end -- 12
	AirExchange = _class_0 -- 12
end -- 164
if SERVER then -- 167
	hook.Add("EvilRP_FirebombShatter", "evilrp_airexchange_firebomb", function(bottle, pos, thrower) -- 169
		local _list_0 = ents.FindInSphere(pos, AirExchange.FirebombRadius) -- 170
		for _index_0 = 1, #_list_0 do -- 170
			local ent = _list_0[_index_0] -- 170
			local _continue_0 = false -- 171
			repeat -- 171
				if not (ent:GetClass() == "airexchange") then -- 171
					_continue_0 = true -- 171
					break -- 171
				end -- 171
				do -- 172
					local dmg = DamageInfo() -- 172
					dmg:SetDamage(AirExchange.FirebombDamage) -- 173
					dmg:SetDamageType(DMG_BURN) -- 174
					dmg:SetAttacker(IsValid(thrower) and thrower or bottle) -- 175
					dmg:SetInflictor(bottle) -- 176
					dmg:SetDamagePosition(pos) -- 177
					ent:TakeDamageInfo(dmg) -- 178
				end -- 172
				_continue_0 = true -- 171
			until true -- 178
			if not _continue_0 then -- 178
				break -- 178
			end -- 178
		end -- 178
	end) -- 169
	timer.Create("evilrp_airexchange_toxic", AIR_TOXIC_INTERVAL, 0, function() -- 181
		if not AirExchangeBroken() then -- 182
			return -- 182
		end -- 182
		local _list_0 = player.GetAll() -- 183
		for _index_0 = 1, #_list_0 do -- 183
			local ply = _list_0[_index_0] -- 183
			local _continue_0 = false -- 184
			repeat -- 184
				if not ply:Alive() then -- 184
					_continue_0 = true -- 184
					break -- 184
				end -- 184
				if ply:Team() == TEAM_GHOST then -- 185
					_continue_0 = true -- 185
					break -- 185
				end -- 185
				if ply:HasOddity(ODDITY_SKUMBORN) then -- 186
					_continue_0 = true -- 186
					break -- 186
				end -- 186
				if IsValid(EQUIPMENT:GetEquipped(ply, "mask")) then -- 187
					_continue_0 = true -- 187
					break -- 187
				end -- 187
				do -- 188
					local dmg = DamageInfo() -- 188
					dmg:SetDamage(AIR_TOXIC_DAMAGE) -- 189
					dmg:SetDamageType(DMG_NERVEGAS) -- 190
					dmg:SetAttacker(game.GetWorld()) -- 191
					dmg:SetInflictor(game.GetWorld()) -- 192
					ply:TakeDamageInfo(dmg) -- 193
				end -- 188
				ply:Notify("<c=128,128,128>You choke on the thick air.") -- 194
				_continue_0 = true -- 184
			until true -- 194
			if not _continue_0 then -- 194
				break -- 194
			end -- 194
		end -- 194
	end) -- 181
	hook.Add("InitPostEntity", "evilrp_airexchange_global", function() -- 196
		return AirExchange.UpdateGlobal() -- 196
	end) -- 196
end -- 167
if CLIENT then -- 199
	local fog_level = 0 -- 200
	hook.Add("Think", "evilrp_airexchange_fog", function() -- 202
		local target = AirExchangeBroken() and 1 or 0 -- 203
		fog_level = math.Approach(fog_level, target, FrameTime() / AIR_FOG_RAMP) -- 204
		return -- 205
	end) -- 202
	local apply_fog -- 207
	apply_fog = function(scale) -- 207
		if scale == nil then -- 207
			scale = 1 -- 207
		end -- 207
		if fog_level <= 0 then -- 208
			return -- 208
		end -- 208
		render.FogMode(MATERIAL_FOG_LINEAR) -- 209
		render.FogStart(0) -- 210
		render.FogEnd(Lerp(fog_level, 8000, AIR_FOG_END) * scale) -- 211
		render.FogMaxDensity(Lerp(fog_level, 0.2, AIR_FOG_DENSITY)) -- 212
		render.FogColor(AIR_FOG_COLOR.r, AIR_FOG_COLOR.g, AIR_FOG_COLOR.b) -- 213
		return true -- 214
	end -- 207
	hook.Add("SetupWorldFog", "evilrp_airexchange_fog", function() -- 216
		return apply_fog() -- 216
	end) -- 216
	return hook.Add("SetupSkyboxFog", "evilrp_airexchange_fog", function(scale) -- 217
		return apply_fog(scale) -- 217
	end) -- 217
end -- 199
