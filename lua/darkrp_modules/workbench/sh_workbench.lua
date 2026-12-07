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
		output = "material/remnchop" -- 25
	}, -- 23
	{ -- 28
		inputs = { -- 28
			"material/frame", -- 28
			"material/bentpipe" -- 28
		}, -- 28
		output = "material/remnpop" -- 29
	}, -- 27
	{ -- 32
		inputs = { -- 32
			"material/bentpipe", -- 32
			"material/bentpipe" -- 32
		}, -- 32
		output = "material/impstirner" -- 33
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
		output = "material/dullshiv" -- 41
	}, -- 39
	{ -- 44
		inputs = { -- 44
			"wood/scrap", -- 44
			"material/bentpipe" -- 44
		}, -- 44
		output = "material/imphosepipe" -- 45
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
				local prod = scripted_ents.Get(self:GetProducing()) -- 150
				self:SetForge(math.min(100, forge)) -- 151
				self:EmitSound("buttons/lever6.wav") -- 152
				self:StopLoopingSound(self:GetSoundLoop()) -- 153
				local worker = self:GetWorker() -- 154
				if worker and IsValid(worker) then -- 155
					local start = self:GetPos() -- 156
					local endpos = start + (self:GetUp() * 128) + (self:GetForward() * 24) -- 157
					local tr = util.TraceLine({ -- 159
						start = start, -- 159
						endpos = endpos, -- 160
						filter = self, -- 161
						mask = MASK_NPCWORLDSTATIC -- 162
					}) -- 158
					if prod then -- 164
						local sp = ents.Create(self:GetProducing()) -- 165
						sp:SetPos(tr.HitPos - (self:GetUp() * 60) + (self:GetForward() * 38) - (self:GetRight() * 2)) -- 167
						sp:Spawn() -- 168
						sp:Activate() -- 169
					end -- 164
					self:SetWorker(nil) -- 170
				end -- 155
				self:SetProducing("") -- 171
				self:SetInput1("") -- 172
				self:SetInput2("") -- 173
				self:SetProductionStart(0) -- 174
				return self:SetProductionEnd(0) -- 175
			end -- 149
		end, -- 177
		Touch = function(self, what) -- 177
			if SERVER then -- 178
				if self:GetProductionEnd() > 0 then -- 179
					return -- 179
				end -- 179
				if not IsInput[what:GetClass()] then -- 180
					return -- 180
				end -- 180
				if what.Processed then -- 181
					return -- 181
				end -- 181
				local submitter = what:GetNWEntity("evilrp_submitter") -- 182
				if not (submitter and IsValid(submitter)) then -- 183
					return -- 183
				end -- 183
				if self:GetInput1() == "" then -- 186
					self:SetInput1(what:GetClass()) -- 187
					what.Processed = true -- 188
					if what.Submitted then -- 189
						what:Submitted() -- 189
					end -- 189
					if what.SubmitSound then -- 190
						what:EmitSound(what.SubmitSound) -- 190
					end -- 190
					what:Remove() -- 191
					return -- 192
				end -- 186
				local prod = GetRecipe(self:GetInput1(), what:GetClass()) -- 193
				if isfunction(prod) then -- 194
					prod = prod() -- 194
				end -- 194
				if not prod then -- 195
					return -- 195
				end -- 195
				self:SetInput2(what:GetClass()) -- 197
				what.Processed = true -- 198
				if what.Submitted then -- 199
					what:Submitted() -- 199
				end -- 199
				if what.SubmitSound then -- 200
					what:EmitSound(what.SubmitSound) -- 200
				end -- 200
				if self:GetForge() >= 100 then -- 201
					self:SetProducing(prod) -- 202
					self:SetForge(0) -- 203
				elseif self:GetForge() ~= 100 then -- 204
					submitter:Notify("<c=0,200,0>The tools are out of shape, it needs to be beaten first.") -- 205
					net.Start("evilrp_jumpscare") -- 206
					net.Send(submitter) -- 207
					local sp = ents.Create(self:GetInput1()) -- 208
					local sp2 = ents.Create(self:GetInput2()) -- 209
					self:SetInput1("") -- 210
					self:SetInput2("") -- 211
					local start = self:GetPos() -- 212
					local endpos = start + (self:GetUp() * 128) + (self:GetForward() * 24) -- 213
					local tr = util.TraceLine({ -- 215
						start = start, -- 215
						endpos = endpos, -- 216
						filter = self, -- 217
						mask = MASK_NPCWORLDSTATIC -- 218
					}) -- 214
					sp:SetPos(tr.HitPos - (self:GetUp() * 60) + (self:GetForward() * 38) - (self:GetRight() * 2)) -- 221
					sp:Spawn() -- 222
					sp:Activate() -- 223
					sp2:SetPos(tr.HitPos - (self:GetUp() * 60) + (self:GetForward() * 38) - (self:GetRight() * 2)) -- 225
					sp2:Spawn() -- 226
					sp2:Activate() -- 227
				end -- 201
				local ct = CurTime() -- 229
				self:SetProductionStart(ct) -- 230
				local wait = 4 -- 231
				self:SetProductionEnd(ct + wait) -- 232
				self:SetWorker(submitter) -- 233
				self:EmitSound("ambient/machines/machine1_hit1.wav") -- 234
				self:SetSoundLoop(self:StartLoopingSound("ambient/machines/diesel_1.wav")) -- 235
				local ed = EffectData() -- 236
				ed:SetStart(self:GetPos()) -- 238
				ed:SetOrigin(self:GetPos()) -- 239
				ed:SetScale(2) -- 240
				util.Effect("StunstickImpact", ed, true, true) -- 241
				return what:Remove() -- 242
			end -- 178
		end, -- 244
		Draw = function(self) -- 244
			self:DrawModel() -- 245
			return self:Render3D2D() -- 246
		end, -- 248
		HUDRender = function(self) -- 248
			local ct = { } -- 249
			ct[#ct + 1] = self.PrintName -- 250
			ct[#ct + 1] = { -- 252
				text = "A workbench that can assist me with improvising tools and whatever I can think of.", -- 252
				font = "Spleen_Label_Small" -- 253
			} -- 251
			local forge = self:GetForge() -- 255
			ct[#ct + 1] = { -- 257
				text = "The tools are " .. tostring(forge) .. "% beaten back into shape, they must be perfect before I start tinkering.", -- 257
				font = "Spleen_Label_Small" -- 258
			} -- 256
			return ct -- 260
		end, -- 262
		Render3D2D = function(self) -- 262
			local dist_sqr = self:GetPos():DistToSqr(lp:GetPos()) -- 263
			if not (dist_sqr < 128 ^ 2) then -- 264
				return -- 264
			end -- 264
			local font = "Spleen_Label" -- 265
			local desp = lp:GetDespair() * 0.01 -- 266
			local ct = CurTime() -- 267
			local pos = self:GetPos() + (self:GetUp() * 80) + (self:GetForward() * 20) + (self:GetRight() * 15) -- 268
			local ang = self:GetAngles() -- 269
			ang:RotateAroundAxis(ang:Up(), -90) -- 271
			ang:RotateAroundAxis(ang:Forward(), 90) -- 272
			ang:RotateAroundAxis(ang:Right(), 180) -- 273
			pos = self:GetPos() + (self:GetUp() * 42) + (self:GetForward() * 31) + (self:GetRight() * 20) -- 275
			cam.Start3D2D(pos, ang, 0.1) -- 276
			surface.SetMaterial(noise2) -- 278
			surface.SetDrawColor(Color(255, 191, 0, 255)) -- 279
			surface.DrawTexturedRect(0, 0, 152, 38) -- 280
			local txt = "awaiting." -- 282
			local input -- 283
			if self:GetInput1() ~= "" then -- 283
				input = scripted_ents.Get(self:GetInput1()) -- 283
			end -- 283
			if input then -- 284
				txt = input.PrintName -- 284
			end -- 284
			input = nil -- 285
			local txt_obj = scribe.Parse("<stutter><rgb=1,1,30><wiggle=" .. tostring(8 * desp) .. "," .. tostring(10 * desp) .. "><f=" .. tostring(font) .. "><wave=" .. tostring(6 * desp) .. "," .. tostring(0.38 * desp) .. ",2><ol=2>" .. tostring(txt)) -- 286
			txt_obj:Draw(8, 6, 1, TEXT_ALIGN_LEFT) -- 287
			cam.End3D2D() -- 289
			pos = self:GetPos() + (self:GetUp() * 42) + (self:GetForward() * 31) + (self:GetRight() * 2) -- 291
			cam.Start3D2D(pos, ang, 0.1) -- 292
			surface.SetMaterial(noise2) -- 294
			surface.SetDrawColor(Color(255, 191, 0, 255)) -- 295
			surface.DrawTexturedRect(0, 0, 152, 38) -- 296
			txt = "awaiting." -- 298
			if self:GetInput2() ~= "" then -- 299
				input = scripted_ents.Get(self:GetInput2()) -- 299
			end -- 299
			if input then -- 300
				txt = input.PrintName -- 300
			end -- 300
			input = nil -- 301
			txt_obj = scribe.Parse("<stutter><rgb=1,1,30><wiggle=" .. tostring(8 * desp) .. "," .. tostring(10 * desp) .. "><f=" .. tostring(font) .. "><wave=" .. tostring(6 * desp) .. "," .. tostring(0.38 * desp) .. ",2><ol=2>" .. tostring(txt)) -- 302
			txt_obj:Draw(8, 6, 1, TEXT_ALIGN_LEFT) -- 303
			return cam.End3D2D() -- 305
		end -- 81
	} -- 81
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 305
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 81
			_base_0[_key_0] = _val_0 -- 81
		end -- 81
	end -- 305
	if _base_0.__index == nil then -- 81
		_base_0.__index = _base_0 -- 81
	end -- 305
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
	return _class_0 -- 305
end -- 305
