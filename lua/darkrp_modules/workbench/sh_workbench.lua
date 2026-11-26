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
		output = "trash/bentpipe" -- 10
	} -- 8
} -- 7
local recipeKey -- 14
recipeKey = function(a, b) -- 14
	if a > b then -- 15
		a, b = b, a -- 15
	end -- 15
	return tostring(a) .. "|" .. tostring(b) -- 16
end -- 14
local RecipeOutputs = { } -- 19
local IsInput = { } -- 20
local GetRecipe -- 21
GetRecipe = function(itemA, itemB) -- 21
	return RecipeOutputs[recipeKey(itemA, itemB)] -- 21
end -- 21
for _index_0 = 1, #recipes do -- 23
	local recipe = recipes[_index_0] -- 23
	local a, b = recipe.inputs[1], recipe.inputs[2] -- 24
	local key = recipeKey(a, b) -- 25
	RecipeOutputs[key] = recipe.output -- 26
	IsInput[a] = true -- 27
	IsInput[b] = true -- 28
end -- 28
local WorkBench -- 30
do -- 30
	local _class_0 -- 30
	local _parent_0 = ENTITY -- 30
	local _base_0 = { -- 30
		Base = "base_anim", -- 32
		Type = "anim", -- 33
		Category = "EvilRP: Workbench", -- 34
		PrintName = "Workbench", -- 35
		Interesting = true, -- 37
		Spawnable = true, -- 38
		AdminSpawnable = true, -- 40
		Pocketable = false, -- 42
		SetupDataTables = function(self) -- 42
			self:NetworkVar("String", "Producing") -- 43
			self:NetworkVar("String", "Input1") -- 44
			self:NetworkVar("String", "Input2") -- 45
			self:NetworkVar("Int", "ProductionStart") -- 46
			self:NetworkVar("Int", "ProductionEnd") -- 47
			self:NetworkVar("Int", "SoundLoop") -- 48
			self:NetworkVar("Int", "Forge") -- 49
			return self:NetworkVar("Entity", "Worker") -- 50
		end, -- 53
		Initialize = function(self) -- 53
			if CLIENT then -- 54
				return -- 54
			end -- 54
			self:SetUseType(SIMPLE_USE) -- 55
			self:SetModel("models/tnb/items/workbench.mdl") -- 56
			self:PhysicsInit(SOLID_VPHYSICS) -- 57
			self:PhysWake() -- 58
			return self:SetForge(100) -- 59
		end, -- 62
		Use = function(self, ply) -- 62
			if CLIENT then -- 63
				return -- 63
			end -- 63
			if self:GetInput1() ~= "" and self:GetInput2() == "" and self:GetProducing() == "" then -- 64
				ply:ConCommand("say /me takes something out of the workbench.") -- 65
				self:EmitSound("buttons/lever6.wav") -- 66
				local sp = ents.Create(self:GetInput1()) -- 67
				self:SetInput1("") -- 68
				local start = self:GetPos() -- 69
				local endpos = start + (self:GetUp() * 128) + (self:GetForward() * 24) -- 70
				local tr = util.TraceLine({ -- 72
					start = start, -- 72
					endpos = endpos, -- 73
					filter = self, -- 74
					mask = MASK_NPCWORLDSTATIC -- 75
				}) -- 71
				sp:SetPos(tr.HitPos - (self:GetUp() * 60) + (self:GetForward() * 38) - (self:GetRight() * 2)) -- 78
				sp:Spawn() -- 79
				sp:Activate() -- 80
				return sp -- 77
			end -- 64
		end, -- 82
		OnTakeDamage = function(self, dmg) -- 82
			local attacker = dmg:GetAttacker() -- 83
			if attacker and IsValid(attacker) then -- 84
				if attacker:IsPlayer() then -- 85
					if dmg:GetDamageType() == DMG_CLUB then -- 86
						local forge = self:GetForge() -- 87
						self:SetForge(math.max(0, forge + (dmg:GetDamage() * .7))) -- 88
					end -- 86
					if self:GetForge() > 100 then -- 89
						return self:SetForge(100) -- 90
					end -- 89
				end -- 85
			end -- 84
		end, -- 93
		Think = function(self) -- 93
			if CLIENT then -- 94
				return -- 94
			end -- 94
			local pend = self:GetProductionEnd() -- 95
			local ct = CurTime() -- 96
			local forge = self:GetForge() -- 97
			if pend > 0 and ct >= pend then -- 98
				local prod = scripted_ents.Get(self:GetProducing()) -- 99
				self:SetForge(math.min(100, forge)) -- 100
				self:EmitSound("buttons/lever6.wav") -- 101
				self:StopLoopingSound(self:GetSoundLoop()) -- 102
				local worker = self:GetWorker() -- 103
				if worker and IsValid(worker) then -- 104
					local start = self:GetPos() -- 105
					local endpos = start + (self:GetUp() * 128) + (self:GetForward() * 24) -- 106
					local tr = util.TraceLine({ -- 108
						start = start, -- 108
						endpos = endpos, -- 109
						filter = self, -- 110
						mask = MASK_NPCWORLDSTATIC -- 111
					}) -- 107
					if prod then -- 113
						local sp = ents.Create(self:GetProducing()) -- 114
						sp:SetPos(tr.HitPos - (self:GetUp() * 60) + (self:GetForward() * 38) - (self:GetRight() * 2)) -- 116
						sp:Spawn() -- 117
						sp:Activate() -- 118
					end -- 113
					self:SetWorker(nil) -- 119
				end -- 104
				self:SetProducing("") -- 120
				self:SetInput1("") -- 121
				self:SetInput2("") -- 122
				self:SetProductionStart(0) -- 123
				return self:SetProductionEnd(0) -- 124
			end -- 98
		end, -- 126
		Touch = function(self, what) -- 126
			if SERVER then -- 127
				if self:GetProductionEnd() > 0 then -- 128
					return -- 128
				end -- 128
				if not IsInput[what:GetClass()] then -- 129
					return -- 129
				end -- 129
				if what.Processed then -- 130
					return -- 130
				end -- 130
				local submitter = what:GetNWEntity("evilrp_submitter") -- 131
				if not (submitter and IsValid(submitter)) then -- 132
					return -- 132
				end -- 132
				if self:GetInput1() == "" then -- 135
					self:SetInput1(what:GetClass()) -- 136
					what.Processed = true -- 137
					if what.Submitted then -- 138
						what:Submitted() -- 138
					end -- 138
					if what.SubmitSound then -- 139
						what:EmitSound(what.SubmitSound) -- 139
					end -- 139
					what:Remove() -- 140
					return -- 141
				end -- 135
				local prod = GetRecipe(self:GetInput1(), what:GetClass()) -- 142
				if not prod then -- 143
					return -- 143
				end -- 143
				self:SetInput2(what:GetClass()) -- 145
				what.Processed = true -- 146
				if what.Submitted then -- 147
					what:Submitted() -- 147
				end -- 147
				if what.SubmitSound then -- 148
					what:EmitSound(what.SubmitSound) -- 148
				end -- 148
				if self:GetForge() >= 100 then -- 149
					self:SetProducing(prod) -- 150
					self:SetForge(0) -- 151
				elseif self:GetForge() ~= 100 then -- 152
					submitter:Notify("<c=0,200,0>The tools are out of shape, it needs to be beaten first.") -- 153
					net.Start("evilrp_jumpscare") -- 154
					net.Send(submitter) -- 155
					local sp = ents.Create(self:GetInput1()) -- 156
					local sp2 = ents.Create(self:GetInput2()) -- 157
					self:SetInput1("") -- 158
					self:SetInput2("") -- 159
					local start = self:GetPos() -- 160
					local endpos = start + (self:GetUp() * 128) + (self:GetForward() * 24) -- 161
					local tr = util.TraceLine({ -- 163
						start = start, -- 163
						endpos = endpos, -- 164
						filter = self, -- 165
						mask = MASK_NPCWORLDSTATIC -- 166
					}) -- 162
					sp:SetPos(tr.HitPos - (self:GetUp() * 60) + (self:GetForward() * 38) - (self:GetRight() * 2)) -- 169
					sp:Spawn() -- 170
					sp:Activate() -- 171
					sp2:SetPos(tr.HitPos - (self:GetUp() * 60) + (self:GetForward() * 38) - (self:GetRight() * 2)) -- 173
					sp2:Spawn() -- 174
					sp2:Activate() -- 175
				end -- 149
				local ct = CurTime() -- 177
				self:SetProductionStart(ct) -- 178
				local wait = 4 -- 179
				self:SetProductionEnd(ct + wait) -- 180
				self:SetWorker(submitter) -- 181
				self:EmitSound("ambient/machines/machine1_hit1.wav") -- 182
				self:SetSoundLoop(self:StartLoopingSound("ambient/machines/diesel_1.wav")) -- 183
				local ed = EffectData() -- 184
				ed:SetStart(self:GetPos()) -- 186
				ed:SetOrigin(self:GetPos()) -- 187
				ed:SetScale(2) -- 188
				util.Effect("StunstickImpact", ed, true, true) -- 189
				return what:Remove() -- 190
			end -- 127
		end, -- 192
		Draw = function(self) -- 192
			self:DrawModel() -- 193
			return self:Render3D2D() -- 194
		end, -- 196
		HUDRender = function(self) -- 196
			local ct = { } -- 197
			ct[#ct + 1] = self.PrintName -- 198
			ct[#ct + 1] = { -- 200
				text = "A workbench that can assist me with improvising tools and whatever I can think of.", -- 200
				font = "Spleen_Label_Small" -- 201
			} -- 199
			local forge = self:GetForge() -- 203
			ct[#ct + 1] = { -- 205
				text = "The tools are " .. tostring(forge) .. "% beaten back into shape, they must be perfect before I start tinkering.", -- 205
				font = "Spleen_Label_Small" -- 206
			} -- 204
			return ct -- 208
		end, -- 210
		Render3D2D = function(self) -- 210
			local dist_sqr = self:GetPos():DistToSqr(lp:GetPos()) -- 211
			if not (dist_sqr < 128 ^ 2) then -- 212
				return -- 212
			end -- 212
			local font = "Spleen_Label" -- 213
			local desp = lp:GetDespair() * 0.01 -- 214
			local ct = CurTime() -- 215
			local pos = self:GetPos() + (self:GetUp() * 80) + (self:GetForward() * 20) + (self:GetRight() * 15) -- 216
			local ang = self:GetAngles() -- 217
			ang:RotateAroundAxis(ang:Up(), -90) -- 219
			ang:RotateAroundAxis(ang:Forward(), 90) -- 220
			ang:RotateAroundAxis(ang:Right(), 180) -- 221
			pos = self:GetPos() + (self:GetUp() * 42) + (self:GetForward() * 31) + (self:GetRight() * 20) -- 223
			cam.Start3D2D(pos, ang, 0.1) -- 224
			surface.SetMaterial(noise2) -- 226
			surface.SetDrawColor(Color(255, 191, 0, 255)) -- 227
			surface.DrawTexturedRect(0, 0, 152, 38) -- 228
			local txt = "awaiting." -- 230
			local input -- 231
			if self:GetInput1() ~= "" then -- 231
				input = scripted_ents.Get(self:GetInput1()) -- 231
			end -- 231
			if input then -- 232
				txt = input.PrintName -- 232
			end -- 232
			input = nil -- 233
			local txt_obj = scribe.Parse("<stutter><rgb=1,1,30><wiggle=" .. tostring(8 * desp) .. "," .. tostring(10 * desp) .. "><f=" .. tostring(font) .. "><wave=" .. tostring(6 * desp) .. "," .. tostring(0.38 * desp) .. ",2><ol=2>" .. tostring(txt)) -- 234
			txt_obj:Draw(8, 6, 1, TEXT_ALIGN_LEFT) -- 235
			cam.End3D2D() -- 237
			pos = self:GetPos() + (self:GetUp() * 42) + (self:GetForward() * 31) + (self:GetRight() * 2) -- 239
			cam.Start3D2D(pos, ang, 0.1) -- 240
			surface.SetMaterial(noise2) -- 242
			surface.SetDrawColor(Color(255, 191, 0, 255)) -- 243
			surface.DrawTexturedRect(0, 0, 152, 38) -- 244
			txt = "awaiting." -- 246
			if self:GetInput2() ~= "" then -- 247
				input = scripted_ents.Get(self:GetInput2()) -- 247
			end -- 247
			if input then -- 248
				txt = input.PrintName -- 248
			end -- 248
			input = nil -- 249
			txt_obj = scribe.Parse("<stutter><rgb=1,1,30><wiggle=" .. tostring(8 * desp) .. "," .. tostring(10 * desp) .. "><f=" .. tostring(font) .. "><wave=" .. tostring(6 * desp) .. "," .. tostring(0.38 * desp) .. ",2><ol=2>" .. tostring(txt)) -- 250
			txt_obj:Draw(8, 6, 1, TEXT_ALIGN_LEFT) -- 251
			return cam.End3D2D() -- 253
		end -- 30
	} -- 30
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 253
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 30
			_base_0[_key_0] = _val_0 -- 30
		end -- 30
	end -- 253
	if _base_0.__index == nil then -- 30
		_base_0.__index = _base_0 -- 30
	end -- 253
	setmetatable(_base_0, _parent_0.__base) -- 30
	_class_0 = setmetatable({ -- 30
		__init = function(self, ...) -- 30
			return _class_0.__parent.__init(self, ...) -- 30
		end, -- 30
		__base = _base_0, -- 30
		__name = "WorkBench", -- 30
		__parent = _parent_0 -- 30
	}, { -- 30
		__index = function(cls, name) -- 30
			local val = rawget(_base_0, name) -- 30
			if val == nil then -- 30
				local parent = rawget(cls, "__parent") -- 30
				if parent then -- 30
					return parent[name] -- 30
				end -- 30
			else -- 30
				return val -- 30
			end -- 30
		end, -- 30
		__call = function(cls, ...) -- 30
			local _self_0 = setmetatable({ }, _base_0) -- 30
			cls.__init(_self_0, ...) -- 30
			return _self_0 -- 30
		end -- 30
	}) -- 30
	_base_0.__class = _class_0 -- 30
	if _parent_0.__inherited then -- 30
		_parent_0.__inherited(_parent_0, _class_0) -- 30
	end -- 30
	WorkBench = _class_0 -- 30
	return _class_0 -- 253
end -- 253
