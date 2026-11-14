-- [yue]: darkrp_modules\loot\sh_lootable.yue
local random = math.random -- 1
if CLIENT then -- 3
	net.Receive("evilrp_loot_fail", function() -- 4
		GAMEMODE:Frighten() -- 5
		return chat.AddNonParsedText(Color(200, 0, 0, 255), "There is nothing.") -- 6
	end) -- 4
else -- 8
	util.AddNetworkString("evilrp_loot_fail") -- 8
end -- 3
local LootSound -- 10
do -- 10
	local _class_0 -- 10
	local _parent_0 = SOUND -- 10
	local _base_0 = { -- 10
		sound = { -- 12
			"physics/plastic/plastic_barrel_break1.wav", -- 12
			"physics/plastic/plastic_barrel_break2.wav", -- 13
			"physics/plastic/plastic_box_break1.wav", -- 14
			"physics/plastic/plastic_box_break2.wav", -- 15
			"physics/plaster/ceilingtile_break1.wav", -- 16
			"physics/plaster/ceilingtile_break2.wav", -- 17
			"physics/cardboard/cardboard_box_break1.wav", -- 18
			"physics/cardboard/cardboard_box_break2.wav", -- 19
			"physics/cardboard/cardboard_box_break3.wav" -- 20
		} -- 10
	} -- 10
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 21
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 10
			_base_0[_key_0] = _val_0 -- 10
		end -- 10
	end -- 21
	if _base_0.__index == nil then -- 10
		_base_0.__index = _base_0 -- 10
	end -- 21
	setmetatable(_base_0, _parent_0.__base) -- 10
	_class_0 = setmetatable({ -- 10
		__init = function(self, ...) -- 10
			return _class_0.__parent.__init(self, ...) -- 10
		end, -- 10
		__base = _base_0, -- 10
		__name = "LootSound", -- 10
		__parent = _parent_0 -- 10
	}, { -- 10
		__index = function(cls, name) -- 10
			local val = rawget(_base_0, name) -- 10
			if val == nil then -- 10
				local parent = rawget(cls, "__parent") -- 10
				if parent then -- 10
					return parent[name] -- 10
				end -- 10
			else -- 10
				return val -- 10
			end -- 10
		end, -- 10
		__call = function(cls, ...) -- 10
			local _self_0 = setmetatable({ }, _base_0) -- 10
			cls.__init(_self_0, ...) -- 10
			return _self_0 -- 10
		end -- 10
	}) -- 10
	_base_0.__class = _class_0 -- 10
	if _parent_0.__inherited then -- 10
		_parent_0.__inherited(_parent_0, _class_0) -- 10
	end -- 10
	LootSound = _class_0 -- 10
end -- 21
local BugSound -- 23
do -- 23
	local _class_0 -- 23
	local _parent_0 = SOUND -- 23
	local _base_0 = { -- 23
		sound = { -- 25
			"npc/antlion/antlion_shoot1.wav", -- 25
			"npc/antlion/antlion_shoot2.wav", -- 26
			"npc/antlion/antlion_shoot3.wav", -- 27
			"npc/antlion_grub/squashed.wav", -- 28
			"npc/antlion_guard/antlion_guard_shellcrack1.wav", -- 29
			"npc/antlion_guard/antlion_guard_shellcrack2.wav", -- 30
			"npc/antlion_grub/agrub_squish1.wav", -- 31
			"npc/antlion_grub/agrub_squish2.wav", -- 32
			"npc/antlion_grub/agrub_squish3.wav" -- 33
		} -- 23
	} -- 23
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 34
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 23
			_base_0[_key_0] = _val_0 -- 23
		end -- 23
	end -- 34
	if _base_0.__index == nil then -- 23
		_base_0.__index = _base_0 -- 23
	end -- 34
	setmetatable(_base_0, _parent_0.__base) -- 23
	_class_0 = setmetatable({ -- 23
		__init = function(self, ...) -- 23
			return _class_0.__parent.__init(self, ...) -- 23
		end, -- 23
		__base = _base_0, -- 23
		__name = "BugSound", -- 23
		__parent = _parent_0 -- 23
	}, { -- 23
		__index = function(cls, name) -- 23
			local val = rawget(_base_0, name) -- 23
			if val == nil then -- 23
				local parent = rawget(cls, "__parent") -- 23
				if parent then -- 23
					return parent[name] -- 23
				end -- 23
			else -- 23
				return val -- 23
			end -- 23
		end, -- 23
		__call = function(cls, ...) -- 23
			local _self_0 = setmetatable({ }, _base_0) -- 23
			cls.__init(_self_0, ...) -- 23
			return _self_0 -- 23
		end -- 23
	}) -- 23
	_base_0.__class = _class_0 -- 23
	if _parent_0.__inherited then -- 23
		_parent_0.__inherited(_parent_0, _class_0) -- 23
	end -- 23
	BugSound = _class_0 -- 23
end -- 34
local Lootable -- 36
do -- 36
	local _class_0 -- 36
	local _parent_0 = ENTITY_LONGUSE -- 36
	local _base_0 = { -- 36
		PrintName = "Lootable", -- 41
		Spawnable = true, -- 42
		AdminSpawnable = true, -- 44
		Interesting = true, -- 46
		Category = "EvilRP: Lootables", -- 48
		UseText = { -- 49
			"goes dumpster diving.", -- 49
			"scrapes the trash.", -- 50
			"digs for treasure.", -- 51
			"sifts through the garbage.", -- 52
			"looks for valuables.", -- 53
			"scavenges, like a rat.", -- 54
			"hunts for treasure.", -- 55
			"makes a mess.", -- 56
			"sticks both hands in the junk." -- 57
		}, -- 59
		LootTable = { -- 60
			"item/food/slopskull", -- 60
			"item/food/ribbone", -- 61
			"item/food/paper" -- 62
		}, -- 64
		LootMax = 8, -- 66
		AccumulateInterval = 60, -- 68
		TimeToUse = 5, -- 70
		SetupDataTables = function(self) -- 70
			_class_0.__parent.__base.SetupDataTables(self) -- 71
			self:NetworkVar("Int", "Remaining") -- 72
			return self:NetworkVar("String", "LootName") -- 73
		end, -- 75
		Initialize = function(self) -- 75
			if CLIENT then -- 76
				return -- 76
			end -- 76
			self:SetModel(self.Model) -- 77
			self:SetUseType(SIMPLE_USE) -- 78
			self:PhysicsInit(SOLID_VPHYSICS) -- 79
			local phys = self:GetPhysicsObject() -- 80
			if phys and phys:IsValid() then -- 81
				phys:Wake() -- 81
			end -- 81
			return self:SetRemaining(self.LootMax) -- 82
		end, -- 84
		LootMessages = { -- 85
			success = { -- 86
				"I found something.", -- 86
				"Aha.", -- 87
				"Nice.", -- 88
				"This might be useful.", -- 89
				"What have we here?", -- 90
				"Oh? ...oh!", -- 91
				"Hmm!" -- 92
			}, -- 85
			failure = { -- 94
				"Hmph.", -- 94
				"That's not helpful.", -- 95
				"Moving on...", -- 96
				"Oh? ...oh.", -- 97
				"Mmm.", -- 98
				"C'mon.", -- 99
				"Hmm...", -- 100
				"Ew.", -- 101
				"Filthy...", -- 102
				"Yuck.", -- 103
				"Gra-a." -- 104
			}, -- 93
			damage = { -- 106
				"Ow!", -- 106
				"Ouch!", -- 107
				"Ow, dammit!", -- 108
				"Agh, shit!", -- 109
				"SHARP! Ow.", -- 110
				"Ow, pointy!", -- 111
				"Eww, slimy!", -- 112
				"Uh oh, moving!" -- 113
			}, -- 105
			refusal = { -- 115
				"I don't feel like it.", -- 115
				"I'm not digging through trash while I feel like trash.", -- 116
				"I have better things to do.", -- 117
				"I'm dealing with enough as it is." -- 118
			} -- 114
		}, -- 120
		OnUseStart = function(self, ply) -- 120
			local desp = ply:GetDespair() -- 121
			if desp > 80 then -- 122
				local msgs = self.LootMessages.refusal -- 123
				ply:Notify("<c=200,0,0>" .. tostring(msgs[math.random(#msgs)])) -- 124
				net.Start("evilrp_frighten") -- 125
				net.Send(ply) -- 126
				return false -- 127
			end -- 122
		end, -- 129
		AttemptLoot = function(self, ply) -- 129
			if not SERVER then -- 130
				return -- 130
			end -- 130
			local tags = "" -- 131
			local col -- 132
			local msgs -- 133
			local roll = math.random(5) -- 134
			if self:GetRemaining() <= 0 then -- 135
				roll = roll + 1 -- 135
			end -- 135
			local noticed_empty = false -- 136
			if 1 == roll then -- 138
				col = "0,200,0" -- 139
				msgs = self.LootMessages.success -- 140
				self:Loot(ply) -- 141
			elseif 2 == roll or 3 == roll or 4 == roll then -- 142
				col = "200,200,0" -- 143
				msgs = self.LootMessages.failure -- 144
				local sad = math.random(1, 3) -- 145
				if ply:HasOddity(ODDITY_DEPRESSION) then -- 146
					sad = sad * 2 -- 146
				end -- 146
				ply:AddDespair(sad) -- 147
				if (self:GetRemaining() <= 0) and math.random(3) == 2 then -- 148
					noticed_empty = true -- 148
				end -- 148
			elseif 5 == roll or 6 == roll then -- 149
				col = "200,0,0" -- 150
				msgs = self.LootMessages.damage -- 151
				local dmg = DamageInfo() -- 152
				dmg:SetDamageType(DMG_SLASH) -- 154
				dmg:SetDamage(math.random(5, 10)) -- 155
				dmg:SetAttacker(ply) -- 156
				dmg:SetInflictor(self) -- 157
				self:EmitSound("npc/headcrab/headbite.wav") -- 158
				ply:TakeDamageInfo(dmg) -- 159
				self:SetUser(NULL) -- 160
				self:SetEndTime(0) -- 161
				self.PartialUse = 0 -- 162
			end -- 162
			ply:PlaySignal(ACT_GMOD_GESTURE_RANGE_FRENZY, true) -- 163
			self:EmitSound("LootSound") -- 164
			ply:Notify(tostring(tags) .. "<c=" .. tostring(col) .. ">" .. tostring(msgs[math.random(#msgs)])) -- 165
			if noticed_empty then -- 166
				ply:Notify("I don't think anything worth finding is in there.") -- 167
				self:SetUser(NULL) -- 168
				self:SetEndTime(0) -- 169
				self.PartialUse = 0 -- 170
			end -- 166
		end, -- 172
		Loot = function(self, ply) -- 172
			if not SERVER then -- 173
				return -- 173
			end -- 173
			local start = ply:EyePos() -- 174
			local tr = util.TraceLine({ -- 176
				start = start, -- 176
				endpos = start + ply:GetAimVector() * 85, -- 177
				filter = ply -- 178
			}) -- 175
			local cls = self.LootTable[random(1, #self.LootTable)] -- 180
			local loot = ents.Create(cls) -- 181
			loot:Spawn() -- 183
			loot:Activate() -- 184
			DarkRP.placeEntity(loot, tr, ply) -- 185
			return self:SetRemaining(self:GetRemaining() - 1) -- 186
		end, -- 188
		PartialUses = { -- 189
			{ -- 189
				prog = 20, -- 189
				func = function(self, ply) -- 190
					return self:AttemptLoot(ply) -- 190
				end -- 190
			}, -- 189
			{ -- 191
				prog = 40, -- 191
				func = function(self, ply) -- 192
					return self:AttemptLoot(ply) -- 192
				end -- 192
			}, -- 191
			{ -- 193
				prog = 60, -- 193
				func = function(self, ply) -- 194
					return self:AttemptLoot(ply) -- 194
				end -- 194
			}, -- 193
			{ -- 195
				prog = 80, -- 195
				func = function(self, ply) -- 196
					return self:AttemptLoot(ply) -- 196
				end -- 196
			}, -- 195
			{ -- 197
				prog = 100, -- 197
				func = function(self, ply) -- 198
					return self:AttemptLoot(ply) -- 198
				end -- 198
			} -- 197
		}, -- 200
		Think = function(self) -- 200
			_class_0.__parent.__base.Think(self) -- 201
			local ct = CurTime() -- 202
			self.next_accumulate = self.next_accumulate or (ct + self.AccumulateInterval) -- 203
			if ct >= self.next_accumulate then -- 204
				self.next_accumulate = ct + self.AccumulateInterval -- 205
				local remaining = self:GetRemaining() -- 206
				if remaining < self.LootMax and math.random(5) == 3 then -- 207
					return self:SetRemaining(remaining + 1) -- 207
				end -- 207
			end -- 204
		end, -- 209
		Draw = function(self) -- 209
			return self:DrawModel() -- 209
		end, -- 211
		HUDRender = function(self) -- 211
			local ct = { } -- 212
			ct[#ct + 1] = self.PrintName -- 213
			if self.Description then -- 214
				ct[#ct + 1] = "" -- 215
				ct[#ct + 1] = { -- 216
					text = self.Description, -- 216
					font = "Spleen_Label_Small" -- 216
				} -- 216
				ct[#ct + 1] = { -- 217
					text = "There might be treasure inside.", -- 217
					font = "Spleen_Label_Small" -- 217
				} -- 217
			end -- 214
			return ct -- 218
		end, -- 220
		Interactions = { -- 221
			{ -- 221
				desc = "Huh?", -- 221
				func = (function() -- 221
					return lp:SendChat("GENERIC", "This is a source of mysterious, replenishing treasure.\n<f=Spleen_Chat_Small>Hold the USE key to search for goodies.\nIt might hurt your hand, though.") -- 223
				end) -- 221
			} -- 221
		} -- 36
	} -- 36
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 223
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 36
			_base_0[_key_0] = _val_0 -- 36
		end -- 36
	end -- 223
	if _base_0.__index == nil then -- 36
		_base_0.__index = _base_0 -- 36
	end -- 223
	setmetatable(_base_0, _parent_0.__base) -- 36
	_class_0 = setmetatable({ -- 36
		__init = function(self, ...) -- 36
			return _class_0.__parent.__init(self, ...) -- 36
		end, -- 36
		__base = _base_0, -- 36
		__name = "Lootable", -- 36
		__parent = _parent_0 -- 36
	}, { -- 36
		__index = function(cls, name) -- 36
			local val = rawget(_base_0, name) -- 36
			if val == nil then -- 36
				local parent = rawget(cls, "__parent") -- 36
				if parent then -- 36
					return parent[name] -- 36
				end -- 36
			else -- 36
				return val -- 36
			end -- 36
		end, -- 36
		__call = function(cls, ...) -- 36
			local _self_0 = setmetatable({ }, _base_0) -- 36
			cls.__init(_self_0, ...) -- 36
			return _self_0 -- 36
		end -- 36
	}) -- 36
	_base_0.__class = _class_0 -- 36
	local self = _class_0; -- 36
	self.__entity = "lootable" -- 37
	if _parent_0.__inherited then -- 36
		_parent_0.__inherited(_parent_0, _class_0) -- 36
	end -- 36
	Lootable = _class_0 -- 36
end -- 223
local Dumpster -- 225
do -- 225
	local _class_0 -- 225
	local _parent_0 = Lootable -- 225
	local _base_0 = { -- 225
		PrintName = "Dumpster", -- 228
		Description = "It's metal, it's green, and it reeks.", -- 230
		Model = "models/props_junk/TrashDumpster01a.mdl", -- 232
		LootTable = { -- 233
			"item/food/slopskull", -- 233
			"item/food/slopskull", -- 234
			"item/food/slopskull", -- 235
			"item/food/slopskull", -- 236
			"item/food/slopskull", -- 237
			"item/food/slopskull", -- 238
			"item/food/ribbone", -- 239
			"item/food/ribbone", -- 240
			"item/food/ribbone", -- 241
			"item/food/ribbone", -- 242
			"item/food/paper", -- 243
			"item/food/paper", -- 244
			"item/food/paper", -- 245
			"item/food/paper", -- 246
			"item/food/boot", -- 247
			"item/food/boot", -- 248
			"item/food/boot", -- 249
			"item/food/boot", -- 250
			"item/food/abortion", -- 251
			"item/food/abortion", -- 252
			"item/food/abortion", -- 253
			"item/food/abortion", -- 254
			"item/food/abortion", -- 255
			"item/food/drink/fearbeer", -- 256
			"item/food/drink/smearbeer", -- 257
			"trash/bottle", -- 258
			"trash/bottle", -- 259
			"trash/bottle", -- 260
			"trash/bottle/fearbeer", -- 261
			"trash/bottle/fearbeer", -- 262
			"trash/bottle/fearbeer", -- 263
			"trash/bottle/fearbeer", -- 264
			"trash/plastic/shake", -- 265
			"trash/plastic/shake", -- 266
			"trash/plastic/shake", -- 267
			"trash/plastic/shake", -- 268
			"trash/plastic/pills", -- 269
			"trash/plastic/pills", -- 270
			"trash/plastic/pills", -- 271
			"trash/plastic/bleach", -- 272
			"trash/plastic/bleach", -- 273
			"trash/plastic/bleach", -- 274
			"trash/inhaler", -- 275
			"trash/inhaler", -- 276
			"trash/inhaler" -- 277
		} -- 225
	} -- 225
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 277
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 225
			_base_0[_key_0] = _val_0 -- 225
		end -- 225
	end -- 277
	if _base_0.__index == nil then -- 225
		_base_0.__index = _base_0 -- 225
	end -- 277
	setmetatable(_base_0, _parent_0.__base) -- 225
	_class_0 = setmetatable({ -- 225
		__init = function(self, ...) -- 225
			return _class_0.__parent.__init(self, ...) -- 225
		end, -- 225
		__base = _base_0, -- 225
		__name = "Dumpster", -- 225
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
	Dumpster = _class_0 -- 225
end -- 277
local Nest -- 279
do -- 279
	local _class_0 -- 279
	local _parent_0 = Lootable -- 279
	local _base_0 = { -- 279
		PrintName = "Bug Nest", -- 282
		Description = "A reliable source of protein, just don't get bit.", -- 284
		Model = "models/props_hive/nest_sm_flat.mdl", -- 286
		LootTable = { -- 287
			"item/food/slopskull", -- 287
			"item/food/slopskull", -- 288
			"item/food/slopskull", -- 289
			"item/food/slopskull", -- 290
			"item/food/slopskull", -- 291
			"item/food/slopskull", -- 292
			"item/food/ribbone", -- 293
			"item/food/ribbone", -- 294
			"item/food/ribbone", -- 295
			"item/food/ribbone", -- 296
			"item/food/paper", -- 297
			"item/food/paper", -- 298
			"item/food/paper", -- 299
			"item/food/paper", -- 300
			"item/food/boot", -- 301
			"item/food/boot", -- 302
			"item/food/boot", -- 303
			"item/food/boot", -- 304
			"item/food/abortion", -- 305
			"item/food/abortion", -- 306
			"item/food/abortion", -- 307
			"item/food/abortion", -- 308
			"item/food/abortion", -- 309
			"item/food/drink/fearbeer", -- 310
			"item/food/drink/smearbeer", -- 311
			"trash/bottle", -- 312
			"trash/bottle", -- 313
			"trash/bottle", -- 314
			"trash/bottle/fearbeer", -- 315
			"trash/bottle/fearbeer", -- 316
			"trash/bottle/fearbeer", -- 317
			"trash/bottle/fearbeer", -- 318
			"trash/plastic/shake", -- 319
			"trash/plastic/shake", -- 320
			"trash/plastic/shake", -- 321
			"trash/plastic/shake", -- 322
			"trash/plastic/pills", -- 323
			"trash/plastic/pills", -- 324
			"trash/plastic/pills", -- 325
			"trash/plastic/bleach", -- 326
			"trash/plastic/bleach", -- 327
			"trash/plastic/bleach", -- 328
			"trash/inhaler", -- 329
			"trash/inhaler", -- 330
			"trash/inhaler" -- 331
		} -- 279
	} -- 279
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 331
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 279
			_base_0[_key_0] = _val_0 -- 279
		end -- 279
	end -- 331
	if _base_0.__index == nil then -- 279
		_base_0.__index = _base_0 -- 279
	end -- 331
	setmetatable(_base_0, _parent_0.__base) -- 279
	_class_0 = setmetatable({ -- 279
		__init = function(self, ...) -- 279
			return _class_0.__parent.__init(self, ...) -- 279
		end, -- 279
		__base = _base_0, -- 279
		__name = "Nest", -- 279
		__parent = _parent_0 -- 279
	}, { -- 279
		__index = function(cls, name) -- 279
			local val = rawget(_base_0, name) -- 279
			if val == nil then -- 279
				local parent = rawget(cls, "__parent") -- 279
				if parent then -- 279
					return parent[name] -- 279
				end -- 279
			else -- 279
				return val -- 279
			end -- 279
		end, -- 279
		__call = function(cls, ...) -- 279
			local _self_0 = setmetatable({ }, _base_0) -- 279
			cls.__init(_self_0, ...) -- 279
			return _self_0 -- 279
		end -- 279
	}) -- 279
	_base_0.__class = _class_0 -- 279
	if _parent_0.__inherited then -- 279
		_parent_0.__inherited(_parent_0, _class_0) -- 279
	end -- 279
	Nest = _class_0 -- 279
	return _class_0 -- 331
end -- 331
