-- [yue]: darkrp_modules\workbench\sh_workbench.yue
local noise = Material("models/props_lab/eyescanner_disp") -- 1
local noise2 = Material("models/props_lab/cornerunit_cloud") -- 2
local screen = Material("glass/glasswindow017a") -- 3
local recipes = { -- 8
	{ -- 9
		inputs = { -- 9
			"metal/scrap", -- 9
			"metal/scrap" -- 9
		}, -- 9
		output = "material/bentpipe" -- 10
	}, -- 8
	{ -- 13
		inputs = { -- 13
			"metal/metalcan", -- 13
			"metal/sheet" -- 13
		}, -- 13
		output = "material/frame" -- 14
	}, -- 12
	{ -- 17
		inputs = { -- 17
			"metal/metalcan", -- 17
			"material/frame" -- 17
		}, -- 17
		output = "material/remnchop" -- 18
	}, -- 16
	{ -- 21
		inputs = { -- 21
			"material/frame", -- 21
			"material/bentpipe" -- 21
		}, -- 21
		output = "material/remnpop" -- 22
	}, -- 20
	{ -- 25
		inputs = { -- 25
			"material/bentpipe", -- 25
			"material/bentpipe" -- 25
		}, -- 25
		output = "material/impstirner" -- 26
	}, -- 24
	{ -- 29
		inputs = { -- 29
			"wood/scrap", -- 29
			"wood/scrap" -- 29
		}, -- 29
		output = "material/woodenboard" -- 30
	}, -- 28
	{ -- 33
		inputs = { -- 33
			"polymer/thermoplastic", -- 33
			"metal/scrap" -- 33
		}, -- 33
		output = "material/dullshiv" -- 34
	}, -- 32
	{ -- 37
		inputs = { -- 37
			"wood/scrap", -- 37
			"material/bentpipe" -- 37
		}, -- 37
		output = "material/imphosepipe" -- 38
	} -- 36
} -- 7
local recipeKey -- 42
recipeKey = function(a, b) -- 42
	if a > b then -- 43
		a, b = b, a -- 43
	end -- 43
	return tostring(a) .. "|" .. tostring(b) -- 44
end -- 42
local RecipeOutputs = { } -- 47
local IsInput = { } -- 48
local GetRecipe -- 49
GetRecipe = function(itemA, itemB) -- 49
	return RecipeOutputs[recipeKey(itemA, itemB)] -- 49
end -- 49
for _index_0 = 1, #recipes do -- 51
	local recipe = recipes[_index_0] -- 51
	local a, b = recipe.inputs[1], recipe.inputs[2] -- 52
	local key = recipeKey(a, b) -- 53
	RecipeOutputs[key] = recipe.output -- 54
	IsInput[a] = true -- 55
	IsInput[b] = true -- 56
end -- 56
local WorkBench -- 58
do -- 58
	local _class_0 -- 58
	local _parent_0 = ENTITY -- 58
	local _base_0 = { -- 58
		Base = "base_anim", -- 60
		Type = "anim", -- 61
		Category = "EvilRP: Workbench", -- 62
		PrintName = "Workbench", -- 63
		Interesting = true, -- 65
		Spawnable = true, -- 66
		AdminSpawnable = true, -- 68
		Pocketable = false, -- 70
		SetupDataTables = function(self) -- 70
			self:NetworkVar("String", "Producing") -- 71
			self:NetworkVar("String", "Input1") -- 72
			self:NetworkVar("String", "Input2") -- 73
			self:NetworkVar("Int", "ProductionStart") -- 74
			self:NetworkVar("Int", "ProductionEnd") -- 75
			self:NetworkVar("Int", "SoundLoop") -- 76
			self:NetworkVar("Int", "Forge") -- 77
			return self:NetworkVar("Entity", "Worker") -- 78
		end, -- 81
		Initialize = function(self) -- 81
			if CLIENT then -- 82
				return -- 82
			end -- 82
			self:SetUseType(SIMPLE_USE) -- 83
			self:SetModel("models/tnb/items/workbench.mdl") -- 84
			self:PhysicsInit(SOLID_VPHYSICS) -- 85
			self:PhysWake() -- 86
			return self:SetForge(100) -- 87
		end, -- 90
		Use = function(self, ply) -- 90
			if CLIENT then -- 91
				return -- 91
			end -- 91
			if self:GetInput1() ~= "" and self:GetInput2() == "" and self:GetProducing() == "" then -- 92
				ply:ConCommand("say /me takes something out of the workbench.") -- 93
				self:EmitSound("buttons/lever6.wav") -- 94
				local sp = ents.Create(self:GetInput1()) -- 95
				self:SetInput1("") -- 96
				local start = self:GetPos() -- 97
				local endpos = start + (self:GetUp() * 128) + (self:GetForward() * 24) -- 98
				local tr = util.TraceLine({ -- 100
					start = start, -- 100
					endpos = endpos, -- 101
					filter = self, -- 102
					mask = MASK_NPCWORLDSTATIC -- 103
				}) -- 99
				sp:SetPos(tr.HitPos - (self:GetUp() * 60) + (self:GetForward() * 38) - (self:GetRight() * 2)) -- 106
				sp:Spawn() -- 107
				sp:Activate() -- 108
				return sp -- 105
			end -- 92
		end, -- 110
		OnTakeDamage = function(self, dmg) -- 110
			local attacker = dmg:GetAttacker() -- 111
			if attacker and IsValid(attacker) then -- 112
				if attacker:IsPlayer() then -- 113
					if dmg:GetDamageType() == DMG_CLUB then -- 114
						local forge = self:GetForge() -- 115
						self:SetForge(math.max(0, forge + (dmg:GetDamage() * .7))) -- 116
					end -- 114
					if self:GetForge() > 100 then -- 117
						return self:SetForge(100) -- 118
					end -- 117
				end -- 113
			end -- 112
		end, -- 121
		Think = function(self) -- 121
			if CLIENT then -- 122
				return -- 122
			end -- 122
			local pend = self:GetProductionEnd() -- 123
			local ct = CurTime() -- 124
			local forge = self:GetForge() -- 125
			if pend > 0 and ct >= pend then -- 126
				local prod = scripted_ents.Get(self:GetProducing()) -- 127
				self:SetForge(math.min(100, forge)) -- 128
				self:EmitSound("buttons/lever6.wav") -- 129
				self:StopLoopingSound(self:GetSoundLoop()) -- 130
				local worker = self:GetWorker() -- 131
				if worker and IsValid(worker) then -- 132
					local start = self:GetPos() -- 133
					local endpos = start + (self:GetUp() * 128) + (self:GetForward() * 24) -- 134
					local tr = util.TraceLine({ -- 136
						start = start, -- 136
						endpos = endpos, -- 137
						filter = self, -- 138
						mask = MASK_NPCWORLDSTATIC -- 139
					}) -- 135
					if prod then -- 141
						local sp = ents.Create(self:GetProducing()) -- 142
						sp:SetPos(tr.HitPos - (self:GetUp() * 60) + (self:GetForward() * 38) - (self:GetRight() * 2)) -- 144
						sp:Spawn() -- 145
						sp:Activate() -- 146
					end -- 141
					self:SetWorker(nil) -- 147
				end -- 132
				self:SetProducing("") -- 148
				self:SetInput1("") -- 149
				self:SetInput2("") -- 150
				self:SetProductionStart(0) -- 151
				return self:SetProductionEnd(0) -- 152
			end -- 126
		end, -- 154
		Touch = function(self, what) -- 154
			if SERVER then -- 155
				if self:GetProductionEnd() > 0 then -- 156
					return -- 156
				end -- 156
				if not IsInput[what:GetClass()] then -- 157
					return -- 157
				end -- 157
				if what.Processed then -- 158
					return -- 158
				end -- 158
				local submitter = what:GetNWEntity("evilrp_submitter") -- 159
				if not (submitter and IsValid(submitter)) then -- 160
					return -- 160
				end -- 160
				if self:GetInput1() == "" then -- 163
					self:SetInput1(what:GetClass()) -- 164
					what.Processed = true -- 165
					if what.Submitted then -- 166
						what:Submitted() -- 166
					end -- 166
					if what.SubmitSound then -- 167
						what:EmitSound(what.SubmitSound) -- 167
					end -- 167
					what:Remove() -- 168
					return -- 169
				end -- 163
				local prod = GetRecipe(self:GetInput1(), what:GetClass()) -- 170
				if not prod then -- 171
					return -- 171
				end -- 171
				self:SetInput2(what:GetClass()) -- 173
				what.Processed = true -- 174
				if what.Submitted then -- 175
					what:Submitted() -- 175
				end -- 175
				if what.SubmitSound then -- 176
					what:EmitSound(what.SubmitSound) -- 176
				end -- 176
				if self:GetForge() >= 100 then -- 177
					self:SetProducing(prod) -- 178
					self:SetForge(0) -- 179
				elseif self:GetForge() ~= 100 then -- 180
					submitter:Notify("<c=0,200,0>The tools are out of shape, it needs to be beaten first.") -- 181
					net.Start("evilrp_jumpscare") -- 182
					net.Send(submitter) -- 183
					local sp = ents.Create(self:GetInput1()) -- 184
					local sp2 = ents.Create(self:GetInput2()) -- 185
					self:SetInput1("") -- 186
					self:SetInput2("") -- 187
					local start = self:GetPos() -- 188
					local endpos = start + (self:GetUp() * 128) + (self:GetForward() * 24) -- 189
					local tr = util.TraceLine({ -- 191
						start = start, -- 191
						endpos = endpos, -- 192
						filter = self, -- 193
						mask = MASK_NPCWORLDSTATIC -- 194
					}) -- 190
					sp:SetPos(tr.HitPos - (self:GetUp() * 60) + (self:GetForward() * 38) - (self:GetRight() * 2)) -- 197
					sp:Spawn() -- 198
					sp:Activate() -- 199
					sp2:SetPos(tr.HitPos - (self:GetUp() * 60) + (self:GetForward() * 38) - (self:GetRight() * 2)) -- 201
					sp2:Spawn() -- 202
					sp2:Activate() -- 203
				end -- 177
				local ct = CurTime() -- 205
				self:SetProductionStart(ct) -- 206
				local wait = 4 -- 207
				self:SetProductionEnd(ct + wait) -- 208
				self:SetWorker(submitter) -- 209
				self:EmitSound("ambient/machines/machine1_hit1.wav") -- 210
				self:SetSoundLoop(self:StartLoopingSound("ambient/machines/diesel_1.wav")) -- 211
				local ed = EffectData() -- 212
				ed:SetStart(self:GetPos()) -- 214
				ed:SetOrigin(self:GetPos()) -- 215
				ed:SetScale(2) -- 216
				util.Effect("StunstickImpact", ed, true, true) -- 217
				return what:Remove() -- 218
			end -- 155
		end, -- 220
		Draw = function(self) -- 220
			self:DrawModel() -- 221
			return self:Render3D2D() -- 222
		end, -- 224
		HUDRender = function(self) -- 224
			local ct = { } -- 225
			ct[#ct + 1] = self.PrintName -- 226
			ct[#ct + 1] = { -- 228
				text = "A workbench that can assist me with improvising tools and whatever I can think of.", -- 228
				font = "Spleen_Label_Small" -- 229
			} -- 227
			local forge = self:GetForge() -- 231
			ct[#ct + 1] = { -- 233
				text = "The tools are " .. tostring(forge) .. "% beaten back into shape, they must be perfect before I start tinkering.", -- 233
				font = "Spleen_Label_Small" -- 234
			} -- 232
			return ct -- 236
		end, -- 238
		Render3D2D = function(self) -- 238
			local dist_sqr = self:GetPos():DistToSqr(lp:GetPos()) -- 239
			if not (dist_sqr < 128 ^ 2) then -- 240
				return -- 240
			end -- 240
			local font = "Spleen_Label" -- 241
			local desp = lp:GetDespair() * 0.01 -- 242
			local ct = CurTime() -- 243
			local pos = self:GetPos() + (self:GetUp() * 80) + (self:GetForward() * 20) + (self:GetRight() * 15) -- 244
			local ang = self:GetAngles() -- 245
			ang:RotateAroundAxis(ang:Up(), -90) -- 247
			ang:RotateAroundAxis(ang:Forward(), 90) -- 248
			ang:RotateAroundAxis(ang:Right(), 180) -- 249
			pos = self:GetPos() + (self:GetUp() * 42) + (self:GetForward() * 31) + (self:GetRight() * 20) -- 251
			cam.Start3D2D(pos, ang, 0.1) -- 252
			surface.SetMaterial(noise2) -- 254
			surface.SetDrawColor(Color(255, 191, 0, 255)) -- 255
			surface.DrawTexturedRect(0, 0, 152, 38) -- 256
			local txt = "awaiting." -- 258
			local input -- 259
			if self:GetInput1() ~= "" then -- 259
				input = scripted_ents.Get(self:GetInput1()) -- 259
			end -- 259
			if input then -- 260
				txt = input.PrintName -- 260
			end -- 260
			input = nil -- 261
			local txt_obj = scribe.Parse("<stutter><rgb=1,1,30><wiggle=" .. tostring(8 * desp) .. "," .. tostring(10 * desp) .. "><f=" .. tostring(font) .. "><wave=" .. tostring(6 * desp) .. "," .. tostring(0.38 * desp) .. ",2><ol=2>" .. tostring(txt)) -- 262
			txt_obj:Draw(8, 6, 1, TEXT_ALIGN_LEFT) -- 263
			cam.End3D2D() -- 265
			pos = self:GetPos() + (self:GetUp() * 42) + (self:GetForward() * 31) + (self:GetRight() * 2) -- 267
			cam.Start3D2D(pos, ang, 0.1) -- 268
			surface.SetMaterial(noise2) -- 270
			surface.SetDrawColor(Color(255, 191, 0, 255)) -- 271
			surface.DrawTexturedRect(0, 0, 152, 38) -- 272
			txt = "awaiting." -- 274
			if self:GetInput2() ~= "" then -- 275
				input = scripted_ents.Get(self:GetInput2()) -- 275
			end -- 275
			if input then -- 276
				txt = input.PrintName -- 276
			end -- 276
			input = nil -- 277
			txt_obj = scribe.Parse("<stutter><rgb=1,1,30><wiggle=" .. tostring(8 * desp) .. "," .. tostring(10 * desp) .. "><f=" .. tostring(font) .. "><wave=" .. tostring(6 * desp) .. "," .. tostring(0.38 * desp) .. ",2><ol=2>" .. tostring(txt)) -- 278
			txt_obj:Draw(8, 6, 1, TEXT_ALIGN_LEFT) -- 279
			return cam.End3D2D() -- 281
		end -- 58
	} -- 58
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 281
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 58
			_base_0[_key_0] = _val_0 -- 58
		end -- 58
	end -- 281
	if _base_0.__index == nil then -- 58
		_base_0.__index = _base_0 -- 58
	end -- 281
	setmetatable(_base_0, _parent_0.__base) -- 58
	_class_0 = setmetatable({ -- 58
		__init = function(self, ...) -- 58
			return _class_0.__parent.__init(self, ...) -- 58
		end, -- 58
		__base = _base_0, -- 58
		__name = "WorkBench", -- 58
		__parent = _parent_0 -- 58
	}, { -- 58
		__index = function(cls, name) -- 58
			local val = rawget(_base_0, name) -- 58
			if val == nil then -- 58
				local parent = rawget(cls, "__parent") -- 58
				if parent then -- 58
					return parent[name] -- 58
				end -- 58
			else -- 58
				return val -- 58
			end -- 58
		end, -- 58
		__call = function(cls, ...) -- 58
			local _self_0 = setmetatable({ }, _base_0) -- 58
			cls.__init(_self_0, ...) -- 58
			return _self_0 -- 58
		end -- 58
	}) -- 58
	_base_0.__class = _class_0 -- 58
	if _parent_0.__inherited then -- 58
		_parent_0.__inherited(_parent_0, _class_0) -- 58
	end -- 58
	WorkBench = _class_0 -- 58
	return _class_0 -- 281
end -- 281
