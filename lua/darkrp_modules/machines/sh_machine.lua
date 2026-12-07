-- [yue]: darkrp_modules\machines\sh_machine.yue
local button0 = Material("icon16/lightbulb_off.png") -- 1
local button1 = Material("icon16/exclamation.png") -- 2
local button2 = Material("icon16/cancel.png") -- 3
local button3 = Material("icon16/delete.png") -- 4
local default_button = Material("sprites/glow04_noz_gmod") -- 5
local default0 = Material("sprites/glow04_noz") -- 6
local colors = { -- 9
	Color(150, 150, 150), -- 9
	Color(0, 255, 0), -- 10
	Color(0, 0, 255) -- 11
} -- 8
local MachineDing -- 14
do -- 14
	local _class_0 -- 14
	local _parent_0 = SOUND -- 14
	local _base_0 = { -- 14
		sound = { -- 15
			"buttons/blip1.wav", -- 15
			"buttons/button1.wav", -- 16
			"buttons/button3.wav", -- 17
			"buttons/button5.wav", -- 18
			"buttons/button9.wav", -- 19
			"buttons/button14.wav", -- 20
			"buttons/button16.wav", -- 21
			"buttons/button17.wav", -- 22
			"buttons/button18.wav" -- 23
		}, -- 24
		pitch = { -- 24
			75, -- 24
			95 -- 24
		}, -- 25
		level = SNDLVL_75DB -- 14
	} -- 14
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 25
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 14
			_base_0[_key_0] = _val_0 -- 14
		end -- 14
	end -- 25
	if _base_0.__index == nil then -- 14
		_base_0.__index = _base_0 -- 14
	end -- 25
	setmetatable(_base_0, _parent_0.__base) -- 14
	_class_0 = setmetatable({ -- 14
		__init = function(self, ...) -- 14
			return _class_0.__parent.__init(self, ...) -- 14
		end, -- 14
		__base = _base_0, -- 14
		__name = "MachineDing", -- 14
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
	MachineDing = _class_0 -- 14
end -- 25
local MachineBite -- 27
do -- 27
	local _class_0 -- 27
	local _parent_0 = SOUND -- 27
	local _base_0 = { -- 27
		sound = { -- 28
			"npc/headcrab_poison/ph_poisonbite2.wav", -- 28
			"npc/headcrab_poison/ph_poisonbite1.wav", -- 29
			"npc/headcrab_poison/ph_warning1.wav", -- 30
			"npc/headcrab_poison/ph_warning2.wav", -- 31
			"npc/headcrab_poison/ph_warning3.wav", -- 32
			"npc/headcrab_fast/headbite.wav", -- 33
			"npc/barnacle/barnacle_crunch2.wav", -- 34
			"npc/barnacle/barnacle_crunch3.wav" -- 35
		}, -- 36
		pitch = { -- 36
			75, -- 36
			90 -- 36
		} -- 27
	} -- 27
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 36
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 27
			_base_0[_key_0] = _val_0 -- 27
		end -- 27
	end -- 36
	if _base_0.__index == nil then -- 27
		_base_0.__index = _base_0 -- 27
	end -- 36
	setmetatable(_base_0, _parent_0.__base) -- 27
	_class_0 = setmetatable({ -- 27
		__init = function(self, ...) -- 27
			return _class_0.__parent.__init(self, ...) -- 27
		end, -- 27
		__base = _base_0, -- 27
		__name = "MachineBite", -- 27
		__parent = _parent_0 -- 27
	}, { -- 27
		__index = function(cls, name) -- 27
			local val = rawget(_base_0, name) -- 27
			if val == nil then -- 27
				local parent = rawget(cls, "__parent") -- 27
				if parent then -- 27
					return parent[name] -- 27
				end -- 27
			else -- 27
				return val -- 27
			end -- 27
		end, -- 27
		__call = function(cls, ...) -- 27
			local _self_0 = setmetatable({ }, _base_0) -- 27
			cls.__init(_self_0, ...) -- 27
			return _self_0 -- 27
		end -- 27
	}) -- 27
	_base_0.__class = _class_0 -- 27
	if _parent_0.__inherited then -- 27
		_parent_0.__inherited(_parent_0, _class_0) -- 27
	end -- 27
	MachineBite = _class_0 -- 27
end -- 36
local noise = Material("effects/tvscreen_noise001a") -- 38
local screen = Material("glass/glasswindow017a") -- 39
if CLIENT then -- 41
	net.Receive("evilrp_machine_fail", function() -- 42
		local text = net.ReadString() -- 43
		GAMEMODE:Frighten() -- 44
		return chat.AddNonParsedText(Color(200, 0, 0, 255), text) -- 45
	end) -- 42
else -- 47
	util.AddNetworkString("evilrp_machine_fail") -- 47
end -- 41
local Machine -- 49
do -- 49
	local _class_0 -- 49
	local _parent_0 = ENTITY -- 49
	local _base_0 = { -- 49
		Base = "base_anim", -- 51
		Type = "anim", -- 52
		PrintName = "Machine", -- 53
		Category = "EvilRP: Machines", -- 54
		Spawnable = true, -- 55
		AdminSpawnable = true, -- 56
		Interesting = true, -- 58
		Pocketable = false, -- 60
		Precursors = { }, -- 61
		FactoryIdentifier = "", -- 63
		SetupDataTables = function(self) -- 63
			self:NetworkVar("String", "Producing") -- 64
			self:NetworkVar("String", "Selection") -- 65
			self:NetworkVar("Int", "ProductionStart") -- 66
			self:NetworkVar("Int", "ProductionEnd") -- 67
			self:NetworkVar("Int", "SoundLoop") -- 68
			self:NetworkVar("Int", "Rust") -- 69
			self:NetworkVar("Int", "CorrectLight") -- 70
			self:NetworkVar("Int", "QueuedItems") -- 71
			for i = 1, 8 do -- 73
				self:NetworkVar("Int", 8 + i, "Button" .. i) -- 74
				self["SetButton" .. i](self, math.random(1, 3)) -- 75
			end -- 75
			local _list_0 = self.Precursors -- 77
			for _index_0 = 1, #_list_0 do -- 77
				local p = _list_0[_index_0] -- 77
				local name = p.name -- 78
				name = tostring(name:sub(1, 1):upper()) .. tostring(name:sub(2, -1)) -- 79
				self:NetworkVar("Int", "Precursor" .. tostring(name)) -- 80
			end -- 80
			self:NetworkVar("Entity", "Worker") -- 82
			return self:NetworkVar("Entity", "Generator") -- 83
		end, -- 85
		RefreshPrecursor = function(self) -- 85
			local gen = self:GetGenerator() -- 86
			if gen and IsValid(gen) then -- 87
				local _list_0 = self.Precursors -- 88
				for _index_0 = 1, #_list_0 do -- 88
					local p = _list_0[_index_0] -- 88
					local name = p.name -- 89
					name = tostring(name:sub(1, 1):upper()) .. tostring(name:sub(2, -1)) -- 90
					self["SetPrecursor" .. tostring(name)](self, gen.precursor_storage[name:lower()] or 0) -- 91
				end -- 91
			end -- 87
		end, -- 93
		Initialize = function(self) -- 93
			self:PositionButtons() -- 94
			if CLIENT then -- 95
				return -- 95
			end -- 95
			local _list_0 = ents.FindByClass("generator") -- 99
			for _index_0 = 1, #_list_0 do -- 99
				local gen = _list_0[_index_0] -- 99
				if gen:GetFactoryIdentifier() == self.FactoryIdentifier then -- 100
					self:SetGenerator(gen) -- 101
					MsgC(Color(0, 200, 0), tostring(self) .. " attached to " .. tostring(gen) .. ".\n") -- 102
					break -- 103
				end -- 100
			end -- 103
			local gen = self:GetGenerator() -- 104
			if not (gen and IsValid(gen)) then -- 105
				return -- 105
			end -- 105
			for i = 1, 8 do -- 106
				self["SetButton" .. tostring(i)](self, math.random(1, 3)) -- 106
			end -- 106
			self:SetUseType(SIMPLE_USE) -- 107
			self:SetModel("models/props_lab/reciever_cart.mdl") -- 108
			self:PhysicsInit(SOLID_VPHYSICS) -- 109
			self:PhysWake() -- 110
			return self:NewLight() -- 111
		end, -- 113
		PositionButtons = function(self) -- 113
			local pos = self:GetPos() -- 114
			local f = self:GetForward() -- 115
			local r = self:GetRight() -- 116
			local u = self:GetUp() -- 117
			self.buttons = { -- 119
				{ -- 119
					pos + u * 18 + f * 13 + r * 6 -- 119
				}, -- 119
				{ -- 120
					pos + u * 18 + f * 13 + r * 3 -- 120
				}, -- 120
				{ -- 121
					pos + u * 18 + f * 13 -- 121
				}, -- 121
				{ -- 122
					pos + u * 18 + f * 13 + r * -3 -- 122
				}, -- 122
				{ -- 123
					pos + u * 18 + f * 13 + r * -6 -- 123
				}, -- 123
				{ -- 124
					pos + u * 18 + f * 13 + r * -9 -- 124
				}, -- 124
				{ -- 125
					pos + u * 18 + f * 13 + r * -12 -- 125
				}, -- 125
				{ -- 126
					pos + u * 18 + f * 13 + r * -15 -- 126
				} -- 126
			} -- 118
		end, -- 129
		Think = function(self) -- 129
			if CLIENT then -- 130
				return -- 130
			end -- 130
			if self:GetSelection() ~= "" and self:GetCorrectLight() == 0 then -- 131
				self:NewLight() -- 131
			end -- 131
			local ct = CurTime() -- 132
			if not self.NextMatRefresh then -- 133
				self.NextMatRefresh = ct -- 133
			end -- 133
			if ct >= self.NextMatRefresh then -- 134
				self.NextMatRefresh = ct + 5 -- 135
				self:RefreshPrecursor() -- 136
			end -- 134
			if self:GetProductionEnd() == 0 and self:GetQueuedItems() > 0 then -- 137
				local found = nil -- 138
				local ks = table.GetKeys(self.Products) -- 139
				for i = 1, #ks do -- 140
					local _continue_0 = false -- 141
					repeat -- 141
						do -- 141
							local k = ks[math.random(1, #ks)] -- 141
							if not self.Products[k] then -- 142
								_continue_0 = true -- 142
								break -- 142
							end -- 142
							if table.IsEmpty(self.Products[k]) then -- 143
								_continue_0 = true -- 143
								break -- 143
							end -- 143
							table.RemoveByValue(ks, k) -- 144
							if GAMEMODE.Stocks[k] then -- 145
							end -- 145
							local nope = false -- 148
							for t, amt in pairs(self.Products[k].precursors) do -- 149
								local name = tostring(t:sub(1, 1):upper()) .. tostring(t:sub(2, -1)) -- 150
								if amt > self["GetPrecursor" .. tostring(name)](self) then -- 151
									nope = true -- 152
									break -- 153
								end -- 151
							end -- 153
							if nope then -- 154
								_continue_0 = true -- 154
								break -- 154
							end -- 154
							found = k -- 155
							ks = nil -- 156
							break -- 157
						end -- 141
						_continue_0 = true -- 141
					until true -- 157
					if not _continue_0 then -- 157
						break -- 157
					end -- 157
				end -- 157
				if not found then -- 158
					self:SetQueuedItems(0) -- 159
					util.ScreenShake(self:GetPos(), 25, 150, 1, 750) -- 160
					local explo = ents.Create("env_explosion") -- 161
					explo:SetOwner(self) -- 163
					explo:SetPos(self:GetPos()) -- 164
					explo:SetKeyValue("iMagnitude", 75) -- 165
					explo:SetKeyValue("iRadiusOverride", 150) -- 166
					explo:Spawn() -- 167
					explo:Activate() -- 168
					explo:Fire("Explode") -- 169
					local fire = ents.Create("env_fire") -- 170
					fire:SetPos(self:GetPos()) -- 172
					fire:SetKeyValue("spawnflags", 1) -- 173
					fire:SetKeyValue("attack", tostring(math.random(10, 15))) -- 174
					fire:SetKeyValue("firesize", tostring(math.random(100, 150))) -- 175
					fire:Spawn() -- 176
					fire:Activate() -- 177
					fire:Fire("Enable", "", del) -- 178
					fire:Fire("StartFire", "", del) -- 179
					SafeRemoveEntityDelayed(fire, math.random(60, 70)) -- 180
					self:GetGenerator().Overload = true -- 181
				else -- 183
					self:SetQueuedItems(math.max(0, self:GetQueuedItems() - 1)) -- 183
					self:SetProducing(found) -- 184
					for t, amt in pairs(self.Products[found].precursors) do -- 185
						self:GetGenerator():AddPrecursor(t, -amt) -- 186
					end -- 186
					self:SetProductionStart(CurTime()) -- 187
					self:SetProductionEnd(CurTime() + self.Products[found].time) -- 188
				end -- 158
			end -- 137
			if self:GetProductionEnd() > 0 and CurTime() >= self:GetProductionEnd() then -- 189
				self:SetRust(math.min(100, self:GetRust() + self.Products[self:GetProducing()].time)) -- 190
				self:ProduceItem(self:GetProducing()) -- 191
				self:EmitSound("ambient/machines/machine1_hit" .. tostring(math.random(1, 2)) .. ".wav") -- 192
				self:StopLoopingSound(self:GetSoundLoop()) -- 193
				self:SetProducing("") -- 194
				self:SetProductionStart(0) -- 195
				return self:SetProductionEnd(0) -- 196
			end -- 189
		end, -- 198
		ProduceItem = function(self, item) -- 198
			return GAMEMODE:AddStock(item) -- 200
		end, -- 202
		Touch = function(self, what) -- 202
			if SERVER then -- 203
				if not what.Precursor then -- 204
					return -- 204
				end -- 204
				local pre, amt -- 205
				local _list_0 = self.Precursors -- 206
				for _index_0 = 1, #_list_0 do -- 206
					local p = _list_0[_index_0] -- 206
					for k, v in pairs(what.Precursor) do -- 207
						if p.name == k then -- 208
							pre = k -- 209
							amt = v -- 210
							if isfunction(amt) then -- 211
								amt = amt(self) -- 211
							end -- 211
							break -- 212
						end -- 208
					end -- 212
				end -- 212
				if not (pre and amt) then -- 213
					return -- 213
				end -- 213
				local rewarded = false -- 214
				local submitter = what:GetNWEntity("evilrp_submitter", NULL) -- 215
				if not what.Processed then -- 216
					what.Processed = true -- 217
					if what.SubmitSound then -- 218
						what:EmitSound(what.SubmitSound) -- 218
					end -- 218
					self:GetGenerator():AddPrecursor(pre, amt) -- 219
					if what.Submitted then -- 220
						what.Submitted(what) -- 220
					end -- 220
					local reward = math.random(10, 15) * amt -- 221
					local rate = GAMEMODE.taxes.labor / 100 -- 222
					local taxed = math.floor(reward * rate) -- 223
					reward = reward - taxed -- 224
					if taxed > 0 then -- 225
						local _obj_0 = GAMEMODE.taxes_stored -- 225
						_obj_0.labor = _obj_0.labor + taxed -- 225
					end -- 225
					reward = math.ceil(reward) -- 226
					if submitter and IsValid(submitter) and submitter:IsPlayer() and submitter:Alive() then -- 227
						submitter:AddMoney(reward, "The Operation") -- 228
					else -- 230
						if reward > 0 then -- 230
							local _obj_0 = GAMEMODE.taxes_stored -- 230
							_obj_0.labor = _obj_0.labor + reward -- 230
						end -- 230
					end -- 227
					what:Remove() -- 231
					if submitter and IsValid(submitter) and submitter:IsPlayer() and submitter:Team() == TEAM_KONVICT then -- 232
						submitter.precursor_supplied = submitter.precursor_supplied or 0 -- 233
						submitter.precursor_supplied = submitter.precursor_supplied + amt -- 234
						if submitter.precursor_supplied_difference and (submitter.precursor_supplied % 50) < submitter.precursor_supplied_difference then -- 235
							submitter:Notify("<c=0,200,0>Your work ethic makes The Kommission proud.") -- 236
						end -- 235
						submitter.precursor_supplied_difference = submitter.precursor_supplied % 50 -- 237
					end -- 232
				end -- 216
			end -- 203
		end, -- 240
		Draw = function(self) -- 240
			self:DrawModel() -- 241
			local gen = self:GetGenerator() -- 242
			if gen and IsValid(gen) then -- 243
				if not gen:GetOn() then -- 244
					return -- 244
				end -- 244
			end -- 243
			local closest = self:GetNearestButton() -- 245
			local pos = self:GetPos() -- 247
			local f = self:GetForward() -- 248
			local r = self:GetRight() -- 249
			local u = self:GetUp() -- 250
			local light_spots = { -- 253
				{ -- 253
					pos + u * 0.5 + f * 14.5 + r * -1, -- 253
					Color(150, 150, 150), -- 253
					"r", -- 253
					button1 -- 253
				}, -- 253
				{ -- 254
					pos + u * 0.5 + f * 14.5 + r * -6, -- 254
					Color(0, 150, 0), -- 254
					"g", -- 254
					button2 -- 254
				}, -- 254
				{ -- 255
					pos + u * 0.5 + f * 14.5 + r * -11.5, -- 255
					Color(0, 0, 150), -- 255
					"b", -- 255
					button3 -- 255
				} -- 255
			} -- 252
			local idx = 0 -- 257
			local ct = CurTime() -- 258
			for _index_0 = 1, #light_spots do -- 259
				local light = light_spots[_index_0] -- 259
				idx = idx + 1 -- 260
				local g, b -- 261
				do -- 261
					local _obj_0 = light[2] -- 261
					r, g, b = _obj_0.r, _obj_0.g, _obj_0.b -- 261
				end -- 261
				local col = Color(r, g, b, 255) -- 262
				render.SetMaterial(light[4]) -- 263
				if self:GetCorrectLight() == idx then -- 264
					render.DrawSprite(light[1], 4 + math.abs(math.sin(ct) * 4), 4 + math.abs(math.sin(ct) * 4), col) -- 266
				else -- 268
					render.DrawSprite(light[1], 4, 4, col) -- 268
				end -- 264
			end -- 268
			for k, v in ipairs(self.buttons) do -- 269
				idx = self["GetButton" .. tostring(k)](self) -- 270
				local mats = { -- 271
					button1, -- 271
					button2, -- 271
					button3 -- 271
				} -- 271
				local col -- 272
				if idx == 0 then -- 273
					render.SetMaterial(default0) -- 274
					col = Color(100, 100, 100, 255) -- 275
				else -- 277
					render.SetMaterial(mats[idx]) -- 277
					col = colors[idx] -- 278
					if k == closest then -- 279
						r = math.max(0, col.r + (50 * math.sin(ct * 3))) -- 280
						local g = math.max(0, col.g + (50 * math.sin(ct * 3))) -- 281
						local b = math.max(0, col.b + (50 * math.sin(ct * 3))) -- 282
						col = Color(r, g, b) -- 283
					else -- 285
						r = math.max(0, col.r + (100 * math.cos(ct))) -- 285
						local g = math.max(0, col.g + (100 * math.cos(ct))) -- 286
						local b = math.max(0, col.b + (100 * math.cos(ct))) -- 287
						col = Color(r, g, b) -- 288
					end -- 279
				end -- 273
				render.DrawSprite(v[1], 4, 4, col) -- 289
			end -- 289
			return self:Render3D2D() -- 290
		end, -- 292
		OnTakeDamage = function(self, dmg) -- 292
			local attacker = dmg:GetAttacker() -- 293
			if attacker and IsValid(attacker) then -- 294
				if attacker:IsPlayer() then -- 295
					local _exp_0 = attacker:Team() -- 296
					if TEAM_SOCIOSEC == _exp_0 then -- 297
						local rust = self:GetRust() -- 298
						self:SetRust(math.max(0, rust - (dmg:GetDamage() * .2))) -- 299
						local reward = math.floor(math.abs(rust - self:GetRust()) * 3) -- 300
						if reward > 0 then -- 301
							return attacker:AddMoney(reward, "The Cleansing") -- 302
						end -- 301
					end -- 302
				end -- 295
			end -- 294
		end, -- 304
		Use = function(self, ply) -- 304
			local gen = self:GetGenerator() -- 307
			if gen and not gen:GetOn() then -- 308
				net.Start("evilrp_machine_fail") -- 309
				net.WriteString("There's no power.") -- 310
				net.Send(ply) -- 311
				return -- 312
			elseif not ply:CanUseMachines() then -- 314
				net.Start("evilrp_machine_fail") -- 315
				net.WriteString("UNAUTHORIZED PERSONNEL") -- 316
				net.Send(ply) -- 317
				self:EmitSound("ambient/alarms/klaxon1.wav") -- 318
				timer.Simple(1, function() -- 319
					local tr = util.TraceLine({ -- 321
						start = self:GetPos(), -- 321
						endpos = ply:EyePos(), -- 322
						filter = self -- 323
					}) -- 320
					util.ParticleTracerEx("vortigaunt_beam", tr.StartPos, tr.HitPos, false, self:EntIndex(), 3) -- 325
					self:EmitSound("beams/beamstart5.wav") -- 326
					local dmg = DamageInfo() -- 327
					dmg:SetDamage(65) -- 329
					dmg:SetDamageType(DMG_SHOCK) -- 330
					dmg:SetAttacker(self) -- 331
					dmg:SetInflictor(self) -- 332
					dmg:SetDamagePosition(ply:EyePos()) -- 333
					return ply:TakeDamageInfo(dmg) -- 334
				end) -- 319
				return -- 335
			end -- 308
			if self:GetRust() >= 100 and math.random(1, 3) == 1 then -- 338
				self:EmitSound("MachineBite") -- 339
				ply:TakeDamage(math.random(4, 6)) -- 340
				if math.random(1, 4) == 1 then -- 341
					self:Ignite(math.random(3, 6), 510) -- 341
				end -- 341
			end -- 338
			local button = self:GetNearestButton(ply) -- 343
			if button then -- 344
				if button > 0 then -- 345
					local idx = self["GetButton" .. tostring(button)](self) -- 346
					if idx ~= self:GetCorrectLight() and idx > 0 then -- 347
						self:EmitSound("ambient/alarms/klaxon1.wav") -- 348
						return timer.Simple(1, function() -- 349
							local tr = util.TraceLine({ -- 351
								start = self:GetPos(), -- 351
								endpos = ply:EyePos(), -- 352
								filter = self -- 353
							}) -- 350
							util.ParticleTracerEx("vortigaunt_beam", tr.StartPos, tr.HitPos, false, self:EntIndex(), 3) -- 355
							self:EmitSound("beams/beamstart5.wav") -- 356
							local dmg = DamageInfo() -- 357
							dmg:SetDamage(25) -- 359
							dmg:SetDamageType(DMG_SHOCK) -- 360
							dmg:SetAttacker(self) -- 361
							dmg:SetInflictor(self) -- 362
							dmg:SetDamagePosition(ply:EyePos()) -- 363
							return ply:TakeDamageInfo(dmg) -- 364
						end) -- 364
					elseif idx == 0 then -- 365
						return self:EmitSound("buttons/button2.wav", 75, math.random(75, 95)) -- 366
					else -- 368
						self:EmitSound("MachineDing") -- 368
						local left = false -- 369
						self["SetButton" .. tostring(button)](self, 0) -- 370
						for k, v in ipairs(self.buttons) do -- 371
							if self["GetButton" .. tostring(k)](self) == idx then -- 372
								left = true -- 372
							end -- 372
						end -- 372
						local reward = 5 -- 373
						local rate = GAMEMODE.taxes.labor / 100 -- 374
						local taxed = math.floor(reward * rate) -- 375
						reward = reward - taxed -- 376
						if taxed > 0 then -- 377
							local _obj_0 = GAMEMODE.taxes_stored -- 377
							_obj_0.labor = _obj_0.labor + taxed -- 377
						end -- 377
						if gen.Overload then -- 378
							self:EmitSound("ambient/energy/zap" .. tostring(math.random(1, 3)) .. ".wav") -- 379
							local dmg = DamageInfo() -- 380
							dmg:SetDamage(math.random(4, 6)) -- 382
							dmg:SetDamageType(DMG_SHOCK) -- 383
							dmg:SetAttacker(self) -- 384
							dmg:SetInflictor(self) -- 385
							dmg:SetDamagePosition(self:EyePos()) -- 386
							ply:TakeDamageInfo(dmg) -- 387
							local vp = self:GetPos() -- 388
							local ed = EffectData() -- 389
							ed:SetOrigin(vp) -- 391
							ed:SetScale(1) -- 392
							ed:SetMagnitude(1) -- 393
							ed:SetRadius(3) -- 394
							util.Effect("Sparks", ed) -- 395
						end -- 378
						ply:AddMoney(reward, "The Grind") -- 396
						if ply:Team() == TEAM_KONVICT then -- 397
							ply.buttons_pushed = ply.buttons_pushed or 0 -- 398
							ply.buttons_pushed = ply.buttons_pushed + 1 -- 399
							if ply.buttons_pushed % 100 == 0 then -- 400
								ply:Notify("<c=0,200,0>Your work ethic makes The Kommission proud.") -- 401
							end -- 400
						end -- 397
						if (not left) or math.random(1, 100) <= 50 then -- 402
							return self:NewLight(ply) -- 402
						end -- 402
					end -- 347
				end -- 345
			end -- 344
		end, -- 404
		GetNearestButton = function(self, who) -- 404
			if (not who or not IsValid(who)) then -- 405
				who = LocalPlayer() -- 405
			end -- 405
			if self.buttons then -- 406
				local start = who:GetShootPos() -- 407
				local endpos = start + who:GetAimVector() * 96 -- 408
				local tr = util.TraceLine({ -- 410
					start = start, -- 410
					endpos = endpos, -- 411
					filter = who -- 412
				}) -- 409
				local HitPos = tr.HitPos -- 414
				if HitPos then -- 415
					for k, v in ipairs(self.buttons) do -- 416
						if (v[1]:Distance(HitPos) <= 2) then -- 417
							return k -- 417
						end -- 417
					end -- 417
				end -- 415
			end -- 406
		end, -- 419
		NewLight = function(self, ply) -- 419
			local olight = self:GetCorrectLight() -- 420
			local set = { -- 421
				1, -- 421
				2, -- 421
				3 -- 421
			} -- 421
			local forbidden = { -- 422
				1, -- 422
				2, -- 422
				3 -- 422
			} -- 422
			local finished = true -- 423
			for k, v in ipairs(self.buttons) do -- 424
				local idx = self["GetButton" .. tostring(k)](self) -- 425
				if idx > 0 then -- 426
					finished = false -- 427
					if idx ~= olight then -- 428
						table.RemoveByValue(forbidden, idx) -- 428
					end -- 428
				end -- 426
			end -- 428
			for k, v in ipairs(forbidden) do -- 429
				table.RemoveByValue(set, v) -- 429
			end -- 429
			local nlight = set[math.random(1, #set)] -- 430
			if finished then -- 431
				self:SetQueuedItems(self:GetQueuedItems() + 1) -- 432
				for i = 1, 8 do -- 433
					self["SetButton" .. tostring(i)](self, math.random(1, 3)) -- 433
				end -- 433
				local idx = math.random(1, 8) -- 434
				self:EmitSound("items/suitchargeok1.wav", 75, math.random(75, 95)) -- 435
				return self:SetCorrectLight(self["GetButton" .. tostring(idx)](self)) -- 436
			elseif nlight then -- 437
				self:EmitSound("ambient/tones/elev1.wav", 75, math.random(75, 95)) -- 438
				return self:SetCorrectLight(nlight) -- 439
			end -- 431
		end, -- 441
		Render3D2D = function(self) -- 441
			local dist_sqr = self:GetPos():DistToSqr(lp:GetPos()) -- 442
			if not (dist_sqr < 128 ^ 2) then -- 443
				return -- 443
			end -- 443
			local gen = self:GetGenerator() -- 444
			if gen and IsValid(gen) and (not gen:GetOn()) then -- 445
				return -- 445
			end -- 445
			local ct = CurTime() -- 446
			local lp = LocalPlayer() -- 447
			local pos = self:GetPos() + self:GetUp() * 28 + self:GetForward() * 13 + self:GetRight() * 7.4 -- 448
			local ang = self:GetAngles() -- 449
			ang:RotateAroundAxis(ang:Up(), -90) -- 451
			ang:RotateAroundAxis(ang:Forward(), 90) -- 452
			ang:RotateAroundAxis(ang:Right(), -180) -- 453
			local desp = (lp:GetDespair() * 0.01) -- 454
			local font = "Spleen_Label" -- 456
			cam.Start3D2D(pos, ang, 0.1) -- 457
			local txt = self.PrintName -- 458
			local col = HSVToColor((ct * 23) % 180, 1, 1) -- 459
			surface.SetMaterial(noise) -- 462
			surface.DrawTexturedRect(0, 0, 236, 78) -- 463
			local txt_obj = scribe.Parse("<stutter><rgb=1,1,30><wiggle=" .. tostring(8 * desp) .. "," .. tostring(10 * desp) .. "><f=" .. tostring(font) .. "><wave=" .. tostring(6 * desp) .. "," .. tostring(0.38 * desp) .. ",2><ol=2>" .. tostring(txt)) -- 465
			txt_obj:Draw(120, 24, 1, TEXT_ALIGN_CENTER) -- 466
			cam.End3D2D() -- 467
			font = "Spleen_Label_Small" -- 469
			pos = self:GetPos() + self:GetUp() * 14.7 + self:GetForward() * 13 + self:GetRight() * 3 -- 470
			ang = self:GetAngles() -- 471
			ang:RotateAroundAxis(ang:Up(), -90) -- 473
			ang:RotateAroundAxis(ang:Forward(), 90) -- 474
			ang:RotateAroundAxis(ang:Right(), -180) -- 475
			cam.Start3D2D(pos, ang, 0.1) -- 476
			local py = 0 -- 477
			local _list_0 = self.Precursors -- 478
			for _index_0 = 1, #_list_0 do -- 478
				local p = _list_0[_index_0] -- 478
				local name = p.name -- 479
				name = tostring(name:sub(1, 1):upper()) .. tostring(name:sub(2, -1)) -- 480
				local pre_amt = self["GetPrecursor" .. tostring(name)](self) -- 481
				txt = tostring(pre_amt) .. " " .. tostring(p.name) -- 482
				local font -- 483
				font = "Spleen_Autodealer" -- 483
				txt_obj = scribe.Parse("<stutter><rgb=1,1,60><wiggle=" .. tostring(5 * desp) .. "," .. tostring(15 * desp) .. "><f=" .. tostring(font) .. "><wave=" .. tostring(3 * desp) .. "," .. tostring(0.38 * desp) .. ",2><ol=2>" .. tostring(txt)) -- 485
				txt_obj:Draw(75, py, 1, TEXT_ALIGN_CENTER) -- 486
				py = py + txt_obj:GetTall() -- 487
			end -- 487
			cam.End3D2D() -- 488
			font = "Spleen_Label_Small" -- 490
			pos = self:GetPos() + self:GetUp() * 10.7 + self:GetForward() * 13 + self:GetRight() * 6.15 -- 491
			cam.Start3D2D(pos, ang, 0.1) -- 492
			local rust = self:GetRust() -- 493
			local empty = true -- 494
			local _list_1 = self.Precursors -- 495
			for _index_0 = 1, #_list_1 do -- 495
				local p = _list_1[_index_0] -- 495
				local name = p.name -- 496
				name = tostring(name:sub(1, 1):upper()) .. tostring(name:sub(2, -1)) -- 497
				local cur_amt = self["GetPrecursor" .. tostring(name)](self) -- 498
				if cur_amt > 0 then -- 499
					empty = false -- 500
					break -- 501
				end -- 499
			end -- 501
			txt = "i'm " .. tostring(rust) .. "% rusted" -- 502
			if rust < 1 then -- 503
				txt = "give me purpose" -- 503
			end -- 503
			if rust >= 100 then -- 504
				txt = "I'M ROTTEN. HELP" -- 504
			end -- 504
			if empty then -- 505
				txt = "FEED ME" -- 505
			end -- 505
			local prod = self:GetProducing() -- 506
			if prod ~= "" then -- 507
				local etab = scripted_ents.Get(prod) or weapons.Get(prod) -- 508
				txt = etab.PrintName -- 509
			end -- 507
			surface.SetDrawColor(0, 0, 0, 255) -- 512
			surface.DrawRect(0, 0, 209, 56) -- 513
			local production_start = self:GetProductionStart() -- 516
			local production_end = self:GetProductionEnd() -- 517
			if production_end > 0 then -- 518
				local cur = ct - production_start -- 519
				local ending = production_end - production_start -- 520
				surface.SetDrawColor(0, 150 + (100 * math.cos(ct)), 0, 255) -- 521
				surface.DrawRect(0, 0, 209 * (cur / ending), 56) -- 522
			elseif rust >= 100 then -- 523
				surface.SetDrawColor(150 + (100 * math.cos(ct)), 0, 0, 255) -- 524
				surface.DrawRect(0, 0, 209 * (rust / 100), 56) -- 525
			else -- 527
				surface.SetDrawColor(147, 58 + (29 * math.cos(ct)), 22, 255) -- 527
				surface.DrawRect(0, 0, 209 * (rust / 100), 56) -- 528
			end -- 518
			txt_obj = scribe.Parse("<stutter><wiggle=" .. tostring(2 * desp) .. "," .. tostring(20 * desp) .. "><f=" .. tostring(font) .. "><wave=" .. tostring(5 * desp) .. "," .. tostring(0.666 * desp) .. ",2><ol=2>" .. tostring(txt)) -- 530
			txt_obj:Draw(105, 16, 1, TEXT_ALIGN_CENTER) -- 531
			return cam.End3D2D() -- 532
		end -- 49
	} -- 49
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 535
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 49
			_base_0[_key_0] = _val_0 -- 49
		end -- 49
	end -- 535
	if _base_0.__index == nil then -- 49
		_base_0.__index = _base_0 -- 49
	end -- 535
	setmetatable(_base_0, _parent_0.__base) -- 49
	_class_0 = setmetatable({ -- 49
		__init = function(self, ...) -- 49
			return _class_0.__parent.__init(self, ...) -- 49
		end, -- 49
		__base = _base_0, -- 49
		__name = "Machine", -- 49
		__parent = _parent_0 -- 49
	}, { -- 49
		__index = function(cls, name) -- 49
			local val = rawget(_base_0, name) -- 49
			if val == nil then -- 49
				local parent = rawget(cls, "__parent") -- 49
				if parent then -- 49
					return parent[name] -- 49
				end -- 49
			else -- 49
				return val -- 49
			end -- 49
		end, -- 49
		__call = function(cls, ...) -- 49
			local _self_0 = setmetatable({ }, _base_0) -- 49
			cls.__init(_self_0, ...) -- 49
			return _self_0 -- 49
		end -- 49
	}) -- 49
	_base_0.__class = _class_0 -- 49
	if _parent_0.__inherited then -- 49
		_parent_0.__inherited(_parent_0, _class_0) -- 49
	end -- 49
	Machine = _class_0 -- 49
end -- 535
local Tools -- 537
do -- 537
	local _class_0 -- 537
	local _parent_0 = Machine -- 537
	local _base_0 = { -- 537
		PrintName = "Tool Machine", -- 539
		Precursors = { -- 540
			{ -- 540
				name = "metal" -- 540
			}, -- 540
			{ -- 541
				name = "wood" -- 541
			} -- 541
		}, -- 542
		Products = { -- 543
			["evilrp_melee/bat"] = { -- 544
				precursors = { -- 545
					metal = 5 -- 545
				}, -- 544
				time = 10 -- 546
			}, -- 543
			["evilrp_melee/knife"] = { -- 548
				precursors = { -- 549
					metal = 2 -- 549
				}, -- 548
				time = 15 -- 550
			}, -- 547
			["evilrp_melee/pipe"] = { -- 552
				precursors = { -- 553
					metal = 2 -- 553
				}, -- 552
				time = 10 -- 554
			}, -- 551
			["evilrp_melee/axe"] = { -- 556
				precursors = { -- 557
					metal = 8 -- 557
				}, -- 556
				time = 20 -- 558
			}, -- 555
			["evilrp_melee/shovel"] = { -- 560
				precursors = { -- 561
					metal = 8 -- 561
				}, -- 560
				time = 20 -- 562
			}, -- 559
			["evilrp_melee/hammer"] = { -- 564
				precursors = { -- 565
					metal = 1 -- 565
				}, -- 564
				time = 10 -- 566
			} -- 563
		}, -- 567
		FactoryIdentifier = "tools" -- 537
	} -- 537
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 567
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 537
			_base_0[_key_0] = _val_0 -- 537
		end -- 537
	end -- 567
	if _base_0.__index == nil then -- 537
		_base_0.__index = _base_0 -- 537
	end -- 567
	setmetatable(_base_0, _parent_0.__base) -- 537
	_class_0 = setmetatable({ -- 537
		__init = function(self, ...) -- 537
			return _class_0.__parent.__init(self, ...) -- 537
		end, -- 537
		__base = _base_0, -- 537
		__name = "Tools", -- 537
		__parent = _parent_0 -- 537
	}, { -- 537
		__index = function(cls, name) -- 537
			local val = rawget(_base_0, name) -- 537
			if val == nil then -- 537
				local parent = rawget(cls, "__parent") -- 537
				if parent then -- 537
					return parent[name] -- 537
				end -- 537
			else -- 537
				return val -- 537
			end -- 537
		end, -- 537
		__call = function(cls, ...) -- 537
			local _self_0 = setmetatable({ }, _base_0) -- 537
			cls.__init(_self_0, ...) -- 537
			return _self_0 -- 537
		end -- 537
	}) -- 537
	_base_0.__class = _class_0 -- 537
	if _parent_0.__inherited then -- 537
		_parent_0.__inherited(_parent_0, _class_0) -- 537
	end -- 537
	Tools = _class_0 -- 537
end -- 567
local Food -- 568
do -- 568
	local _class_0 -- 568
	local _parent_0 = Machine -- 568
	local _base_0 = { -- 568
		PrintName = "Food Machine", -- 570
		Precursors = { -- 571
			{ -- 571
				name = "biomass" -- 571
			}, -- 571
			{ -- 572
				name = "fluid" -- 572
			} -- 572
		}, -- 573
		Products = { -- 574
			["item/food/soyloaf"] = { -- 575
				precursors = { -- 576
					biomass = 1 -- 576
				}, -- 575
				time = 3 -- 577
			}, -- 574
			["item/food/drink/fearbeer"] = { -- 579
				precursors = { -- 580
					biomass = 3 -- 580
				}, -- 579
				time = 1 -- 581
			}, -- 578
			["item/food/drink/smearbeer"] = { -- 583
				precursors = { -- 584
					biomass = 4 -- 584
				}, -- 583
				time = 2 -- 585
			}, -- 582
			["item/food/drink/shake"] = { -- 587
				precursors = { -- 588
					biomass = 4 -- 588
				}, -- 587
				time = 2 -- 589
			}, -- 586
			["item/food/moldmelon"] = { -- 591
				precursors = { -- 592
					biomass = 2 -- 592
				}, -- 591
				time = 1 -- 593
			}, -- 590
			["item/food/drink/twitchel"] = { -- 595
				precursors = { -- 596
					biomass = 2 -- 596
				}, -- 595
				time = 2 -- 597
			} -- 594
		}, -- 598
		FactoryIdentifier = "food" -- 568
	} -- 568
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 598
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 568
			_base_0[_key_0] = _val_0 -- 568
		end -- 568
	end -- 598
	if _base_0.__index == nil then -- 568
		_base_0.__index = _base_0 -- 568
	end -- 598
	setmetatable(_base_0, _parent_0.__base) -- 568
	_class_0 = setmetatable({ -- 568
		__init = function(self, ...) -- 568
			return _class_0.__parent.__init(self, ...) -- 568
		end, -- 568
		__base = _base_0, -- 568
		__name = "Food", -- 568
		__parent = _parent_0 -- 568
	}, { -- 568
		__index = function(cls, name) -- 568
			local val = rawget(_base_0, name) -- 568
			if val == nil then -- 568
				local parent = rawget(cls, "__parent") -- 568
				if parent then -- 568
					return parent[name] -- 568
				end -- 568
			else -- 568
				return val -- 568
			end -- 568
		end, -- 568
		__call = function(cls, ...) -- 568
			local _self_0 = setmetatable({ }, _base_0) -- 568
			cls.__init(_self_0, ...) -- 568
			return _self_0 -- 568
		end -- 568
	}) -- 568
	_base_0.__class = _class_0 -- 568
	if _parent_0.__inherited then -- 568
		_parent_0.__inherited(_parent_0, _class_0) -- 568
	end -- 568
	Food = _class_0 -- 568
end -- 598
local Weapons -- 599
do -- 599
	local _class_0 -- 599
	local _parent_0 = Machine -- 599
	local _base_0 = { -- 599
		PrintName = "Weapons Machine", -- 601
		Precursors = { -- 602
			{ -- 602
				name = "metal" -- 602
			} -- 602
		}, -- 603
		Products = { -- 604
			["evilrp_weapon/insourcerator"] = { -- 605
				precursors = { -- 606
					metal = 10 -- 606
				}, -- 605
				time = 20 -- 607
			}, -- 604
			["evilrp_weapon/superduper"] = { -- 609
				precursors = { -- 610
					metal = 8 -- 610
				}, -- 609
				time = 25 -- 611
			}, -- 608
			["evilrp_weapon/sputnik"] = { -- 613
				precursors = { -- 614
					metal = 6 -- 614
				}, -- 613
				time = 20 -- 615
			} -- 612
		}, -- 617
		FactoryIdentifier = "weapons" -- 599
	} -- 599
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 617
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 599
			_base_0[_key_0] = _val_0 -- 599
		end -- 599
	end -- 617
	if _base_0.__index == nil then -- 599
		_base_0.__index = _base_0 -- 599
	end -- 617
	setmetatable(_base_0, _parent_0.__base) -- 599
	_class_0 = setmetatable({ -- 599
		__init = function(self, ...) -- 599
			return _class_0.__parent.__init(self, ...) -- 599
		end, -- 599
		__base = _base_0, -- 599
		__name = "Weapons", -- 599
		__parent = _parent_0 -- 599
	}, { -- 599
		__index = function(cls, name) -- 599
			local val = rawget(_base_0, name) -- 599
			if val == nil then -- 599
				local parent = rawget(cls, "__parent") -- 599
				if parent then -- 599
					return parent[name] -- 599
				end -- 599
			else -- 599
				return val -- 599
			end -- 599
		end, -- 599
		__call = function(cls, ...) -- 599
			local _self_0 = setmetatable({ }, _base_0) -- 599
			cls.__init(_self_0, ...) -- 599
			return _self_0 -- 599
		end -- 599
	}) -- 599
	_base_0.__class = _class_0 -- 599
	if _parent_0.__inherited then -- 599
		_parent_0.__inherited(_parent_0, _class_0) -- 599
	end -- 599
	Weapons = _class_0 -- 599
end -- 617
local Medicine -- 618
do -- 618
	local _class_0 -- 618
	local _parent_0 = Machine -- 618
	local _base_0 = { -- 618
		PrintName = "Medicine Machine", -- 620
		Precursors = { -- 621
			{ -- 621
				name = "chemical" -- 621
			}, -- 621
			{ -- 622
				name = "plastic" -- 622
			} -- 622
		}, -- 623
		Products = { -- 624
			["item/food/medicine/pills"] = { -- 625
				precursors = { -- 626
					chemical = 3, -- 626
					plastic = 1 -- 627
				}, -- 625
				time = 10 -- 628
			}, -- 624
			["item/food/medicine/timegas"] = { -- 630
				precursors = { -- 631
					chemical = 4, -- 631
					plastic = 2 -- 632
				}, -- 630
				time = 10 -- 633
			}, -- 629
			["item/food/medicine/bleach"] = { -- 635
				precursors = { -- 636
					chemical = 5, -- 636
					plastic = 3 -- 637
				} -- 635
			} -- 634
		}, -- 639
		FactoryIdentifier = "medicine" -- 618
	} -- 618
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 639
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 618
			_base_0[_key_0] = _val_0 -- 618
		end -- 618
	end -- 639
	if _base_0.__index == nil then -- 618
		_base_0.__index = _base_0 -- 618
	end -- 639
	setmetatable(_base_0, _parent_0.__base) -- 618
	_class_0 = setmetatable({ -- 618
		__init = function(self, ...) -- 618
			return _class_0.__parent.__init(self, ...) -- 618
		end, -- 618
		__base = _base_0, -- 618
		__name = "Medicine", -- 618
		__parent = _parent_0 -- 618
	}, { -- 618
		__index = function(cls, name) -- 618
			local val = rawget(_base_0, name) -- 618
			if val == nil then -- 618
				local parent = rawget(cls, "__parent") -- 618
				if parent then -- 618
					return parent[name] -- 618
				end -- 618
			else -- 618
				return val -- 618
			end -- 618
		end, -- 618
		__call = function(cls, ...) -- 618
			local _self_0 = setmetatable({ }, _base_0) -- 618
			cls.__init(_self_0, ...) -- 618
			return _self_0 -- 618
		end -- 618
	}) -- 618
	_base_0.__class = _class_0 -- 618
	if _parent_0.__inherited then -- 618
		_parent_0.__inherited(_parent_0, _class_0) -- 618
	end -- 618
	Medicine = _class_0 -- 618
end -- 639
local Evil_Squeal -- 641
do -- 641
	local _class_0 -- 641
	local _parent_0 = SOUND -- 641
	local _base_0 = { -- 641
		sound = (function() -- 642
			local _accum_0 = { } -- 642
			local _len_0 = 1 -- 642
			for i = 1, 4 do -- 642
				_accum_0[_len_0] = "placenta/coinkeeper" .. tostring(i) .. ".wav" -- 642
				_len_0 = _len_0 + 1 -- 642
			end -- 642
			return _accum_0 -- 642
		end)(), -- 643
		level = SNDLVL_70DB, -- 644
		pitch = { -- 644
			70, -- 644
			85 -- 644
		} -- 641
	} -- 641
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 644
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 641
			_base_0[_key_0] = _val_0 -- 641
		end -- 641
	end -- 644
	if _base_0.__index == nil then -- 641
		_base_0.__index = _base_0 -- 641
	end -- 644
	setmetatable(_base_0, _parent_0.__base) -- 641
	_class_0 = setmetatable({ -- 641
		__init = function(self, ...) -- 641
			return _class_0.__parent.__init(self, ...) -- 641
		end, -- 641
		__base = _base_0, -- 641
		__name = "Evil_Squeal", -- 641
		__parent = _parent_0 -- 641
	}, { -- 641
		__index = function(cls, name) -- 641
			local val = rawget(_base_0, name) -- 641
			if val == nil then -- 641
				local parent = rawget(cls, "__parent") -- 641
				if parent then -- 641
					return parent[name] -- 641
				end -- 641
			else -- 641
				return val -- 641
			end -- 641
		end, -- 641
		__call = function(cls, ...) -- 641
			local _self_0 = setmetatable({ }, _base_0) -- 641
			cls.__init(_self_0, ...) -- 641
			return _self_0 -- 641
		end -- 641
	}) -- 641
	_base_0.__class = _class_0 -- 641
	if _parent_0.__inherited then -- 641
		_parent_0.__inherited(_parent_0, _class_0) -- 641
	end -- 641
	Evil_Squeal = _class_0 -- 641
end -- 644
local Evil -- 646
do -- 646
	local _class_0 -- 646
	local _parent_0 = Machine -- 646
	local _base_0 = { -- 646
		PrintName = "Evil Machine", -- 648
		Precursors = { -- 649
			{ -- 649
				name = "metal" -- 649
			}, -- 649
			{ -- 650
				name = "wood" -- 650
			} -- 650
		}, -- 651
		Products = { -- 652
			["evilrp_weapon/mark"] = { -- 653
				precursors = { -- 654
					metal = 6 -- 654
				}, -- 653
				time = 20 -- 655
			}, -- 652
			["evilrp_weapon/coach"] = { -- 657
				precursors = { -- 658
					metal = 10, -- 658
					wood = 5 -- 659
				}, -- 657
				time = 30 -- 660
			}, -- 656
			["evilrp_weapon/obrez"] = { -- 662
				precursors = { -- 663
					metal = 5, -- 663
					wood = 3 -- 664
				}, -- 662
				time = 30 -- 665
			}, -- 661
			["evilrp_weapon/greaser"] = { -- 667
				precursors = { -- 668
					metal = 14 -- 668
				}, -- 667
				time = 35 -- 669
			}, -- 666
			["evilrp_weapon/owler"] = { -- 671
				precursors = { -- 672
					metal = 7, -- 672
					wood = 3 -- 673
				}, -- 671
				time = 30 -- 674
			}, -- 670
			["evilrp_weapon/prettyboy"] = { -- 676
				precursors = { -- 677
					metal = 7, -- 677
					wood = 2 -- 678
				}, -- 676
				time = 30 -- 679
			} -- 675
		}, -- 681
		ProduceItem = function(self, item) -- 681
			local etab = scripted_ents.Get(item) -- 683
			local weapon -- 684
			if not etab then -- 685
				etab = weapons.Get(item) -- 687
				weapon = true -- 688
			end -- 685
			local product -- 689
			if weapon then -- 690
				product = ents.Create("evilrp/spawned/weapon") -- 691
				product:SetModel(etab.WorldModel) -- 693
				product:SetWeaponClass(item) -- 694
			else -- 696
				product = ents.Create(item) -- 696
			end -- 690
			product:SetPos(self:GetPos() + Vector(0, 0, -12) + (self:GetForward() * 8)) -- 697
			product:Spawn() -- 698
			product:Activate() -- 699
			self:EmitSound("Evil_Squeal") -- 700
			return product -- 701
		end, -- 703
		Shift = function(self) -- 703
			if not SERVER then -- 704
				return -- 704
			end -- 704
			local map = game.GetMap() -- 705
			if not EVIL_MACHINE_POSITIONS_CURSED[map] then -- 706
				return -- 706
			end -- 706
			local positions_all -- 707
			do -- 707
				local _tab_0 = { } -- 707
				local _obj_0 = EVIL_MACHINE_POSITIONS_CURSED[map] -- 707
				local _idx_0 = 1 -- 707
				for _key_0, _value_0 in pairs(_obj_0) do -- 707
					if _idx_0 == _key_0 then -- 707
						_tab_0[#_tab_0 + 1] = _value_0 -- 707
						_idx_0 = _idx_0 + 1 -- 707
					else -- 707
						_tab_0[_key_0] = _value_0 -- 707
					end -- 707
				end -- 707
				positions_all = _tab_0 -- 707
			end -- 707
			local positions = { } -- 708
			local our_pos = self:GetPos() -- 710
			for k, v in pairs(positions_all) do -- 711
				if not (our_pos == v.machine.pos) then -- 712
					positions[#positions + 1] = v -- 713
				end -- 712
			end -- 713
			local where = positions[math.random(#positions)] -- 714
			local where_mach = where.machine -- 715
			local where_gen = where.generator -- 716
			self:EmitSound("Evil_Squeal") -- 717
			self:SetPos(where_mach.pos) -- 718
			self:SetAngles(where_mach.ang) -- 719
			local gen = self:GetGenerator() -- 720
			gen:SetPos(where_gen.pos) -- 722
			gen:SetAngles(where_gen.ang) -- 723
			gen:SetRust(0) -- 724
			gen:SetFuel(0) -- 725
			if gen:GetOn() then -- 726
				gen:SetOn(false) -- 727
				gen:StopLoopingSound(gen:GetSoundLoop()) -- 728
				gen.Overload = false -- 729
			end -- 726
			self:PositionButtons() -- 730
			self:SetRust(0) -- 731
			return MsgC(Color(200, 0, 0), "The evil machine shifted.\n") -- 732
		end, -- 734
		Think = function(self) -- 734
			_class_0.__parent.__base.Think(self) -- 735
			local ct = CurTime() -- 736
			if not self.next_shift then -- 737
				self.next_shift = ct + 5 -- 737
			end -- 737
			if ct >= self.next_shift then -- 738
				if self:GetProducing() == "" then -- 739
					self.next_shift = ct + math.random(300, 900) -- 740
					return self:Shift() -- 741
				end -- 739
			end -- 738
		end, -- 743
		FactoryIdentifier = "evil" -- 646
	} -- 646
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 743
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 646
			_base_0[_key_0] = _val_0 -- 646
		end -- 646
	end -- 743
	if _base_0.__index == nil then -- 646
		_base_0.__index = _base_0 -- 646
	end -- 743
	setmetatable(_base_0, _parent_0.__base) -- 646
	_class_0 = setmetatable({ -- 646
		__init = function(self, ...) -- 646
			return _class_0.__parent.__init(self, ...) -- 646
		end, -- 646
		__base = _base_0, -- 646
		__name = "Evil", -- 646
		__parent = _parent_0 -- 646
	}, { -- 646
		__index = function(cls, name) -- 646
			local val = rawget(_base_0, name) -- 646
			if val == nil then -- 646
				local parent = rawget(cls, "__parent") -- 646
				if parent then -- 646
					return parent[name] -- 646
				end -- 646
			else -- 646
				return val -- 646
			end -- 646
		end, -- 646
		__call = function(cls, ...) -- 646
			local _self_0 = setmetatable({ }, _base_0) -- 646
			cls.__init(_self_0, ...) -- 646
			return _self_0 -- 646
		end -- 646
	}) -- 646
	_base_0.__class = _class_0 -- 646
	if _parent_0.__inherited then -- 646
		_parent_0.__inherited(_parent_0, _class_0) -- 646
	end -- 646
	Evil = _class_0 -- 646
	return _class_0 -- 743
end -- 743
