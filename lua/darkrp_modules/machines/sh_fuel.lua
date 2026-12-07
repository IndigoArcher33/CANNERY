-- [yue]: darkrp_modules\machines\sh_fuel.yue
local Fuel -- 1
do -- 1
	local _class_0 -- 1
	local _parent_0 = ITEM -- 1
	local _base_0 = { -- 1
		Spawnable = true, -- 5
		Model = Model("models/props_junk/metalgascan.mdl"), -- 7
		PrintName = "Biofuel", -- 8
		Description = "A big ol' jerrycan full of corpse oil-turned-generator juice.", -- 9
		UseText = { -- 10
			"lifts a heavy jerrycan to his lips and chugs some strong-smelling, fuming oil.", -- 10
			"unscrews a jerrycan, gets a good sniff of corpse oil fumes, bends backwards -- and FUCKING DRINKS IT." -- 11
		}, -- 14
		FuelAdd = 15, -- 16
		TrashClass = "trash/fuel", -- 18
		OnlyInventoryUse = false, -- 20
		Sound = "DrinkFluid", -- 22
		OnUseFinish = function(self, ply) -- 22
			_class_0.__parent.__base.OnUseFinish(self, ply) -- 23
			local dmg = DamageInfo() -- 24
			dmg:SetDamage(25) -- 26
			dmg:SetDamageType(DMG_NERVEGAS) -- 27
			dmg:SetAttacker(ply) -- 28
			dmg:SetInflictor(self) -- 29
			dmg:SetDamagePosition(ply:EyePos()) -- 30
			ply:TakeDamageInfo(dmg) -- 31
			return self:Trash() -- 32
		end, -- 34
		Explode = function(self) -- 34
			if self.exploding then -- 35
				return -- 35
			end -- 35
			self.exploding = true -- 36
			util.ScreenShake(self:GetPos(), 25, 150, 1, 750) -- 37
			local explo = ents.Create("env_explosion") -- 38
			explo:SetOwner(self) -- 40
			explo:SetPos(self:GetPos()) -- 41
			explo:SetKeyValue("iMagnitude", self.FuelAdd * 2.5) -- 42
			explo:SetKeyValue("iRadiusOverride", math.min(400, self.FuelAdd * 1.5)) -- 43
			explo:Spawn() -- 44
			explo:Activate() -- 45
			explo:Fire("Explode") -- 46
			local fire_ent = ents.Create("env_fire") -- 47
			fire_ent:SetPos(self:GetPos()) -- 49
			fire_ent:SetKeyValue("spawnflags", "1") -- 50
			fire_ent:SetKeyValue("attack", tostring(math.random(10, 15))) -- 51
			fire_ent:SetKeyValue("firesize", tostring(math.random(100, 150))) -- 52
			fire_ent:Spawn() -- 53
			fire_ent:Activate() -- 54
			fire_ent:Fire("Enable", "", del) -- 55
			fire_ent:Fire("StartFire", "", del) -- 56
			SafeRemoveEntityDelayed(fire_ent, math.random(60, 70)) -- 57
			local victims = ents.FindInSphere(self:GetPos(), self.FuelAdd * 6) -- 58
			for _index_0 = 1, #victims do -- 59
				local victim = victims[_index_0] -- 59
				local ignition = false -- 60
				if victim:IsPlayer() and victim:Alive() then -- 61
					ignition = true -- 61
				end -- 61
				if victim:GetClass() == "prop_physics" then -- 62
					ignition = true -- 62
				end -- 62
				if ignition then -- 63
					victim:Ignite(math.random(5, 10)) -- 63
				end -- 63
			end -- 63
			return self:Remove() -- 64
		end -- 1
	} -- 1
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 64
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 1
			_base_0[_key_0] = _val_0 -- 1
		end -- 1
	end -- 64
	if _base_0.__index == nil then -- 1
		_base_0.__index = _base_0 -- 1
	end -- 64
	setmetatable(_base_0, _parent_0.__base) -- 1
	_class_0 = setmetatable({ -- 1
		__init = function(self, ...) -- 1
			return _class_0.__parent.__init(self, ...) -- 1
		end, -- 1
		__base = _base_0, -- 1
		__name = "Fuel", -- 1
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
	local self = _class_0; -- 1
	self.__entity = "fuel" -- 2
	if _parent_0.__inherited then -- 1
		_parent_0.__inherited(_parent_0, _class_0) -- 1
	end -- 1
	Fuel = _class_0 -- 1
end -- 64
local FuelBottle -- 66
do -- 66
	local _class_0 -- 66
	local _parent_0 = ITEM -- 66
	local _base_0 = { -- 66
		Spawnable = true, -- 70
		Model = Model("models/props_junk/garbage_glassbottle002a.mdl"), -- 72
		PrintName = "Firebomb", -- 73
		Description = "A glass bottle full of biofuel. Don't drop it!", -- 74
		UseText = { -- 75
			"attempts amateur firespitting.", -- 75
			"gulps down a bottle of flaming biofuel." -- 76
		}, -- 79
		FuelAdd = 5, -- 81
		TrashClass = "trash/bottle", -- 83
		OnlyInventoryUse = false, -- 85
		Sound = "DrinkFluid", -- 87
		OnUseFinish = function(self, ply) -- 87
			_class_0.__parent.__base.OnUseFinish(self, ply) -- 88
			local dmg = DamageInfo() -- 89
			dmg:SetDamage(25) -- 91
			dmg:SetDamageType(DMG_NERVEGAS) -- 92
			dmg:SetAttacker(ply) -- 93
			dmg:SetInflictor(self) -- 94
			dmg:SetDamagePosition(ply:EyePos()) -- 95
			ply:TakeDamageInfo(dmg) -- 96
			return self:Trash() -- 97
		end, -- 99
		ImpactThreshold = 256, -- 101
		FireSpots = 6, -- 102
		FireRadius = 96, -- 103
		FireDuration = { -- 103
			5, -- 103
			15 -- 103
		}, -- 105
		Initialize = function(self) -- 105
			_class_0.__parent.__base.Initialize(self) -- 106
			if SERVER then -- 107
				return self:PrecacheGibs() -- 107
			end -- 107
		end, -- 109
		OnTakeDamage = function(self, dmg) -- 109
			_class_0.__parent.__base.OnTakeDamage(self, dmg) -- 110
			local types = DMG_CLUB + DMG_SLASH + DMG_BULLET + DMG_CRUSH -- 111
			local attacker = dmg:GetAttacker() -- 112
			if dmg:GetDamage() > 10 and dmg:IsDamageType(types) then -- 113
				self:Shatter(dmg:GetDamageForce(), attacker) -- 113
			end -- 113
			if attacker and IsValid(attacker) and attacker:IsPlayer() then -- 114
				if attacker:HasOddity(ODDITY_DELINQUENCY) then -- 115
					return attacker:AddDespair(-math.random(2, 4)) -- 116
				end -- 115
			end -- 114
		end, -- 118
		PhysicsCollide = function(self, data) -- 118
			_class_0.__parent.__base.PhysicsCollide(self, data) -- 119
			if CLIENT then -- 120
				return -- 120
			end -- 120
			if data.Speed > self.ImpactThreshold then -- 121
				if data.HitEntity and IsValid(data.HitEntity) then -- 122
					local attacker = self:GetNWEntity("evilrp_submitter") -- 123
					do -- 124
						local dmg = DamageInfo() -- 124
						dmg:SetDamage(25) -- 125
						if IsValid(attacker) then -- 126
							dmg:SetAttacker(attacker) -- 126
						end -- 126
						dmg:SetInflictor(self) -- 127
						dmg:SetDamageType(DMG_SLASH) -- 128
						dmg:SetDamagePosition(data.HitPos) -- 129
						data.HitEntity:TakeDamageInfo(dmg) -- 130
					end -- 124
				end -- 122
				local force = data.OurNewVelocity -- 131
				return self:Shatter(force) -- 132
			end -- 121
		end, -- 134
		Shatter = function(self, force, attacker) -- 134
			if attacker == nil then -- 134
				attacker = self:GetNWEntity("evilrp_submitter") -- 134
			end -- 134
			if self.broken then -- 135
				return -- 135
			end -- 135
			self.broken = true -- 136
			local pos = self:GetPos() -- 137
			local _list_0 = player.GetAll() -- 138
			for _index_0 = 1, #_list_0 do -- 138
				local ply = _list_0[_index_0] -- 138
				local _continue_0 = false -- 139
				repeat -- 139
					if not ply:HasOddity(ODDITY_DELINQUENCY) then -- 139
						_continue_0 = true -- 139
						break -- 139
					end -- 139
					if ply:CanSee(self) and ply:LookingInDirection(pos) then -- 140
						ply:AddDespair(-math.random(2, 4)) -- 141
					end -- 140
					_continue_0 = true -- 139
				until true -- 141
				if not _continue_0 then -- 141
					break -- 141
				end -- 141
			end -- 141
			do -- 142
				local ed = EffectData() -- 142
				ed:SetStart(pos) -- 143
				ed:SetOrigin(pos) -- 144
				ed:SetScale(8) -- 145
				util.Effect("GlassImpact", ed, true, true) -- 146
			end -- 142
			self:EmitSound("BottleSmash") -- 147
			self:SpreadFire(pos, attacker) -- 148
			hook.Run("EvilRP_FirebombShatter", self, pos, attacker) -- 149
			if force then -- 150
				self:GibBreakServer(force) -- 150
			end -- 150
			return self:Remove() -- 151
		end, -- 154
		SpreadFire = function(self, pos, thrower) -- 154
			if not (IsValid(thrower) and thrower:IsPlayer()) then -- 155
				thrower = nil -- 155
			end -- 155
			self:EmitSound("ambient/fire/ignite.wav", 80, math.random(90, 110)) -- 156
			local spots = { -- 157
				pos -- 157
			} -- 157
			for i = 1, self.FireSpots - 1 do -- 158
				local dir = Vector(math.Rand(-1, 1), math.Rand(-1, 1), 0) -- 159
				dir:Normalize() -- 160
				local side = util.TraceLine({ -- 162
					start = pos, -- 162
					endpos = pos + dir * math.Rand(self.FireRadius * 0.3, self.FireRadius), -- 163
					filter = self, -- 164
					mask = MASK_SOLID_BRUSHONLY -- 165
				}) -- 161
				spots[#spots + 1] = side.HitPos - dir * 4 -- 167
			end -- 167
			for _index_0 = 1, #spots do -- 168
				local spot = spots[_index_0] -- 168
				local _continue_0 = false -- 169
				repeat -- 169
					local down = util.TraceLine({ -- 170
						start = spot + Vector(0, 0, 8), -- 170
						endpos = spot - Vector(0, 0, 128), -- 171
						filter = self, -- 172
						mask = MASK_SOLID_BRUSHONLY -- 173
					}) -- 169
					local fire_ent = ents.Create("env_fire") -- 175
					if not IsValid(fire_ent) then -- 176
						_continue_0 = true -- 176
						break -- 176
					end -- 176
					fire_ent:SetPos(down.HitPos) -- 178
					fire_ent:SetKeyValue("spawnflags", "1") -- 179
					fire_ent:SetKeyValue("attack", tostring(math.random(4, 8))) -- 180
					fire_ent:SetKeyValue("firesize", tostring(math.random(48, 80))) -- 181
					fire_ent:Spawn() -- 182
					fire_ent:Activate() -- 183
					fire_ent:Fire("StartFire") -- 184
					fire_ent.firebomb_thrower = thrower -- 185
					SafeRemoveEntityDelayed(fire_ent, math.random(self.FireDuration[1], self.FireDuration[2])) -- 186
					_continue_0 = true -- 169
				until true -- 186
				if not _continue_0 then -- 186
					break -- 186
				end -- 186
			end -- 186
			local _list_0 = ents.FindInSphere(pos, self.FireRadius) -- 187
			for _index_0 = 1, #_list_0 do -- 187
				local victim = _list_0[_index_0] -- 187
				local _continue_0 = false -- 188
				repeat -- 188
					if victim == self then -- 188
						_continue_0 = true -- 188
						break -- 188
					end -- 188
					local ignite = (victim:IsPlayer() and victim:Alive()) or victim:GetClass() == "prop_physics" or victim:GetClass() == "prop_ragdoll" -- 189
					if not ignite then -- 190
						_continue_0 = true -- 190
						break -- 190
					end -- 190
					local burn = math.random(4, 7) -- 191
					victim:Ignite(burn) -- 192
					if thrower then -- 193
						victim.firebomb_thrower = thrower -- 194
						victim.firebomb_until = CurTime() + burn + 1 -- 195
					end -- 193
					_continue_0 = true -- 188
				until true -- 195
				if not _continue_0 then -- 195
					break -- 195
				end -- 195
			end -- 195
		end -- 66
	} -- 66
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 195
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 66
			_base_0[_key_0] = _val_0 -- 66
		end -- 66
	end -- 195
	if _base_0.__index == nil then -- 66
		_base_0.__index = _base_0 -- 66
	end -- 195
	setmetatable(_base_0, _parent_0.__base) -- 66
	_class_0 = setmetatable({ -- 66
		__init = function(self, ...) -- 66
			return _class_0.__parent.__init(self, ...) -- 66
		end, -- 66
		__base = _base_0, -- 66
		__name = "FuelBottle", -- 66
		__parent = _parent_0 -- 66
	}, { -- 66
		__index = function(cls, name) -- 66
			local val = rawget(_base_0, name) -- 66
			if val == nil then -- 66
				local parent = rawget(cls, "__parent") -- 66
				if parent then -- 66
					return parent[name] -- 66
				end -- 66
			else -- 66
				return val -- 66
			end -- 66
		end, -- 66
		__call = function(cls, ...) -- 66
			local _self_0 = setmetatable({ }, _base_0) -- 66
			cls.__init(_self_0, ...) -- 66
			return _self_0 -- 66
		end -- 66
	}) -- 66
	_base_0.__class = _class_0 -- 66
	local self = _class_0; -- 66
	self.__entity = "fuelbottle" -- 67
	if _parent_0.__inherited then -- 66
		_parent_0.__inherited(_parent_0, _class_0) -- 66
	end -- 66
	FuelBottle = _class_0 -- 66
end -- 195
if SERVER then -- 197
	local firebomb_credit -- 199
	firebomb_credit = function(victim, dmg) -- 199
		if not dmg:IsDamageType(DMG_BURN) then -- 200
			return -- 200
		end -- 200
		local attacker = dmg:GetAttacker() -- 201
		if IsValid(attacker) and attacker:IsPlayer() then -- 202
			return -- 202
		end -- 202
		local thrower = nil -- 203
		local _list_0 = { -- 204
			attacker, -- 204
			dmg:GetInflictor() -- 204
		} -- 204
		for _index_0 = 1, #_list_0 do -- 204
			local source = _list_0[_index_0] -- 204
			if IsValid(source) and IsValid(source.firebomb_thrower) then -- 205
				thrower = source.firebomb_thrower -- 206
				victim.firebomb_thrower = thrower -- 208
				victim.firebomb_until = CurTime() + 8 -- 209
				break -- 210
			end -- 205
		end -- 210
		if not thrower and IsValid(victim.firebomb_thrower) and (victim.firebomb_until or 0) > CurTime() then -- 211
			thrower = victim.firebomb_thrower -- 212
		end -- 211
		if thrower then -- 213
			dmg:SetAttacker(thrower) -- 213
		end -- 213
		return -- 214
	end -- 199
	return hook.Add("EntityTakeDamage", "evilrp_firebomb_credit", firebomb_credit) -- 216
end -- 197
