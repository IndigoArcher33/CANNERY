-- [yue]: darkrp_modules\ragdolls\sh_ragdolls.yue
DSTAGE_FRESH = 1 -- 1
DSTAGE_EARLY = 2 -- 2
DSTAGE_BLACK = 3 -- 3
DSTAGE_BONES = 4 -- 4
local pmeta = FindMetaTable("Player") -- 6
local racism -- 8
racism = function(who) -- 8
	local text = "Not like me." -- 9
	if who:GetModel() == lp:GetModel() then -- 10
		text = "Brother in blood." -- 10
	end -- 10
	return { -- 11
		text = text, -- 11
		font = "Spleen_Label_Small" -- 11
	} -- 11
end -- 8
hud_render_ragdoll = function(self) -- 15
	if (not lp:Alive()) and self == lp:Ragdoll() then -- 16
		return -- 16
	end -- 16
	local ct = { } -- 17
	local name = self:GetNWString("body_name") -- 18
	if name then -- 19
		ct[#ct + 1] = { -- 20
			text = name -- 20
		} -- 20
	end -- 19
	local decomp = self:GetNWInt("decomp_stage", DSTAGE_FRESH) -- 21
	if self:GetNWBool("corpse", false) == true then -- 22
		ct[#ct + 1] = { -- 23
			text = "Living no longer.", -- 23
			font = "Spleen_Label_Small" -- 23
		} -- 23
	end -- 22
	if DSTAGE_FRESH == decomp then -- 25
		ct[#ct + 1] = racism(self) -- 26
	elseif DSTAGE_EARLY == decomp then -- 27
		ct[#ct + 1] = { -- 28
			text = "<wiggle=1>Decomposition has begun.", -- 28
			font = "Spleen_Label_Small" -- 29
		} -- 28
	elseif DSTAGE_BLACK == decomp then -- 30
		ct[#ct + 1] = { -- 31
			text = "<wiggle=1>Consumed by rot...", -- 31
			font = "Spleen_Label_Small" -- 32
		} -- 31
	elseif DSTAGE_BONES == decomp then -- 33
		ct[#ct + 1] = { -- 34
			text = "<wiggle=1>Nothing remains of this one.", -- 34
			font = "Spleen_Label_Small" -- 35
		} -- 34
	end -- 36
	if self:GetNWBool("headless", false) == true then -- 37
		ct[#ct + 1] = { -- 38
			text = "What happened to its head?", -- 38
			font = "Spleen_Label_Small" -- 38
		} -- 38
	end -- 37
	if self:GetNWBool("molested", false) == true then -- 39
		ct[#ct + 1] = { -- 40
			text = "Someone did something terrible with it.", -- 40
			font = "Spleen_Label_Small" -- 40
		} -- 40
	end -- 39
	return ct -- 41
end -- 15
local get_player_color -- 44
get_player_color = function(self) -- 44
	local ply = self:GetNWEntity("player") -- 45
	if not (ply and IsValid(ply)) then -- 46
		return Vector(1, 1, 1) -- 46
	end -- 46
	return ply:GetPlayerColor() -- 47
end -- 44
local refresh_body -- 49
refresh_body = function(self) -- 49
	local ply = self:GetNWEntity("player") -- 50
	if ply and IsValid(ply) then -- 51
		for i = 1, 20 do -- 52
			self:SetBodygroup(i, ply:GetBodygroup(i)) -- 52
		end -- 52
	else -- 54
		for i = 1, 20 do -- 54
			self:SetBodygroup(i, 0) -- 54
		end -- 54
	end -- 51
end -- 49
local gibs = { -- 56
	"models/gibs/humans/mgib_01.mdl", -- 56
	"models/gibs/humans/mgib_02.mdl", -- 57
	"models/gibs/humans/mgib_03.mdl", -- 58
	"models/gibs/humans/mgib_04.mdl", -- 59
	"models/gibs/humans/mgib_05.mdl", -- 60
	"models/gibs/humans/mgib_06.mdl", -- 61
	"models/gibs/humans/mgib_07.mdl" -- 62
} -- 56
for k, v in pairs({ -- 65
	GetBodyEntity = function(self) -- 65
		if not self.Ragdoll then -- 66
			return self -- 66
		end -- 66
		local rag = self:Ragdoll() -- 67
		if rag and IsValid(rag) and not (rag:GetNWBool("corpse") and self:Alive()) then -- 68
			return rag -- 68
		end -- 68
		return self -- 69
	end, -- 65
	GetHeadPos = function(self) -- 70
		local head = self:LookupBone("ValveBiped.Bip01_Head1") -- 71
		if head then -- 72
			return self:GetBonePosition(head) -- 73
		else -- 75
			return self:EyePos() -- 75
		end -- 72
	end, -- 70
	Ragdoll = function(self) -- 76
		return self:GetNWEntity("ragdoll") -- 76
	end, -- 76
	MakeRagdollClone = function(self, force) -- 77
		local rag = self:Ragdoll() -- 78
		if rag and IsValid(rag) then -- 79
			rag:Remove() -- 79
		end -- 79
		local vel = self:GetVelocity() + (self:GetAimVector() * 128) -- 80
		rag = ents.Create("prop_ragdoll") -- 81
		do -- 82
			rag:SetPos(self:GetPos()) -- 83
			rag:SetAngles(self:GetAngles()) -- 84
			rag:SetModel(self:GetModel()) -- 85
			rag:SetSkin(self:GetSkin()) -- 86
			for i = 1, 20 do -- 87
				rag:SetBodygroup(i, self:GetBodygroup(i)) -- 87
			end -- 87
			rag:Spawn() -- 88
			rag:Activate() -- 89
			rag:SetCollisionGroup(COLLISION_GROUP_WEAPON) -- 90
			rag.GetPlayerColor = get_player_color -- 91
			rag:SetNWEntity("player", self) -- 92
			rag:SetNWString("body_name", self:Name()) -- 93
			rag.Submitted = function(self) -- 94
				local ply = self:GetNWEntity("player") -- 95
				if ply and IsValid(ply) and not ply:Alive() then -- 96
					ply:changeTeam(TEAM_GHOST) -- 97
					ply:Spawn() -- 98
				end -- 96
				self:EmitSound("Submit_Flesh") -- 99
				local pos = self:GetPos() -- 100
				for i = 1, #gibs do -- 101
					local gib = ents.Create("gib") -- 102
					gib:SetModel(gibs[i]) -- 104
					gib:SetPos(pos) -- 105
					gib:SetCollisionGroup(COLLISION_GROUP_NONE) -- 106
					gib:SetMoveType(MOVETYPE_VPHYSICS) -- 107
					gib:Spawn() -- 108
					SafeRemoveEntityDelayed(gib, math.random(5, 10)) -- 109
				end -- 109
			end -- 94
			rag.Precursor = { -- 111
				biomass = math.random(4, 7) -- 111
			} -- 110
			local hidx = rag:LookupBone("ValveBiped.Bip01_Head1") -- 112
			for i = 1, rag:GetPhysicsObjectCount() do -- 113
				local phys_obj = rag:GetPhysicsObjectNum(i) -- 114
				local bidx = rag:TranslatePhysBoneToBone(i) -- 115
				local pos, ang = self:GetBonePosition(bidx) -- 116
				if IsValid(phys_obj) then -- 117
					phys_obj:SetPos(pos) -- 118
					phys_obj:SetAngles(ang) -- 119
					if force then -- 120
						if bidx == hidx then -- 121
							phys_obj:ApplyForceCenter(force * 1.5) -- 122
						else -- 124
							phys_obj:ApplyForceCenter(force) -- 124
						end -- 121
					else -- 126
						if bidx == hidx then -- 126
							phys_obj:SetVelocity(vel * 1.5) -- 127
						else -- 129
							phys_obj:SetVelocity(vel) -- 129
						end -- 126
					end -- 120
				end -- 117
			end -- 129
		end -- 82
		self:SetNWEntity("ragdoll", rag) -- 130
		return rag -- 131
	end, -- 77
	SnapFromRagdollClone = function(self) -- 132
		local rag = self:Ragdoll() -- 133
		if rag and IsValid(rag) then -- 134
			self:SetPos(rag:GetPos()) -- 135
			return rag:Remove() -- 136
		end -- 134
	end, -- 132
	DeathRagdoll = function(self, dmg) -- 137
		local force = dmg:GetDamageForce() -- 138
		if dmg:IsDamageType(DMG_BULLET + DMG_CLUB + DMG_CRUSH) then -- 139
			force = force / 20 -- 139
		end -- 139
		local rag = self:MakeRagdollClone(force) -- 140
		if rag and IsValid(rag) then -- 141
			rag:SetNWBool("corpse", true) -- 143
			rag:SetNWInt("decomp_start", CurTime()) -- 144
			rag:SetNWInt("decomp_finish", CurTime() + 75) -- 145
			rag:SetNWInt("decomp_stage", 1) -- 146
			local jt = self:getJobTable() -- 147
			do -- 148
				local _obj_0 = jt.HandleRagdoll -- 148
				if _obj_0 ~= nil then -- 148
					_obj_0(rag, self) -- 148
				end -- 148
			end -- 148
		end -- 141
		if self:LastHitGroup() == HITGROUP_HEAD then -- 149
			local bidx = self:LookupBone("ValveBiped.Bip01_Head1") -- 150
			if bidx then -- 151
				return GAMEMODE:ExplodeHead(rag, bidx) -- 152
			end -- 151
		end -- 149
	end -- 137
}) do -- 153
	pmeta[k] = v -- 64
end -- 64
for k, v in pairs({ -- 156
	ExplodeHead = function(self, rag, bidx) -- 156
		if (rag:GetClass() == "prop_ragdoll") and (not rag:GetNWBool("headless")) then -- 157
			rag:SetNWBool("headless", true) -- 159
			rag:SetNWBool("alive", false) -- 160
			if string.find(rag:GetModel(), "models/liver_failure") then -- 161
				rag:SetBodygroup(0, 3) -- 162
				local _list_0 = { -- 163
					8, -- 163
					7, -- 163
					6, -- 163
					5, -- 163
					4, -- 163
					3 -- 163
				} -- 163
				for _index_0 = 1, #_list_0 do -- 163
					local slot = _list_0[_index_0] -- 163
					rag:SetBodygroup(slot, 0) -- 164
				end -- 164
			else -- 166
				rag:ManipulateBoneScale(bidx, Vector(0, 0, 0)) -- 166
			end -- 161
			timer.Simple((FrameTime() * 3), function() -- 168
				if IsValid(rag) then -- 169
					rag:EmitSound("placenta/head_explodie_0" .. tostring(math.random(1, 4)) .. ".ogg", 100, 100, 1) -- 170
					return rag:EmitSound("physics/flesh/flesh_squishy_impact_hard" .. tostring(math.random(1, 4)) .. ".wav", 100, 100, 1) -- 171
				end -- 169
			end) -- 168
			util.Blood(rag:GetBonePosition(bidx), math.random(12, 16), Vector(0, 0, 1 + math.random(2)), 128) -- 173
			for i = 1, 6 do -- 175
				local gib = ents.Create("gib") -- 176
				gib:SetModel("models/mosi/fnv/props/gore/gorehead0" .. tostring(i) .. ".mdl") -- 178
				gib:SetPos(rag:GetBonePosition(bidx)) -- 179
				gib:SetCollisionGroup(COLLISION_GROUP_WEAPON) -- 180
				gib:SetMoveType(MOVETYPE_VPHYSICS) -- 181
				gib:Spawn() -- 182
				local phys = gib:GetPhysicsObject() -- 184
				if IsValid(phys) then -- 185
					phys:SetVelocity(Vector(math.Rand(-1, 1), math.Rand(-1, 1), math.Rand(-1, 1)) * math.random(100, 200)) -- 186
				end -- 185
				SafeRemoveEntityDelayed(gib, math.random(55, 65)) -- 188
			end -- 189
		end -- 157
	end -- 156
}) do -- 190
	GAMEMODE[k] = v -- 155
end -- 155
local do_player_death -- 192
do_player_death = function(ply, attacker, dmg) -- 192
	local rag = ply:DeathRagdoll(dmg) -- 193
	local wep = ply:GetActiveWeapon() -- 194
	local can_drop = hook.Call("canDropWeapon", self, ply, weapon) -- 195
	if (GAMEMODE.Config.dropweapondeath or ply.dropWeaponOnDeath) and wep:IsValid() and can_drop then -- 196
		ply:dropDRPWeapon(wep) -- 197
	end -- 196
	if dmg:IsDamageType(DMG_BLAST) and dmg:GetDamage() > 30 then -- 199
		timer.Simple(0.02, function() -- 200
			rag = ply:Ragdoll() -- 201
			local pos = rag:GetPos() -- 202
			local vel = rag:GetVelocity() -- 203
			local where = rag:GetPos() -- 204
			rag:Remove() -- 205
			for i = 1, #gibs do -- 206
				local gib = ents.Create("gib") -- 207
				gib:SetModel(gibs[i]) -- 209
				gib:SetPos(pos) -- 210
				gib:SetCollisionGroup(COLLISION_GROUP_NONE) -- 211
				gib:SetMoveType(MOVETYPE_VPHYSICS) -- 212
				gib:PhysicsInit(SOLID_VPHYSICS) -- 213
				gib:Spawn() -- 214
				local phys = gib:GetPhysicsObject() -- 215
				if IsValid(phys) then -- 216
					phys:SetVelocity(vel) -- 216
				end -- 216
				SafeRemoveEntityDelayed(gib, math.random(55, 65)) -- 217
			end -- 217
			ply:changeTeam(TEAM_GHOST) -- 218
			ply:Spawn() -- 219
			return ply:SetPos(where) -- 220
		end) -- 200
	end -- 199
	return -- 221
end -- 192
hook.Add("DoPlayerDeath", "evilrp_ragdolls", do_player_death) -- 223
local Skin_Corpse -- 225
do -- 225
	local _class_0 -- 225
	local _parent_0 = SOUND -- 225
	local _base_0 = { -- 225
		sound = (function() -- 226
			local _accum_0 = { } -- 226
			local _len_0 = 1 -- 226
			for i = 1, 3 do -- 226
				_accum_0[_len_0] = "physics/flesh/flesh_bloody_impact_hard" .. tostring(i) .. ".wav" -- 226
				_len_0 = _len_0 + 1 -- 226
			end -- 226
			return _accum_0 -- 226
		end)() -- 225
	} -- 225
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 226
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 225
			_base_0[_key_0] = _val_0 -- 225
		end -- 225
	end -- 226
	if _base_0.__index == nil then -- 225
		_base_0.__index = _base_0 -- 225
	end -- 226
	setmetatable(_base_0, _parent_0.__base) -- 225
	_class_0 = setmetatable({ -- 225
		__init = function(self, ...) -- 225
			return _class_0.__parent.__init(self, ...) -- 225
		end, -- 225
		__base = _base_0, -- 225
		__name = "Skin_Corpse", -- 225
		__parent = _parent_0 -- 225
	}, { -- 225
		__index = function(cls, name) -- 225
			local val = rawget(_base_0, name) -- 225
			if val == nil then -- 225
				local parent = rawget(cls, "__parent") -- 225
				if parent then -- 225
					return parent[name] -- 225
				end -- 225
			else -- 225
				return val -- 225
			end -- 225
		end, -- 225
		__call = function(cls, ...) -- 225
			local _self_0 = setmetatable({ }, _base_0) -- 225
			cls.__init(_self_0, ...) -- 225
			return _self_0 -- 225
		end -- 225
	}) -- 225
	_base_0.__class = _class_0 -- 225
	if _parent_0.__inherited then -- 225
		_parent_0.__inherited(_parent_0, _class_0) -- 225
	end -- 225
	Skin_Corpse = _class_0 -- 225
end -- 226
local entity_take_damage -- 228
entity_take_damage = function(rag, dmg) -- 228
	if not (rag:GetClass() == "prop_ragdoll") then -- 229
		return -- 229
	end -- 229
	if not rag:GetNWBool("corpse") then -- 230
		return -- 230
	end -- 230
	local ct = CurTime() -- 231
	local bidx = rag:LookupBone("ValveBiped.Bip01_Head1") -- 233
	local dpos = dmg:GetDamagePosition() -- 234
	local fdir = dmg:GetDamageForce() -- 235
	if not fdir then -- 236
		fdir = VectorRand() * 80 -- 236
	end -- 236
	util.Blood(dpos, (dmg:GetDamage() / 4), fdir, dmg:GetDamage() * 2) -- 237
	if bidx and (not rag:GetNWBool("headless")) and dpos:DistToSqr(rag:GetBonePosition(bidx)) < 40 then -- 238
		if math.random(100) <= dmg:GetDamage() then -- 239
			GAMEMODE:ExplodeHead(rag, bidx) -- 239
		end -- 239
	end -- 238
	local attacker = dmg:GetAttacker() -- 241
	if IsValid(attacker) and attacker:IsPlayer() then -- 242
		local decomp = rag:GetNWInt("decomp_stage") -- 243
		local wep = attacker:GetActiveWeapon() -- 244
		if decomp == 1 and wep.SkinHarvest then -- 245
			local amt = math.random(1, 2) -- 246
			for i = 1, amt do -- 247
				rag:EmitSound("Skin_Corpse") -- 248
				util.Effect("evilrp_blood", ed) -- 249
				local skin = ents.Create("item/food/skin") -- 250
				skin:SetPos(dpos) -- 252
				skin:Spawn() -- 253
				skin:Activate() -- 254
			end -- 254
			rag:SetNWInt("decomp_finish", ct) -- 255
		end -- 245
	end -- 242
	if dmg:IsDamageType(DMG_BURN) and rag:GetNWInt("corpse") and math.random(1, 5) == 3 and rag:GetNWInt("decomp_stage") < 3 then -- 257
		rag:SetNWInt("decomp_finish", ct) -- 258
	end -- 257
	return -- 259
end -- 228
hook.Add("EntityTakeDamage", "evilrp_ragdolls", entity_take_damage) -- 261
local ghost_on_ragdoll_remove -- 263
ghost_on_ragdoll_remove = function(ent) -- 263
	if not SERVER then -- 264
		return -- 264
	end -- 264
	if true then -- 265
		return -- 265
	end -- 265
	if ent:GetClass() == "prop_ragdoll" then -- 266
		local ply = ent:GetNWEntity("player", NULL) -- 267
		if not (ply and IsValid(ply)) then -- 268
			return -- 268
		end -- 268
		if not ply:Alive() then -- 269
			ply:changeTeam(TEAM_GHOST) -- 270
			local where = ent:GetPos() + Vector(0, 0, 8) -- 271
			ply:SetPos(where) -- 272
			ply:Spawn() -- 273
			MsgC(Color(200, 0, 0), "OOPS: " .. tostring(ply) .. "\n") -- 274
		end -- 269
	end -- 266
	return -- 275
end -- 263
return hook.Add("EntityRemoved", "evilrp_ragdolls", ghost_on_ragdoll_remove) -- 277
