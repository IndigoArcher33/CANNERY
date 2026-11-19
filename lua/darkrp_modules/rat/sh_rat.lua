-- [yue]: darkrp_modules\rat\sh_rat.yue
local death_sounds -- 1
do -- 1
	local _accum_0 = { } -- 1
	local _len_0 = 1 -- 1
	for i = 1, 3 do -- 1
		_accum_0[_len_0] = "rat/rat_death_" .. tostring(i) .. ".wav" -- 1
		_len_0 = _len_0 + 1 -- 1
	end -- 1
	death_sounds = _accum_0 -- 1
end -- 1
local idle_sounds -- 2
do -- 2
	local _accum_0 = { } -- 2
	local _len_0 = 1 -- 2
	for i = 1, 2 do -- 2
		_accum_0[_len_0] = "rat/rat_squeak_" .. tostring(i) .. ".wav" -- 2
		_len_0 = _len_0 + 1 -- 2
	end -- 2
	idle_sounds = _accum_0 -- 2
end -- 2
local chew_sounds -- 3
do -- 3
	local _accum_0 = { } -- 3
	local _len_0 = 1 -- 3
	for i = 2, 3 do -- 3
		_accum_0[_len_0] = "npc/barnacle/barnacle_crunch" .. tostring(i) .. ".wav" -- 3
		_len_0 = _len_0 + 1 -- 3
	end -- 3
	chew_sounds = _accum_0 -- 3
end -- 3
local rat_models = { -- 6
	["models/alieneer/rat.mdl"] = true, -- 6
	["models/alieneer2/rat.mdl"] = true -- 7
} -- 5
local has_prefix -- 9
has_prefix = function(cls, prefix) -- 9
	return cls == prefix or cls:sub(1, #prefix + 1) == tostring(prefix) .. "/" -- 10
end -- 9
local Rat -- 12
do -- 12
	local _class_0 -- 12
	local _parent_0 = ENTITY -- 12
	local _base_0 = { -- 12
		Base = "base_nextbot", -- 14
		Type = "nextbot", -- 15
		PrintName = "Rat", -- 16
		Category = "EvilRP: Critters", -- 17
		Spawnable = true, -- 18
		AdminSpawnable = true, -- 19
		Interesting = true, -- 21
		Model = "models/alieneer/rat.mdl", -- 22
		StartHealth = 10, -- 23
		Pitch = 100, -- 25
		SniffSound = "rat/rat_sniff_1.wav", -- 26
		PanicSound = "rat/rat_panic_1.wav", -- 28
		WalkSpeed = 60, -- 29
		RunSpeed = 220, -- 31
		FearRadius = 100, -- 32
		CorpseRadius = 200, -- 33
		FoodRadius = 400, -- 34
		ScanInterval = 1, -- 36
		SniffTime = 1.5, -- 37
		FoodEatTime = 4, -- 38
		CorpseEatTime = 5, -- 39
		FoodHeal = 3, -- 42
		FoodBlacklist = { -- 42
			"item/food/can" -- 42
		}, -- 44
		SetupDataTables = function(self) -- 44
			return self:NetworkVar("String", "Doing") -- 45
		end, -- 47
		Initialize = function(self) -- 47
			self:SetModel(self.Model) -- 48
			if CLIENT then -- 49
				return -- 49
			end -- 49
			self:SetHealth(self.StartHealth) -- 50
			self:SetMaxHealth(self.StartHealth) -- 51
			self:SetUseType(SIMPLE_USE) -- 52
			self:SetCollisionBounds(Vector(-6, -6, 0), Vector(6, 6, 8)) -- 53
			self.loco:SetStepHeight(12) -- 54
			self.loco:SetAcceleration(600) -- 55
			self.loco:SetDeceleration(900) -- 56
			self.panicked_until = 0 -- 57
			self.next_pet = 0 -- 58
			self.next_scan = 0 -- 59
			self.friend = nil -- 60
			self.ignore_rat_corpses = false -- 61
			self.ignored = setmetatable({ }, { -- 63
				__mode = "k" -- 63
			}) -- 63
			return self:SetDoing("") -- 64
		end, -- 68
		Squeak = function(self, snd, lvl) -- 68
			if lvl == nil then -- 68
				lvl = 75 -- 68
			end -- 68
			return self:EmitSound(snd, lvl, math.random(self.Pitch - 10, self.Pitch + 10)) -- 69
		end, -- 71
		PlayActivity = function(self, act) -- 71
			if not (self:GetActivity() == act) then -- 72
				return self:StartActivity(act) -- 72
			end -- 72
		end, -- 74
		IsIgnored = function(self, ent) -- 74
			return (self.ignored[ent] or 0) > CurTime() -- 74
		end, -- 76
		Ignore = function(self, ent, dur) -- 76
			if dur == nil then -- 76
				dur = math.huge -- 76
			end -- 76
			self.ignored[ent] = CurTime() + dur -- 77
		end, -- 79
		NearbyNavSpot = function(self, radius, avoid) -- 79
			local areas = navmesh.Find(self:GetPos(), radius, 64, self.loco:GetStepHeight()) -- 80
			if #areas == 0 then -- 81
				return nil -- 81
			end -- 81
			if not avoid then -- 82
				return areas[math.random(#areas)]:GetRandomPoint() -- 82
			end -- 82
			local best, best_dist = nil, -1 -- 83
			for _index_0 = 1, #areas do -- 84
				local area = areas[_index_0] -- 84
				local spot = area:GetRandomPoint() -- 85
				local dist = spot:DistToSqr(avoid) -- 86
				if dist > best_dist then -- 87
					best, best_dist = spot, dist -- 87
				end -- 87
			end -- 87
			return best -- 88
		end, -- 90
		IsPanicked = function(self) -- 90
			return CurTime() < self.panicked_until -- 90
		end, -- 92
		Panic = function(self, dur) -- 92
			if dur == nil then -- 92
				dur = 5 -- 92
			end -- 92
			if not self:IsPanicked() then -- 93
				self:Squeak(self.PanicSound, 80) -- 93
			end -- 93
			self:StopSound(self.SniffSound) -- 94
			self.panicked_until = CurTime() + dur -- 95
			self.friend = nil -- 96
		end, -- 98
		NearestThreat = function(self) -- 98
			if IsValid(self.friend) then -- 100
				return nil -- 100
			end -- 100
			local pos = self:GetPos() -- 101
			local _list_0 = player.GetAll() -- 102
			for _index_0 = 1, #_list_0 do -- 102
				local ply = _list_0[_index_0] -- 102
				local _continue_0 = false -- 103
				repeat -- 103
					if not ply:Alive() then -- 103
						_continue_0 = true -- 103
						break -- 103
					end -- 103
					if ply:GetPos():DistToSqr(pos) < self.FearRadius ^ 2 then -- 104
						do -- 104
							return ply -- 104
						end -- 104
					end -- 104
					_continue_0 = true -- 103
				until true -- 104
				if not _continue_0 then -- 104
					break -- 104
				end -- 104
			end -- 104
			return nil -- 105
		end, -- 107
		ShouldFlee = function(self) -- 107
			return self:IsPanicked() or (self:NearestThreat() ~= nil) -- 107
		end, -- 109
		FindNearest = function(self, radius, check) -- 109
			local pos = self:GetPos() -- 110
			local best = nil -- 111
			local best_dist = math.huge -- 112
			local _list_0 = ents.FindInSphere(pos, radius) -- 113
			for _index_0 = 1, #_list_0 do -- 113
				local ent = _list_0[_index_0] -- 113
				local _continue_0 = false -- 114
				repeat -- 114
					if not check(self, ent) then -- 114
						_continue_0 = true -- 114
						break -- 114
					end -- 114
					local dist = ent:GetPos():DistToSqr(pos) -- 115
					if dist < best_dist then -- 116
						best = ent -- 117
						best_dist = dist -- 118
					end -- 116
					_continue_0 = true -- 114
				until true -- 118
				if not _continue_0 then -- 118
					break -- 118
				end -- 118
			end -- 118
			return best -- 119
		end, -- 122
		IsEdibleFood = function(self, ent) -- 122
			if not (IsValid(ent) and not self:IsIgnored(ent)) then -- 123
				return false -- 123
			end -- 123
			local cls = ent:GetClass() -- 124
			if not (has_prefix(cls, "item/food") and cls ~= "item/food") then -- 125
				return false -- 125
			end -- 125
			local _list_0 = self.FoodBlacklist -- 126
			for _index_0 = 1, #_list_0 do -- 126
				local prefix = _list_0[_index_0] -- 126
				if has_prefix(cls, prefix) then -- 127
					return false -- 127
				end -- 127
			end -- 127
			if IsValid(ent:GetParent()) then -- 128
				return false -- 128
			end -- 128
			if ent:IsPlayerHolding() then -- 129
				return false -- 129
			end -- 129
			if ent.GetUser and IsValid(ent:GetUser()) then -- 130
				return false -- 130
			end -- 130
			if IsValid(ent.RatClaim) and ent.RatClaim ~= self then -- 131
				return false -- 131
			end -- 131
			local phys = ent:GetPhysicsObject() -- 132
			if IsValid(phys) and phys:GetVelocity():LengthSqr() > 100 then -- 134
				return false -- 134
			end -- 134
			return true -- 135
		end, -- 137
		IsInterestingCorpse = function(self, ent) -- 137
			if not (IsValid(ent) and not self:IsIgnored(ent)) then -- 138
				return false -- 138
			end -- 138
			if not (ent:GetClass() == "prop_ragdoll") then -- 139
				return false -- 139
			end -- 139
			if self.ignore_rat_corpses and rat_models[ent:GetModel()] then -- 140
				return false -- 140
			end -- 140
			return true -- 141
		end, -- 143
		SmellsSomething = function(self) -- 143
			local ct = CurTime() -- 144
			if ct < self.next_scan then -- 145
				return false -- 145
			end -- 145
			self.next_scan = ct + self.ScanInterval -- 146
			return (self:FindNearest(self.FoodRadius, self.IsEdibleFood) or self:FindNearest(self.CorpseRadius, self.IsInterestingCorpse)) ~= nil -- 147
		end, -- 151
		MoveTo = function(self, goal, opts) -- 151
			if opts == nil then -- 151
				opts = { } -- 151
			end -- 151
			local chasing = isentity(goal) -- 152
			if chasing and not IsValid(goal) then -- 153
				return "failed" -- 153
			end -- 153
			local tolerance = opts.tolerance or 20 -- 154
			local lookahead = opts.lookahead or 30 -- 155
			local path = Path("Follow") -- 156
			path:SetGoalTolerance(tolerance) -- 157
			path:Compute(self, (chasing and goal:GetPos() or goal)) -- 158
			if not path:IsValid() then -- 159
				return "failed" -- 159
			end -- 159
			local started = CurTime() -- 160
			while true do -- 161
				if opts.interrupt and opts.interrupt() then -- 162
					return "interrupted" -- 162
				end -- 162
				if opts.maxage and CurTime() - started > opts.maxage then -- 163
					return "timeout" -- 163
				end -- 163
				if chasing then -- 164
					if not IsValid(goal) then -- 165
						return "failed" -- 165
					end -- 165
					if path:GetAge() > 0.5 then -- 166
						path:Compute(self, goal:GetPos()) -- 167
						if not path:IsValid() then -- 168
							return "failed" -- 168
						end -- 168
					end -- 166
				end -- 164
				local pos = self:GetPos() -- 169
				if pos:DistToSqr(path:GetEnd()) < tolerance ^ 2 then -- 170
					return "ok" -- 170
				end -- 170
				path:MoveCursorToClosestPosition(pos) -- 171
				path:MoveCursor(lookahead) -- 172
				local target = path:GetCursorData().pos -- 173
				self.loco:FaceTowards(target) -- 174
				self.loco:Approach(target, 1) -- 175
				if self.loco:IsStuck() then -- 176
					self.loco:ClearStuck() -- 177
					return "stuck" -- 178
				end -- 176
				coroutine.yield() -- 179
			end -- 179
		end, -- 181
		Idle = function(self, dur, interrupt) -- 181
			self:PlayActivity(ACT_IDLE) -- 182
			local finish = CurTime() + dur -- 183
			while CurTime() < finish do -- 184
				if interrupt and interrupt() then -- 185
					return false -- 185
				end -- 185
				coroutine.yield() -- 186
			end -- 186
			return true -- 187
		end, -- 190
		Flee = function(self, threat) -- 190
			self:SetDoing("fleeing") -- 191
			self.loco:SetDesiredSpeed(self.RunSpeed) -- 192
			self:PlayActivity(ACT_RUN) -- 193
			local pos = self:GetPos() -- 194
			local away = IsValid(threat) and (pos - threat:GetPos()) or VectorRand() -- 195
			away.z = 0 -- 196
			away:Normalize() -- 197
			local straight_away = pos + away * math.random(250, 400) -- 198
			local goal = self:NearbyNavSpot(400, IsValid(threat) and threat:GetPos() or nil) or straight_away -- 199
			local res = self:MoveTo(goal, { -- 200
				maxage = 3 -- 200
			}) -- 200
			if res == "failed" or res == "stuck" then -- 202
				return self:Scurry(straight_away, 1.5) -- 203
			end -- 202
		end, -- 205
		Scurry = function(self, goal, dur) -- 205
			local finish = CurTime() + dur -- 206
			while CurTime() < finish do -- 207
				if self:GetPos():DistToSqr(goal) < 20 ^ 2 then -- 208
					break -- 208
				end -- 208
				self.loco:FaceTowards(goal) -- 209
				self.loco:Approach(goal, 1) -- 210
				if self.loco:IsStuck() then -- 211
					self.loco:ClearStuck() -- 212
					break -- 213
				end -- 211
				coroutine.yield() -- 214
			end -- 214
		end, -- 216
		Wander = function(self) -- 216
			self:SetDoing("") -- 217
			local interrupt -- 218
			interrupt = function() -- 218
				return self:ShouldFlee() or self:SmellsSomething() -- 218
			end -- 218
			self.loco:SetDesiredSpeed(self.WalkSpeed) -- 219
			self:PlayActivity(ACT_WALK) -- 220
			local goal = self:NearbyNavSpot(250) -- 221
			if not goal then -- 222
				local dir = VectorRand() -- 223
				dir.z = 0 -- 224
				dir:Normalize() -- 225
				goal = self:GetPos() + dir * math.random(100, 250) -- 226
			end -- 222
			if self:MoveTo(goal, { -- 227
				maxage = 6, -- 227
				interrupt = interrupt -- 227
			}) == "interrupted" then -- 227
				return -- 227
			end -- 227
			if math.random(4) == 1 then -- 228
				self:Squeak(idle_sounds[math.random(#idle_sounds)], 70) -- 228
			end -- 228
			return self:Idle(math.Rand(1, 4), interrupt) -- 229
		end, -- 231
		FollowFriend = function(self) -- 231
			local friend = self.friend -- 232
			if not friend:Alive() then -- 233
				self.friend = nil -- 234
				return -- 235
			end -- 233
			self:SetDoing("following " .. tostring(friend:Nick())) -- 236
			if self:GetPos():DistToSqr(friend:GetPos()) > 120 ^ 2 then -- 237
				self.loco:SetDesiredSpeed(self.RunSpeed) -- 238
				self:PlayActivity(ACT_RUN) -- 239
				local res = self:MoveTo(friend, { -- 240
					tolerance = 60, -- 240
					maxage = 2, -- 240
					interrupt = function() -- 240
						return self:IsPanicked() -- 240
					end -- 240
				}) -- 240
				if res == "failed" or res == "stuck" then -- 242
					return self:Idle(1, (function() -- 242
						return self:IsPanicked() -- 242
					end)) -- 242
				end -- 242
			else -- 244
				return self:Idle(0.5, function() -- 244
					return self:IsPanicked() -- 244
				end) -- 244
			end -- 237
		end, -- 247
		Approach = function(self, target, still_valid) -- 247
			self.loco:SetDesiredSpeed(self.RunSpeed) -- 248
			self:PlayActivity(ACT_RUN) -- 249
			local res = self:MoveTo(target, { -- 251
				tolerance = 20, -- 251
				maxage = 10, -- 252
				interrupt = function() -- 253
					return self:ShouldFlee() or not still_valid(target) -- 253
				end -- 253
			}) -- 250
			if not (res == "ok" and still_valid(target)) then -- 255
				return false -- 255
			end -- 255
			return self:GetPos():DistToSqr(target:GetPos()) < 60 ^ 2 -- 256
		end, -- 259
		Nibble = function(self, target, dur, still_valid, tick) -- 259
			self:PlayActivity(ACT_IDLE) -- 260
			local finish = CurTime() + dur -- 261
			while CurTime() < finish do -- 262
				if not (still_valid(target) and not self:ShouldFlee()) then -- 263
					self:StopSound(self.SniffSound) -- 264
					return false -- 265
				end -- 263
				self.loco:FaceTowards(target:GetPos()) -- 266
				if tick then -- 267
					tick() -- 267
				end -- 267
				coroutine.yield() -- 268
			end -- 268
			return true -- 269
		end, -- 271
		SeekFood = function(self, food) -- 271
			food.RatClaim = self -- 272
			local valid -- 273
			valid = function(f) -- 273
				return self:IsEdibleFood(f) -- 273
			end -- 273
			local name = food.PrintName or "food" -- 274
			self:SetDoing("sniffing out " .. tostring(name)) -- 275
			if not self:Approach(food, valid) then -- 276
				if IsValid(food) then -- 277
					food.RatClaim = nil -- 278
					if not self:ShouldFlee() then -- 280
						self:Ignore(food, 10) -- 280
					end -- 280
				end -- 277
				return -- 281
			end -- 276
			self:Squeak(self.SniffSound, 80) -- 283
			self:SetDoing("sniffing " .. tostring(name)) -- 284
			if not self:Nibble(food, self.SniffTime, valid) then -- 285
				if IsValid(food) then -- 286
					food.RatClaim = nil -- 286
				end -- 286
				return -- 287
			end -- 285
			self:StopSound(self.SniffSound) -- 288
			self:SetDoing("eating " .. tostring(name)) -- 290
			local next_chew = 0 -- 291
			local chew -- 292
			chew = function() -- 292
				local ct = CurTime() -- 293
				if ct < next_chew then -- 294
					return -- 294
				end -- 294
				next_chew = ct + math.Rand(0.4, 0.8) -- 295
				return self:Squeak(food.Sound or chew_sounds[math.random(#chew_sounds)], 65) -- 296
			end -- 292
			if not self:Nibble(food, self.FoodEatTime, valid, chew) then -- 297
				if IsValid(food) then -- 298
					food.RatClaim = nil -- 298
				end -- 298
				return -- 299
			end -- 297
			self:SetHealth(math.min(self:GetMaxHealth(), self:Health() + self.FoodHeal)) -- 300
			self:Squeak(idle_sounds[math.random(#idle_sounds)], 70) -- 301
			if food.Trash then -- 302
				return food:Trash() -- 303
			else -- 305
				return food:Remove() -- 305
			end -- 302
		end, -- 307
		SeekCorpse = function(self, corpse) -- 307
			local valid -- 308
			valid = function(c) -- 308
				return IsValid(c) -- 308
			end -- 308
			self:SetDoing("sniffing around") -- 309
			if not self:Approach(corpse, valid) then -- 310
				if IsValid(corpse) and not self:ShouldFlee() then -- 311
					self:Ignore(corpse, 10) -- 311
				end -- 311
				return -- 312
			end -- 310
			self:Squeak(self.SniffSound, 80) -- 313
			if rat_models[corpse:GetModel()] then -- 315
				self.ignore_rat_corpses = true -- 316
				self:Panic() -- 317
				return -- 318
			end -- 315
			self:SetDoing("gnawing on a corpse") -- 319
			local next_chew = 0 -- 320
			local chew -- 321
			chew = function() -- 321
				local ct = CurTime() -- 322
				if ct < next_chew then -- 323
					return -- 323
				end -- 323
				next_chew = ct + math.Rand(0.6, 1.2) -- 324
				return self:Squeak(chew_sounds[math.random(#chew_sounds)], 60) -- 325
			end -- 321
			self:Nibble(corpse, self.CorpseEatTime, valid, chew) -- 326
			self:StopSound(self.SniffSound) -- 327
			return self:Ignore(corpse) -- 328
		end, -- 330
		RunBehaviour = function(self) -- 330
			while true do -- 331
				local _continue_0 = false -- 332
				repeat -- 332
					coroutine.yield() -- 332
					if GetConVar("ai_disabled"):GetBool() then -- 333
						self:Idle(0.5) -- 334
						_continue_0 = true -- 335
						break -- 335
					end -- 333
					local threat = self:NearestThreat() -- 336
					if threat or self:IsPanicked() then -- 337
						self:Flee(threat) -- 338
						_continue_0 = true -- 339
						break -- 339
					end -- 337
					local food = self:FindNearest(self.FoodRadius, self.IsEdibleFood) -- 340
					if food then -- 341
						self:SeekFood(food) -- 342
						_continue_0 = true -- 343
						break -- 343
					end -- 341
					if IsValid(self.friend) then -- 344
						self:FollowFriend() -- 345
						_continue_0 = true -- 346
						break -- 346
					end -- 344
					local corpse = self:FindNearest(self.CorpseRadius, self.IsInterestingCorpse) -- 347
					if corpse then -- 348
						self:SeekCorpse(corpse) -- 349
						_continue_0 = true -- 350
						break -- 350
					end -- 348
					self:Wander() -- 351
					_continue_0 = true -- 332
				until true -- 351
				if not _continue_0 then -- 351
					break -- 351
				end -- 351
			end -- 351
		end, -- 356
		Use = function(self, activator) -- 356
			if not (IsValid(activator) and activator:IsPlayer()) then -- 357
				return -- 357
			end -- 357
			if self:IsPanicked() then -- 358
				return -- 358
			end -- 358
			local ct = CurTime() -- 359
			if ct < self.next_pet then -- 360
				return -- 360
			end -- 360
			self.next_pet = ct + 0.5 -- 361
			self:EmitSound("physics/body/body_medium_impact_soft" .. tostring(math.random(3, 7)) .. ".wav", 75, math.random(90, 110)) -- 362
			self.friend = activator -- 363
		end, -- 365
		OnInjured = function(self, dmg) -- 365
			self:Panic() -- 366
			local pos = dmg:GetDamagePosition() -- 367
			local ed = EffectData() -- 368
			ed:SetOrigin(pos) -- 370
			ed:SetMagnitude(dmg:GetDamage()) -- 371
			ed:SetScale(1) -- 372
			util.Effect("BloodImpact", ed) -- 373
			local dir = dmg:GetDamageForce():GetNormalized() -- 374
			local tr = util.TraceLine({ -- 376
				start = pos, -- 376
				endpos = pos + dir * 96, -- 377
				filter = self, -- 378
				mask = MASK_SOLID_BRUSHONLY -- 379
			}) -- 375
			if tr.Hit then -- 381
				return util.Decal("Blood", tr.HitPos + tr.HitNormal, tr.HitPos - tr.HitNormal) -- 381
			end -- 381
		end, -- 383
		OnKilled = function(self, dmg) -- 383
			hook.Run("OnNPCKilled", self, dmg:GetAttacker(), dmg:GetInflictor()) -- 384
			self:StopSound(self.PanicSound) -- 385
			self:StopSound(self.SniffSound) -- 386
			local pos = self:GetPos() + Vector(0, 0, 10) -- 387
			local ragdoll = ents.Create("prop_ragdoll") -- 388
			do -- 389
				ragdoll:SetModel(self:GetModel()) -- 390
				ragdoll:SetPos(pos) -- 391
				ragdoll:SetAngles(self:GetAngles()) -- 392
				ragdoll:Spawn() -- 393
				ragdoll:Activate() -- 394
				ragdoll:SetCollisionGroup(COLLISION_GROUP_DEBRIS) -- 395
				ragdoll:SetNWBool("rat_carcass", true) -- 396
				ragdoll:EmitSound(death_sounds[math.random(#death_sounds)], 90, self.Pitch) -- 397
				local phys = ragdoll:GetPhysicsObject() -- 398
				if IsValid(phys) then -- 399
					phys:SetVelocity(self:GetVelocity()) -- 400
					phys:ApplyForceCenter(dmg:GetDamageForce():GetNormalized() * dmg:GetDamage() * 300) -- 401
				end -- 399
			end -- 389
			ParticleEffect("blood_impact_red_01", pos, Angle()) -- 402
			return self:Remove() -- 403
		end, -- 407
		HUDRender = function(self) -- 407
			local ct = { } -- 408
			ct[#ct + 1] = self.PrintName -- 409
			local doing = self:GetDoing() -- 410
			if doing ~= "" then -- 411
				ct[#ct + 1] = { -- 412
					text = "It's " .. tostring(doing) .. ".", -- 412
					font = "Spleen_Label_Small" -- 412
				} -- 412
			else -- 414
				ct[#ct + 1] = { -- 414
					text = "A filthy little scavenger.\n They prey and stalk for scraps.", -- 414
					font = "Spleen_Label_Small" -- 414
				} -- 414
			end -- 411
			return ct -- 415
		end -- 12
	} -- 12
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 415
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 12
			_base_0[_key_0] = _val_0 -- 12
		end -- 12
	end -- 415
	if _base_0.__index == nil then -- 12
		_base_0.__index = _base_0 -- 12
	end -- 415
	setmetatable(_base_0, _parent_0.__base) -- 12
	_class_0 = setmetatable({ -- 12
		__init = function(self, ...) -- 12
			return _class_0.__parent.__init(self, ...) -- 12
		end, -- 12
		__base = _base_0, -- 12
		__name = "Rat", -- 12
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
	if _parent_0.__inherited then -- 12
		_parent_0.__inherited(_parent_0, _class_0) -- 12
	end -- 12
	Rat = _class_0 -- 12
end -- 415
local RAT_SKIN_DROPS = { -- 420
	"cloth/ratfur", -- 420
	"item/food/ratmeat" -- 420
} -- 420
local is_blade_hit -- 423
is_blade_hit = function(dmg) -- 423
	if not dmg:IsDamageType(DMG_SLASH) then -- 424
		return false -- 424
	end -- 424
	local attacker = dmg:GetAttacker() -- 425
	if not (IsValid(attacker) and attacker:IsPlayer()) then -- 426
		return false -- 426
	end -- 426
	local inflictor = dmg:GetInflictor() -- 427
	return inflictor == attacker or inflictor == attacker:GetActiveWeapon() -- 428
end -- 423
local skin_rat -- 430
skin_rat = function(rag, dmg) -- 430
	if not (rag:GetClass() == "prop_ragdoll" and rag:GetNWBool("rat_carcass")) then -- 431
		return -- 431
	end -- 431
	if rag.Skinned then -- 432
		return -- 432
	end -- 432
	if not is_blade_hit(dmg) then -- 433
		return -- 433
	end -- 433
	rag.Skinned = true -- 434
	local pos = rag:GetPos() -- 435
	util.Blood(pos, 12, Vector(0, 0, 1), 64) -- 436
	local ed = EffectData() -- 437
	ed:SetOrigin(pos) -- 439
	ed:SetScale(4) -- 440
	util.Effect("BloodImpact", ed, true, true) -- 441
	rag:EmitSound("physics/flesh/flesh_bloody_impact_hard" .. tostring(math.random(1, 3)) .. ".wav", 70, math.random(90, 110)) -- 442
	for _index_0 = 1, #RAT_SKIN_DROPS do -- 443
		local cls = RAT_SKIN_DROPS[_index_0] -- 443
		local _continue_0 = false -- 444
		repeat -- 444
			local drop = ents.Create(cls) -- 444
			if not IsValid(drop) then -- 445
				_continue_0 = true -- 445
				break -- 445
			end -- 445
			do -- 446
				drop:SetPos(pos + Vector(math.Rand(-6, 6), math.Rand(-6, 6), 6)) -- 447
				drop:SetAngles(AngleRand()) -- 448
				drop:Spawn() -- 449
				drop:Activate() -- 450
				local phys = drop:GetPhysicsObject() -- 451
				if IsValid(phys) then -- 452
					phys:SetVelocity(VectorRand() * 40 + Vector(0, 0, 80)) -- 452
				end -- 452
			end -- 446
			_continue_0 = true -- 444
		until true -- 452
		if not _continue_0 then -- 452
			break -- 452
		end -- 452
	end -- 452
	return timer.Simple(0, function() -- 454
		if IsValid(rag) then -- 454
			return rag:Remove() -- 454
		end -- 454
	end) -- 454
end -- 430
if SERVER then -- 456
	return hook.Add("EntityTakeDamage", "evilrp_skin_rat", skin_rat) -- 456
end -- 456
