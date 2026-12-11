-- [yue]: darkrp_customthings\jobs.yue
local Config = GAMEMODE.Config -- 4
local sociosec_weapons = { -- 11
	"evilrp_weapon/block", -- 11
	"evilrp_weapon/insourcerator", -- 12
	"evilrp_weapon/superduper", -- 13
	"evilrp_weapon/bulldog" -- 14
} -- 10
local set_bodygroup -- 17
set_bodygroup = function(ply, slot, val) -- 17
	if type(val) == "table" then -- 18
		val = val[math.random(1, #val)] -- 20
	end -- 18
	return ply:SetBodygroup(slot, val) -- 21
end -- 17
local open_player_menu -- 23
open_player_menu = function(ply) -- 23
	if not CLIENT then -- 24
		return -- 24
	end -- 24
	if lp:Alive() then -- 25
		return GAMEMODE:CreatePlayerMenu() -- 26
	else -- 28
		return GAMEMODE:Frighten() -- 28
	end -- 25
end -- 23
local open_action_menu -- 30
open_action_menu = function(ply) -- 30
	if not CLIENT then -- 31
		return -- 31
	end -- 31
	local tr = GAMEMODE:GetHandTrace(ply, 80) -- 32
	return GAMEMODE:OpenActionMenu(tr.HitPos, tr.Entity) -- 33
end -- 30
TEAM_GHOST = DarkRP.createJob("Ghost", { -- 36
	color = Color(150, 150, 150), -- 36
	model = "models/player/skeleton.mdl", -- 37
	description = "A lost soul.", -- 38
	instant_respawn = true, -- 39
	weapons = { }, -- 40
	command = "ghost", -- 41
	salary = 1, -- 42
	max = 0, -- 43
	cost = 0, -- 44
	use_machines = false, -- 45
	speech_sounds = { -- 46
		"ambient/voices/squeal1.wav" -- 46
	}, -- 46
	crosstext = function(ply) -- 47
		local text = "OH GOD,\nTHE HORROR." -- 49
		do -- 50
			local _exp_0 = lp:Team() -- 50
			if TEAM_SURGEON == _exp_0 then -- 51
				text = "Evil spirits wander!\n<wiggle>Not on my shift." -- 52
			elseif TEAM_GHOST == _exp_0 then -- 53
				text = "We're the same,\nyou and I." -- 54
			end -- 54
		end -- 54
		return { -- 55
			text = text, -- 55
			font = "Spleen_Label_Small" -- 55
		} -- 55
	end, -- 47
	first_names = { -- 56
		"Suffering", -- 56
		"Fear", -- 56
		"Agony", -- 56
		"Malice", -- 56
		"Hatred", -- 56
		"Grief", -- 56
		"Pain", -- 56
		"Despair", -- 56
		"Rage" -- 56
	}, -- 56
	ShowSpare1 = function(ply) -- 59
		if CLIENT then -- 60
			return ply:Notify("<c=0,200,0>YOU HAVE " .. tostring(ply:GetStemCells()) .. " STEM CELLS.") -- 61
		end -- 60
	end, -- 59
	ShowSpare2 = function(ply) -- 62
		local nearby = ents.FindInSphere(ply:GetPos(), 16) -- 63
		local found -- 64
		for _index_0 = 1, #nearby do -- 65
			local ent = nearby[_index_0] -- 65
			if ent:GetClass():find("portal/spawn") then -- 66
				found = ent -- 67
				break -- 68
			end -- 66
		end -- 68
		if not (found and IsValid(found)) then -- 69
			if CLIENT then -- 70
				return GAMEMODE:Frighten() -- 71
			else -- 73
				return ply:Notify("<c=200,0,0>There is no purpose in life near me.") -- 73
			end -- 70
		elseif SERVER then -- 74
			return found:Use(ply) -- 75
		end -- 69
	end, -- 62
	PlayerLoadout = function(ply) -- 76
		ply:ClearOddities() -- 78
		ply:SetNWInt("evilrp_gasmask", 0) -- 79
		return true -- 80
	end, -- 76
	Reflection = "i'm a lost soul looking for purpose. the glow of life is inviting, may i be reborn into this putrid world.", -- 81
	ColorMod = function(ply) -- 82
		local abs, cos, sin = math.abs, math.cos, math.sin -- 83
		local ct = CurTime() -- 84
		local tab = { -- 86
			["$pp_colour_addr"] = 0, -- 86
			["$pp_colour_addg"] = 0, -- 87
			["$pp_colour_addb"] = 0, -- 88
			["$pp_colour_brightness"] = 0 + (-0.01 * cos(ct)), -- 89
			["$pp_colour_contrast"] = 0.6 + (abs(sin(ct * 0.166)) * 0.5), -- 90
			["$pp_colour_colour"] = 0, -- 91
			["$pp_colour_mulr"] = 0 + abs(sin(ct * 0.789)), -- 92
			["$pp_colour_mulg"] = 0, -- 93
			["$pp_colour_mulb"] = 0 -- 94
		} -- 85
		return tab -- 95
	end -- 82
}) -- 35
do -- 97
	local _class_0 -- 97
	local _parent_0 = SOUND -- 97
	local _base_0 = { -- 97
		sound = "placenta/bonehead_aggrod4.wav", -- 99
		pitch = { -- 99
			200, -- 99
			250 -- 99
		} -- 97
	} -- 97
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 99
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 97
			_base_0[_key_0] = _val_0 -- 97
		end -- 97
	end -- 99
	if _base_0.__index == nil then -- 97
		_base_0.__index = _base_0 -- 97
	end -- 99
	setmetatable(_base_0, _parent_0.__base) -- 97
	_class_0 = setmetatable({ -- 97
		__init = function(self, ...) -- 97
			return _class_0.__parent.__init(self, ...) -- 97
		end, -- 97
		__base = _base_0, -- 97
		__name = "SpeechBonehead", -- 97
		__parent = _parent_0 -- 97
	}, { -- 97
		__index = function(cls, name) -- 97
			local val = rawget(_base_0, name) -- 97
			if val == nil then -- 97
				local parent = rawget(cls, "__parent") -- 97
				if parent then -- 97
					return parent[name] -- 97
				end -- 97
			else -- 97
				return val -- 97
			end -- 97
		end, -- 97
		__call = function(cls, ...) -- 97
			local _self_0 = setmetatable({ }, _base_0) -- 97
			cls.__init(_self_0, ...) -- 97
			return _self_0 -- 97
		end -- 97
	}) -- 97
	_base_0.__class = _class_0 -- 97
	if _parent_0.__inherited then -- 97
		_parent_0.__inherited(_parent_0, _class_0) -- 97
	end -- 97
	SpeechBonehead = _class_0 -- 97
end -- 99
TEAM_BONEHEAD = DarkRP.createJob("Accident", { -- 102
	color = Color(150, 150, 150), -- 102
	model = "models/Zombie/Fast.mdl", -- 103
	description = "Oops.", -- 104
	instant_respawn = true, -- 105
	command = "bonehead", -- 106
	salary = 1, -- 107
	max = 0, -- 108
	speech_sounds = "SpeechBonehead", -- 109
	hurt_sounds = (function() -- 110
		local _accum_0 = { } -- 110
		local _len_0 = 1 -- 110
		for i = 1, 6 do -- 110
			_accum_0[_len_0] = "npc/zombie/zombie_pain" .. tostring(i) .. ".wav" -- 110
			_len_0 = _len_0 + 1 -- 110
		end -- 110
		return _accum_0 -- 110
	end)(), -- 110
	become_sounds = (function() -- 111
		local _accum_0 = { } -- 111
		local _len_0 = 1 -- 111
		for i = 1, 14 do -- 111
			_accum_0[_len_0] = "npc/zombie/zombie_voice_" .. tostring(i) .. ".wav" -- 111
			_len_0 = _len_0 + 1 -- 111
		end -- 111
		return _accum_0 -- 111
	end)(), -- 111
	crosstext = function(ply) -- 112
		local text = "Don't panic." -- 113
		do -- 114
			local _exp_0 = lp:Team() -- 114
			if TEAM_KONVICT == _exp_0 then -- 115
				text = "FUCK! HELP ME!" -- 116
			elseif TEAM_URCHIN == _exp_0 then -- 117
				text = "Wouldn't have let that happen to me." -- 118
			elseif TEAM_SOCIOSEC == _exp_0 then -- 119
				text = "Oops, not again." -- 120
			elseif TEAM_SURGEON == _exp_0 then -- 121
				text = "How am I supposed to fix... this?" -- 122
			elseif TEAM_WARDEN == _exp_0 then -- 123
				text = "Ha. It happened again." -- 124
			elseif TEAM_GHOST == _exp_0 then -- 125
				text = "Lookin' good." -- 126
			elseif TEAM_BONEHEAD == _exp_0 then -- 127
				text = "THERE'S ANOTHER ONE." -- 128
			end -- 128
		end -- 128
		return { -- 129
			text = text, -- 129
			font = "Spleen_Label_Small" -- 129
		}, false -- 129
	end, -- 112
	first_names = { -- 130
		"The" -- 130
	}, -- 130
	last_names = { -- 131
		"Accident" -- 131
	}, -- 131
	no_needs = true, -- 132
	hint = "You are a truly pissed off zombie. Go get 'em!", -- 133
	bar_names = { -- 135
		health = "WILLPOWER" -- 135
	}, -- 134
	bar_colors = { -- 137
		health = Color(200, 0, 0) -- 137
	}, -- 136
	RenderScreenspaceEffects = function(ply) -- 138
		local ct = CurTime() -- 139
		DrawMotionBlur(0.25, 0.2, 0.3) -- 140
		return DrawSharpen(1 * math.sin(ct), 2 * math.random(0.8, 1.2)) -- 141
	end, -- 138
	ColorMod = function(ply) -- 142
		local abs, cos, sin = math.abs, math.cos, math.sin -- 143
		local ct = CurTime() -- 144
		local tab = { -- 146
			["$pp_colour_addr"] = 0.1, -- 146
			["$pp_colour_addg"] = 0, -- 147
			["$pp_colour_addb"] = 0, -- 148
			["$pp_colour_brightness"] = 0 + (-0.01 * cos(ct)), -- 149
			["$pp_colour_contrast"] = 1.6 + (abs(sin(ct * 0.166)) * 0.5), -- 150
			["$pp_colour_colour"] = 0, -- 151
			["$pp_colour_mulr"] = 0 + abs(sin(ct * 0.789)), -- 152
			["$pp_colour_mulg"] = 0, -- 153
			["$pp_colour_mulb"] = 0 -- 154
		} -- 145
		return tab -- 155
	end, -- 142
	ShowSpare1 = function() -- 156
		if CLIENT then -- 157
			return GAMEMODE:Frighten() -- 158
		end -- 157
	end, -- 156
	ShowSpare2 = function() -- 159
		if CLIENT then -- 160
			return GAMEMODE:Frighten() -- 161
		end -- 160
	end, -- 159
	Reflection = "KILL THE KONVICT, SKIN THE SOCIOSEC, CHOKE THE URCHIN. KILL THE KONVICT, SKIN THE SOCIOSEC, CHOKE THE URCHIN. KILL THE KONVICT, SKIN THE SOCIOSEC, CHOKE THE URCHIN. KILL THE KONVICT, SKIN THE SOCIOSEC, CHOKE THE URCHIN. KILL THE KONVICT, SKIN THE SOCIOSEC, CHOKE THE URCHIN. KILL THE KONVICT, SKIN THE SOCIOSEC, CHOKE THE URCHIN. KILL THE KONVICT, SKIN THE SOCIOSEC, CHOKE THE URCHIN. KILL THE KONVICT, SKIN THE SOCIOSEC, CHOKE THE URCHIN. KILL THE KONVICT, SKIN THE SOCIOSEC, CHOKE THE URCHIN. KILL THE KONVICT, SKIN THE SOCIOSEC, CHOKE THE URCHIN. ", -- 162
	PlayerLoadout = function(ply) -- 163
		ply:SetNWInt("evilrp_gasmask", 0) -- 164
		ply:Give("evilrp_melee/hands/boneclaws") -- 165
		return true -- 166
	end, -- 163
	HandleRagdoll = function(rag, ply) -- 167
		return rag:SetNWInt("decomp_stage", DSTAGE_BONES) -- 168
	end -- 167
}) -- 101
TEAM_KONVICT = DarkRP.createJob("Konvict", { -- 171
	color = Color(20, 150, 20), -- 171
	model = { -- 172
		"models/skum/player/scurvy.mdl", -- 172
		"models/skum/player/dementia.mdl", -- 173
		"models/skum/player/leprosy.mdl", -- 174
		"models/skum/player/cirrhosis.mdl" -- 175
	}, -- 172
	description = "Common inmate.\nThe citizens of the station.", -- 176
	weapons = { }, -- 177
	command = "konvict", -- 178
	salary = 1, -- 179
	max = 0, -- 180
	hasLicense = false, -- 181
	candemote = false, -- 182
	category = "Indebted Inmates", -- 183
	speech_sounds = function(ply) -- 184
		local sounds -- 185
		do -- 185
			local _exp_0 = ply:GetModel() -- 185
			if "models/skum/player/scurvy.mdl" == _exp_0 then -- 186
				do -- 187
					local _accum_0 = { } -- 187
					local _len_0 = 1 -- 187
					for i = 1, 4 do -- 187
						_accum_0[_len_0] = "cannery/vocal/speech/sepsis_vox" .. tostring(i) .. ".wav" -- 187
						_len_0 = _len_0 + 1 -- 187
					end -- 187
					sounds = _accum_0 -- 187
				end -- 187
			elseif "models/skum/player/dementia.mdl" == _exp_0 then -- 188
				do -- 189
					local _accum_0 = { } -- 189
					local _len_0 = 1 -- 189
					for i = 1, 4 do -- 189
						_accum_0[_len_0] = "cannery/vocal/speech/gruffprole_" .. tostring(i) .. ".wav" -- 189
						_len_0 = _len_0 + 1 -- 189
					end -- 189
					sounds = _accum_0 -- 189
				end -- 189
			elseif "models/skum/player/leprosy.mdl" == _exp_0 then -- 190
				do -- 191
					local _accum_0 = { } -- 191
					local _len_0 = 1 -- 191
					for i = 1, 4 do -- 191
						_accum_0[_len_0] = "cannery/vocal/speech/oldprole_" .. tostring(i) .. ".wav" -- 191
						_len_0 = _len_0 + 1 -- 191
					end -- 191
					sounds = _accum_0 -- 191
				end -- 191
			elseif "models/skum/player/cirrhosis.mdl" == _exp_0 then -- 192
				do -- 193
					local _accum_0 = { } -- 193
					local _len_0 = 1 -- 193
					for i = 1, 4 do -- 193
						_accum_0[_len_0] = "placenta/speech/prisoner" .. tostring(i) .. ".wav" -- 193
						_len_0 = _len_0 + 1 -- 193
					end -- 193
					sounds = _accum_0 -- 193
				end -- 193
			end -- 194
		end -- 194
		return sounds[math.random(1, #sounds)] -- 195
	end, -- 184
	hurt_sounds = (function() -- 196
		local _accum_0 = { } -- 196
		local _len_0 = 1 -- 196
		for i = 1, 5 do -- 196
			_accum_0[_len_0] = "placenta/pain/prole" .. tostring(i) .. ".wav" -- 196
			_len_0 = _len_0 + 1 -- 196
		end -- 196
		return _accum_0 -- 196
	end)(), -- 196
	become_sounds = (function() -- 197
		local _accum_0 = { } -- 197
		local _len_0 = 1 -- 197
		for i = 1, 3 do -- 197
			_accum_0[_len_0] = "npc/zombie/zombie_alert" .. tostring(i) .. ".wav" -- 197
			_len_0 = _len_0 + 1 -- 197
		end -- 197
		return _accum_0 -- 197
	end)(), -- 197
	death_sounds = (function() -- 198
		local _accum_0 = { } -- 198
		local _len_0 = 1 -- 198
		for i = 1, 3 do -- 198
			_accum_0[_len_0] = "placenta/death/prole" .. tostring(i) .. ".wav" -- 198
			_len_0 = _len_0 + 1 -- 198
		end -- 198
		return _accum_0 -- 198
	end)(), -- 198
	crosstext = function(ply) -- 199
		local text = "Don't panic." -- 200
		do -- 201
			local _exp_0 = lp:Team() -- 201
			if TEAM_KONVICT == _exp_0 then -- 202
				text = "United in labor?" -- 203
			elseif TEAM_URCHIN == _exp_0 then -- 204
				text = "A valuable customer." -- 205
			elseif TEAM_SOCIOSEC == _exp_0 then -- 206
				text = "Keep the fear\nin their hearts." -- 207
			elseif TEAM_SURGEON == _exp_0 then -- 208
				text = "United in konviction?" -- 209
			elseif TEAM_WARDEN == _exp_0 then -- 210
				text = "Is he working hard enough?" -- 211
			elseif TEAM_GHOST == _exp_0 then -- 212
				text = "Sad, but funny." -- 213
			elseif TEAM_BONEHEAD == _exp_0 then -- 214
				text = "SKIN...!" -- 215
			end -- 215
		end -- 215
		return { -- 216
			text = text, -- 216
			font = "Spleen_Label_Small" -- 216
		}, false -- 216
	end, -- 199
	first_names = { -- 217
		"Karcass", -- 217
		"Milo", -- 217
		"Deanir", -- 217
		"Claytin", -- 217
		"Kilter", -- 217
		"Buddy", -- 217
		"Scrapen", -- 217
		"Galliver", -- 217
		"Bulken", -- 217
		"Satan", -- 217
		"Nern", -- 217
		"Jilm", -- 217
		"Bognis", -- 217
		"Maxium", -- 217
		"Buckets", -- 217
		"Muckey", -- 217
		"Queen", -- 217
		"Pribar", -- 217
		"Sil", -- 217
		"Tektor", -- 217
		"Dick", -- 217
		"Stryder", -- 217
		"Crysp", -- 217
		"Jeaner", -- 217
		"Bulli", -- 217
		"Kaesar", -- 217
		"Carp", -- 217
		"Randoh", -- 217
		"Miller", -- 217
		"Hienie", -- 217
		"Vaudka", -- 217
		"Olan", -- 217
		"Crax", -- 217
		"Jibs", -- 217
		"Billee", -- 217
		"Angel", -- 217
		"Andri", -- 217
		"Potluck", -- 217
		"Ely", -- 217
		"Henrey", -- 217
		"Kim", -- 217
		"Gymp", -- 217
		"Laytex", -- 217
		"Coksmoke", -- 217
		"Coghead", -- 217
		"Axel", -- 217
		"Greasy", -- 217
		"Sindy", -- 217
		"Bo" -- 217
	}, -- 217
	last_names = { -- 218
		"Dynamyte", -- 218
		"Sludge", -- 218
		"Armstrong", -- 218
		"Grzyby", -- 218
		"Mandeep", -- 218
		"Van Dyke", -- 218
		"Ironhead", -- 218
		"Columbo", -- 218
		"Forge", -- 218
		"Benzo", -- 218
		"Hirnandex", -- 218
		"Egburnt", -- 218
		"Shoklord", -- 218
		"Datura", -- 218
		"Hintz", -- 218
		"Dickson", -- 218
		"Dragline", -- 218
		"Jack", -- 218
		"Dog", -- 218
		"Pumice", -- 218
		"Matchlock", -- 218
		"Buckit", -- 218
		"Wright", -- 218
		"Timburr", -- 218
		"Rustur", -- 218
		"Typhus", -- 218
		"Laquer", -- 218
		"Dilinger", -- 218
		"Velvet", -- 218
		"Churchlynd", -- 218
		"Hydra", -- 218
		"Flatland", -- 218
		"Guncotton", -- 218
		"Serv", -- 218
		"Vah Lah", -- 218
		"Hacksaw", -- 218
		"Whyte", -- 218
		"Moopi", -- 218
		"Cannar", -- 218
		"Tooley", -- 218
		"Ratman", -- 218
		"Griffith", -- 218
		"Swanton", -- 218
		"Deathtrap", -- 218
		"Faelyure", -- 218
		"Mud", -- 218
		"Sludge", -- 218
		"Greese", -- 218
		"Eyeshine", -- 218
		"Vi Cera", -- 218
		"Lambda", -- 218
		"Torson", -- 218
		"Grusom" -- 218
	}, -- 218
	special_name = "Meatwad", -- 219
	special_name_chance = 1000, -- 220
	ShowSpare1 = open_player_menu, -- 221
	ShowSpare2 = open_action_menu, -- 222
	Reflection = "I am a Konvict. In order to gain my freedom, I have to purchase a train ticket out of here. It doesn't matter where I work, I just need 1000 kroner, and to stay alive until I can escape.", -- 223
	PlayerLoadout = function(ply) -- 224
		ply:ClearOddities() -- 225
		ply:AddOddity(ODDITY.list[math.random(#ODDITY.list)]) -- 226
		ply:ClearPersonas() -- 227
		ply:AddPersona(PERSONA.list[math.random(#PERSONA.list)]) -- 228
		ply:ClearGoals() -- 229
		ply:AddGoal(GOAL.list[math.random(#GOAL.list)]) -- 230
		if ply:HasOddity(ODDITY_SKUMBORN) then -- 231
			ply:SetModel("models/skum/player/sepsis.mdl") -- 232
		end -- 231
		for slot, val in pairs({ -- 235
			[0] = 0, -- 235
			[1] = 0, -- 237
			[2] = 0, -- 239
			[3] = 0, -- 241
			[4] = 0, -- 243
			[5] = 0, -- 245
			[6] = 0, -- 247
			[7] = 0, -- 249
			[8] = 0, -- 251
			[9] = 0 -- 253
		}) do -- 254
			set_bodygroup(ply, slot, val) -- 233
		end -- 233
		local skins = { -- 255
			1, -- 255
			2, -- 255
			3, -- 255
			5, -- 255
			6, -- 255
			7, -- 255
			8, -- 255
			9, -- 255
			10 -- 255
		} -- 255
		ply:SetSkin(skins[math.random(1, #skins)]) -- 256
		return false -- 257
	end -- 224
}) -- 170
TEAM_SOCIOSEC = DarkRP.createJob("SocioSec", { -- 260
	color = Color(25, 170, 0), -- 260
	model = { -- 261
		"models/skum/player/scurvy.mdl", -- 261
		"models/skum/player/dementia.mdl", -- 262
		"models/skum/player/leprosy.mdl", -- 263
		"models/skum/player/cirrhosis.mdl" -- 264
	}, -- 261
	description = "The Kommission's security.\nPrevents social disorder,\ncompany property is above life.", -- 265
	weapons = { -- 266
		"simple_hl2_stunstick", -- 266
		"door_ram" -- 266
	}, -- 266
	command = "ss", -- 267
	salary = 1, -- 268
	max = 6, -- 269
	hasLicense = true, -- 270
	ammo = { -- 272
		pistol = 24 -- 272
	}, -- 271
	category = "Kommission", -- 273
	speech_sounds = function(ply) -- 274
		local sounds -- 275
		do -- 275
			local _exp_0 = ply:GetModel() -- 275
			if "models/skum/player/scurvy.mdl" == _exp_0 then -- 276
				do -- 277
					local _accum_0 = { } -- 277
					local _len_0 = 1 -- 277
					for i = 1, 4 do -- 277
						_accum_0[_len_0] = "cannery/vocal/speech/sepsis_vox" .. tostring(i) .. ".wav" -- 277
						_len_0 = _len_0 + 1 -- 277
					end -- 277
					sounds = _accum_0 -- 277
				end -- 277
			elseif "models/skum/player/dementia.mdl" == _exp_0 then -- 278
				do -- 279
					local _accum_0 = { } -- 279
					local _len_0 = 1 -- 279
					for i = 1, 4 do -- 279
						_accum_0[_len_0] = "cannery/vocal/speech/gruffprole_" .. tostring(i) .. ".wav" -- 279
						_len_0 = _len_0 + 1 -- 279
					end -- 279
					sounds = _accum_0 -- 279
				end -- 279
			elseif "models/skum/player/leprosy.mdl" == _exp_0 then -- 280
				do -- 281
					local _accum_0 = { } -- 281
					local _len_0 = 1 -- 281
					for i = 1, 4 do -- 281
						_accum_0[_len_0] = "cannery/vocal/speech/oldprole_" .. tostring(i) .. ".wav" -- 281
						_len_0 = _len_0 + 1 -- 281
					end -- 281
					sounds = _accum_0 -- 281
				end -- 281
			elseif "models/skum/player/cirrhosis.mdl" == _exp_0 then -- 282
				do -- 283
					local _accum_0 = { } -- 283
					local _len_0 = 1 -- 283
					for i = 1, 4 do -- 283
						_accum_0[_len_0] = "placenta/speech/prisoner" .. tostring(i) .. ".wav" -- 283
						_len_0 = _len_0 + 1 -- 283
					end -- 283
					sounds = _accum_0 -- 283
				end -- 283
			end -- 283
		end -- 283
		return sounds[math.random(1, #sounds)] -- 284
	end, -- 274
	hurt_sounds = (function() -- 285
		local _accum_0 = { } -- 285
		local _len_0 = 1 -- 285
		for i = 1, 4 do -- 285
			_accum_0[_len_0] = "placenta/pain/sanitar" .. tostring(i) .. ".wav" -- 285
			_len_0 = _len_0 + 1 -- 285
		end -- 285
		return _accum_0 -- 285
	end)(), -- 285
	become_sounds = (function() -- 286
		local _accum_0 = { } -- 286
		local _len_0 = 1 -- 286
		for i = 1, 15 do -- 286
			_accum_0[_len_0] = "ambient/levels/prison/radio_random" .. tostring(i) .. ".wav" -- 286
			_len_0 = _len_0 + 1 -- 286
		end -- 286
		return _accum_0 -- 286
	end)(), -- 286
	crosstext = function(ply) -- 287
		local text = "Don't panic." -- 288
		do -- 289
			local _exp_0 = lp:Team() -- 289
			if TEAM_KONVICT == _exp_0 then -- 290
				text = "The Sec is here." -- 291
			elseif TEAM_URCHIN == _exp_0 then -- 292
				text = "Keep me safe, \nI'll empty your pockets." -- 293
			elseif TEAM_SOCIOSEC == _exp_0 then -- 294
				text = "One of my only\n friends here." -- 295
			elseif TEAM_SURGEON == _exp_0 then -- 296
				text = "Oh great, these brutes." -- 297
			elseif TEAM_WARDEN == _exp_0 then -- 298
				text = "A tentacle of mine." -- 299
			elseif TEAM_GHOST == _exp_0 then -- 300
				text = "Evil, stupid,\n maybe both." -- 301
			elseif TEAM_BONEHEAD == _exp_0 then -- 302
				text = "DANGER." -- 303
			end -- 303
		end -- 303
		return { -- 304
			text = text, -- 304
			font = "Spleen_Label_Small" -- 304
		}, true -- 304
	end, -- 287
	first_names = { -- 305
		"Kontractor", -- 305
		"Sektor Guard", -- 305
		"Lawbringer", -- 305
		"Stasis Agent", -- 305
		"Operator", -- 305
		"Sociostatikor", -- 305
		"Konvictor" -- 305
	}, -- 305
	arms_model = "models/weapons/c_arms_refugee.mdl", -- 306
	GenerateName = function(self, ply) -- 307
		local unit_id = math.random(1, 999) -- 308
		if unit_id < 10 then -- 309
			unit_id = "00" .. tostring(unit_id) -- 310
		elseif unit_id < 100 then -- 311
			unit_id = "0" .. tostring(unit_id) -- 312
		else -- 314
			unit_id = tostring(unit_id) -- 314
		end -- 309
		return self.first_names[math.random(1, #self.first_names)] .. " #" .. unit_id -- 315
	end, -- 307
	ShowSpare1 = open_player_menu, -- 316
	ShowSpare2 = open_action_menu, -- 317
	Reflection = "I am a part of SocioSec, The Kommission's top security force. In order to gain my freedom, I have to purchase a train ticket out of here. I must maintain the equipment and protect Kommission property, human or mechanical. I am equiped with a firearm and a baton, capable of blasting off rust or putting down a violent criminal.", -- 318
	bar_names = { -- 320
		health = "resolve" -- 320
	}, -- 319
	PlayerLoadout = function(ply) -- 321
		ply:ClearOddities() -- 322
		ply:AddOddity(ODDITY.list[math.random(#ODDITY.list)]) -- 323
		ply:ClearPersonas() -- 324
		ply:AddPersona(PERSONA.list[math.random(#PERSONA.list)]) -- 325
		if ply:HasOddity(ODDITY_SKUMBORN) then -- 326
			ply:SetModel("models/skum/player/sepsis.mdl") -- 327
		end -- 326
		for slot, val in pairs({ -- 330
			[0] = 0, -- 330
			[1] = { -- 332
				0, -- 332
				2 -- 332
			}, -- 332
			[2] = 0, -- 334
			[3] = 11, -- 336
			[4] = 0, -- 338
			[5] = 0, -- 340
			[6] = 1, -- 342
			[7] = 0, -- 344
			[8] = { -- 346
				7, -- 346
				8 -- 346
			}, -- 346
			[9] = { -- 348
				1, -- 348
				2 -- 348
			} -- 348
		}) do -- 349
			set_bodygroup(ply, slot, val) -- 328
		end -- 328
		local skins = { -- 350
			4, -- 350
			17 -- 350
		} -- 350
		ply:SetSkin(skins[math.random(1, #skins)]) -- 351
		ply:Give(sociosec_weapons[math.random(1, #sociosec_weapons)]) -- 352
		return false -- 353
	end -- 321
}) -- 259
TEAM_URCHIN = DarkRP.createJob("Urchin", { -- 356
	color = Color(255, 140, 0), -- 356
	model = { -- 357
		"models/skum/player/scurvy.mdl", -- 357
		"models/skum/player/dementia.mdl", -- 358
		"models/skum/player/leprosy.mdl", -- 359
		"models/skum/player/cirrhosis.mdl" -- 360
	}, -- 357
	description = "A Kommission-sponsored merchant.\nControl them through their money.", -- 361
	weapons = { }, -- 362
	command = "urchin", -- 363
	salary = 1, -- 364
	max = 4, -- 365
	can_sell = true, -- 366
	can_build = true, -- 367
	hasLicense = false, -- 368
	category = "Indebted Inmates", -- 369
	speech_sounds = function(ply) -- 370
		local sounds -- 371
		do -- 371
			local _exp_0 = ply:GetModel() -- 371
			if "models/skum/player/scurvy.mdl" == _exp_0 then -- 372
				do -- 373
					local _accum_0 = { } -- 373
					local _len_0 = 1 -- 373
					for i = 1, 4 do -- 373
						_accum_0[_len_0] = "cannery/vocal/speech/sepsis_vox" .. tostring(i) .. ".wav" -- 373
						_len_0 = _len_0 + 1 -- 373
					end -- 373
					sounds = _accum_0 -- 373
				end -- 373
			elseif "models/skum/player/dementia.mdl" == _exp_0 then -- 374
				do -- 375
					local _accum_0 = { } -- 375
					local _len_0 = 1 -- 375
					for i = 1, 4 do -- 375
						_accum_0[_len_0] = "cannery/vocal/speech/gruffprole_" .. tostring(i) .. ".wav" -- 375
						_len_0 = _len_0 + 1 -- 375
					end -- 375
					sounds = _accum_0 -- 375
				end -- 375
			elseif "models/skum/player/leprosy.mdl" == _exp_0 then -- 376
				do -- 377
					local _accum_0 = { } -- 377
					local _len_0 = 1 -- 377
					for i = 1, 4 do -- 377
						_accum_0[_len_0] = "cannery/vocal/speech/oldprole_" .. tostring(i) .. ".wav" -- 377
						_len_0 = _len_0 + 1 -- 377
					end -- 377
					sounds = _accum_0 -- 377
				end -- 377
			elseif "models/skum/player/cirrhosis.mdl" == _exp_0 then -- 378
				do -- 379
					local _accum_0 = { } -- 379
					local _len_0 = 1 -- 379
					for i = 1, 4 do -- 379
						_accum_0[_len_0] = "placenta/speech/prisoner" .. tostring(i) .. ".wav" -- 379
						_len_0 = _len_0 + 1 -- 379
					end -- 379
					sounds = _accum_0 -- 379
				end -- 379
			end -- 379
		end -- 379
		return sounds[math.random(1, #sounds)] -- 380
	end, -- 370
	hurt_sounds = (function() -- 381
		local _accum_0 = { } -- 381
		local _len_0 = 1 -- 381
		for i = 1, 5 do -- 381
			_accum_0[_len_0] = "placenta/pain/prole" .. tostring(i) .. ".wav" -- 381
			_len_0 = _len_0 + 1 -- 381
		end -- 381
		return _accum_0 -- 381
	end)(), -- 381
	become_sounds = { -- 382
		"kidneydagger/radio.wav" -- 382
	}, -- 382
	death_sounds = (function() -- 383
		local _accum_0 = { } -- 383
		local _len_0 = 1 -- 383
		for i = 1, 3 do -- 383
			_accum_0[_len_0] = "placenta/death/prole" .. tostring(i) .. ".wav" -- 383
			_len_0 = _len_0 + 1 -- 383
		end -- 383
		return _accum_0 -- 383
	end)(), -- 383
	crosstext = function(ply) -- 384
		local text = "Don't panic." -- 385
		local _exp_0 = lp:Team() -- 386
		if TEAM_KONVICT == _exp_0 then -- 387
			text = "A merchant? Here?" -- 388
		elseif TEAM_URCHIN == _exp_0 then -- 389
			text = "Competition or comrade?" -- 390
		elseif TEAM_SOCIOSEC == _exp_0 then -- 391
			text = "Keep them alive \nand under watch." -- 392
		elseif TEAM_SURGEON == _exp_0 then -- 393
			text = "Sells medicine \nwith no prescription." -- 394
		elseif TEAM_WARDEN == _exp_0 then -- 395
			text = "Is he selling enough?" -- 396
		elseif TEAM_GHOST == _exp_0 then -- 397
			text = "A legal thief." -- 398
		elseif TEAM_BONEHEAD == _exp_0 then -- 399
			text = "ROTTEN SOUL!" -- 400
		end -- 400
	end, -- 384
	first_names = { -- 401
		"Drebin", -- 401
		"Bubs", -- 401
		"Duke", -- 401
		"Imp", -- 401
		"Beetle", -- 401
		"Markus", -- 401
		"Toeknee", -- 401
		"Benjamin", -- 401
		"Sylki", -- 401
		"Klaude", -- 401
		"Roland", -- 401
		"Nubb", -- 401
		"Stubb", -- 401
		"Klepto", -- 401
		"Yado", -- 401
		"Georgi" -- 401
	}, -- 401
	last_names = { -- 402
		"Kindchild", -- 402
		"Versace", -- 402
		"Von Buckingham", -- 402
		"Babbage", -- 402
		"de Maistre", -- 402
		"Belluci", -- 402
		"Minetti", -- 402
		"Kroner", -- 402
		"Greenback", -- 402
		"Salvation", -- 402
		"Nickels", -- 402
		"Penny", -- 402
		"Watto", -- 402
		"Barghouti", -- 402
		"Thompson", -- 402
		"Wally", -- 402
		"Gunhause" -- 402
	}, -- 402
	special_name = "Morshu Reupee", -- 403
	special_name_chance = 1000, -- 404
	ShowSpare1 = open_player_menu, -- 405
	ShowSpare2 = open_action_menu, -- 406
	Reflection = "I am an Urchin, a Kommission sponsored merchant. In order to gain my freedom, I have to purchase a train ticket out of here. Everyone is a client and everything can be sold. The power of the free market allows me the abilites to import of goods into the prison, build equipment to produce goods, and sell items directly.", -- 407
	bar_names = { -- 409
		health = "insurance" -- 409
	}, -- 408
	PlayerLoadout = function(ply) -- 410
		ply:ClearOddities() -- 411
		local oddities -- 412
		do -- 412
			local _accum_0 = { } -- 412
			local _len_0 = 1 -- 412
			for k, v in pairs(ODDITY.list) do -- 412
				if v ~= ODDITY_ILLITERACY then -- 412
					_accum_0[_len_0] = v -- 412
					_len_0 = _len_0 + 1 -- 412
				end -- 412
			end -- 412
			oddities = _accum_0 -- 412
		end -- 412
		ply:AddOddity(ODDITY.list[math.random(#ODDITY.list)]) -- 413
		ply:ClearPersonas() -- 414
		ply:AddPersona(PERSONA.list[math.random(#PERSONA.list)]) -- 415
		if ply:HasOddity(ODDITY_SKUMBORN) then -- 416
			ply:SetModel("models/skum/player/sepsis.mdl") -- 417
		end -- 416
		for slot, val in pairs({ -- 420
			[0] = 0, -- 420
			[1] = 0, -- 422
			[2] = { -- 424
				3, -- 424
				5, -- 424
				7, -- 424
				9, -- 424
				15, -- 424
				16 -- 424
			}, -- 424
			[3] = { -- 426
				21, -- 426
				22, -- 426
				23 -- 426
			}, -- 426
			[4] = 0, -- 428
			[5] = 0, -- 430
			[6] = 0, -- 432
			[7] = 0, -- 434
			[8] = { -- 436
				0, -- 436
				2, -- 436
				3, -- 436
				4, -- 436
				5 -- 436
			}, -- 436
			[9] = 0 -- 438
		}) do -- 439
			set_bodygroup(ply, slot, val) -- 418
		end -- 418
		local skins = { -- 440
			2, -- 440
			4, -- 440
			5, -- 440
			6, -- 440
			7, -- 440
			8, -- 440
			9, -- 440
			10, -- 440
			11, -- 440
			12, -- 440
			13, -- 440
			14, -- 440
			15 -- 440
		} -- 440
		ply:SetSkin(skins[math.random(1, #skins)]) -- 441
		local money = ply:getDarkRPVar("money") or 0 -- 442
		if money < 150 then -- 443
			ply:addMoney(150 - money) -- 443
		end -- 443
		return false -- 444
	end -- 410
}) -- 355
TEAM_SURGEON = DarkRP.createJob("Surgeon", { -- 447
	color = Color(79, 150, 150), -- 447
	model = { -- 448
		"models/skum/player/scurvy.mdl", -- 448
		"models/skum/player/dementia.mdl", -- 449
		"models/skum/player/leprosy.mdl", -- 450
		"models/skum/player/cirrhosis.mdl" -- 451
	}, -- 448
	description = "You keep people alive in this prison.\nYou're still an inmate, self-preservation above all.", -- 452
	weapons = { -- 453
		"evilrp/medkit" -- 453
	}, -- 453
	command = "medic", -- 454
	salary = 1, -- 455
	max = 3, -- 456
	hasLicense = false, -- 457
	medic = true, -- 458
	category = "Indebted Inmates", -- 459
	speech_sounds = function(ply) -- 460
		local sounds -- 461
		do -- 461
			local _exp_0 = ply:GetModel() -- 461
			if "models/skum/player/scurvy.mdl" == _exp_0 then -- 462
				do -- 463
					local _accum_0 = { } -- 463
					local _len_0 = 1 -- 463
					for i = 1, 4 do -- 463
						_accum_0[_len_0] = "cannery/vocal/speech/sepsis_vox" .. tostring(i) .. ".wav" -- 463
						_len_0 = _len_0 + 1 -- 463
					end -- 463
					sounds = _accum_0 -- 463
				end -- 463
			elseif "models/skum/player/dementia.mdl" == _exp_0 then -- 464
				do -- 465
					local _accum_0 = { } -- 465
					local _len_0 = 1 -- 465
					for i = 1, 4 do -- 465
						_accum_0[_len_0] = "cannery/vocal/speech/gruffprole_" .. tostring(i) .. ".wav" -- 465
						_len_0 = _len_0 + 1 -- 465
					end -- 465
					sounds = _accum_0 -- 465
				end -- 465
			elseif "models/skum/player/leprosy.mdl" == _exp_0 then -- 466
				do -- 467
					local _accum_0 = { } -- 467
					local _len_0 = 1 -- 467
					for i = 1, 4 do -- 467
						_accum_0[_len_0] = "cannery/vocal/speech/oldprole_" .. tostring(i) .. ".wav" -- 467
						_len_0 = _len_0 + 1 -- 467
					end -- 467
					sounds = _accum_0 -- 467
				end -- 467
			elseif "models/skum/player/cirrhosis.mdl" == _exp_0 then -- 468
				do -- 469
					local _accum_0 = { } -- 469
					local _len_0 = 1 -- 469
					for i = 1, 4 do -- 469
						_accum_0[_len_0] = "placenta/speech/prisoner" .. tostring(i) .. ".wav" -- 469
						_len_0 = _len_0 + 1 -- 469
					end -- 469
					sounds = _accum_0 -- 469
				end -- 469
			end -- 469
		end -- 469
		return sounds[math.random(1, #sounds)] -- 470
	end, -- 460
	hurt_sounds = (function() -- 471
		local _accum_0 = { } -- 471
		local _len_0 = 1 -- 471
		for i = 1, 4 do -- 471
			_accum_0[_len_0] = "placenta/pain/sanitar" .. tostring(i) .. ".wav" -- 471
			_len_0 = _len_0 + 1 -- 471
		end -- 471
		return _accum_0 -- 471
	end)(), -- 471
	become_sounds = { -- 472
		"items/suitchargeok1.wav" -- 472
	}, -- 472
	death_sounds = (function() -- 473
		local _accum_0 = { } -- 473
		local _len_0 = 1 -- 473
		for i = 1, 3 do -- 473
			_accum_0[_len_0] = "placenta/death/prole" .. tostring(i) .. ".wav" -- 473
			_len_0 = _len_0 + 1 -- 473
		end -- 473
		return _accum_0 -- 473
	end)(), -- 473
	crosstext = function(ply) -- 474
		local text = "Don't panic." -- 475
		do -- 476
			local _exp_0 = lp:Team() -- 476
			if TEAM_KONVICT == _exp_0 then -- 477
				text = "Why are you even here?" -- 478
			elseif TEAM_URCHIN == _exp_0 then -- 479
				text = "Has to sell their blood \nand body to live." -- 480
			elseif TEAM_SOCIOSEC == _exp_0 then -- 481
				text = "Better remember\nwho lets them live." -- 482
			elseif TEAM_SURGEON == _exp_0 then -- 483
				text = "Something to\nbe happy about." -- 484
			elseif TEAM_WARDEN == _exp_0 then -- 485
				text = "What a strange,\nselfless thing." -- 486
			elseif TEAM_GHOST == _exp_0 then -- 487
				text = "A respectable mortal." -- 488
			elseif TEAM_BONEHEAD == _exp_0 then -- 489
				text = "CONFUSING." -- 490
			end -- 490
		end -- 490
		return { -- 491
			text = text, -- 491
			font = "Spleen_Label_Small" -- 491
		}, true -- 491
	end, -- 474
	first_names = { -- 492
		"Dissector", -- 492
		"Retractor", -- 492
		"Suture", -- 492
		"Femur", -- 492
		"Cystic", -- 492
		"Rasp", -- 492
		"Ferrum", -- 492
		"Fascia", -- 492
		"Marrow", -- 492
		"Lienis", -- 492
		"Aorta", -- 492
		"Tunica", -- 492
		"Maxilla", -- 492
		"Sacrum", -- 492
		"Leach" -- 492
	}, -- 492
	last_names = { -- 493
		"Forceps", -- 493
		"Scalpel", -- 493
		"Curette", -- 493
		"Rongeur", -- 493
		"Trocar", -- 493
		"Prizmik", -- 493
		"Vintchenzo", -- 493
		"Hemostat", -- 493
		"Mutatis", -- 493
		"Caro", -- 493
		"Cadaver", -- 493
		"Sanguis", -- 493
		"Sinclaire", -- 493
		"Viscera", -- 493
		"Jugular", -- 493
		"Clavius" -- 493
	}, -- 493
	special_name = "Corpseman", -- 494
	special_name_chance = 1000, -- 495
	ShowSpare1 = open_player_menu, -- 496
	ShowSpare2 = open_action_menu, -- 497
	Reflection = "I am a Surgeon. In order to gain my freedom, I have to purchase a train ticket out of here. I must give my blood to protect the inhabitants of the prison by using my L.R.D. and filling the autostitchers. I'm still a Konvict, but those above me respect my kind more.", -- 498
	bar_names = { -- 500
		health = "Bio-reserves" -- 500
	}, -- 499
	PlayerLoadout = function(ply) -- 501
		ply:ClearOddities() -- 502
		ply:AddOddity(ODDITY.list[math.random(#ODDITY.list)]) -- 503
		ply:ClearPersonas() -- 504
		ply:AddPersona(PERSONA.list[math.random(#PERSONA.list)]) -- 505
		if ply:HasOddity(ODDITY_SKUMBORN) then -- 506
			ply:SetModel("models/skum/player/sepsis.mdl") -- 507
		end -- 506
		ply:SetSkin(19) -- 508
		for slot, val in pairs({ -- 511
			[0] = 0, -- 511
			[1] = 0, -- 513
			[2] = 0, -- 515
			[3] = 0, -- 517
			[4] = 0, -- 519
			[5] = { -- 521
				0, -- 521
				2, -- 521
				3, -- 521
				4 -- 521
			}, -- 521
			[6] = 0, -- 523
			[7] = 0, -- 525
			[8] = { -- 527
				0, -- 527
				5 -- 527
			}, -- 527
			[9] = { -- 529
				0, -- 529
				1 -- 529
			} -- 529
		}) do -- 530
			set_bodygroup(ply, slot, val) -- 509
		end -- 509
		return false -- 531
	end -- 501
}) -- 446
TEAM_WARDEN = DarkRP.createJob("Warden", { -- 534
	color = Color(150, 20, 20), -- 534
	model = { -- 535
		"models/skum/player/scurvy.mdl", -- 535
		"models/skum/player/dementia.mdl", -- 536
		"models/skum/player/leprosy.mdl", -- 537
		"models/skum/player/cirrhosis.mdl" -- 538
	}, -- 535
	description = "Rule with an iron fist.", -- 539
	command = "Warden", -- 540
	salary = 1, -- 541
	weapons = { -- 542
		"evilrp_weapon/novoluger" -- 542
	}, -- 542
	max = 1, -- 543
	weapons = { }, -- 544
	hasLicense = true, -- 545
	mayor = true, -- 546
	category = "Bureaukracy", -- 547
	speech_sounds = (function() -- 548
		local _accum_0 = { } -- 548
		local _len_0 = 1 -- 548
		for i = 1, 15 do -- 548
			_accum_0[_len_0] = "placenta/speech/chatter" .. tostring(i) .. ".ogg" -- 548
			_len_0 = _len_0 + 1 -- 548
		end -- 548
		return _accum_0 -- 548
	end)(), -- 548
	become_sounds = { -- 549
		"kidneydagger/broadcast1.wav" -- 549
	}, -- 549
	crosstext = function(ply) -- 550
		local text = "Don't panic." -- 551
		do -- 552
			local _exp_0 = lp:Team() -- 552
			if TEAM_KONVICT == _exp_0 then -- 553
				text = "Listen carefully." -- 554
			elseif TEAM_SOCIOSEC == _exp_0 then -- 555
				text = "Hail, hail!" -- 556
			elseif TEAM_SURGEON == _exp_0 then -- 557
				text = "Is he feeling okay?" -- 558
			elseif TEAM_WARDEN == _exp_0 then -- 559
				text = "Our strength\nshall prevail." -- 560
			elseif TEAM_GHOST == _exp_0 then -- 561
				text = "So full of lies." -- 562
			elseif TEAM_BONEHEAD == _exp_0 then -- 563
				text = "THERE HE IS!!" -- 564
			end -- 564
		end -- 564
		return { -- 565
			text = text, -- 565
			font = "Spleen_Label_Small" -- 565
		}, true -- 565
	end, -- 550
	first_names = ("Kommandant"), -- 566
	special_name = "Kamdonot", -- 567
	special_name_chance = 1000, -- 568
	ShowSpare1 = open_player_menu, -- 569
	ShowSpare2 = open_action_menu, -- 570
	bar_names = { -- 572
		health = "PRIDE" -- 572
	}, -- 571
	PlayerLoadout = function(ply) -- 573
		ply:ClearOddities() -- 574
		local oddities -- 575
		do -- 575
			local _accum_0 = { } -- 575
			local _len_0 = 1 -- 575
			for k, v in pairs(ODDITY.list) do -- 575
				if v ~= ODDITY_ILLITERACY then -- 575
					_accum_0[_len_0] = v -- 575
					_len_0 = _len_0 + 1 -- 575
				end -- 575
			end -- 575
			oddities = _accum_0 -- 575
		end -- 575
		ply:AddOddity(oddities[math.random(#oddities)]) -- 576
		for slot, val in pairs({ -- 579
			[0] = 0, -- 579
			[1] = 3, -- 581
			[2] = 21, -- 583
			[3] = 16, -- 585
			[4] = 0, -- 587
			[5] = 0, -- 589
			[6] = 8, -- 591
			[7] = 0, -- 593
			[8] = 0, -- 595
			[9] = 2 -- 597
		}) do -- 598
			set_bodygroup(ply, slot, val) -- 577
		end -- 577
		ply:SetNWInt("evilrp_gasmask", 4) -- 599
		ply:Give("evilrp_weapon/novoluger") -- 600
		return false -- 601
	end -- 573
}) -- 533
GAMEMODE.CivilProtection = { -- 604
	[TEAM_SOCIOSEC] = true, -- 604
	[TEAM_WARDEN] = true -- 605
} -- 603
GAMEMODE.DefaultTeam = TEAM_GHOST -- 607
