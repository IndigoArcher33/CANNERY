-- [yue]: darkrp_modules\brewing\sh_booze.yue
local Booze -- 2
do -- 2
	local _class_0 -- 2
	local _parent_0 = ITEM -- 2
	local _base_0 = { -- 2
		SetupDataTables = function(self) -- 3
			_class_0.__parent.__base.SetupDataTables(self) -- 4
			return self:NetworkVar("Bool", "Rotten") -- 5
		end, -- 7
		Model = Model("models/props_junk/garbage_plasticbottle002a.mdl"), -- 8
		Category = "EvilRP: Booze", -- 9
		Spawnable = true, -- 10
		Interesting = true, -- 12
		Sound = "npc/barnacle/barnacle_gulp1.wav", -- 14
		Hunger = 0, -- 15
		Thirst = 0, -- 16
		Despair = 0, -- 17
		HealthAdd = 0, -- 19
		RotTime = 0, -- 21
		Eat = function(self, ply) -- 21
			if CLIENT then -- 22
				return -- 22
			end -- 22
			local amt -- 23
			if self.Hunger then -- 24
				amt = self.Hunger -- 25
				if isfunction(amt) then -- 26
					amt = amt() -- 26
				end -- 26
				ply:AddHunger(amt) -- 27
			end -- 24
			if self.Thirst then -- 28
				amt = self.Thirst -- 29
				if isfunction(amt) then -- 30
					amt = amt() -- 30
				end -- 30
				ply:AddThirst(amt) -- 31
			end -- 28
			if self.Despair then -- 32
				amt = self.Despair -- 33
				if isfunction(amt) then -- 34
					amt = amt() -- 34
				end -- 34
				ply:AddDespair(amt) -- 35
			end -- 32
			if self.HealthAdd then -- 36
				amt = self.HealthAdd -- 37
				if isfunction(amt) then -- 38
					amt = amt() -- 38
				end -- 38
				if amt > 0 then -- 39
					ply:SetHealth(math.min(ply:Health() + amt, ply:GetMaxHealth())) -- 40
				elseif amt < 0 then -- 41
					ply:TakeDamage(-amt) -- 42
				end -- 39
			end -- 36
			if not self.PersistAfterEat then -- 45
				return self:Trash() -- 45
			end -- 45
		end, -- 47
		OnUseFinish = function(self, ply) -- 47
			_class_0.__parent.__base.OnUseFinish(self, ply) -- 48
			return self:Eat(ply) -- 49
		end, -- 51
		OnSpawned = function(self) -- 51
			_class_0.__parent.__base.OnSpawned(self) -- 52
			self:SetRotten(false) -- 53
			if self.RotTime > 0 then -- 54
				self.RotsIn = CurTime() + self.RotTime -- 54
			end -- 54
			return -- 55
		end, -- 57
		Think = function(self) -- 57
			_class_0.__parent.__base.Think(self) -- 58
			if CLIENT then -- 59
				return -- 59
			end -- 59
			if self.RotsIn and (not self:GetRotten()) and self.RotsIn < CurTime() then -- 60
				return self:Rot() -- 60
			end -- 60
		end, -- 62
		Rot = function(self) -- 62
			self:SetRotten(true) -- 63
			self:SetColor(Color(100, 0, 150)) -- 64
			return self:EmitSound("FoodRot") -- 65
		end -- 2
	} -- 2
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 65
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 2
			_base_0[_key_0] = _val_0 -- 2
		end -- 2
	end -- 65
	if _base_0.__index == nil then -- 2
		_base_0.__index = _base_0 -- 2
	end -- 65
	setmetatable(_base_0, _parent_0.__base) -- 2
	_class_0 = setmetatable({ -- 2
		__init = function(self, ...) -- 2
			return _class_0.__parent.__init(self, ...) -- 2
		end, -- 2
		__base = _base_0, -- 2
		__name = "Booze", -- 2
		__parent = _parent_0 -- 2
	}, { -- 2
		__index = function(cls, name) -- 2
			local val = rawget(_base_0, name) -- 2
			if val == nil then -- 2
				local parent = rawget(cls, "__parent") -- 2
				if parent then -- 2
					return parent[name] -- 2
				end -- 2
			else -- 2
				return val -- 2
			end -- 2
		end, -- 2
		__call = function(cls, ...) -- 2
			local _self_0 = setmetatable({ }, _base_0) -- 2
			cls.__init(_self_0, ...) -- 2
			return _self_0 -- 2
		end -- 2
	}) -- 2
	_base_0.__class = _class_0 -- 2
	if _parent_0.__inherited then -- 2
		_parent_0.__inherited(_parent_0, _class_0) -- 2
	end -- 2
	Booze = _class_0 -- 2
end -- 65
local EyeShine -- 69
do -- 69
	local _class_0 -- 69
	local _parent_0 = Booze -- 69
	local _base_0 = { -- 69
		PrintName = "Eyeshine", -- 71
		Model = Model("models/props_junk/glassjug01.mdl"), -- 72
		Thirst = -36, -- 73
		Despair = -55, -- 74
		Description = "Some booze with.. eyes in it? \n They look.. drunk or.. woozy now?", -- 77
		TrashClass = "trash/bottle/eyeshine", -- 79
		ImpactThreshold = 256, -- 81
		UseText = { -- 82
			"chugs a bloody booze, squishing the eyeballs in their mouth.", -- 82
			"downs a sightful booze, popping the eyeballs with their teeth." -- 83
		}, -- 86
		Initialize = function(self) -- 86
			_class_0.__parent.__base.Initialize(self) -- 87
			if SERVER then -- 88
				return self:PrecacheGibs() -- 88
			end -- 88
		end, -- 90
		OnTakeDamage = function(self, dmg) -- 90
			_class_0.__parent.__base.OnTakeDamage(self, dmg) -- 91
			local types = DMG_CLUB + DMG_SLASH + DMG_BULLET + DMG_CRUSH -- 92
			if dmg:GetDamage() > 10 and dmg:IsDamageType(types) then -- 93
				self:Shatter(dmg:GetDamageForce()) -- 93
			end -- 93
			if attacker and IsValid(attacker) and attacker:IsPlayer() then -- 94
				if attacker:HasOddity(ODDITY_DELINQUENCY) then -- 95
					return attacker:AddDespair(-math.random(2, 4)) -- 96
				end -- 95
			end -- 94
		end, -- 98
		PhysicsCollide = function(self, data) -- 98
			_class_0.__parent.__base.PhysicsCollide(self, data) -- 99
			if CLIENT then -- 100
				return -- 100
			end -- 100
			if data.Speed > self.ImpactThreshold then -- 101
				if data.HitEntity and IsValid(data.HitEntity) then -- 102
					local attacker = self:GetNWEntity("evilrp_submitter") -- 103
					do -- 104
						local dmg = DamageInfo() -- 104
						dmg:SetDamage(25) -- 105
						if IsValid(attacker) then -- 106
							dmg:SetAttacker(attacker) -- 106
						end -- 106
						dmg:SetInflictor(self) -- 107
						dmg:SetDamageType(DMG_SLASH) -- 108
						dmg:SetDamagePosition(data.HitPos) -- 109
						data.HitEntity:TakeDamageInfo(dmg) -- 110
					end -- 104
				end -- 102
				local force = data.OurNewVelocity -- 111
				return self:Shatter(force) -- 112
			end -- 101
		end, -- 114
		Shatter = function(self, force) -- 114
			if self.broken then -- 115
				return -- 115
			end -- 115
			self.broken = true -- 116
			local pos = self:GetPos() -- 117
			local _list_0 = player.GetAll() -- 118
			for _index_0 = 1, #_list_0 do -- 118
				local ply = _list_0[_index_0] -- 118
				local _continue_0 = false -- 119
				repeat -- 119
					if not ply:HasOddity(ODDITY_DELINQUENCY) then -- 119
						_continue_0 = true -- 119
						break -- 119
					end -- 119
					if ply:CanSee(self) and ply:LookingInDirection(pos) then -- 120
						ply:AddDespair(-math.random(2, 4)) -- 121
					end -- 120
					_continue_0 = true -- 119
				until true -- 121
				if not _continue_0 then -- 121
					break -- 121
				end -- 121
			end -- 121
			do -- 122
				local ed = EffectData() -- 122
				ed:SetStart(pos) -- 123
				ed:SetOrigin(pos) -- 124
				ed:SetScale(8) -- 125
				util.Effect("GlassImpact", ed, true, true) -- 126
			end -- 122
			self:EmitSound("BottleSmash") -- 127
			self:GibBreakServer(force) -- 128
			return self:Remove() -- 129
		end -- 69
	} -- 69
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 129
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 69
			_base_0[_key_0] = _val_0 -- 69
		end -- 69
	end -- 129
	if _base_0.__index == nil then -- 69
		_base_0.__index = _base_0 -- 69
	end -- 129
	setmetatable(_base_0, _parent_0.__base) -- 69
	_class_0 = setmetatable({ -- 69
		__init = function(self, ...) -- 69
			return _class_0.__parent.__init(self, ...) -- 69
		end, -- 69
		__base = _base_0, -- 69
		__name = "EyeShine", -- 69
		__parent = _parent_0 -- 69
	}, { -- 69
		__index = function(cls, name) -- 69
			local val = rawget(_base_0, name) -- 69
			if val == nil then -- 69
				local parent = rawget(cls, "__parent") -- 69
				if parent then -- 69
					return parent[name] -- 69
				end -- 69
			else -- 69
				return val -- 69
			end -- 69
		end, -- 69
		__call = function(cls, ...) -- 69
			local _self_0 = setmetatable({ }, _base_0) -- 69
			cls.__init(_self_0, ...) -- 69
			return _self_0 -- 69
		end -- 69
	}) -- 69
	_base_0.__class = _class_0 -- 69
	if _parent_0.__inherited then -- 69
		_parent_0.__inherited(_parent_0, _class_0) -- 69
	end -- 69
	EyeShine = _class_0 -- 69
end -- 129
local CavernDew -- 131
do -- 131
	local _class_0 -- 131
	local _parent_0 = Booze -- 131
	local _base_0 = { -- 131
		PrintName = "Cavern Dew", -- 133
		Model = Model("models/props_junk/garbage_plasticbottle003a.mdl"), -- 134
		Tint = Color(33, 255, 0), -- 135
		Thirst = -20, -- 136
		Despair = -30, -- 137
		Description = "A bottle of fermented, bright green drink.\nNamed after the underground brewers who make it.", -- 139
		Price = 80, -- 141
		TrashClass = "trash/plastic/twitchel", -- 143
		UseText = { -- 144
			"necks a bottle of dew.", -- 144
			"can't get enough of that neon green stuff.", -- 145
			"sucks down a bottle of glowing green stuff.", -- 146
			"pours dew down their throat.", -- 147
			"slurps up some green shine." -- 148
		}, -- 151
		Initialize = function(self) -- 151
			_class_0.__parent.__base.Initialize(self) -- 152
			if SERVER then -- 153
				return self:SetColor(self.Tint) -- 153
			end -- 153
		end -- 131
	} -- 131
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 153
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 131
			_base_0[_key_0] = _val_0 -- 131
		end -- 131
	end -- 153
	if _base_0.__index == nil then -- 131
		_base_0.__index = _base_0 -- 131
	end -- 153
	setmetatable(_base_0, _parent_0.__base) -- 131
	_class_0 = setmetatable({ -- 131
		__init = function(self, ...) -- 131
			return _class_0.__parent.__init(self, ...) -- 131
		end, -- 131
		__base = _base_0, -- 131
		__name = "CavernDew", -- 131
		__parent = _parent_0 -- 131
	}, { -- 131
		__index = function(cls, name) -- 131
			local val = rawget(_base_0, name) -- 131
			if val == nil then -- 131
				local parent = rawget(cls, "__parent") -- 131
				if parent then -- 131
					return parent[name] -- 131
				end -- 131
			else -- 131
				return val -- 131
			end -- 131
		end, -- 131
		__call = function(cls, ...) -- 131
			local _self_0 = setmetatable({ }, _base_0) -- 131
			cls.__init(_self_0, ...) -- 131
			return _self_0 -- 131
		end -- 131
	}) -- 131
	_base_0.__class = _class_0 -- 131
	if _parent_0.__inherited then -- 131
		_parent_0.__inherited(_parent_0, _class_0) -- 131
	end -- 131
	CavernDew = _class_0 -- 131
	return _class_0 -- 153
end -- 153
