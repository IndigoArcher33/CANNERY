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
			if string.find(rag:GetModel(), "models/skum/player") then -- 161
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
			local head_pos = rag:GetBonePosition(bidx) -- 175
			return timer.Simple(0, function() -- 176
				for i = 1, 6 do -- 177
					local _continue_0 = false -- 178
					repeat -- 178
						local gib = ents.Create("gib") -- 178
						if not IsValid(gib) then -- 179
							_continue_0 = true -- 179
							break -- 179
						end -- 179
						local mdl = "models/in/gibs/human/head_gib" .. tostring(i) .. ".mdl" -- 180
						gib:SetModel(mdl) -- 182
						gib:SetPos(head_pos + VectorRand() * 4) -- 183
						gib:SetAngles(AngleRand()) -- 184
						gib:SetMoveType(MOVETYPE_VPHYSICS) -- 186
						gib:PhysicsInit(SOLID_VPHYSICS) -- 187
						gib:Spawn() -- 188
						gib:Activate() -- 189
						gib:SetCollisionGroup(COLLISION_GROUP_DEBRIS) -- 190
						local phys = gib:GetPhysicsObject() -- 192
						if IsValid(phys) then -- 193
							phys:EnableMotion(true) -- 194
							phys:EnableGravity(true) -- 195
							phys:Wake() -- 196
							phys:SetVelocity(VectorRand() * math.random(100, 200)) -- 197
							phys:AddAngleVelocity(VectorRand() * 200) -- 198
							timer.Simple(0.5, function() end) -- 199
						end -- 193
						SafeRemoveEntityDelayed(gib, math.random(55, 65)) -- 200
						_continue_0 = true -- 178
					until true -- 201
					if not _continue_0 then -- 201
						break -- 201
					end -- 201
				end -- 201
			end) -- 201
		end -- 157
	end -- 156
}) do -- 202
	GAMEMODE[k] = v -- 155
end -- 155
local do_player_death -- 204
do_player_death = function(ply, attacker, dmg) -- 204
	local rag = ply:DeathRagdoll(dmg) -- 205
	local wep = ply:GetActiveWeapon() -- 206
	local can_drop = hook.Call("canDropWeapon", self, ply, weapon) -- 207
	if (GAMEMODE.Config.dropweapondeath or ply.dropWeaponOnDeath) and wep:IsValid() and can_drop then -- 208
		ply:dropDRPWeapon(wep) -- 209
	end -- 208
	if dmg:IsDamageType(DMG_BLAST) and dmg:GetDamage() > 30 then -- 211
		timer.Simple(0.02, function() -- 212
			rag = ply:Ragdoll() -- 213
			local pos = rag:GetPos() -- 214
			local vel = rag:GetVelocity() -- 215
			local where = rag:GetPos() -- 216
			rag:Remove() -- 217
			for i = 1, #gibs do -- 218
				local gib = ents.Create("gib") -- 219
				gib:SetModel(gibs[i]) -- 221
				gib:SetPos(pos) -- 222
				gib:SetCollisionGroup(COLLISION_GROUP_NONE) -- 223
				gib:SetMoveType(MOVETYPE_VPHYSICS) -- 224
				gib:PhysicsInit(SOLID_VPHYSICS) -- 225
				gib:Spawn() -- 226
				local phys = gib:GetPhysicsObject() -- 227
				if IsValid(phys) then -- 228
					phys:SetVelocity(vel) -- 228
				end -- 228
				SafeRemoveEntityDelayed(gib, math.random(55, 65)) -- 229
			end -- 229
			ply:changeTeam(TEAM_GHOST) -- 230
			ply:Spawn() -- 231
			return ply:SetPos(where) -- 232
		end) -- 212
	end -- 211
	return -- 233
end -- 204
hook.Add("DoPlayerDeath", "evilrp_ragdolls", do_player_death) -- 235
local Skin_Corpse -- 237
do -- 237
	local _class_0 -- 237
	local _parent_0 = SOUND -- 237
	local _base_0 = { -- 237
		sound = (function() -- 238
			local _accum_0 = { } -- 238
			local _len_0 = 1 -- 238
			for i = 1, 3 do -- 238
				_accum_0[_len_0] = "physics/flesh/flesh_bloody_impact_hard" .. tostring(i) .. ".wav" -- 238
				_len_0 = _len_0 + 1 -- 238
			end -- 238
			return _accum_0 -- 238
		end)() -- 237
	} -- 237
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 238
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 237
			_base_0[_key_0] = _val_0 -- 237
		end -- 237
	end -- 238
	if _base_0.__index == nil then -- 237
		_base_0.__index = _base_0 -- 237
	end -- 238
	setmetatable(_base_0, _parent_0.__base) -- 237
	_class_0 = setmetatable({ -- 237
		__init = function(self, ...) -- 237
			return _class_0.__parent.__init(self, ...) -- 237
		end, -- 237
		__base = _base_0, -- 237
		__name = "Skin_Corpse", -- 237
		__parent = _parent_0 -- 237
	}, { -- 237
		__index = function(cls, name) -- 237
			local val = rawget(_base_0, name) -- 237
			if val == nil then -- 237
				local parent = rawget(cls, "__parent") -- 237
				if parent then -- 237
					return parent[name] -- 237
				end -- 237
			else -- 237
				return val -- 237
			end -- 237
		end, -- 237
		__call = function(cls, ...) -- 237
			local _self_0 = setmetatable({ }, _base_0) -- 237
			cls.__init(_self_0, ...) -- 237
			return _self_0 -- 237
		end -- 237
	}) -- 237
	_base_0.__class = _class_0 -- 237
	if _parent_0.__inherited then -- 237
		_parent_0.__inherited(_parent_0, _class_0) -- 237
	end -- 237
	Skin_Corpse = _class_0 -- 237
end -- 238
local entity_take_damage -- 240
entity_take_damage = function(rag, dmg) -- 240
	if not (rag:GetClass() == "prop_ragdoll") then -- 241
		return -- 241
	end -- 241
	if not rag:GetNWBool("corpse") then -- 242
		return -- 242
	end -- 242
	local ct = CurTime() -- 243
	local bidx = rag:LookupBone("ValveBiped.Bip01_Head1") -- 245
	local dpos = dmg:GetDamagePosition() -- 246
	local fdir = dmg:GetDamageForce() -- 247
	if not fdir then -- 248
		fdir = VectorRand() * 80 -- 248
	end -- 248
	util.Blood(dpos, (dmg:GetDamage() / 4), fdir, dmg:GetDamage() * 2) -- 249
	if bidx and (not rag:GetNWBool("headless")) and dpos:DistToSqr(rag:GetBonePosition(bidx)) < 40 then -- 250
		if math.random(100) <= dmg:GetDamage() then -- 251
			GAMEMODE:ExplodeHead(rag, bidx) -- 251
		end -- 251
	end -- 250
	local attacker = dmg:GetAttacker() -- 253
	if IsValid(attacker) and attacker:IsPlayer() then -- 254
		local decomp = rag:GetNWInt("decomp_stage") -- 255
		local wep = attacker:GetActiveWeapon() -- 256
		if IsValid(wep) and wep.SkinHarvest and decomp < DSTAGE_BONES and not rag.Skinned then -- 258
			rag.Skinned = true -- 259
			rag:EmitSound("Skin_Corpse") -- 260
			local ed = EffectData() -- 261
			ed:SetOrigin(dpos) -- 262
			util.Effect("evilrp_blood", ed) -- 263
			local meat = ents.Create("item/food/mysterymeat") -- 264
			meat:SetPos(dpos) -- 266
			meat:Spawn() -- 267
			meat:Activate() -- 268
			rag:SetNWInt("decomp_finish", ct) -- 269
		end -- 258
	end -- 254
	if dmg:IsDamageType(DMG_BURN) and rag:GetNWInt("corpse") and math.random(1, 5) == 3 and rag:GetNWInt("decomp_stage") < 3 then -- 271
		rag:SetNWInt("decomp_finish", ct) -- 272
	end -- 271
	return -- 273
end -- 240
return hook.Add("EntityTakeDamage", "evilrp_ragdolls", entity_take_damage) -- 275
