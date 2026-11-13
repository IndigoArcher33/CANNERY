-- [yue]: autorun/sh_weapon.yue
local Register = weapons.Register -- 1
local lower, Left = string.lower, string.Left -- 2
local TraceLine = util.TraceLine -- 3
do -- 4
	local _class_0 -- 4
	local _base_0 = { } -- 4
	if _base_0.__index == nil then -- 4
		_base_0.__index = _base_0 -- 4
	end -- 25
	_class_0 = setmetatable({ -- 4
		__init = function(self) -- 25
			return self:SetHoldType("normal") -- 25
		end, -- 4
		__base = _base_0, -- 4
		__name = "WEAPON" -- 4
	}, { -- 4
		__index = _base_0, -- 4
		__call = function(cls, ...) -- 4
			local _self_0 = setmetatable({ }, _base_0) -- 4
			cls.__init(_self_0, ...) -- 4
			return _self_0 -- 4
		end -- 4
	}) -- 4
	_base_0.__class = _class_0 -- 4
	local self = _class_0; -- 4
	self.__inherited = function(self, child) -- 5
		do -- 6
			local _with_0 = getmetatable(child) -- 6
			_with_0.__call = function(self, where, ...) -- 7
				local ent -- 8
				if isvector(where) then -- 9
					ent = Create(self.__barcode) -- 10
					ent:SetPos(where) -- 11
					ent:Spawn() -- 12
				elseif isentity(where) and where:IsPlayer() then -- 13
					ent = where:Give(self.__barcode) -- 14
				end -- 9
				ent.__class = ent.BaseClass -- 15
				self.__init(ent, ...) -- 16
				return ent -- 17
			end -- 7
		end -- 6
		local fields -- 18
		do -- 18
			local _tbl_0 = { } -- 18
			for k, v in pairs(child.__base) do -- 18
				if Left(k, 2) ~= "__" then -- 18
					_tbl_0[k] = v -- 18
				end -- 18
			end -- 18
			fields = _tbl_0 -- 18
		end -- 18
		fields.Base = fields.Base or self.__barcode -- 19
		fields.Spawnable = fields.Spawnable or self.Spawnable -- 20
		fields.Category = fields.Category or self.Category -- 21
		child.__barcode = tostring(self.__barcode and self.__barcode .. '/' or '') .. tostring(lower(rawget(child, '__weapon') or child.__name)) -- 22
		Register(fields, child.__barcode) -- 23
		return MsgC(Color(0, 200, 0), "+WEAPON: " .. tostring(child.__barcode) .. "\n") -- 24
	end -- 5
	WEAPON = _class_0 -- 4
end -- 25
local AMMO_NONE = 0 -- 27
local AMMO_NORMAL = 1 -- 28
local AMMO_NOMAG = 2 -- 29
local AMMO_INTERNAL = 3 -- 30
DEFINE_BASECLASS("weapon_base") -- 32
local index = { -- 35
	["pistol"] = ACT_HL2MP_IDLE_PISTOL, -- 35
	["smg"] = ACT_HL2MP_IDLE_SMG1, -- 36
	["grenade"] = ACT_HL2MP_IDLE_GRENADE, -- 37
	["ar2"] = ACT_HL2MP_IDLE_AR2, -- 38
	["shotgun"] = ACT_HL2MP_IDLE_SHOTGUN, -- 39
	["rpg"] = ACT_HL2MP_IDLE_RPG, -- 40
	["physgun"] = ACT_HL2MP_IDLE_PHYSGUN, -- 41
	["crossbow"] = ACT_HL2MP_IDLE_CROSSBOW, -- 42
	["melee"] = ACT_HL2MP_IDLE_MELEE, -- 43
	["slam"] = ACT_HL2MP_IDLE_SLAM, -- 44
	["normal"] = ACT_HL2MP_IDLE, -- 45
	["fist"] = ACT_HL2MP_IDLE_FIST, -- 46
	["melee2"] = ACT_HL2MP_IDLE_MELEE2, -- 47
	["passive"] = ACT_HL2MP_IDLE_PASSIVE, -- 48
	["knife"] = ACT_HL2MP_IDLE_KNIFE, -- 49
	["duel"] = ACT_HL2MP_IDLE_DUEL, -- 50
	["camera"] = ACT_HL2MP_IDLE_CAMERA, -- 51
	["magic"] = ACT_HL2MP_IDLE_MAGIC, -- 52
	["revolver"] = ACT_HL2MP_IDLE_REVOLVER -- 53
} -- 34
local replacements = { -- 57
	[ACT_HL2MP_IDLE_PISTOL] = ACT_HL2MP_IDLE_REVOLVER, -- 57
	[ACT_HL2MP_WALK_PISTOL] = ACT_HL2MP_WALK_REVOLVER, -- 58
	[ACT_HL2MP_RUN_PISTOL] = ACT_HL2MP_RUN_REVOLVER, -- 59
	[ACT_HL2MP_IDLE_SHOTGUN] = ACT_HL2MP_IDLE_AR2, -- 60
	[ACT_HL2MP_IDLE_CROUCH_SHOTGUN] = ACT_HL2MP_IDLE_CROUCH_AR2, -- 61
	[ACT_HL2MP_WALK_SHOTGUN] = ACT_HL2MP_WALK_AR2, -- 62
	[ACT_HL2MP_WALK_CROUCH_SHOTGUN] = ACT_HL2MP_WALK_CROUCH_AR2, -- 63
	[ACT_HL2MP_RUN_SHOTGUN] = ACT_HL2MP_RUN_AR2, -- 64
	[ACT_HL2MP_WALK_CROUCH_PASSIVE] = ACT_HL2MP_WALK_CROUCH, -- 65
	[ACT_HL2MP_IDLE_CROUCH_PASSIVE] = ACT_HL2MP_IDLE_CROUCH -- 66
} -- 56
local ease_in = math.ease.InQuad -- 69
local ease_out = math.ease.OutQuad -- 70
local ease = math.ease.OutBack -- 71
local HL2_BOB_VERTICAL = 0.5 -- 73
local HL2_BOB_LATERAL = HL2_BOB_VERTICAL * 2 -- 74
local HL2_BOB = 0.5 -- 75
local bob_time = 0 -- 77
local last_bob_time = 0 -- 78
if SERVER then -- 80
	util.AddNetworkString("evilrp_toggle_holster") -- 81
	local toggle_holster -- 82
	toggle_holster = function(len, ply) -- 82
		if ply:Team() == TEAM_GHOST then -- 83
			return -- 83
		end -- 83
		if not ply:Alive() then -- 84
			return -- 84
		end -- 84
		if ply:Fallen() then -- 85
			return -- 85
		end -- 85
		local wep = ply:GetActiveWeapon() -- 86
		if wep == NULL then -- 87
			return -- 87
		end -- 87
		if not wep.SetLower then -- 88
			return -- 88
		end -- 88
		wep:SetNextPrimaryFire(CurTime() + .6) -- 89
		if wep:CanLower() then -- 90
			return wep:SetLower(not wep:GetLowered()) -- 91
		else -- 93
			return wep:SetLower(false) -- 93
		end -- 90
	end -- 82
	net.Receive("evilrp_toggle_holster", toggle_holster) -- 94
end -- 80
local resolve_bodygroup -- 105
resolve_bodygroup = function(ent, key) -- 105
	if isnumber(key) then -- 106
		return key -- 106
	end -- 106
	local id = ent:FindBodygroupByName(key) -- 107
	return id ~= -1 and id or nil -- 108
end -- 105
local resolve_submaterial -- 110
resolve_submaterial = function(ent, key) -- 110
	if isnumber(key) then -- 111
		return key -- 111
	end -- 111
	for i, path in ipairs(ent:GetMaterials()) do -- 112
		if path == key or string.GetFileFromFilename(path) == key then -- 113
			return i - 1 -- 113
		end -- 113
	end -- 113
	return nil -- 114
end -- 110
local model_materials = { } -- 118
local copied_params = { -- 120
	"$basetexture", -- 120
	"$bumpmap", -- 120
	"$normalmap", -- 120
	"$detail", -- 120
	"$detailscale", -- 120
	"$detailblendfactor", -- 120
	"$detailblendmode", -- 121
	"$envmap", -- 121
	"$envmapmask", -- 121
	"$envmaptint", -- 121
	"$color", -- 121
	"$surfaceprop" -- 121
} -- 119
local resolve_material -- 123
resolve_material = function(path) -- 123
	if SERVER or path == "" then -- 124
		return path -- 124
	end -- 124
	local cached = model_materials[path] -- 125
	if cached then -- 126
		return cached -- 126
	end -- 126
	local result = path -- 127
	local mat = Material(path) -- 128
	if not mat:IsError() then -- 129
		local shader = lower(mat:GetShader()) -- 130
		if shader:find("lightmapped") or shader:find("worldvertextransition") or shader:find("worldtwotextureblend") then -- 131
			local params = { } -- 132
			for _index_0 = 1, #copied_params do -- 133
				local key = copied_params[_index_0] -- 133
				local value = mat:GetString(key) -- 134
				if value and value ~= "" then -- 135
					params[key] = value -- 135
				end -- 135
			end -- 135
			local name = "evilrp_model_" .. tostring(path:gsub('[^%w_]', '_')) -- 136
			CreateMaterial(name, "VertexLitGeneric", params) -- 137
			result = "!" .. tostring(name) -- 138
		end -- 131
	end -- 129
	model_materials[path] = result -- 139
	return result -- 140
end -- 123
local apply_appearance -- 142
apply_appearance = function(ent, appearance) -- 142
	if not (appearance and IsValid(ent)) then -- 143
		return -- 143
	end -- 143
	if appearance.Skin then -- 144
		ent:SetSkin(appearance.Skin) -- 144
	end -- 144
	if appearance.Bodygroups then -- 145
		for key, value in pairs(appearance.Bodygroups) do -- 146
			local id = resolve_bodygroup(ent, key) -- 147
			if id then -- 148
				ent:SetBodygroup(id, value) -- 148
			end -- 148
		end -- 148
	end -- 145
	if appearance.Material then -- 149
		ent:SetMaterial(resolve_material(appearance.Material)) -- 149
	end -- 149
	if appearance.SubMaterials then -- 150
		for key, mat in pairs(appearance.SubMaterials) do -- 151
			local id = resolve_submaterial(ent, key) -- 152
			if id then -- 153
				ent:SetSubMaterial(id, resolve_material(mat)) -- 153
			end -- 153
		end -- 153
	end -- 150
end -- 142
local reset_appearance -- 155
reset_appearance = function(ent, appearance) -- 155
	if not (appearance and IsValid(ent)) then -- 156
		return -- 156
	end -- 156
	if appearance.Skin then -- 157
		ent:SetSkin(0) -- 157
	end -- 157
	if appearance.Bodygroups then -- 158
		for key in pairs(appearance.Bodygroups) do -- 159
			local id = resolve_bodygroup(ent, key) -- 160
			if id then -- 161
				ent:SetBodygroup(id, 0) -- 161
			end -- 161
		end -- 161
	end -- 158
	if appearance.Material then -- 162
		ent:SetMaterial("") -- 162
	end -- 162
	if appearance.SubMaterials then -- 163
		return ent:SetSubMaterial() -- 163
	end -- 163
end -- 155
do -- 165
	local _class_0 -- 165
	local _parent_0 = WEAPON -- 165
	local _base_0 = { -- 165
		__weapon = "evil_weapon", -- 167
		Base = "weapon_base", -- 168
		Category = "EvilRP", -- 170
		m_WeaponDeploySpeed = 1, -- 172
		DrawWeaponInfoBox = false, -- 174
		ViewModelTargetFOV = 54, -- 175
		ViewModelFOV = 54, -- 177
		HoldType = "ar2", -- 178
		LowerHoldType = "passive", -- 180
		CustomHoldType = { }, -- 181
		CustomLowerHoldType = { }, -- 183
		Firearm = true, -- 184
		ShowAmmoCheck = false, -- 186
		Firemode = -1, -- 188
		Primary = { -- 189
			Ammo = "", -- 189
			Cost = 1, -- 190
			ClipSize = -1, -- 192
			DefaultClip = 0, -- 193
			PumpAction = false, -- 195
			PumpSound = "", -- 196
			Damage = 0, -- 198
			Count = 1, -- 199
			Spread = Vector(0, 0, 0), -- 201
			Range = 1000, -- 203
			Accuracy = 12, -- 204
			RangeModifier = 0.9, -- 206
			Delay = 0.1, -- 208
			BurstDelay = 0, -- 210
			BurstEndDelay = 0, -- 211
			Recoil = { -- 214
				MinAng = angle_zero, -- 214
				MaxAng = angle_zero, -- 215
				Punch = 0, -- 216
				Ratio = 0 -- 217
			}, -- 213
			Reload = { -- 221
				Time = 0, -- 221
				Amount = math.huge, -- 222
				Shotgun = false, -- 223
				Sound = "" -- 224
			}, -- 220
			Sound = "", -- 227
			TracerName = "", -- 228
			TracerFrequency = 2 -- 229
		}, -- 232
		Secondary = { -- 233
			Ammo = "", -- 233
			ClipSize = -1, -- 234
			DefaultClip = 0, -- 235
			Automatic = false -- 236
		}, -- 239
		ViewOffset = Vector(), -- 241
		ApplyWorldModelAppearance = function(self) -- 241
			return apply_appearance(self, self.WorldModelAppearance) -- 241
		end, -- 243
		SetWorldModelAppearance = function(self, appearance) -- 243
			reset_appearance(self, self.WorldModelAppearance) -- 244
			self.WorldModelAppearance = appearance -- 245
			return self:ApplyWorldModelAppearance() -- 246
		end, -- 249
		PreDrawViewModel = function(self, vm, weapon, ply, flags) -- 249
			apply_appearance(vm, self.ViewModelAppearance) -- 250
			return -- 251
		end, -- 253
		PostDrawViewModel = function(self, vm, weapon, ply, flags) -- 253
			reset_appearance(vm, self.ViewModelAppearance) -- 254
			return -- 255
		end, -- 257
		GetAmmoType = function(self) -- 257
			local Ammo, ClipSize -- 258
			do -- 258
				local _obj_0 = self.Primary -- 258
				Ammo, ClipSize = _obj_0.Ammo, _obj_0.ClipSize -- 258
			end -- 258
			if Ammo == "" and ClipSize == -1 then -- 259
				return AMMO_NONE -- 260
			elseif Ammo == "" then -- 261
				return AMMO_INTERNAL -- 262
			elseif ClipSize == -1 then -- 263
				return AMMO_NOMAG -- 264
			else -- 266
				return AMMO_NORMAL -- 266
			end -- 259
		end, -- 268
		ConsumeAmmo = function(self) -- 268
			if self.AmmoType == AMMO_NONE then -- 269
				return -- 269
			end -- 269
			local Cost -- 271
			do -- 271
				local _obj_0 = self.Primary -- 271
				Cost = _obj_0.Cost -- 271
			end -- 271
			local ply = self:GetOwner() -- 272
			if self.AmmoType == AMMO_NOMAG then -- 273
				local cost = math.min(Cost, ply:GetAmmoCount(self.Primary.Ammo)) -- 274
				return ply:RemoveAmmo(cost, self.Primary.Ammo) -- 275
			else -- 277
				return self:TakePrimaryAmmo(math.min(Cost, self:Clip1())) -- 277
			end -- 273
		end, -- 279
		GetAmmo = function(self) -- 279
			do -- 280
				local _exp_0 = self.AmmoType -- 280
				if AMMO_NORMAL == _exp_0 or AMMO_INTERNAL == _exp_0 then -- 281
					return self:Clip1() -- 282
				elseif AMMO_NOMAG == _exp_0 then -- 283
					return self:GetOwner():GetAmmoCount(self.Primary.Ammo) -- 284
				end -- 284
			end -- 284
			return 1 -- 285
		end, -- 287
		CheckAmmo = function(self) -- 287
			if (self.ShowAmmoCheck == false) then -- 288
				self.ShowAmmoCheck = true -- 289
				return timer.Create("ShowAmmoCheck", 2, 1, function() -- 291
					self.ShowAmmoCheck = false -- 292
				end) -- 292
			elseif (timer.Exists("ShowAmmoCheck")) then -- 294
				timer.Remove("ShowAmmoCheck") -- 295
				return timer.Create("ShowAmmoCheck", 2, 1, function() -- 297
					self.ShowAmmoCheck = false -- 298
				end) -- 298
			end -- 288
		end, -- 300
		Initialize = function(self) -- 300
			self:SetFiremode(self.Firemode) -- 301
			self.AmmoType = self:GetAmmoType() -- 302
			return self:ApplyWorldModelAppearance() -- 303
		end, -- 305
		SetupDataTables = function(self) -- 305
			self:NetworkVar("Entity", "LastOwner") -- 306
			self:NetworkVar("Bool", "Lowered") -- 308
			self:NetworkVar("Bool", "Aiming") -- 309
			self:NetworkVar("Bool", "NeedPump") -- 310
			self:NetworkVar("Bool", "FirstReload") -- 311
			self:NetworkVar("Bool", "AbortReload") -- 312
			self:NetworkVar("Int", "Firemode") -- 314
			self:NetworkVar("Int", "BurstFired") -- 315
			self:NetworkVar("Float", "LowerTime") -- 317
			self:NetworkVar("Float", "NextIdle") -- 318
			self:NetworkVar("Float", "FinishReload") -- 319
			self:NetworkVar("Float", "NextFire") -- 321
			return self:NetworkVar("Float", "NextAltFire") -- 322
		end, -- 324
		OwnerChanged = function(self) -- 324
			local old = self:GetLastOwner() -- 325
			if IsValid(old) and old:IsPlayer() then -- 326
				old:SetFOV(0, 0.1, self) -- 326
			end -- 326
			local ply = self:GetOwner() -- 327
			if IsValid(ply) and ply:IsNPC() then -- 328
				self:SetHoldType(self.HoldType) -- 328
			end -- 328
			return self:SetLastOwner(ply) -- 329
		end, -- 331
		Deploy = function(self) -- 331
			self:SetLowerTime(0) -- 332
			self:SetLowered(true) -- 333
			self:SetHoldType(self.LowerHoldType) -- 334
			self:SetNextIdle(CurTime() + self:SequenceDuration()) -- 335
			return true -- 336
		end, -- 338
		Holster = function(self) -- 338
			self:SetFirstReload(false) -- 339
			self:SetAbortReload(false) -- 340
			self:SetFinishReload(0) -- 341
			local ply = self:GetOwner() -- 342
			if IsValid(ply) and ply:IsPlayer() then -- 343
				ply:SetFOV(0, 0.1, self) -- 343
			end -- 343
			return true -- 344
		end, -- 346
		CanLower = function(self) -- 346
			if not self:IsReady() then -- 347
				return false -- 347
			end -- 347
			if self:IsReloading() then -- 348
				return false -- 348
			end -- 348
			return true -- 349
		end, -- 351
		SetLower = function(self, lower) -- 351
			if self:GetLowered() ~= lower then -- 352
				self:SetLowered(lower) -- 353
				self:SetLowerTime(CurTime()) -- 354
				self:SetHoldType(lower and self.LowerHoldType or self.HoldType) -- 355
				local vm = self.Owner:GetViewModel() -- 356
				if lower then -- 357
					if self.HolsterAnim then -- 358
						vm:SendViewModelMatchingSequence(vm:LookupSequence(self.HolsterAnim)) -- 359
					end -- 358
				else -- 361
					if self.DrawAnim then -- 361
						vm:SendViewModelMatchingSequence(vm:LookupSequence(self.DrawAnim)) -- 362
					end -- 361
				end -- 357
				self:UpdateFOV(0.4) -- 363
			end -- 352
			self.Primary.Automatic = true -- 364
			return true -- 365
		end, -- 367
		PrimaryAttack = function(self) -- 367
			local ply = self:GetOwner() -- 368
			if (self:GetNextFire() > CurTime()) or (not self:CanPrimaryFire()) then -- 369
				return -- 369
			end -- 369
			return self:PrimaryFire() -- 370
		end, -- 372
		SecondaryAttack = function(self) -- 372
			return self:TryAltFire() -- 372
		end, -- 374
		HandleIdle = function(self) -- 374
			local idle = self:GetNextIdle() -- 375
			if idle > 0 and idle <= CurTime() then -- 376
				self:SendTranslatedWeaponAnim(ACT_VM_IDLE) -- 377
				return self:SetNextIdle(0) -- 378
			end -- 376
		end, -- 380
		HandlePump = function(self) -- 380
			if self:GetNeedPump() and (not self:IsReloading()) and ((self:GetNextFire() <= CurTime())) then -- 381
				if (not self.Primary.PumpOnEmpty) and (self:Clip1() == 0) then -- 382
					return -- 382
				end -- 382
				self:SendTranslatedWeaponAnim(ACT_SHOTGUN_PUMP) -- 383
				local snd = self.Primary.PumpSound -- 384
				if snd ~= "" and IsFirstTimePredicted() then -- 385
					self:EmitSound(snd) -- 385
				end -- 385
				local duration = self:SequenceDuration() -- 386
				self:SetNextFire(CurTime() + duration) -- 387
				self:SetNextIdle(CurTime() + duration) -- 388
				return self:SetNeedPump(false) -- 389
			end -- 381
		end, -- 391
		HandleBurst = function(self) -- 391
			if (self:GetBurstFired() > 0) and (CurTime() > self:GetNextFire() + engine.TickInterval()) then -- 392
				self:SetBurstFired(0) -- 393
				return self:SetNextFire(CurTime() + self:GetDelay()) -- 394
			end -- 392
		end, -- 396
		Think = function(self) -- 396
			self:HandleReload() -- 397
			self:HandleIdle() -- 398
			self:HandlePump() -- 399
			self:HandleBurst() -- 400
			self:HandleViewModel() -- 401
			return self:HandleAiming() -- 402
		end, -- 404
		OnReloaded = function(self) -- 404
			if self:GetHoldType() ~= "" then -- 404
				return self:SetWeaponHoldType(self:GetHoldType()) -- 404
			end -- 404
		end, -- 406
		OnRemove = function(self) -- 406
			local ply = self:GetOwner() -- 407
			if IsValid(ply) and ply:IsPlayer() then -- 408
				return ply:SetFOV(0, 0, self) -- 408
			end -- 408
		end, -- 410
		SetupMove = function(self, ply, mv) -- 410
			local fraction = self:GetLowerFraction() -- 411
			if not (fraction == 1) then -- 412
				local min = 200 -- 413
				if ply:Crouching() then -- 414
					min = math.min(min, ply:GetWalkSpeed() * ply:GetCrouchedWalkSpeed()) -- 414
				end -- 414
				local speed = math.Remap(fraction, 0, 1, min, ply:GetRunSpeed()) -- 415
				mv:SetMaxSpeed(speed) -- 416
				mv:SetMaxClientSpeed(speed) -- 417
			end -- 412
			if self:GetAiming() and not self:GetLowered() then -- 418
				local aim_speed = ply:GetWalkSpeed() * 0.3 -- 419
				mv:SetMaxSpeed(math.min(mv:GetMaxSpeed(), aim_speed)) -- 420
				return mv:SetMaxClientSpeed(math.min(mv:GetMaxClientSpeed(), aim_speed)) -- 421
			end -- 418
		end, -- 423
		OnRestore = function(self) -- 423
			self:SetFirstReload(false) -- 424
			self:SetAbortReload(false) -- 425
			self:SetBurstFired(0) -- 426
			self:SetLowerTime(0) -- 427
			self:SetNextIdle(CurTime()) -- 428
			self:SetFinishReload(0) -- 429
			self:SetNextFire(CurTime()) -- 430
			return self:SetNextAltFire(CurTime()) -- 431
		end, -- 433
		TranslateWeaponAnim = function(self, act) -- 433
			return act -- 433
		end, -- 435
		SendTranslatedWeaponAnim = function(self, act) -- 435
			act = self:TranslateWeaponAnim(act) -- 436
			if not act then -- 437
				return -- 437
			end -- 437
			return self:SendWeaponAnim(act) -- 438
		end, -- 440
		TranslateActivity = function(self, act) -- 440
			local translated -- 441
			if self:GetLowered() and (act == ACT_MP_RELOAD_STAND or ACT == ACT_MP_RELOAD_CROUCH) and index[self.HoldType] then -- 442
				translated = index[self.HoldType] + 6 -- 443
			end -- 442
			local custom = self:GetLowered() and self.CustomLowerHoldType or self.CustomHoldType -- 444
			if custom[act] then -- 445
				return custom[act] -- 445
			end -- 445
			if not translated then -- 446
				translated = BaseClass.TranslateActivity(self, act) -- 446
			end -- 446
			return replacements[translated] and replacements[translated] or translated -- 447
		end, -- 451
		CanPrimaryFire = function(self) -- 451
			if self:HandleAutoRaise() or self:HandleReloadAbort() then -- 452
				return false -- 452
			end -- 452
			if self:IsEmpty() then -- 453
				if not self:IsReloading() then -- 454
					self:EmitEmptySound() -- 454
				end -- 454
				self:SetNextFire(CurTime() + 0.2) -- 455
				self:ForceStopFire() -- 456
				return false -- 457
			end -- 453
			return true -- 458
		end, -- 460
		PrimaryFire = function(self) -- 460
			self:UpdateAutomatic() -- 461
			self:ConsumeAmmo() -- 462
			self:FireWeapon() -- 463
			local delay = self:GetDelay() -- 464
			self:ApplyRecoil() -- 465
			local pump_action = self:ShouldPump() -- 466
			if pump_action then -- 467
				self:SetNeedPump(true) -- 467
			end -- 467
			self:SetNextIdle(CurTime() + self:SequenceDuration()) -- 468
			return self:SetNextFire(CurTime() + delay) -- 469
		end, -- 473
		TryAltFire = function(self) -- 473
			if (self:GetNextAltFire() > CurTime()) or (not self:CanAltFire()) then -- 474
				return -- 474
			end -- 474
			return self:AltFire() -- 475
		end, -- 477
		CanAltFire = function(self) -- 477
			return true -- 477
		end, -- 479
		AltFire = function(self) end, -- 481
		UpdateAutomatic = function(self) -- 481
			local firemode = self:GetFiremode() -- 482
			if firemode == 0 then -- 483
				self.Primary.Automatic = false -- 484
			else -- 486
				self.Primary.Automatic = true -- 486
			end -- 483
			if firemode > 0 then -- 488
				local count = self:GetBurstFired() -- 489
				if count + 1 >= firemode then -- 490
					self:ForceStopFire() -- 491
					return self:SetBurstFired(0) -- 492
				else -- 494
					return self:SetBurstFired(count + 1) -- 494
				end -- 490
			end -- 488
		end, -- 496
		FireWeapon = function(self) -- 496
			local ply = self:GetOwner() -- 497
			self:EmitFireSound() -- 498
			self:SendTranslatedWeaponAnim(ACT_VM_PRIMARYATTACK) -- 499
			ply:SetAnimation(PLAYER_ATTACK1) -- 500
			local damage = self:GetDamage() -- 501
			local bullet = { -- 503
				Num = self.Primary.Count, -- 503
				Src = ply:GetShootPos(), -- 504
				Dir = self:GetShootDir(), -- 505
				Spread = self:GetSpread(), -- 506
				TracerName = self.Primary.TracerName, -- 507
				Tracer = self.Primary.TracerName == "" and 0 or self.Primary.TracerFrequency, -- 508
				Force = damage * 0.25, -- 509
				Damage = damage, -- 510
				Callback = function(attacker, tr, dmginfo) -- 511
					return dmginfo:ScaleDamage(self:GetDamageFalloff(tr.StartPos:Distance(tr.HitPos))) -- 512
				end -- 511
			} -- 502
			self:ModifyBulletTable(bullet) -- 514
			return ply:FireBullets(bullet) -- 515
		end, -- 517
		ModifyBulletTable = function(self, bullet) end, -- 519
		ShouldPump = function(self) -- 519
			return self.Primary.PumpAction -- 519
		end, -- 521
		GetDelay = function(self) -- 521
			local firemode = self:GetFiremode() -- 522
			if firemode > 0 then -- 524
				if (self:GetBurstFired() == 0) and (self.Primary.BurstEndDelay ~= 0) then -- 525
					return self.Primary.BurstEndDelay -- 526
				elseif self.Primary.BurstDelay ~= 0 then -- 527
					return self.Primary.BurstDelay -- 528
				end -- 525
			end -- 524
			local delay = self.Primary.Delay -- 530
			if delay == -1 then -- 531
				delay = self:SequenceDuration() -- 531
			end -- 531
			return delay -- 532
		end, -- 534
		GetDamage = function(self) -- 534
			return self.Primary.Damage -- 534
		end, -- 536
		GetDamageFalloff = function(self, distance) -- 536
			local falloff = 1 -- 537
			local min_damage = 0.2 -- 538
			local dist_mod = 1000 * falloff -- 539
			return math.max(self.Primary.RangeModifier ^ (distance / dist_mod), min_damage) -- 540
		end, -- 542
		GetRange = function(self) -- 542
			return self.Primary.Range, self.Primary.Accuracy -- 542
		end, -- 544
		GetSpread = function(self, range, accuracy) -- 544
			local range2, accuracy2 = self:GetRange() -- 545
			range = range or range2 -- 546
			accuracy = accuracy or accuracy2 -- 547
			local inches = accuracy / .75 -- 549
			local yards = (range / .75) / 36 -- 550
			local moa = (inches * 100) / yards -- 551
			local spread = math.rad(moa / 60) -- 553
			return Vector(spread, spread, 0) -- 554
		end, -- 556
		GetRecoilMultiplier = function(self) -- 556
			return math.tan(self:GetFOV() * (math.pi / 360)) * self:GetZoom() -- 556
		end, -- 558
		GetReloadTime = function(self) -- 558
			return self.Primary.Reload.Time > 0 and self.Primary.Reload.Time or self:SequenceDuration() -- 558
		end, -- 560
		GetZoom = function(self) -- 560
			if self:GetLowered() then -- 561
				return 1 -- 561
			end -- 561
			if self:GetAiming() then -- 562
				return 2 -- 562
			end -- 562
			return 1.25 -- 563
		end, -- 565
		IsReady = function(self) -- 565
			return CurTime() - self:GetLowerTime() >= 0.4 -- 565
		end, -- 567
		GetLowerFraction = function(self) -- 567
			local frac = math.Clamp(math.Remap(CurTime() - self:GetLowerTime(), 0, 0.4, 0, 1), 0, 1) -- 568
			if self:GetLowered() then -- 569
				return ease_out(frac) -- 569
			end -- 569
			return ease_in(1 - frac) -- 570
		end, -- 572
		HasCameraControl = function(self) -- 572
			local ply = self:GetOwner() -- 573
			if CLIENT and not ply:ShouldDrawLocalPlayer() then -- 574
				return true -- 574
			end -- 574
			return ply:GetViewEntity() == ply -- 575
		end, -- 577
		GetOwnerDefaultFOV = function(self) -- 577
			return self:GetOwner():GetInfoNum("fov_desired", 75) -- 577
		end, -- 579
		GetTargetFOV = function(self) -- 579
			local zoom = self:GetZoom() -- 580
			if zoom == 1 then -- 581
				return 0 -- 581
			end -- 581
			return self:GetOwnerDefaultFOV() / self:GetZoom() -- 582
		end, -- 584
		UpdateFOV = function(self, time) -- 584
			return self:GetOwner():SetFOV(self:GetTargetFOV(), time, self) -- 584
		end, -- 586
		GetFOV = function(self) -- 586
			return self:GetOwner():GetFOV() -- 586
		end, -- 588
		GetViewModel = function(self, index) -- 588
			return self:GetOwner():GetViewModel() -- 588
		end, -- 590
		IsEmpty = function(self) -- 590
			do -- 591
				local _exp_0 = self.AmmoType -- 591
				if AMMO_NORMAL == _exp_0 then -- 592
					return self:Clip1() < self.Primary.Cost -- 593
				elseif AMMO_NOMAG == _exp_0 then -- 594
					return self:GetOwner():GetAmmoCount(self.Primary.Ammo) < self.Primary.Cost -- 595
				elseif AMMO_INTERNAL == _exp_0 then -- 596
					return self:Clip1() < self.Primary.Cost -- 597
				end -- 597
			end -- 597
			return false -- 598
		end, -- 600
		GetShootDir = function(self) -- 600
			local ply = self:GetOwner() -- 601
			if ply:IsNPC() then -- 602
				return ply:GetAimVector() -- 602
			end -- 602
			return (ply:GetAimVector():Angle() + ply:GetViewPunchAngles()):Forward() -- 603
		end, -- 605
		HandleAutoRaise = function(self) -- 605
			if (self:GetLowered() or not self:IsReady()) and not self:IsReloading() then -- 606
				return true -- 608
			end -- 606
			return false -- 609
		end, -- 611
		IsAltFireHeld = function(self) -- 611
			local ply = self:GetOwner() -- 612
			if not IsValid(ply) or ply:IsNPC() then -- 613
				return false -- 613
			end -- 613
			return ply:KeyDown(IN_USE) and ply:KeyDown(IN_ATTACK) -- 614
		end, -- 616
		ForceStopFire = function(self) -- 616
			local ply = self:GetOwner() -- 617
			if not IsValid(ply) or not ply:IsPlayer() then -- 618
				return -- 618
			end -- 618
			return ply:ConCommand("-attack") -- 619
		end, -- 621
		DoAR2Impact = function(self, tr) -- 621
			if tr.HitSky then -- 622
				return -- 622
			end -- 622
			if not game.SinglePlayer() and not IsFirstTimePredicted() then -- 623
				return -- 623
			end -- 623
			local effect = EffectData() -- 624
			effect:SetOrigin(tr.HitPos + tr.HitNormal) -- 625
			effect:SetNormal(tr.HitNormal) -- 626
			return util.Effect("AR2Impact", effect) -- 627
		end, -- 629
		ApplyRecoil = function(self, recoil) -- 629
			local ply = self:GetOwner() -- 630
			if not ply:IsPlayer() then -- 631
				return -- 631
			end -- 631
			recoil = recoil or self.Primary.Recoil -- 632
			local seed = ply:GetCurrentCommand():CommandNumber() -- 633
			local mult = self:GetRecoilMultiplier() -- 634
			local pitch = -util.SharedRandom(tostring(self:EntIndex()) .. tostring(seed) .. "1", recoil.MinAng.p, recoil.MaxAng.p) * mult -- 635
			local yaw = -util.SharedRandom(tostring(self:EntIndex()) .. tostring(seed) .. "2", recoil.MinAng.y, recoil.MaxAng.y) * mult -- 636
			if game.SinglePlayer() or (CLIENT and IsFirstTimePredicted()) then -- 637
				ply:SetEyeAngles(ply:EyeAngles() + Angle(pitch, yaw, 0) * recoil.Punch) -- 638
			end -- 637
			return ply:ViewPunch(Angle(pitch, yaw, 0)) -- 639
		end, -- 641
		ApplyStaticRecoil = function(self, ang, recoil) -- 641
			local ply = self:GetOwner() -- 642
			if not ply:IsPlayer() then -- 643
				return -- 643
			end -- 643
			recoil = recoil or self.Primary.Recoil -- 644
			local seed = ply:GetCurrentCommand():CommandNumber() -- 645
			local mult = self:GetRecoilMultiplier() -- 646
			local pitch = ang.p * mult -- 647
			local yaw = ang.y * mult -- 648
			if game.SinglePlayer() or (CLIENT and IsFirstTimePredicted()) then -- 649
				ply:SetEyeAngles(ply:EyeAngles() + Angle(pitch, yaw, 0) * recoil.Punch) -- 650
			end -- 649
			return ply:ViewPunch(Angle(pitch, yaw, 0)) -- 651
		end, -- 653
		HandleReloadAbort = function(self) -- 653
			if self:IsReloading() then -- 654
				if self.Primary.Reload.Shotgun then -- 655
					self:SetAbortReload(true) -- 655
				end -- 655
				return true -- 656
			end -- 654
			return false -- 657
		end, -- 659
		IsReloading = function(self) -- 659
			return self:GetFinishReload() ~= 0 -- 659
		end, -- 661
		CanReload = function(self) -- 661
			if self.AmmoType ~= AMMO_NORMAL then -- 662
				return false -- 662
			end -- 662
			if self:GetNextFire() > CurTime() then -- 663
				return false -- 663
			end -- 663
			if self:IsReloading() or (self:Clip1() >= self.Primary.ClipSize) then -- 664
				return false -- 664
			end -- 664
			if self:GetOwner():GetAmmoCount(self.Primary.Ammo) <= 0 then -- 665
				return false -- 665
			end -- 665
			return true -- 666
		end, -- 668
		Reload = function(self) -- 668
			if not self:CanReload() then -- 669
				return -- 669
			end -- 669
			return self:StartReload() -- 670
		end, -- 672
		StartReload = function(self) -- 672
			local reload = self.Primary.Reload -- 673
			self:GetOwner():SetAnimation(PLAYER_RELOAD) -- 674
			if reload.Shotgun then -- 675
				self:SendTranslatedWeaponAnim(ACT_SHOTGUN_RELOAD_START) -- 676
				self:SetFirstReload(true) -- 677
			else -- 679
				self:SendTranslatedWeaponAnim(ACT_VM_RELOAD) -- 679
				self:EmitReloadSound() -- 680
			end -- 675
			local duration = self:GetReloadTime() -- 681
			local f = CurTime() + duration -- 682
			self:SetFinishReload(f) -- 683
			return self:SetNextIdle(f) -- 684
		end, -- 686
		HandleReload = function(self) -- 686
			local reload = self:GetFinishReload() -- 687
			if reload > 0 and reload <= CurTime() then -- 688
				return self:FinishReload() -- 688
			end -- 688
		end, -- 690
		CanAim = function(self, ply) -- 690
			local team = ply:Team() -- 691
			if team == TEAM_SOCIOSEC or team == TEAM_WARDEN then -- 692
				return true -- 692
			end -- 692
			if ply.HasPersona then -- 693
				if ply:HasPersona(PERSONA_KOMMANDER) or ply:HasPersona(PERSONA_LOGIKANT) then -- 694
					return true -- 694
				end -- 694
			end -- 693
			return false -- 695
		end, -- 697
		HandleAiming = function(self) -- 697
			local ply = self:GetOwner() -- 698
			local aim = ply:KeyDown(IN_ATTACK2) and self:IsReady() and not self:IsReloading() and self:CanAim(ply) -- 699
			if aim ~= self:GetAiming() then -- 700
				self:SetAiming(aim) -- 701
				return self:UpdateFOV(0.2) -- 702
			end -- 700
		end, -- 704
		FinishReload = function(self) -- 704
			local primary = self.Primary -- 705
			local reload = primary.Reload -- 706
			local ply = self:GetOwner() -- 707
			local amount = math.min(primary.ClipSize - self:Clip1(), reload.Amount) -- 708
			local first = self:GetFirstReload() -- 709
			if not first then -- 710
				local acount = ply:GetAmmoCount(primary.Ammo) -- 711
				self:SetAbortReload(true) -- 712
				amount = math.min(amount, acount) -- 713
				ply:RemoveAmmo(amount, primary.Ammo) -- 714
			end -- 710
			if reload.Shotgun then -- 715
				if not first then -- 716
					self:SetClip1(self:Clip1() + amount) -- 716
				end -- 716
				local pump = self:Clip1() == amount -- 717
				if self:Clip1() >= primary.ClipSize or amount <= 0 or self:GetAbortReload() then -- 718
					if pump and (not reload.DontFinishPump) then -- 719
						self:SendTranslatedWeaponAnim(primary.Reload.Act or ACT_SHOTGUN_RELOAD_FINISH) -- 720
						local duration = self:SequenceDuration() -- 721
						local d = CurTime() + duration -- 722
						self:SetNextFire(d) -- 723
						self:SetNextIdle(d) -- 724
					end -- 719
					self:SetAbortReload(false) -- 725
					self:SetFinishReload(0) -- 726
				else -- 728
					self:SendTranslatedWeaponAnim(ACT_VM_RELOAD) -- 728
					if self.GetFirstReload then -- 729
						self:SetFirstReload(false) -- 729
					end -- 729
					if (reload.Sound ~= "") and IsFirstTimePredicted() then -- 730
						self:EmitSound(reload.Sound) -- 730
					end -- 730
					local duration = self:SequenceDuration() -- 731
					local d = CurTime() + duration -- 732
					self:SetNextFire(d) -- 733
					self:SetNextIdle(d) -- 734
					self:SetFinishReload(CurTime() + duration) -- 735
				end -- 718
			else -- 737
				self:SetClip1(self:Clip1() + amount) -- 737
				self:SetFinishReload(0) -- 738
			end -- 715
			self.Primary.Automatic = true -- 739
		end, -- 741
		EmitEmptySound = function(self) -- 741
			return self:EmitSound(")weapons/pistol/pistol_empty.wav", 75, 100, 0.7, CHAN_STATIC) -- 741
		end, -- 743
		EmitFireSound = function(self) -- 743
			self:EmitSound(self.Primary.Sound) -- 744
			local pump = self.Primary.Pump -- 745
			if pump then -- 746
				return timer.Simple(pump.Delay or 0.4, function() -- 747
					if IsValid(self) then -- 748
						return self:EmitSound(pump.Sound) -- 749
					end -- 748
				end) -- 750
			end -- 746
		end, -- 751
		EmitReloadSound = function(self) -- 751
			local reload = self.Primary.Reload -- 752
			if reload.Sound ~= "" then -- 753
				return self:EmitSound(reload.Sound) -- 753
			end -- 753
		end, -- 755
		TranslateFOV = function(self, fov) -- 755
			if not IsValid(self:GetOwner()) then -- 756
				return fov -- 756
			end -- 756
			local desired = self:GetOwnerDefaultFOV() -- 757
			self.ViewModelFOV = self.ViewModelTargetFOV + (desired - fov) * 0.6 -- 758
			return fov -- 759
		end, -- 761
		HandleViewModel = function(self) -- 761
			if CLIENT then -- 762
				self.SwayScale = 1 -- 763
				self.BobScale = 1 -- 764
			end -- 762
		end, -- 766
		CalcView = function(self, ply, pos, ang, fov) -- 766
			if not self:HasCameraControl() then -- 767
				return -- 767
			end -- 767
			return pos, ang - ply:GetViewPunchAngles() * self.Primary.Recoil.Ratio, fov -- 768
		end, -- 770
		GetBobScale = function(self) -- 770
			return 1 -- 770
		end, -- 772
		GetSwayScale = function(self) -- 772
			return 2 -- 772
		end, -- 774
		AddViewmodelBob = function(self, pos, ang) -- 774
			local ply = self:GetOwner() -- 775
			local max_speed = ply:IsOnGround() and 160 or 500 -- 776
			local scale = self:GetBobScale() -- 777
			local speed = math.min(ply:GetVelocity():Length2D(), ply:GetRunSpeed()) -- 779
			local offset = math.Remap(speed, 0, max_speed, 0, 1) -- 780
			local ct = CurTime() -- 781
			bob_time = bob_time + ((ct - last_bob_time) * offset) -- 783
			last_bob_time = ct -- 784
			local cycle = bob_time - math.floor((bob_time / HL2_BOB_VERTICAL) * HL2_BOB_VERTICAL) -- 786
			cycle = cycle / HL2_BOB_VERTICAL -- 787
			if cycle < HL2_BOB then -- 789
				cycle = math.pi * (cycle / HL2_BOB) -- 790
			else -- 792
				cycle = math.pi + math.pi * (cycle - HL2_BOB) / (1 - HL2_BOB) -- 792
			end -- 789
			local vertical = speed * .005 * scale -- 794
			vertical = math.Clamp(vertical * .3 + vertical * .7 * math.sin(cycle), -7, 4) -- 795
			cycle = bob_time - math.floor((bob_time / HL2_BOB_LATERAL) * HL2_BOB_LATERAL) -- 797
			cycle = cycle / HL2_BOB_LATERAL -- 798
			if cycle < HL2_BOB then -- 800
				cycle = math.pi * (cycle / HL2_BOB) -- 801
			else -- 803
				cycle = math.pi + math.pi * (cycle - HL2_BOB) / (1 - HL2_BOB) -- 803
			end -- 800
			local lateral = speed * .005 * scale -- 805
			lateral = math.Clamp(lateral * .3 + lateral * .7 * math.sin(cycle), -7, 4) -- 806
			pos:Add(ang:Forward() * vertical * .1) -- 809
			pos:Add(ang:Right() * lateral * .8) -- 810
			pos:AddZ(vertical * .1 * scale) -- 811
			ang:SubPitch(vertical * .4) -- 813
			ang:SubYaw(lateral * .3) -- 814
			ang:AddRoll(vertical * .5) -- 815
			return ang -- 812
		end, -- 817
		GetViewModelPosition = function(self, pos, ang) -- 817
			local fraction = self:GetLowerFraction() -- 818
			local offset = self.ViewOffset -- 819
			pos, ang = LocalToWorld(offset, Angle(fraction * 15, 0, 0), pos, ang) -- 820
			local ply = self:GetOwner() -- 821
			if IsValid(ply) then -- 822
				local const = math.pi / 360 -- 823
				local fov, vmfov = ply:GetFOV(), self.ViewModelFOV -- 824
				local ratio = math.tan(math.min(fov, vmfov) * const) / math.tan(math.max(fov, vmfov) * const) -- 825
				ang = ang + ply:GetViewPunchAngles() * ratio * self.Primary.Recoil.Ratio -- 826
			end -- 822
			self:AddViewmodelBob(pos, ang) -- 827
			return pos, ang -- 828
		end, -- 830
		AdjustMouseSensitivity = function(self) -- 830
			if not self:HasCameraControl() then -- 831
				return 1 -- 831
			end -- 831
			local desired = self:GetOwnerDefaultFOV() -- 832
			local fov = self:GetFOV() -- 833
			return fov / desired -- 834
		end, -- 838
		DrawWorldModel = function(self, flags) -- 838
			apply_appearance(self, self.WorldModelAppearance) -- 839
			return self:DrawModel(flags) -- 840
		end, -- 842
		DrawWorldModelTranslucent = function(self, flags) -- 842
			return self:DrawWorldModel(flags) -- 842
		end -- 165
	} -- 165
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 842
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 165
			_base_0[_key_0] = _val_0 -- 165
		end -- 165
	end -- 842
	if _base_0.__index == nil then -- 165
		_base_0.__index = _base_0 -- 165
	end -- 842
	setmetatable(_base_0, _parent_0.__base) -- 165
	_class_0 = setmetatable({ -- 165
		__init = function(self, ...) -- 165
			return _class_0.__parent.__init(self, ...) -- 165
		end, -- 165
		__base = _base_0, -- 165
		__name = "EvilRP_Weapon", -- 165
		__parent = _parent_0 -- 165
	}, { -- 165
		__index = function(cls, name) -- 165
			local val = rawget(_base_0, name) -- 165
			if val == nil then -- 165
				local parent = rawget(cls, "__parent") -- 165
				if parent then -- 165
					return parent[name] -- 165
				end -- 165
			else -- 165
				return val -- 165
			end -- 165
		end, -- 165
		__call = function(cls, ...) -- 165
			local _self_0 = setmetatable({ }, _base_0) -- 165
			cls.__init(_self_0, ...) -- 165
			return _self_0 -- 165
		end -- 165
	}) -- 165
	_base_0.__class = _class_0 -- 165
	if _parent_0.__inherited then -- 165
		_parent_0.__inherited(_parent_0, _class_0) -- 165
	end -- 165
	EvilRP_Weapon = _class_0 -- 165
end -- 842
local _anon_func_0 = function(self) -- 1166
	local _obj_0 = self.ViewOffset -- 1166
	if _obj_0 ~= nil then -- 1166
		return _obj_0.Pos -- 1166
	end -- 1166
	return nil -- 1166
end -- 1166
do -- 844
	local _class_0 -- 844
	local _parent_0 = WEAPON -- 844
	local _base_0 = { -- 844
		Base = "weapon_base", -- 847
		Category = "EvilRP", -- 849
		m_WeaponDeploySpeed = 1, -- 851
		DrawWeaponInfoBox = false, -- 853
		ViewModelFOV = 54, -- 855
		HoldType = "melee", -- 856
		LowerHoldType = "normal", -- 858
		Primary = { -- 859
			Ammo = "", -- 859
			ClipSize = -1, -- 860
			DefaultClip = 0, -- 861
			Automatic = false, -- 862
			ChargeTime = 1, -- 864
			AutoSwing = true, -- 865
			Light = { -- 868
				Damage = 1, -- 868
				DamageType = DMG_CLUB, -- 869
				Range = 75, -- 871
				Delay = 0.1, -- 872
				Act = ACT_VM_HITCENTER, -- 874
				Sound = "" -- 876
			}, -- 867
			Heavy = { -- 879
				Damage = 1, -- 879
				DamageType = DMG_CLUB, -- 880
				Range = 75, -- 882
				Delay = 0.1, -- 883
				Act = ACT_VM_HITCENTER, -- 885
				Sound = "" -- 887
			} -- 878
		}, -- 889
		Secondary = { -- 890
			Ammo = "", -- 890
			ClipSize = -1, -- 891
			DefaultClip = 0, -- 892
			Automatic = false -- 893
		}, -- 895
		ChargeOffset = { -- 896
			Pos = Vector(), -- 896
			Ang = Angle() -- 897
		}, -- 900
		Initialize = function(self) -- 900
			return self:ApplyWorldModelAppearance() -- 900
		end, -- 902
		ApplyWorldModelAppearance = function(self) -- 902
			return apply_appearance(self, self.WorldModelAppearance) -- 902
		end, -- 904
		SetWorldModelAppearance = function(self, appearance) -- 904
			reset_appearance(self, self.WorldModelAppearance) -- 905
			self.WorldModelAppearance = appearance -- 906
			return self:ApplyWorldModelAppearance() -- 907
		end, -- 909
		PreDrawViewModel = function(self, vm, weapon, ply, flags) -- 909
			apply_appearance(vm, self.ViewModelAppearance) -- 910
			return -- 911
		end, -- 913
		PostDrawViewModel = function(self, vm, weapon, ply, flags) -- 913
			reset_appearance(vm, self.ViewModelAppearance) -- 914
			return -- 915
		end, -- 917
		DrawWorldModel = function(self, flags) -- 917
			apply_appearance(self, self.WorldModelAppearance) -- 918
			return self:DrawModel(flags) -- 919
		end, -- 921
		DrawWorldModelTranslucent = function(self, flags) -- 921
			return self:DrawWorldModel(flags) -- 921
		end, -- 923
		SetupDataTables = function(self) -- 923
			self:NetworkVar("Bool", "Lowered") -- 924
			self:NetworkVar("Float", "LowerTime") -- 925
			self:NetworkVar("Float", "NextIdle") -- 926
			self:NetworkVar("Float", "ChargeTime") -- 927
			return self:NetworkVar("Float", "NextAltFire") -- 928
		end, -- 930
		Deploy = function(self) -- 930
			self:SetLowerTime(0) -- 931
			self:SetLowered(self:CanLower()) -- 932
			self:SetHoldType(self.LowerHoldType) -- 933
			self:SendTranslatedWeaponAnim(ACT_VM_DRAW) -- 934
			self:SetNextIdle(CurTime() + self:SequenceDuration()) -- 935
			return true -- 936
		end, -- 938
		Holster = function(self) -- 938
			self:SetChargeTime(0) -- 939
			return true -- 940
		end, -- 942
		IsReady = function(self) -- 942
			return CurTime() - self:GetLowerTime() >= 0.4 -- 942
		end, -- 943
		CanLower = function(self) -- 943
			return self:IsReady() and self:GetChargeTime() == 0 -- 943
		end, -- 944
		SetLower = function(self, lower) -- 944
			if self:GetLowered() ~= lower then -- 945
				self:SetLowered(lower) -- 946
				self:SetLowerTime(CurTime()) -- 947
				self:SetHoldType(lower and self.LowerHoldType or self.HoldType) -- 948
				local vm = self.Owner:GetViewModel() -- 949
				if lower then -- 950
					if self.HolsterAnim then -- 951
						vm:SendViewModelMatchingSequence(vm:LookupSequence(self.HolsterAnim)) -- 952
					end -- 951
				else -- 954
					if self.DrawAnim then -- 954
						vm:SendViewModelMatchingSequence(vm:LookupSequence(self.DrawAnim)) -- 955
					end -- 954
				end -- 950
			end -- 945
			self.Primary.Automatic = true -- 956
			return true -- 957
		end, -- 959
		PrimaryAttack = function(self) -- 959
			if self:GetLowered() then -- 960
				return -- 960
			end -- 960
			local ply = self:GetOwner() -- 961
			if self.Primary.ChargeTime == 0 then -- 962
				self.Primary.Automatic = self.Primary.AutoSwing -- 963
				self:LightAttack() -- 964
				return -- 965
			end -- 962
			if self:GetChargeTime() ~= 0 then -- 966
				return -- 966
			end -- 966
			self:SetChargeTime(CurTime()) -- 967
			self.Primary.Automatic = false -- 968
		end, -- 970
		SecondaryAttack = function(self) -- 970
			return self:TryAltFire() -- 970
		end, -- 974
		TryAltFire = function(self) -- 974
			if (self:GetNextAltFire() > CurTime()) or (not self:CanAltFire()) then -- 975
				return -- 975
			end -- 975
			return self:AltFire() -- 976
		end, -- 978
		CanAltFire = function(self) -- 978
			return true -- 978
		end, -- 980
		AltFire = function(self) end, -- 982
		HandleIdle = function(self) -- 982
			local idle = self:GetNextIdle() -- 983
			if idle > 0 and idle <= CurTime() then -- 984
				self:SendTranslatedWeaponAnim(ACT_VM_IDLE) -- 985
				return self:SetNextIdle(0) -- 986
			end -- 984
		end, -- 988
		Think = function(self) -- 988
			self:HandleIdle() -- 989
			if not self:GetLowered() then -- 990
				return self:HandleCharge() -- 991
			end -- 990
		end, -- 993
		OnReloaded = function(self) -- 993
			return self:SetWeaponHoldType(self:GetHoldType()) -- 993
		end, -- 995
		GetLowerFraction = function(self) -- 995
			local frac = math.Clamp(math.Remap(CurTime() - self:GetLowerTime(), 0, 0.4, 0, 1), 0, 1) -- 996
			if self:GetLowered() then -- 997
				return ease_out(frac) -- 998
			else -- 1000
				return ease_in(1 - frac) -- 1000
			end -- 997
		end, -- 1002
		SetupMove = function(self, ply, mv) -- 1002
			local fraction = self:GetLowerFraction() -- 1003
			if fraction == 1 then -- 1004
				return -- 1004
			end -- 1004
			local speed = math.Remap(fraction, 0, 1, ply:GetWalkSpeed(), ply:GetRunSpeed()) -- 1005
			if mv:GetForwardSpeed() <= 0 then -- 1006
				return mv:SetMaxClientSpeed(speed) -- 1006
			end -- 1006
		end, -- 1008
		OnRestore = function(self) -- 1008
			self:SetLowerTime(0) -- 1009
			self:SetNextIdle(CurTime()) -- 1010
			return self:SetNextAltFire(CurTime()) -- 1011
		end, -- 1013
		TranslateWeaponAnim = function(self, act) -- 1013
			return act -- 1013
		end, -- 1014
		SendTranslatedWeaponAnim = function(self, act) -- 1014
			act = self:TranslateWeaponAnim(act) -- 1015
			if not act then -- 1016
				return -- 1016
			end -- 1016
			return self:SendWeaponAnim(act) -- 1017
		end, -- 1019
		GetDelay = function(self, heavy, hit, trace) -- 1019
			local tab = heavy and self.Primary.Heavy or self.Primary.Light -- 1020
			if istable(tab.Delay) then -- 1021
				return hit and tab.Delay[1] or tab.Delay[2] -- 1021
			end -- 1021
			return tab.Delay -- 1022
		end, -- 1024
		GetAttackAct = function(self, heavy, hit, trace) -- 1024
			local tab = heavy and self.Primary.Heavy or self.Primary.Light -- 1025
			if istable(tab.Act) then -- 1026
				return hit and tab.Act[1] or tab.Act[2] -- 1026
			end -- 1026
			return tab.Act -- 1027
		end, -- 1029
		PlayAttackSound = function(self, heavy, hit, trace) -- 1029
			local tab = heavy and self.Primary.Heavy or self.Primary.Light -- 1030
			local snd = tab.Sound -- 1031
			if istable(snd) then -- 1032
				if snd[3] and trace.HitWorld then -- 1033
					snd = snd[3] -- 1034
				else -- 1036
					snd = hit and snd[1] or snd[2] -- 1036
				end -- 1033
			end -- 1032
			if snd ~= "" then -- 1037
				return self:EmitSound(snd) -- 1037
			end -- 1037
		end, -- 1039
		GetDamage = function(self, heavy, trace) -- 1039
			local tab = heavy and self.Primary.Heavy or self.Primary.Light -- 1040
			return tab.Damage, tab.DamageType -- 1041
		end, -- 1043
		HandleCharge = function(self) -- 1043
			if game.SinglePlayer() and CLIENT then -- 1044
				return -- 1044
			end -- 1044
			if self:GetLowered() then -- 1045
				return -- 1045
			end -- 1045
			local charge = self:GetChargeTime() -- 1046
			if charge > 0 and not self:GetOwner():KeyDown(IN_ATTACK) then -- 1047
				local primary = self.Primary -- 1048
				local time = CurTime() - charge -- 1049
				if time < engine.TickInterval() then -- 1050
					return -- 1050
				end -- 1050
				if primary.ChargeTime > 0 and time > primary.ChargeTime then -- 1051
					self:HeavyAttack() -- 1052
				else -- 1054
					self:LightAttack() -- 1054
				end -- 1051
				self:SetChargeTime(0) -- 1055
				self.Primary.Automatic = self.Primary.AutoSwing -- 1056
			end -- 1047
		end, -- 1058
		RefineHullTrace = function(self, trace, result) -- 1058
			local distance = math.huge -- 1059
			local endpos = result.StartPos + (result.HitPos - result.StartPos) * 2 -- 1060
			trace.start = result.StartPos -- 1062
			trace.endpos = endpos -- 1063
			local tr = result -- 1065
			local temp = util.TraceLine(trace) -- 1066
			if temp.Hit then -- 1067
				return temp -- 1067
			end -- 1067
			for i = -1, 1, 2 do -- 1069
				for j = -1, 1, 2 do -- 1070
					for k = -1, 1, 2 do -- 1071
						local vec = Vector(endpos.x + (16 * i), endpos.y + (16 * j), endpos.z + (16 * k)) -- 1072
						trace.endpos = vec -- 1073
						temp = util.TraceLine(trace) -- 1074
						if temp.Hit then -- 1075
							local dist = (tr.HitPos - tr.StartPos):Length() -- 1076
							if dist < distance then -- 1077
								tr = temp -- 1078
								distance = dist -- 1079
							end -- 1077
						end -- 1075
					end -- 1079
				end -- 1079
			end -- 1079
			return tr -- 1080
		end, -- 1083
		GetAttackTrace = function(self, range) -- 1083
			local ply = self:GetOwner() -- 1084
			local start = ply:GetShootPos() -- 1085
			local forward = ply:GetAimVector() -- 1086
			local endpos = start + forward * range -- 1087
			local trace = { -- 1089
				start = start, -- 1089
				endpos = endpos, -- 1090
				mins = Vector(-16, -16, -16), -- 1091
				maxs = Vector(16, 16, 16), -- 1092
				mask = MASK_SHOT_HULL, -- 1093
				filter = ply, -- 1094
				collisiongroup = COLLISION_GROUP_NONE -- 1095
			} -- 1088
			local tr = util.TraceLine(trace) -- 1097
			if tr.Hit then -- 1098
				return true, tr -- 1098
			end -- 1098
			trace.endpos = trace.endpos - (forward * 1.732 * 16) -- 1099
			tr = util.TraceHull(trace) -- 1100
			if tr.Hit and IsValid(tr.Entity) then -- 1101
				local vec = (tr.Entity:GetPos() - start):GetNormalized() -- 1102
				if vec:Dot(forward) < math.rad(0.70721) then -- 1103
					return false, tr -- 1103
				end -- 1103
				return true, self:RefineHullTrace(table.Copy(trace), tr) -- 1104
			end -- 1101
			return false, tr -- 1105
		end, -- 1107
		LightAttack = function(self) -- 1107
			return self:GenericAttack(false) -- 1107
		end, -- 1108
		HeavyAttack = function(self) -- 1108
			return self:GenericAttack(true) -- 1108
		end, -- 1109
		GenericAttack = function(self, heavy) -- 1109
			local tab = heavy and self.Primary.Heavy or self.Primary.Light -- 1110
			local ply = self:GetOwner() -- 1111
			ply:LagCompensation(true) -- 1112
			local hit, trace = self:GetAttackTrace(tab.Range) -- 1113
			ply:LagCompensation(false) -- 1114
			ply:SetAnimation(PLAYER_ATTACK1) -- 1115
			if hit and SERVER then -- 1116
				local dmg = DamageInfo() -- 1117
				local damage, damage_type = self:GetDamage(heavy, trace) -- 1118
				dmg:SetDamage(damage) -- 1120
				dmg:SetDamageType(damage_type) -- 1121
				dmg:SetInflictor(self) -- 1122
				dmg:SetAttacker(self:GetOwner()) -- 1123
				dmg:SetDamagePosition(trace.HitPos) -- 1124
				dmg:SetDamageForce(trace.Normal * (tab.Damage * 300)) -- 1125
				if bit.band(util.PointContents(trace.HitPos), CONTENTS_WATER) == 0 then -- 1126
					local ed = EffectData() -- 1127
					ed:SetEntity(trace.Entity) -- 1129
					ed:SetOrigin(trace.HitPos) -- 1130
					ed:SetStart(trace.StartPos) -- 1131
					ed:SetSurfaceProp(trace.SurfaceProps) -- 1132
					ed:SetDamageType(damage_type) -- 1133
					ed:SetHitBox(trace.HitBox) -- 1134
					util.Effect("Impact", ed, false, true) -- 1135
				end -- 1126
				if IsValid(trace.Entity) then -- 1136
					trace.Entity:DispatchTraceAttack(dmg, trace) -- 1136
				end -- 1136
			end -- 1116
			self:WaterImpact(trace.StartPos, trace.HitPos) -- 1137
			self:SendTranslatedWeaponAnim(self:GetAttackAct(heavy, hit)) -- 1138
			self:SetNextIdle(CurTime() + self:SequenceDuration()) -- 1139
			self:PlayAttackSound(heavy, hit, trace) -- 1140
			local delay = self:GetDelay(heavy, hit) -- 1141
			if delay == -1 then -- 1142
				delay = self:SequenceDuration() -- 1142
			end -- 1142
			self:SetNextPrimaryFire(CurTime() + delay) -- 1143
			return hit, trace -- 1144
		end, -- 1145
		WaterImpact = function(self, start, endpos) -- 1145
			local flags = bit.bor(CONTENTS_WATER, CONTENTS_SLIME) -- 1146
			if bit.band(util.PointContents(start), flags) ~= 0 then -- 1147
				return -- 1147
			end -- 1147
			if bit.band(util.PointContents(endpos), flags) == 0 then -- 1148
				return -- 1148
			end -- 1148
			local tr = util.TraceLine({ -- 1150
				start = start, -- 1150
				endpos = endpos, -- 1151
				mask = flags, -- 1152
				filter = self:GetOwner(), -- 1153
				collisiongroup = COLLISION_GROUP_NONE -- 1154
			}) -- 1149
			if tr.Hit then -- 1156
				local ed = EffectData() -- 1157
				ed:SetFlags(bit.band(tr.Contents, CONTENTS_SLIME) == 0 and 0 or 1) -- 1159
				ed:SetOrigin(tr.HitPos) -- 1160
				ed:SetNormal(tr.HitNormal) -- 1161
				ed:SetScale(8) -- 1162
				return util.Effect("watersplash", ed, false, true) -- 1163
			end -- 1156
		end, -- 1164
		GetViewModelPosition = function(self, pos, ang) -- 1164
			local fraction = self:GetLowerFraction() -- 1165
			local offset = _anon_func_0(self) or Vector() -- 1166
			pos, ang = LocalToWorld(offset, Angle(fraction * 15, 0, 0), pos, ang) -- 1167
			local charge = self:GetChargeTime() -- 1168
			if self.Primary.ChargeTime > 0 and charge ~= 0 then -- 1169
				local frac = ease(math.Clamp(math.Remap(CurTime() - charge, 0, self.Primary.ChargeTime * 2, 0, 1), 0, 1)) -- 1170
				local charge_pos = LerpVector(frac, vector_origin, self.ChargeOffset.Pos) -- 1171
				local charge_ang = LerpAngle(frac, angle_zero, self.ChargeOffset.Ang) -- 1172
				pos, ang = LocalToWorld(charge_pos, charge_ang, pos, ang) -- 1173
			end -- 1169
			return pos, ang -- 1174
		end -- 844
	} -- 844
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 1175
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 844
			_base_0[_key_0] = _val_0 -- 844
		end -- 844
	end -- 1175
	if _base_0.__index == nil then -- 844
		_base_0.__index = _base_0 -- 844
	end -- 1175
	setmetatable(_base_0, _parent_0.__base) -- 844
	_class_0 = setmetatable({ -- 844
		__init = function(self, ...) -- 844
			return _class_0.__parent.__init(self, ...) -- 844
		end, -- 844
		__base = _base_0, -- 844
		__name = "EvilRP_Melee", -- 844
		__parent = _parent_0 -- 844
	}, { -- 844
		__index = function(cls, name) -- 844
			local val = rawget(_base_0, name) -- 844
			if val == nil then -- 844
				local parent = rawget(cls, "__parent") -- 844
				if parent then -- 844
					return parent[name] -- 844
				end -- 844
			else -- 844
				return val -- 844
			end -- 844
		end, -- 844
		__call = function(cls, ...) -- 844
			local _self_0 = setmetatable({ }, _base_0) -- 844
			cls.__init(_self_0, ...) -- 844
			return _self_0 -- 844
		end -- 844
	}) -- 844
	_base_0.__class = _class_0 -- 844
	local self = _class_0; -- 844
	self.__weapon = "evilrp_melee" -- 845
	if _parent_0.__inherited then -- 844
		_parent_0.__inherited(_parent_0, _class_0) -- 844
	end -- 844
	EvilRP_Melee = _class_0 -- 844
end -- 1175
local appearance_cache = { } -- 1178
local get_world_appearance -- 1179
get_world_appearance = function(cls) -- 1179
	if not (cls and cls ~= "") then -- 1180
		return nil -- 1180
	end -- 1180
	local cached = appearance_cache[cls] -- 1181
	if cached ~= nil then -- 1182
		return cached or nil -- 1182
	end -- 1182
	local appearance -- 1183
	local current = cls -- 1184
	while current and not appearance do -- 1185
		local stored = weapons.GetStored(current) -- 1186
		if not stored then -- 1187
			break -- 1187
		end -- 1187
		appearance = stored.WorldModelAppearance -- 1188
		current = stored.Base -- 1189
	end -- 1189
	appearance_cache[cls] = appearance or false -- 1190
	return appearance -- 1191
end -- 1179
EvilRP_ApplyWeaponAppearance = function(ent, cls) -- 1193
	return apply_appearance(ent, get_world_appearance(cls or (ent.GetWeaponClass and ent:GetWeaponClass()))) -- 1194
end -- 1193
if SERVER then -- 1196
	hook.Add("onDarkRPWeaponDropped", "evilrp_weapon_appearance", function(ply, ent, wep) -- 1197
		EvilRP_ApplyWeaponAppearance(ent, IsValid(wep) and wep:GetClass() or nil) -- 1198
		return -- 1199
	end) -- 1197
end -- 1196
if CLIENT then -- 1201
	hook.Add("onDrawSpawnedWeapon", "evilrp_weapon_appearance", function(ent) -- 1203
		EvilRP_ApplyWeaponAppearance(ent) -- 1204
		return -- 1205
	end) -- 1203
end -- 1201
hook.Add("SetupMove", "evilrp_weapon_movement", function(ply, mv) -- 1207
	local weapon = ply:GetActiveWeapon() -- 1208
	if not IsValid(weapon) then -- 1209
		return -- 1209
	end -- 1209
	if not string.find(weapon:GetClass(), "evilrp_") then -- 1210
		return -- 1210
	end -- 1210
	if not weapon.SetupMove then -- 1211
		return -- 1211
	end -- 1211
	weapon:SetupMove(ply, mv) -- 1212
	return -- 1213
end) -- 1207
if CLIENT then -- 1215
	hook.Add("PostDrawTranslucentRenderables", "evilrp_weapon_render", function(depth, skybox, skybox3d) -- 1216
		if skybox then -- 1217
			return -- 1217
		end -- 1217
		if skybox3d then -- 1218
			return -- 1218
		end -- 1218
		local _list_0 = player.GetAll() -- 1219
		for _index_0 = 1, #_list_0 do -- 1219
			local ply = _list_0[_index_0] -- 1219
			local _continue_0 = false -- 1220
			repeat -- 1220
				if (not IsValid(ply) or ply:IsDormant() or ply:InVehicle()) then -- 1220
					_continue_0 = true -- 1220
					break -- 1220
				end -- 1220
				local weapon = ply:GetActiveWeapon() -- 1221
				if (not IsValid(weapon) or weapon:IsDormant() or not string.find(weapon:GetClass(), "evilrp_")) then -- 1222
					_continue_0 = true -- 1222
					break -- 1222
				end -- 1222
				if not weapon.PostDrawTranslucentRenderables then -- 1223
					_continue_0 = true -- 1223
					break -- 1223
				end -- 1223
				weapon:PostDrawTranslucentRenderables() -- 1224
				_continue_0 = true -- 1220
			until true -- 1224
			if not _continue_0 then -- 1224
				break -- 1224
			end -- 1224
		end -- 1224
		return -- 1225
	end) -- 1216
	return hook.Add("HUDPaint", "evilrp_weapon_crosshair", function() -- 1226
		local ply = LocalPlayer() -- 1227
		if not (IsValid(ply) and ply:Alive()) then -- 1228
			return -- 1228
		end -- 1228
		local weapon = ply:GetActiveWeapon() -- 1229
		if not IsValid(weapon) then -- 1230
			return -- 1230
		end -- 1230
		if not (weapon.GetAiming and weapon:GetAiming()) then -- 1231
			return -- 1231
		end -- 1231
		if not (weapon.GetLowered and not weapon:GetLowered()) then -- 1232
			return -- 1232
		end -- 1232
		local width, height = ScrW(), ScrH() -- 1234
		local x = width / 2 -- 1235
		local y = height / 2 -- 1236
		local color = Color(255, 255, 255, 200) -- 1238
		local angle = CurTime() * 2 -- 1240
		local cos_a = math.cos(angle) -- 1241
		local sin_a = math.sin(angle) -- 1242
		local points = { -- 1245
			{ -- 1245
				0, -- 1245
				-8 -- 1245
			}, -- 1245
			{ -- 1246
				-5, -- 1246
				0 -- 1246
			}, -- 1246
			{ -- 1247
				5, -- 1247
				0 -- 1247
			} -- 1247
		} -- 1244
		surface.SetDrawColor(color) -- 1250
		for _index_0 = 1, #points do -- 1251
			local p = points[_index_0] -- 1251
			local ox, oy = p[1], p[2] -- 1252
			local rx = ox * cos_a - oy * sin_a -- 1253
			local ry = ox * sin_a + oy * cos_a -- 1254
			surface.DrawRect((x + rx - 1), (y + ry - 1), 3, 3) -- 1255
		end -- 1255
	end) -- 1255
end -- 1215
