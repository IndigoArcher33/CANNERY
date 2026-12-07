-- [yue]: darkrp_modules\workbench\sh_workbench.yue
local noise = Material("models/props_lab/eyescanner_disp") -- 1
local noise2 = Material("models/props_lab/cornerunit_cloud") -- 2
local screen = Material("glass/glasswindow017a") -- 3
local random_registered -- 8
random_registered = function(prefix) -- 8
	return function() -- 8
		local choices -- 9
		do -- 9
			local _accum_0 = { } -- 9
			local _len_0 = 1 -- 9
			for cls in pairs(ENTITY.registered) do -- 9
				if cls:sub(1, #prefix) == prefix then -- 9
					_accum_0[_len_0] = cls -- 9
					_len_0 = _len_0 + 1 -- 9
				end -- 9
			end -- 9
			choices = _accum_0 -- 9
		end -- 9
		if #choices == 0 then -- 10
			return nil -- 10
		end -- 10
		return choices[math.random(#choices)] -- 11
	end -- 11
end -- 8
local recipes = { -- 15
	{ -- 16
		inputs = { -- 16
			"metal/scrap", -- 16
			"metal/scrap" -- 16
		}, -- 16
		output = "material/bentpipe" -- 17
	}, -- 15
	{ -- 20
		inputs = { -- 20
			"metal/metalcan", -- 20
			"metal/sheet" -- 20
		}, -- 20
		output = "material/frame" -- 21
	}, -- 19
	{ -- 24
		inputs = { -- 24
			"metal/metalcan", -- 24
			"material/frame" -- 24
		}, -- 24
		output = "evilrp_weapon/chopper" -- 25
	}, -- 23
	{ -- 28
		inputs = { -- 28
			"material/frame", -- 28
			"material/bentpipe" -- 28
		}, -- 28
		output = "evilrp_weapon/popper" -- 29
	}, -- 27
	{ -- 32
		inputs = { -- 32
			"material/bentpipe", -- 32
			"material/bentpipe" -- 32
		}, -- 32
		output = "evilrp_weapon/stirner" -- 33
	}, -- 31
	{ -- 36
		inputs = { -- 36
			"wood/scrap", -- 36
			"wood/scrap" -- 36
		}, -- 36
		output = "material/woodenboard" -- 37
	}, -- 35
	{ -- 40
		inputs = { -- 40
			"polymer/thermoplastic", -- 40
			"metal/scrap" -- 40
		}, -- 40
		output = "evilrp_melee/shiv" -- 41
	}, -- 39
	{ -- 44
		inputs = { -- 44
			"wood/scrap", -- 44
			"material/bentpipe" -- 44
		}, -- 44
		output = "evilrp_weapon/hosepipe" -- 45
	}, -- 43
	{ -- 48
		inputs = { -- 48
			"cloth/ratfur", -- 48
			"cloth/ratfur" -- 48
		}, -- 48
		output = "eq/torso/jacket/ratjacket" -- 49
	}, -- 47
	{ -- 52
		inputs = { -- 52
			"cloth/leather", -- 52
			"cloth/leather" -- 52
		}, -- 52
		output = "eq/torso/jacket/leatherjacket" -- 53
	}, -- 51
	{ -- 56
		inputs = { -- 56
			"cloth/scrap", -- 56
			"cloth/scrap" -- 56
		}, -- 56
		output = random_registered("eq/head/hat/") -- 57
	}, -- 55
	{ -- 60
		inputs = { -- 60
			"cloth/leather", -- 60
			"cloth/scrap" -- 60
		}, -- 60
		output = random_registered("eq/torso/jacket/") -- 61
	} -- 59
} -- 14
local recipeKey -- 65
recipeKey = function(a, b) -- 65
	if a > b then -- 66
		a, b = b, a -- 66
	end -- 66
	return tostring(a) .. "|" .. tostring(b) -- 67
end -- 65
local RecipeOutputs = { } -- 70
local IsInput = { } -- 71
local GetRecipe -- 72
GetRecipe = function(itemA, itemB) -- 72
	return RecipeOutputs[recipeKey(itemA, itemB)] -- 72
end -- 72
for _index_0 = 1, #recipes do -- 74
	local recipe = recipes[_index_0] -- 74
	local a, b = recipe.inputs[1], recipe.inputs[2] -- 75
	local key = recipeKey(a, b) -- 76
	RecipeOutputs[key] = recipe.output -- 77
	IsInput[a] = true -- 78
	IsInput[b] = true -- 79
end -- 79
local WorkBench -- 81
do -- 81
	local _class_0 -- 81
	local _parent_0 = ENTITY -- 81
	local _base_0 = { -- 81
		Base = "base_anim", -- 83
		Type = "anim", -- 84
		Category = "EvilRP: Workbench", -- 85
		PrintName = "Workbench", -- 86
		Interesting = true, -- 88
		Spawnable = true, -- 89
		AdminSpawnable = true, -- 91
		Pocketable = false, -- 93
		SetupDataTables = function(self) -- 93
			self:NetworkVar("String", "Producing") -- 94
			self:NetworkVar("String", "Input1") -- 95
			self:NetworkVar("String", "Input2") -- 96
			self:NetworkVar("Int", "ProductionStart") -- 97
			self:NetworkVar("Int", "ProductionEnd") -- 98
			self:NetworkVar("Int", "SoundLoop") -- 99
			self:NetworkVar("Int", "Forge") -- 100
			return self:NetworkVar("Entity", "Worker") -- 101
		end, -- 104
		Initialize = function(self) -- 104
			if CLIENT then -- 105
				return -- 105
			end -- 105
			self:SetUseType(SIMPLE_USE) -- 106
			self:SetModel("models/tnb/items/workbench.mdl") -- 107
			self:PhysicsInit(SOLID_VPHYSICS) -- 108
			self:PhysWake() -- 109
			return self:SetForge(100) -- 110
		end, -- 113
		Use = function(self, ply) -- 113
			if CLIENT then -- 114
				return -- 114
			end -- 114
			if self:GetInput1() ~= "" and self:GetInput2() == "" and self:GetProducing() == "" then -- 115
				ply:ConCommand("say /me takes something out of the workbench.") -- 116
				self:EmitSound("buttons/lever6.wav") -- 117
				local sp = ents.Create(self:GetInput1()) -- 118
				self:SetInput1("") -- 119
				local start = self:GetPos() -- 120
				local endpos = start + (self:GetUp() * 128) + (self:GetForward() * 24) -- 121
				local tr = util.TraceLine({ -- 123
					start = start, -- 123
					endpos = endpos, -- 124
					filter = self, -- 125
					mask = MASK_NPCWORLDSTATIC -- 126
				}) -- 122
				sp:SetPos(tr.HitPos - (self:GetUp() * 60) + (self:GetForward() * 38) - (self:GetRight() * 2)) -- 129
				sp:Spawn() -- 130
				sp:Activate() -- 131
				return sp -- 128
			end -- 115
		end, -- 133
		OnTakeDamage = function(self, dmg) -- 133
			local attacker = dmg:GetAttacker() -- 134
			if attacker and IsValid(attacker) then -- 135
				if attacker:IsPlayer() then -- 136
					if dmg:GetDamageType() == DMG_CLUB then -- 137
						local forge = self:GetForge() -- 138
						self:SetForge(math.max(0, forge + (dmg:GetDamage() * .7))) -- 139
					end -- 137
					if self:GetForge() > 100 then -- 140
						return self:SetForge(100) -- 141
					end -- 140
				end -- 136
			end -- 135
		end, -- 144
		Think = function(self) -- 144
			if CLIENT then -- 145
				return -- 145
			end -- 145
			local pend = self:GetProductionEnd() -- 146
			local ct = CurTime() -- 147
			local forge = self:GetForge() -- 148
			if pend > 0 and ct >= pend then -- 149
				local cls = self:GetProducing() -- 150
				local wep = weapons.Get(cls) -- 151
				self:SetForge(math.min(100, forge)) -- 152
				self:EmitSound("buttons/lever6.wav") -- 153
				self:StopLoopingSound(self:GetSoundLoop()) -- 154
				local worker = self:GetWorker() -- 155
				if worker and IsValid(worker) then -- 156
					local start = self:GetPos() -- 157
					local endpos = start + (self:GetUp() * 128) + (self:GetForward() * 24) -- 158
					local tr = util.TraceLine({ -- 160
						start = start, -- 160
						endpos = endpos, -- 161
						filter = self, -- 162
						mask = MASK_NPCWORLDSTATIC -- 163
					}) -- 159
					local sp -- 166
					if wep then -- 166
						do -- 167
							local _with_0 = ents.Create("evilrp/spawned/weapon") -- 167
							_with_0:SetModel(wep.WorldModel) -- 168
							_with_0:SetWeaponClass(cls) -- 169
							sp = _with_0 -- 167
						end -- 167
					elseif scripted_ents.Get(cls) then -- 170
						sp = ents.Create(cls) -- 171
					end -- 166
					if IsValid(sp) then -- 172
						sp:SetPos(tr.HitPos - (self:GetUp() * 60) + (self:GetForward() * 38) - (self:GetRight() * 2)) -- 174
						sp:Spawn() -- 175
						sp:Activate() -- 176
					end -- 172
					self:SetWorker(nil) -- 177
				end -- 156
				self:SetProducing("") -- 178
				self:SetInput1("") -- 179
				self:SetInput2("") -- 180
				self:SetProductionStart(0) -- 181
				return self:SetProductionEnd(0) -- 182
			end -- 149
		end, -- 184
		Touch = function(self, what) -- 184
			if SERVER then -- 185
				if self:GetProductionEnd() > 0 then -- 186
					return -- 186
				end -- 186
				if not IsInput[what:GetClass()] then -- 187
					return -- 187
				end -- 187
				if what.Processed then -- 188
					return -- 188
				end -- 188
				local submitter = what:GetNWEntity("evilrp_submitter") -- 189
				if not (submitter and IsValid(submitter)) then -- 190
					return -- 190
				end -- 190
				if self:GetInput1() == "" then -- 193
					self:SetInput1(what:GetClass()) -- 194
					what.Processed = true -- 195
					if what.Submitted then -- 196
						what:Submitted() -- 196
					end -- 196
					if what.SubmitSound then -- 197
						what:EmitSound(what.SubmitSound) -- 197
					end -- 197
					what:Remove() -- 198
					return -- 199
				end -- 193
				local prod = GetRecipe(self:GetInput1(), what:GetClass()) -- 200
				if isfunction(prod) then -- 201
					prod = prod() -- 201
				end -- 201
				if not prod then -- 202
					return -- 202
				end -- 202
				self:SetInput2(what:GetClass()) -- 204
				what.Processed = true -- 205
				if what.Submitted then -- 206
					what:Submitted() -- 206
				end -- 206
				if what.SubmitSound then -- 207
					what:EmitSound(what.SubmitSound) -- 207
				end -- 207
				if self:GetForge() >= 100 then -- 208
					self:SetProducing(prod) -- 209
					self:SetForge(0) -- 210
					if weapons.Get(prod) then -- 212
						CRIMES.misappropriation:CommittedBy(submitter) -- 212
					end -- 212
				elseif self:GetForge() ~= 100 then -- 213
					submitter:Notify("<c=0,200,0>The tools are out of shape, it needs to be beaten first.") -- 214
					net.Start("evilrp_jumpscare") -- 215
					net.Send(submitter) -- 216
					local sp = ents.Create(self:GetInput1()) -- 217
					local sp2 = ents.Create(self:GetInput2()) -- 218
					self:SetInput1("") -- 219
					self:SetInput2("") -- 220
					local start = self:GetPos() -- 221
					local endpos = start + (self:GetUp() * 128) + (self:GetForward() * 24) -- 222
					local tr = util.TraceLine({ -- 224
						start = start, -- 224
						endpos = endpos, -- 225
						filter = self, -- 226
						mask = MASK_NPCWORLDSTATIC -- 227
					}) -- 223
					sp:SetPos(tr.HitPos - (self:GetUp() * 60) + (self:GetForward() * 38) - (self:GetRight() * 2)) -- 230
					sp:Spawn() -- 231
					sp:Activate() -- 232
					sp2:SetPos(tr.HitPos - (self:GetUp() * 60) + (self:GetForward() * 38) - (self:GetRight() * 2)) -- 234
					sp2:Spawn() -- 235
					sp2:Activate() -- 236
				end -- 208
				local ct = CurTime() -- 238
				self:SetProductionStart(ct) -- 239
				local wait = 4 -- 240
				self:SetProductionEnd(ct + wait) -- 241
				self:SetWorker(submitter) -- 242
				self:EmitSound("ambient/machines/machine1_hit1.wav") -- 243
				self:SetSoundLoop(self:StartLoopingSound("ambient/machines/diesel_1.wav")) -- 244
				local ed = EffectData() -- 245
				ed:SetStart(self:GetPos()) -- 247
				ed:SetOrigin(self:GetPos()) -- 248
				ed:SetScale(2) -- 249
				util.Effect("StunstickImpact", ed, true, true) -- 250
				return what:Remove() -- 251
			end -- 185
		end, -- 253
		Draw = function(self) -- 253
			self:DrawModel() -- 254
			return self:Render3D2D() -- 255
		end, -- 257
		HUDRender = function(self) -- 257
			local ct = { } -- 258
			ct[#ct + 1] = self.PrintName -- 259
			ct[#ct + 1] = { -- 261
				text = "A workbench that can assist me with improvising tools and whatever I can think of.", -- 261
				font = "Spleen_Label_Small" -- 262
			} -- 260
			local forge = self:GetForge() -- 264
			ct[#ct + 1] = { -- 266
				text = "The tools are " .. tostring(forge) .. "% beaten back into shape, they must be perfect before I start tinkering.", -- 266
				font = "Spleen_Label_Small" -- 267
			} -- 265
			return ct -- 269
		end, -- 271
		Render3D2D = function(self) -- 271
			local dist_sqr = self:GetPos():DistToSqr(lp:GetPos()) -- 272
			if not (dist_sqr < 128 ^ 2) then -- 273
				return -- 273
			end -- 273
			local font = "Spleen_Label" -- 274
			local desp = lp:GetDespair() * 0.01 -- 275
			local ct = CurTime() -- 276
			local pos = self:GetPos() + (self:GetUp() * 80) + (self:GetForward() * 20) + (self:GetRight() * 15) -- 277
			local ang = self:GetAngles() -- 278
			ang:RotateAroundAxis(ang:Up(), -90) -- 280
			ang:RotateAroundAxis(ang:Forward(), 90) -- 281
			ang:RotateAroundAxis(ang:Right(), 180) -- 282
			pos = self:GetPos() + (self:GetUp() * 42) + (self:GetForward() * 31) + (self:GetRight() * 20) -- 284
			cam.Start3D2D(pos, ang, 0.1) -- 285
			surface.SetMaterial(noise2) -- 287
			surface.SetDrawColor(Color(255, 191, 0, 255)) -- 288
			surface.DrawTexturedRect(0, 0, 152, 38) -- 289
			local txt = "awaiting." -- 291
			local input -- 292
			if self:GetInput1() ~= "" then -- 292
				input = scripted_ents.Get(self:GetInput1()) -- 292
			end -- 292
			if input then -- 293
				txt = input.PrintName -- 293
			end -- 293
			input = nil -- 294
			local txt_obj = scribe.Parse("<stutter><rgb=1,1,30><wiggle=" .. tostring(8 * desp) .. "," .. tostring(10 * desp) .. "><f=" .. tostring(font) .. "><wave=" .. tostring(6 * desp) .. "," .. tostring(0.38 * desp) .. ",2><ol=2>" .. tostring(txt)) -- 295
			txt_obj:Draw(8, 6, 1, TEXT_ALIGN_LEFT) -- 296
			cam.End3D2D() -- 298
			pos = self:GetPos() + (self:GetUp() * 42) + (self:GetForward() * 31) + (self:GetRight() * 2) -- 300
			cam.Start3D2D(pos, ang, 0.1) -- 301
			surface.SetMaterial(noise2) -- 303
			surface.SetDrawColor(Color(255, 191, 0, 255)) -- 304
			surface.DrawTexturedRect(0, 0, 152, 38) -- 305
			txt = "awaiting." -- 307
			if self:GetInput2() ~= "" then -- 308
				input = scripted_ents.Get(self:GetInput2()) -- 308
			end -- 308
			if input then -- 309
				txt = input.PrintName -- 309
			end -- 309
			input = nil -- 310
			txt_obj = scribe.Parse("<stutter><rgb=1,1,30><wiggle=" .. tostring(8 * desp) .. "," .. tostring(10 * desp) .. "><f=" .. tostring(font) .. "><wave=" .. tostring(6 * desp) .. "," .. tostring(0.38 * desp) .. ",2><ol=2>" .. tostring(txt)) -- 311
			txt_obj:Draw(8, 6, 1, TEXT_ALIGN_LEFT) -- 312
			return cam.End3D2D() -- 314
		end -- 81
	} -- 81
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 314
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 81
			_base_0[_key_0] = _val_0 -- 81
		end -- 81
	end -- 314
	if _base_0.__index == nil then -- 81
		_base_0.__index = _base_0 -- 81
	end -- 314
	setmetatable(_base_0, _parent_0.__base) -- 81
	_class_0 = setmetatable({ -- 81
		__init = function(self, ...) -- 81
			return _class_0.__parent.__init(self, ...) -- 81
		end, -- 81
		__base = _base_0, -- 81
		__name = "WorkBench", -- 81
		__parent = _parent_0 -- 81
	}, { -- 81
		__index = function(cls, name) -- 81
			local val = rawget(_base_0, name) -- 81
			if val == nil then -- 81
				local parent = rawget(cls, "__parent") -- 81
				if parent then -- 81
					return parent[name] -- 81
				end -- 81
			else -- 81
				return val -- 81
			end -- 81
		end, -- 81
		__call = function(cls, ...) -- 81
			local _self_0 = setmetatable({ }, _base_0) -- 81
			cls.__init(_self_0, ...) -- 81
			return _self_0 -- 81
		end -- 81
	}) -- 81
	_base_0.__class = _class_0 -- 81
	if _parent_0.__inherited then -- 81
		_parent_0.__inherited(_parent_0, _class_0) -- 81
	end -- 81
	WorkBench = _class_0 -- 81
	return _class_0 -- 314
end -- 314
