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
			local inflictor = dmg:GetInflictor() -- 104
			local from_bottle = IsValid(inflictor) and inflictor:GetClass() == "fuelbottle" -- 105
			if not (from_bottle or dmg:IsDamageType(DMG_BURN)) then -- 106
				return -- 106
			end -- 106
			self:SetHP(math.max(0, self:GetHP() - math.ceil(dmg:GetDamage()))) -- 107
			self:EmitSound("physics/metal/metal_box_impact_hard" .. tostring(math.random(1, 3)) .. ".wav") -- 108
			if self:GetHP() <= 0 then -- 109
				return self:Break(dmg:GetAttacker()) -- 109
			end -- 109
		end, -- 111
		Touch = function(self, what) -- 111
			if not SERVER then -- 112
				return -- 112
			end -- 112
			if not self:GetBroken() then -- 113
				return -- 113
			end -- 113
			if not what.Precursor then -- 114
				return -- 114
			end -- 114
			if what.Processed then -- 115
				return -- 115
			end -- 115
			local submitter = what:GetNWEntity("evilrp_submitter") -- 116
			if not IsValid(submitter) then -- 117
				return -- 117
			end -- 117
			for key, need in pairs(self.RepairCost) do -- 118
				local _continue_0 = false -- 119
				repeat -- 119
					local amt = what.Precursor[key] -- 119
					if not amt then -- 120
						_continue_0 = true -- 120
						break -- 120
					end -- 120
					if isfunction(amt) then -- 121
						amt = amt(self) -- 121
					end -- 121
					if not (amt and amt > 0) then -- 122
						_continue_0 = true -- 122
						break -- 122
					end -- 122
					local var = key == "tech" and "RepairTech" or "RepairRefined" -- 123
					local have = self["Get" .. tostring(var)](self) -- 124
					if have >= need then -- 125
						_continue_0 = true -- 125
						break -- 125
					end -- 125
					what.Processed = true -- 126
					if what.Submitted then -- 127
						what:Submitted() -- 127
					end -- 127
					if what.SubmitSound then -- 128
						what:EmitSound(what.SubmitSound) -- 128
					end -- 128
					self["Set" .. tostring(var)](self, math.min(need, have + math.floor(amt))) -- 129
					what:Remove() -- 130
					if self:GetRepairTech() >= self.RepairCost.tech and self:GetRepairRefined() >= self.RepairCost.refined then -- 131
						self:Repair(submitter) -- 132
					end -- 131
					do -- 133
						return -- 133
					end -- 133
					_continue_0 = true -- 119
				until true -- 133
				if not _continue_0 then -- 133
					break -- 133
				end -- 133
			end -- 133
		end, -- 145
		Draw = function(self) -- 145
			return self:DrawModel() -- 146
		end, -- 148
		HUDRender = function(self) -- 148
			local ct = { } -- 149
			ct[#ct + 1] = self.PrintName -- 150
			if self:GetBroken() then -- 151
				ct[#ct + 1] = { -- 152
					text = "It's broken. The air is turning to poison.", -- 152
					font = "Spleen_Label_Small" -- 152
				} -- 152
				ct[#ct + 1] = { -- 154
					text = "Repair it: " .. tostring(self:GetRepairTech()) .. "/" .. tostring(self.RepairCost.tech) .. " tech, " .. tostring(self:GetRepairRefined()) .. "/" .. tostring(self.RepairCost.refined) .. " refined.", -- 154
					font = "Spleen_Label_Small" -- 155
				} -- 153
			else -- 158
				ct[#ct + 1] = { -- 158
					text = "Keeps the station's air breathable.", -- 158
					font = "Spleen_Label_Small" -- 158
				} -- 158
				ct[#ct + 1] = { -- 159
					text = "Condition: " .. tostring(math.ceil(100 * self:GetHP() / self.MaxHealth)) .. "%", -- 159
					font = "Spleen_Label_Small" -- 159
				} -- 159
			end -- 151
			return ct -- 160
		end -- 12
	} -- 12
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 160
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 12
			_base_0[_key_0] = _val_0 -- 12
		end -- 12
	end -- 160
	if _base_0.__index == nil then -- 12
		_base_0.__index = _base_0 -- 12
	end -- 160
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
	self.UpdateGlobal = function() -- 136
		if not SERVER then -- 137
			return -- 137
		end -- 137
		local broken = false -- 138
		local _list_0 = ents.FindByClass("airexchange") -- 139
		for _index_0 = 1, #_list_0 do -- 139
			local ent = _list_0[_index_0] -- 139
			if ent.GetBroken and ent:GetBroken() then -- 140
				broken = true -- 141
				break -- 142
			end -- 140
		end -- 142
		return SetGlobalBool("evilrp_air_broken", broken) -- 143
	end -- 136
	if _parent_0.__inherited then -- 12
		_parent_0.__inherited(_parent_0, _class_0) -- 12
	end -- 12
	AirExchange = _class_0 -- 12
end -- 160
if SERVER then -- 163
	hook.Add("EvilRP_FirebombShatter", "evilrp_airexchange_firebomb", function(bottle, pos, thrower) -- 165
		local _list_0 = ents.FindInSphere(pos, AirExchange.FirebombRadius) -- 166
		for _index_0 = 1, #_list_0 do -- 166
			local ent = _list_0[_index_0] -- 166
			local _continue_0 = false -- 167
			repeat -- 167
				if not (ent:GetClass() == "airexchange") then -- 167
					_continue_0 = true -- 167
					break -- 167
				end -- 167
				do -- 168
					local dmg = DamageInfo() -- 168
					dmg:SetDamage(AirExchange.FirebombDamage) -- 169
					dmg:SetDamageType(DMG_BURN) -- 170
					dmg:SetAttacker(IsValid(thrower) and thrower or bottle) -- 171
					dmg:SetInflictor(bottle) -- 172
					dmg:SetDamagePosition(pos) -- 173
					ent:TakeDamageInfo(dmg) -- 174
				end -- 168
				_continue_0 = true -- 167
			until true -- 174
			if not _continue_0 then -- 174
				break -- 174
			end -- 174
		end -- 174
	end) -- 165
	timer.Create("evilrp_airexchange_toxic", AIR_TOXIC_INTERVAL, 0, function() -- 177
		if not AirExchangeBroken() then -- 178
			return -- 178
		end -- 178
		local _list_0 = player.GetAll() -- 179
		for _index_0 = 1, #_list_0 do -- 179
			local ply = _list_0[_index_0] -- 179
			local _continue_0 = false -- 180
			repeat -- 180
				if not ply:Alive() then -- 180
					_continue_0 = true -- 180
					break -- 180
				end -- 180
				if ply:Team() == TEAM_GHOST then -- 181
					_continue_0 = true -- 181
					break -- 181
				end -- 181
				if ply:HasOddity(ODDITY_SKUMBORN) then -- 182
					_continue_0 = true -- 182
					break -- 182
				end -- 182
				if IsValid(EQUIPMENT:GetEquipped(ply, "mask")) then -- 183
					_continue_0 = true -- 183
					break -- 183
				end -- 183
				do -- 184
					local dmg = DamageInfo() -- 184
					dmg:SetDamage(AIR_TOXIC_DAMAGE) -- 185
					dmg:SetDamageType(DMG_NERVEGAS) -- 186
					dmg:SetAttacker(game.GetWorld()) -- 187
					dmg:SetInflictor(game.GetWorld()) -- 188
					ply:TakeDamageInfo(dmg) -- 189
				end -- 184
				ply:Notify("<c=128,128,128>You choke on the thick air.") -- 190
				_continue_0 = true -- 180
			until true -- 190
			if not _continue_0 then -- 190
				break -- 190
			end -- 190
		end -- 190
	end) -- 177
	hook.Add("InitPostEntity", "evilrp_airexchange_global", function() -- 192
		return AirExchange.UpdateGlobal() -- 192
	end) -- 192
end -- 163
if CLIENT then -- 195
	local fog_level = 0 -- 196
	hook.Add("Think", "evilrp_airexchange_fog", function() -- 198
		local target = AirExchangeBroken() and 1 or 0 -- 199
		fog_level = math.Approach(fog_level, target, FrameTime() / AIR_FOG_RAMP) -- 200
		return -- 201
	end) -- 198
	local apply_fog -- 203
	apply_fog = function(scale) -- 203
		if scale == nil then -- 203
			scale = 1 -- 203
		end -- 203
		if fog_level <= 0 then -- 204
			return -- 204
		end -- 204
		render.FogMode(MATERIAL_FOG_LINEAR) -- 205
		render.FogStart(0) -- 206
		render.FogEnd(Lerp(fog_level, 8000, AIR_FOG_END) * scale) -- 207
		render.FogMaxDensity(Lerp(fog_level, 0.2, AIR_FOG_DENSITY)) -- 208
		render.FogColor(AIR_FOG_COLOR.r, AIR_FOG_COLOR.g, AIR_FOG_COLOR.b) -- 209
		return true -- 210
	end -- 203
	hook.Add("SetupWorldFog", "evilrp_airexchange_fog", function() -- 212
		return apply_fog() -- 212
	end) -- 212
	return hook.Add("SetupSkyboxFog", "evilrp_airexchange_fog", function(scale) -- 213
		return apply_fog(scale) -- 213
	end) -- 213
end -- 195
