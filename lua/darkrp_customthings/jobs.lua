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
	ColorMod = function(ply) -- 81
		local abs, cos, sin = math.abs, math.cos, math.sin -- 82
		local ct = CurTime() -- 83
		local tab = { -- 85
			["$pp_colour_addr"] = 0, -- 85
			["$pp_colour_addg"] = 0, -- 86
			["$pp_colour_addb"] = 0, -- 87
			["$pp_colour_brightness"] = 0 + (-0.01 * cos(ct)), -- 88
			["$pp_colour_contrast"] = 0.6 + (abs(sin(ct * 0.166)) * 0.5), -- 89
			["$pp_colour_colour"] = 0, -- 90
			["$pp_colour_mulr"] = 0 + abs(sin(ct * 0.789)), -- 91
			["$pp_colour_mulg"] = 0, -- 92
			["$pp_colour_mulb"] = 0 -- 93
		} -- 84
		return tab -- 94
	end -- 81
}) -- 35
do -- 96
	local _class_0 -- 96
	local _parent_0 = SOUND -- 96
	local _base_0 = { -- 96
		sound = "placenta/bonehead_aggrod4.wav", -- 98
		pitch = { -- 98
			200, -- 98
			250 -- 98
		} -- 96
	} -- 96
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 98
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 96
			_base_0[_key_0] = _val_0 -- 96
		end -- 96
	end -- 98
	if _base_0.__index == nil then -- 96
		_base_0.__index = _base_0 -- 96
	end -- 98
	setmetatable(_base_0, _parent_0.__base) -- 96
	_class_0 = setmetatable({ -- 96
		__init = function(self, ...) -- 96
			return _class_0.__parent.__init(self, ...) -- 96
		end, -- 96
		__base = _base_0, -- 96
		__name = "SpeechBonehead", -- 96
		__parent = _parent_0 -- 96
	}, { -- 96
		__index = function(cls, name) -- 96
			local val = rawget(_base_0, name) -- 96
			if val == nil then -- 96
				local parent = rawget(cls, "__parent") -- 96
				if parent then -- 96
					return parent[name] -- 96
				end -- 96
			else -- 96
				return val -- 96
			end -- 96
		end, -- 96
		__call = function(cls, ...) -- 96
			local _self_0 = setmetatable({ }, _base_0) -- 96
			cls.__init(_self_0, ...) -- 96
			return _self_0 -- 96
		end -- 96
	}) -- 96
	_base_0.__class = _class_0 -- 96
	if _parent_0.__inherited then -- 96
		_parent_0.__inherited(_parent_0, _class_0) -- 96
	end -- 96
	SpeechBonehead = _class_0 -- 96
end -- 98
TEAM_BONEHEAD = DarkRP.createJob("Accident", { -- 101
	color = Color(150, 150, 150), -- 101
	model = "models/Zombie/Fast.mdl", -- 102
	description = "Oops.", -- 103
	instant_respawn = true, -- 104
	command = "bonehead", -- 105
	salary = 1, -- 106
	max = 0, -- 107
	speech_sounds = "SpeechBonehead", -- 108
	hurt_sounds = (function() -- 109
		local _accum_0 = { } -- 109
		local _len_0 = 1 -- 109
		for i = 1, 6 do -- 109
			_accum_0[_len_0] = "npc/zombie/zombie_pain" .. tostring(i) .. ".wav" -- 109
			_len_0 = _len_0 + 1 -- 109
		end -- 109
		return _accum_0 -- 109
	end)(), -- 109
	become_sounds = (function() -- 110
		local _accum_0 = { } -- 110
		local _len_0 = 1 -- 110
		for i = 1, 14 do -- 110
			_accum_0[_len_0] = "npc/zombie/zombie_voice_" .. tostring(i) .. ".wav" -- 110
			_len_0 = _len_0 + 1 -- 110
		end -- 110
		return _accum_0 -- 110
	end)(), -- 110
	crosstext = function(ply) -- 111
		local text = "Don't panic." -- 112
		do -- 113
			local _exp_0 = lp:Team() -- 113
			if TEAM_KONVICT == _exp_0 then -- 114
				text = "FUCK! HELP ME!" -- 115
			elseif TEAM_SOCIOSEC == _exp_0 then -- 116
				text = "Oops, not again." -- 117
			elseif TEAM_SURGEON == _exp_0 then -- 118
				text = "How am I supposed to fix... this?" -- 119
			elseif TEAM_WARDEN == _exp_0 then -- 120
				text = "Ha. It happened again." -- 121
			elseif TEAM_GHOST == _exp_0 then -- 122
				text = "Lookin' good." -- 123
			elseif TEAM_BONEHEAD == _exp_0 then -- 124
				text = "THERE'S ANOTHER ONE." -- 125
			end -- 125
		end -- 125
		return { -- 126
			text = text, -- 126
			font = "Spleen_Label_Small" -- 126
		}, false -- 126
	end, -- 111
	first_names = { -- 127
		"The" -- 127
	}, -- 127
	last_names = { -- 128
		"Accident" -- 128
	}, -- 128
	no_needs = true, -- 129
	hint = "You are a truly pissed off zombie. Go get 'em!", -- 130
	bar_names = { -- 132
		health = "WILLPOWER" -- 132
	}, -- 131
	bar_colors = { -- 134
		health = Color(200, 0, 0) -- 134
	}, -- 133
	RenderScreenspaceEffects = function(ply) -- 135
		local ct = CurTime() -- 136
		DrawMotionBlur(0.25, 0.2, 0.3) -- 137
		return DrawSharpen(1 * math.sin(ct), 2 * math.random(0.8, 1.2)) -- 138
	end, -- 135
	ColorMod = function(ply) -- 139
		local abs, cos, sin = math.abs, math.cos, math.sin -- 140
		local ct = CurTime() -- 141
		local tab = { -- 143
			["$pp_colour_addr"] = 0.1, -- 143
			["$pp_colour_addg"] = 0, -- 144
			["$pp_colour_addb"] = 0, -- 145
			["$pp_colour_brightness"] = 0 + (-0.01 * cos(ct)), -- 146
			["$pp_colour_contrast"] = 1.6 + (abs(sin(ct * 0.166)) * 0.5), -- 147
			["$pp_colour_colour"] = 0, -- 148
			["$pp_colour_mulr"] = 0 + abs(sin(ct * 0.789)), -- 149
			["$pp_colour_mulg"] = 0, -- 150
			["$pp_colour_mulb"] = 0 -- 151
		} -- 142
		return tab -- 152
	end, -- 139
	ShowSpare1 = function() -- 153
		if CLIENT then -- 154
			return GAMEMODE:Frighten() -- 155
		end -- 154
	end, -- 153
	ShowSpare2 = function() -- 156
		if CLIENT then -- 157
			return GAMEMODE:Frighten() -- 158
		end -- 157
	end, -- 156
	PlayerLoadout = function(ply) -- 159
		ply:SetNWInt("evilrp_gasmask", 0) -- 160
		ply:Give("evilrp_melee/hands/boneclaws") -- 161
		return true -- 162
	end, -- 159
	HandleRagdoll = function(rag, ply) -- 163
		return rag:SetNWInt("decomp_stage", DSTAGE_BONES) -- 164
	end -- 163
}) -- 100
TEAM_KONVICT = DarkRP.createJob("Konvict", { -- 167
	color = Color(20, 150, 20), -- 167
	model = { -- 168
		"models/skum/player/scurvy.mdl", -- 168
		"models/skum/player/dementia.mdl", -- 169
		"models/skum/player/leprosy.mdl", -- 170
		"models/skum/player/cirrhosis.mdl" -- 171
	}, -- 168
	description = "Common inmate.\nThe citizens of the station.", -- 172
	weapons = { }, -- 173
	command = "konvict", -- 174
	salary = 1, -- 175
	max = 0, -- 176
	hasLicense = false, -- 177
	candemote = false, -- 178
	category = "Indebted Inmates", -- 179
	speech_sounds = function(ply) -- 180
		local sounds -- 181
		do -- 181
			local _exp_0 = ply:GetModel() -- 181
			if "models/skum/player/scurvy.mdl" == _exp_0 then -- 182
				do -- 183
					local _accum_0 = { } -- 183
					local _len_0 = 1 -- 183
					for i = 1, 4 do -- 183
						_accum_0[_len_0] = "cannery/vocal/speech/sepsis_vox" .. tostring(i) .. ".wav" -- 183
						_len_0 = _len_0 + 1 -- 183
					end -- 183
					sounds = _accum_0 -- 183
				end -- 183
			elseif "models/skum/player/dementia.mdl" == _exp_0 then -- 184
				do -- 185
					local _accum_0 = { } -- 185
					local _len_0 = 1 -- 185
					for i = 1, 4 do -- 185
						_accum_0[_len_0] = "cannery/vocal/speech/gruffprole_" .. tostring(i) .. ".wav" -- 185
						_len_0 = _len_0 + 1 -- 185
					end -- 185
					sounds = _accum_0 -- 185
				end -- 185
			elseif "models/skum/player/leprosy.mdl" == _exp_0 then -- 186
				do -- 187
					local _accum_0 = { } -- 187
					local _len_0 = 1 -- 187
					for i = 1, 4 do -- 187
						_accum_0[_len_0] = "cannery/vocal/speech/oldprole_" .. tostring(i) .. ".wav" -- 187
						_len_0 = _len_0 + 1 -- 187
					end -- 187
					sounds = _accum_0 -- 187
				end -- 187
			elseif "models/skum/player/cirrhosis.mdl" == _exp_0 then -- 188
				do -- 189
					local _accum_0 = { } -- 189
					local _len_0 = 1 -- 189
					for i = 1, 4 do -- 189
						_accum_0[_len_0] = "placenta/speech/prisoner" .. tostring(i) .. ".wav" -- 189
						_len_0 = _len_0 + 1 -- 189
					end -- 189
					sounds = _accum_0 -- 189
				end -- 189
			end -- 190
		end -- 190
		return sounds[math.random(1, #sounds)] -- 191
	end, -- 180
	hurt_sounds = (function() -- 192
		local _accum_0 = { } -- 192
		local _len_0 = 1 -- 192
		for i = 1, 5 do -- 192
			_accum_0[_len_0] = "placenta/pain/prole" .. tostring(i) .. ".wav" -- 192
			_len_0 = _len_0 + 1 -- 192
		end -- 192
		return _accum_0 -- 192
	end)(), -- 192
	become_sounds = (function() -- 193
		local _accum_0 = { } -- 193
		local _len_0 = 1 -- 193
		for i = 1, 3 do -- 193
			_accum_0[_len_0] = "npc/zombie/zombie_alert" .. tostring(i) .. ".wav" -- 193
			_len_0 = _len_0 + 1 -- 193
		end -- 193
		return _accum_0 -- 193
	end)(), -- 193
	death_sounds = (function() -- 194
		local _accum_0 = { } -- 194
		local _len_0 = 1 -- 194
		for i = 1, 3 do -- 194
			_accum_0[_len_0] = "placenta/death/prole" .. tostring(i) .. ".wav" -- 194
			_len_0 = _len_0 + 1 -- 194
		end -- 194
		return _accum_0 -- 194
	end)(), -- 194
	crosstext = function(ply) -- 195
		local text = "Don't panic." -- 196
		do -- 197
			local _exp_0 = lp:Team() -- 197
			if TEAM_KONVICT == _exp_0 then -- 198
				text = "United in labor?" -- 199
			elseif TEAM_SOCIOSEC == _exp_0 then -- 200
				text = "Keep the fear\nin their hearts." -- 201
			elseif TEAM_SURGEON == _exp_0 then -- 202
				text = "United in konviction?" -- 203
			elseif TEAM_WARDEN == _exp_0 then -- 204
				text = "Is he working hard enough?" -- 205
			elseif TEAM_GHOST == _exp_0 then -- 206
				text = "Sad, but funny." -- 207
			elseif TEAM_BONEHEAD == _exp_0 then -- 208
				text = "SKIN...!" -- 209
			end -- 209
		end -- 209
		return { -- 210
			text = text, -- 210
			font = "Spleen_Label_Small" -- 210
		}, false -- 210
	end, -- 195
	first_names = { -- 211
		"Karcass", -- 211
		"Daimler", -- 211
		"Hammer", -- 211
		"Clay", -- 211
		"Coker", -- 211
		"Cutter", -- 211
		"Scrapper", -- 211
		"Glover", -- 211
		"Butcher", -- 211
		"Brick", -- 211
		"Mortar", -- 211
		"Slab", -- 211
		"Rebar", -- 211
		"Rotor", -- 211
		"Morphine", -- 211
		"Orphan", -- 211
		"Retch", -- 211
		"Prybar", -- 211
		"Heckler", -- 211
		"Meter", -- 211
		"Driver", -- 211
		"Strabag", -- 211
		"Crusher", -- 211
		"Rolf", -- 211
		"Dozer", -- 211
		"Ratchet", -- 211
		"Plier", -- 211
		"Loader", -- 211
		"Miller", -- 211
		"Welder", -- 211
		"Striker", -- 211
		"Grinder", -- 211
		"Crash", -- 211
		"Squibs", -- 211
		"Butch", -- 211
		"Guy", -- 211
		"Kyler", -- 211
		"Clark", -- 211
		"Eisen", -- 211
		"Elsen", -- 211
		"Stoker", -- 211
		"Twakky", -- 211
		"Chip", -- 211
		"Rick", -- 211
		"Klack", -- 211
		"Axel", -- 211
		"Greasy", -- 211
		"Sin", -- 211
		"Korb" -- 211
	}, -- 211
	last_names = { -- 212
		"Dynamite", -- 212
		"Sledge", -- 212
		"Stamp", -- 212
		"Morgue", -- 212
		"Graves", -- 212
		"Drone", -- 212
		"Drill", -- 212
		"Chain", -- 212
		"Forge", -- 212
		"Benzo", -- 212
		"Oxide", -- 212
		"Memantine", -- 212
		"Dextrom", -- 212
		"Datura", -- 212
		"Beatnik", -- 212
		"Dasa", -- 212
		"Dragline", -- 212
		"Jack", -- 212
		"Pan", -- 212
		"Pumice", -- 212
		"Groovelock", -- 212
		"Mallet", -- 212
		"Wright", -- 212
		"Timbrend", -- 212
		"Peat", -- 212
		"Typhus", -- 212
		"Mumps", -- 212
		"Diligent", -- 212
		"Hexogen", -- 212
		"Semtex", -- 212
		"Pentolite", -- 212
		"Torpex", -- 212
		"Guncotton", -- 212
		"Serf", -- 212
		"Pilot", -- 212
		"Hackbone", -- 212
		"Hacksalt", -- 212
		"Hackstone", -- 212
		"Lunchman", -- 212
		"Toolman", -- 212
		"Pitman", -- 212
		"Steele", -- 212
		"Swanton", -- 212
		"Deathtrap", -- 212
		"Faelyure", -- 212
		"Mud", -- 212
		"Sludge", -- 212
		"Greese", -- 212
		"Eyeshine", -- 212
		"Vi Cera", -- 212
		"Leech", -- 212
		"Torson", -- 212
		"Grusom", -- 212
		"Corpsington", -- 212
		"Cadaverelli" -- 212
	}, -- 212
	special_name = "Meatwad", -- 213
	special_name_chance = 1000, -- 214
	ShowSpare1 = open_player_menu, -- 215
	ShowSpare2 = open_action_menu, -- 216
	PlayerLoadout = function(ply) -- 217
		ply:ClearOddities() -- 218
		ply:AddOddity(ODDITY.list[math.random(#ODDITY.list)]) -- 219
		ply:ClearPersonas() -- 220
		ply:AddPersona(PERSONA.list[math.random(#PERSONA.list)]) -- 221
		if ply:HasOddity(ODDITY_SKUMBORN) then -- 222
			ply:SetModel("models/skum/player/sepsis.mdl") -- 223
		end -- 222
		for slot, val in pairs({ -- 226
			[0] = 0, -- 226
			[1] = 0, -- 228
			[2] = 0, -- 230
			[3] = { -- 232
				0, -- 232
				2, -- 232
				6, -- 232
				9 -- 232
			}, -- 232
			[4] = 0, -- 234
			[5] = 0, -- 236
			[6] = 0, -- 238
			[7] = 0, -- 240
			[8] = { -- 242
				0, -- 242
				1, -- 242
				2, -- 242
				3, -- 242
				4, -- 242
				5 -- 242
			}, -- 242
			[9] = 0 -- 244
		}) do -- 245
			set_bodygroup(ply, slot, val) -- 224
		end -- 224
		local skins = { -- 246
			1, -- 246
			2, -- 246
			3, -- 246
			5, -- 246
			6, -- 246
			7, -- 246
			8, -- 246
			9, -- 246
			10 -- 246
		} -- 246
		ply:SetSkin(skins[math.random(1, #skins)]) -- 247
		return false -- 248
	end -- 217
}) -- 166
TEAM_SOCIOSEC = DarkRP.createJob("SocioSec", { -- 251
	color = Color(25, 170, 0), -- 251
	model = { -- 252
		"models/skum/player/scurvy.mdl", -- 252
		"models/skum/player/dementia.mdl", -- 253
		"models/skum/player/leprosy.mdl", -- 254
		"models/skum/player/cirrhosis.mdl" -- 255
	}, -- 252
	description = "The Kommission's security.\nPrevents social disorder,\ncompany property is above life.", -- 256
	weapons = { -- 257
		"simple_hl2_stunstick", -- 257
		"door_ram" -- 257
	}, -- 257
	command = "ss", -- 258
	salary = 1, -- 259
	max = 6, -- 260
	hasLicense = true, -- 261
	ammo = { -- 263
		pistol = 24 -- 263
	}, -- 262
	category = "Kommission", -- 264
	speech_sounds = function(ply) -- 265
		local sounds -- 266
		do -- 266
			local _exp_0 = ply:GetModel() -- 266
			if "models/skum/player/scurvy.mdl" == _exp_0 then -- 267
				do -- 268
					local _accum_0 = { } -- 268
					local _len_0 = 1 -- 268
					for i = 1, 4 do -- 268
						_accum_0[_len_0] = "cannery/vocal/speech/sepsis_vox" .. tostring(i) .. ".wav" -- 268
						_len_0 = _len_0 + 1 -- 268
					end -- 268
					sounds = _accum_0 -- 268
				end -- 268
			elseif "models/skum/player/dementia.mdl" == _exp_0 then -- 269
				do -- 270
					local _accum_0 = { } -- 270
					local _len_0 = 1 -- 270
					for i = 1, 4 do -- 270
						_accum_0[_len_0] = "cannery/vocal/speech/gruffprole_" .. tostring(i) .. ".wav" -- 270
						_len_0 = _len_0 + 1 -- 270
					end -- 270
					sounds = _accum_0 -- 270
				end -- 270
			elseif "models/skum/player/leprosy.mdl" == _exp_0 then -- 271
				do -- 272
					local _accum_0 = { } -- 272
					local _len_0 = 1 -- 272
					for i = 1, 4 do -- 272
						_accum_0[_len_0] = "cannery/vocal/speech/oldprole_" .. tostring(i) .. ".wav" -- 272
						_len_0 = _len_0 + 1 -- 272
					end -- 272
					sounds = _accum_0 -- 272
				end -- 272
			elseif "models/skum/player/cirrhosis.mdl" == _exp_0 then -- 273
				do -- 274
					local _accum_0 = { } -- 274
					local _len_0 = 1 -- 274
					for i = 1, 4 do -- 274
						_accum_0[_len_0] = "placenta/speech/prisoner" .. tostring(i) .. ".wav" -- 274
						_len_0 = _len_0 + 1 -- 274
					end -- 274
					sounds = _accum_0 -- 274
				end -- 274
			end -- 274
		end -- 274
		return sounds[math.random(1, #sounds)] -- 275
	end, -- 265
	hurt_sounds = (function() -- 276
		local _accum_0 = { } -- 276
		local _len_0 = 1 -- 276
		for i = 1, 4 do -- 276
			_accum_0[_len_0] = "placenta/pain/sanitar" .. tostring(i) .. ".wav" -- 276
			_len_0 = _len_0 + 1 -- 276
		end -- 276
		return _accum_0 -- 276
	end)(), -- 276
	become_sounds = (function() -- 277
		local _accum_0 = { } -- 277
		local _len_0 = 1 -- 277
		for i = 1, 15 do -- 277
			_accum_0[_len_0] = "ambient/levels/prison/radio_random" .. tostring(i) .. ".wav" -- 277
			_len_0 = _len_0 + 1 -- 277
		end -- 277
		return _accum_0 -- 277
	end)(), -- 277
	crosstext = function(ply) -- 278
		local text = "Don't panic." -- 279
		do -- 280
			local _exp_0 = lp:Team() -- 280
			if TEAM_KONVICT == _exp_0 then -- 281
				text = "The Cell is here." -- 282
			elseif TEAM_SOCIOSEC == _exp_0 then -- 283
				text = "One of my only\n friends here." -- 284
			elseif TEAM_SURGEON == _exp_0 then -- 285
				text = "Beware of the PIGS." -- 286
			elseif TEAM_WARDEN == _exp_0 then -- 287
				text = "A tentacle of mine." -- 288
			elseif TEAM_GHOST == _exp_0 then -- 289
				text = "Evil, stupid,\n maybe both." -- 290
			elseif TEAM_BONEHEAD == _exp_0 then -- 291
				text = "DANGER." -- 292
			end -- 292
		end -- 292
		return { -- 293
			text = text, -- 293
			font = "Spleen_Label_Small" -- 293
		}, true -- 293
	end, -- 278
	first_names = { -- 294
		"Cleaner", -- 294
		"Janitor", -- 294
		"Officer", -- 294
		"Sanitator", -- 294
		"Purifier", -- 294
		"Filter", -- 294
		"Operator", -- 294
		"Enforcer", -- 294
		"Disinfectant", -- 294
		"Antiseptic", -- 294
		"Cleanser", -- 294
		"Sentry", -- 294
		"Scrub" -- 294
	}, -- 294
	arms_model = "models/weapons/c_arms_refugee.mdl", -- 295
	GenerateName = function(self, ply) -- 296
		local unit_id = math.random(1, 999) -- 297
		if unit_id < 10 then -- 298
			unit_id = "00" .. tostring(unit_id) -- 299
		elseif unit_id < 100 then -- 300
			unit_id = "0" .. tostring(unit_id) -- 301
		else -- 303
			unit_id = tostring(unit_id) -- 303
		end -- 298
		return self.first_names[math.random(1, #self.first_names)] .. " #" .. unit_id -- 304
	end, -- 296
	ShowSpare1 = open_player_menu, -- 305
	ShowSpare2 = open_action_menu, -- 306
	bar_names = { -- 308
		health = "resolve" -- 308
	}, -- 307
	PlayerLoadout = function(ply) -- 309
		ply:ClearOddities() -- 310
		ply:AddOddity(ODDITY.list[math.random(#ODDITY.list)]) -- 311
		ply:ClearPersonas() -- 312
		ply:AddPersona(PERSONA.list[math.random(#PERSONA.list)]) -- 313
		if ply:HasOddity(ODDITY_SKUMBORN) then -- 314
			ply:SetModel("models/skum/player/sepsis.mdl") -- 315
		end -- 314
		for slot, val in pairs({ -- 318
			[0] = 0, -- 318
			[1] = { -- 320
				0, -- 320
				2 -- 320
			}, -- 320
			[2] = 0, -- 322
			[3] = 11, -- 324
			[4] = 0, -- 326
			[5] = 0, -- 328
			[6] = 1, -- 330
			[7] = 0, -- 332
			[8] = { -- 334
				7, -- 334
				8 -- 334
			}, -- 334
			[9] = { -- 336
				1, -- 336
				2 -- 336
			} -- 336
		}) do -- 337
			set_bodygroup(ply, slot, val) -- 316
		end -- 316
		local skins = { -- 338
			4, -- 338
			17 -- 338
		} -- 338
		ply:SetSkin(skins[math.random(1, #skins)]) -- 339
		ply:Give(sociosec_weapons[math.random(1, #sociosec_weapons)]) -- 340
		return false -- 341
	end -- 309
}) -- 250
TEAM_URCHIN = DarkRP.createJob("Urchin", { -- 344
	color = Color(255, 140, 0), -- 344
	model = { -- 345
		"models/skum/player/scurvy.mdl", -- 345
		"models/skum/player/dementia.mdl", -- 346
		"models/skum/player/leprosy.mdl", -- 347
		"models/skum/player/cirrhosis.mdl" -- 348
	}, -- 345
	description = "A Kommission-sponsored merchant.\nControl them through their money.", -- 349
	weapons = { }, -- 350
	command = "urchin", -- 351
	salary = 1, -- 352
	max = 4, -- 353
	can_sell = true, -- 354
	can_build = true, -- 355
	hasLicense = false, -- 356
	category = "Indebted Inmates", -- 357
	speech_sounds = function(ply) -- 358
		local sounds -- 359
		do -- 359
			local _exp_0 = ply:GetModel() -- 359
			if "models/skum/player/scurvy.mdl" == _exp_0 then -- 360
				do -- 361
					local _accum_0 = { } -- 361
					local _len_0 = 1 -- 361
					for i = 1, 4 do -- 361
						_accum_0[_len_0] = "cannery/vocal/speech/sepsis_vox" .. tostring(i) .. ".wav" -- 361
						_len_0 = _len_0 + 1 -- 361
					end -- 361
					sounds = _accum_0 -- 361
				end -- 361
			elseif "models/skum/player/dementia.mdl" == _exp_0 then -- 362
				do -- 363
					local _accum_0 = { } -- 363
					local _len_0 = 1 -- 363
					for i = 1, 4 do -- 363
						_accum_0[_len_0] = "cannery/vocal/speech/gruffprole_" .. tostring(i) .. ".wav" -- 363
						_len_0 = _len_0 + 1 -- 363
					end -- 363
					sounds = _accum_0 -- 363
				end -- 363
			elseif "models/skum/player/leprosy.mdl" == _exp_0 then -- 364
				do -- 365
					local _accum_0 = { } -- 365
					local _len_0 = 1 -- 365
					for i = 1, 4 do -- 365
						_accum_0[_len_0] = "cannery/vocal/speech/oldprole_" .. tostring(i) .. ".wav" -- 365
						_len_0 = _len_0 + 1 -- 365
					end -- 365
					sounds = _accum_0 -- 365
				end -- 365
			elseif "models/skum/player/cirrhosis.mdl" == _exp_0 then -- 366
				do -- 367
					local _accum_0 = { } -- 367
					local _len_0 = 1 -- 367
					for i = 1, 4 do -- 367
						_accum_0[_len_0] = "placenta/speech/prisoner" .. tostring(i) .. ".wav" -- 367
						_len_0 = _len_0 + 1 -- 367
					end -- 367
					sounds = _accum_0 -- 367
				end -- 367
			end -- 367
		end -- 367
		return sounds[math.random(1, #sounds)] -- 368
	end, -- 358
	hurt_sounds = (function() -- 369
		local _accum_0 = { } -- 369
		local _len_0 = 1 -- 369
		for i = 1, 5 do -- 369
			_accum_0[_len_0] = "placenta/pain/prole" .. tostring(i) .. ".wav" -- 369
			_len_0 = _len_0 + 1 -- 369
		end -- 369
		return _accum_0 -- 369
	end)(), -- 369
	become_sounds = { -- 370
		"kidneydagger/radio.wav" -- 370
	}, -- 370
	death_sounds = (function() -- 371
		local _accum_0 = { } -- 371
		local _len_0 = 1 -- 371
		for i = 1, 3 do -- 371
			_accum_0[_len_0] = "placenta/death/prole" .. tostring(i) .. ".wav" -- 371
			_len_0 = _len_0 + 1 -- 371
		end -- 371
		return _accum_0 -- 371
	end)(), -- 371
	first_names = { -- 372
		"Kanan", -- 372
		"Merce", -- 372
		"Ameel", -- 372
		"Otis", -- 372
		"Cedric", -- 372
		"Edwin", -- 372
		"Floy", -- 372
		"Benjamin", -- 372
		"Fortune", -- 372
		"William", -- 372
		"Thomas", -- 372
		"Dean", -- 372
		"Aurum", -- 372
		"Klep" -- 372
	}, -- 372
	last_names = { -- 373
		"Chapman", -- 373
		"Merchant", -- 373
		"Cash", -- 373
		"Keeper", -- 373
		"Bones", -- 373
		"Ryker", -- 373
		"Plutarch", -- 373
		"Nasir", -- 373
		"Greenback", -- 373
		"Grocer", -- 373
		"Flanders", -- 373
		"Hooper", -- 373
		"Watto", -- 373
		"Loman", -- 373
		"Stehlen", -- 373
		"Reichmann", -- 373
		"Kaufmann" -- 373
	}, -- 373
	special_name = "Morshu Reupee", -- 374
	special_name_chance = 1000, -- 375
	ShowSpare1 = open_player_menu, -- 376
	ShowSpare2 = open_action_menu, -- 377
	bar_names = { -- 379
		health = "insurance" -- 379
	}, -- 378
	PlayerLoadout = function(ply) -- 380
		ply:ClearOddities() -- 381
		ply:AddOddity(ODDITY.list[math.random(#ODDITY.list)]) -- 382
		ply:ClearPersonas() -- 383
		ply:AddPersona(PERSONA.list[math.random(#PERSONA.list)]) -- 384
		if ply:HasOddity(ODDITY_SKUMBORN) then -- 385
			ply:SetModel("models/skum/player/sepsis.mdl") -- 386
		end -- 385
		for slot, val in pairs({ -- 389
			[0] = 0, -- 389
			[1] = 0, -- 391
			[2] = { -- 393
				3, -- 393
				5, -- 393
				7, -- 393
				9, -- 393
				15, -- 393
				16 -- 393
			}, -- 393
			[3] = { -- 395
				21, -- 395
				22, -- 395
				23 -- 395
			}, -- 395
			[4] = 0, -- 397
			[5] = 0, -- 399
			[6] = 0, -- 401
			[7] = 0, -- 403
			[8] = { -- 405
				0, -- 405
				2, -- 405
				3, -- 405
				4, -- 405
				5 -- 405
			}, -- 405
			[9] = 0 -- 407
		}) do -- 408
			set_bodygroup(ply, slot, val) -- 387
		end -- 387
		local skins = { -- 409
			2, -- 409
			4, -- 409
			5, -- 409
			6, -- 409
			7, -- 409
			8, -- 409
			9, -- 409
			10, -- 409
			11, -- 409
			12, -- 409
			13, -- 409
			14, -- 409
			15 -- 409
		} -- 409
		ply:SetSkin(skins[math.random(1, #skins)]) -- 410
		return false -- 411
	end -- 380
}) -- 343
TEAM_SURGEON = DarkRP.createJob("Surgeon", { -- 414
	color = Color(79, 150, 150), -- 414
	model = { -- 415
		"models/skum/player/scurvy.mdl", -- 415
		"models/skum/player/dementia.mdl", -- 416
		"models/skum/player/leprosy.mdl", -- 417
		"models/skum/player/cirrhosis.mdl" -- 418
	}, -- 415
	description = "You keep people alive in this prison.\nYou're still an inmate, self-preservation above all.", -- 419
	weapons = { -- 420
		"evilrp/medkit" -- 420
	}, -- 420
	command = "medic", -- 421
	salary = 1, -- 422
	max = 3, -- 423
	hasLicense = false, -- 424
	medic = true, -- 425
	category = "Indebted Inmates", -- 426
	speech_sounds = function(ply) -- 427
		local sounds -- 428
		do -- 428
			local _exp_0 = ply:GetModel() -- 428
			if "models/skum/player/scurvy.mdl" == _exp_0 then -- 429
				do -- 430
					local _accum_0 = { } -- 430
					local _len_0 = 1 -- 430
					for i = 1, 3 do -- 430
						_accum_0[_len_0] = "placenta/speech/korps" .. tostring(i) .. ".wav" -- 430
						_len_0 = _len_0 + 1 -- 430
					end -- 430
					sounds = _accum_0 -- 430
				end -- 430
			elseif "models/skum/player/dementia.mdl" == _exp_0 then -- 431
				do -- 432
					local _accum_0 = { } -- 432
					local _len_0 = 1 -- 432
					for i = 1, 4 do -- 432
						_accum_0[_len_0] = "placenta/speech/sentinel" .. tostring(i) .. ".wav" -- 432
						_len_0 = _len_0 + 1 -- 432
					end -- 432
					sounds = _accum_0 -- 432
				end -- 432
			elseif "models/skum/player/leprosy.mdl" == _exp_0 then -- 433
				do -- 434
					local _accum_0 = { } -- 434
					local _len_0 = 1 -- 434
					for i = 1, 4 do -- 434
						_accum_0[_len_0] = "placenta/speech/cult" .. tostring(i) .. ".wav" -- 434
						_len_0 = _len_0 + 1 -- 434
					end -- 434
					sounds = _accum_0 -- 434
				end -- 434
			elseif "models/skum/player/cirrhosis.mdl" == _exp_0 then -- 435
				do -- 436
					local _accum_0 = { } -- 436
					local _len_0 = 1 -- 436
					for i = 1, 4 do -- 436
						_accum_0[_len_0] = "placenta/speech/prisoner" .. tostring(i) .. ".wav" -- 436
						_len_0 = _len_0 + 1 -- 436
					end -- 436
					sounds = _accum_0 -- 436
				end -- 436
			end -- 436
		end -- 436
	end, -- 427
	hurt_sounds = (function() -- 437
		local _accum_0 = { } -- 437
		local _len_0 = 1 -- 437
		for i = 1, 4 do -- 437
			_accum_0[_len_0] = "placenta/pain/sanitar" .. tostring(i) .. ".wav" -- 437
			_len_0 = _len_0 + 1 -- 437
		end -- 437
		return _accum_0 -- 437
	end)(), -- 437
	become_sounds = { -- 438
		"items/suitchargeok1.wav" -- 438
	}, -- 438
	death_sounds = (function() -- 439
		local _accum_0 = { } -- 439
		local _len_0 = 1 -- 439
		for i = 1, 3 do -- 439
			_accum_0[_len_0] = "placenta/death/prole" .. tostring(i) .. ".wav" -- 439
			_len_0 = _len_0 + 1 -- 439
		end -- 439
		return _accum_0 -- 439
	end)(), -- 439
	crosstext = function(ply) -- 440
		local text = "Don't panic." -- 441
		do -- 442
			local _exp_0 = lp:Team() -- 442
			if TEAM_KONVICT == _exp_0 then -- 443
				text = "Why are you even here?" -- 444
			elseif TEAM_SOCIOSEC == _exp_0 then -- 445
				text = "Better remember\nwho lets them live." -- 446
			elseif TEAM_SURGEON == _exp_0 then -- 447
				text = "Something to\nbe happy about." -- 448
			elseif TEAM_WARDEN == _exp_0 then -- 449
				text = "What a strange,\nselfless thing." -- 450
			elseif TEAM_GHOST == _exp_0 then -- 451
				text = "A respectable mortal." -- 452
			elseif TEAM_BONEHEAD == _exp_0 then -- 453
				text = "CONFUSING." -- 454
			end -- 454
		end -- 454
		return { -- 455
			text = text, -- 455
			font = "Spleen_Label_Small" -- 455
		}, true -- 455
	end, -- 440
	first_names = { -- 456
		"Dissector", -- 456
		"Retractor", -- 456
		"Suture", -- 456
		"Femur", -- 456
		"Cystic", -- 456
		"Rasp", -- 456
		"Ferrum", -- 456
		"Fascia", -- 456
		"Marrow", -- 456
		"Lienis", -- 456
		"Aorta", -- 456
		"Tunica", -- 456
		"Maxilla", -- 456
		"Sacrum", -- 456
		"Leach" -- 456
	}, -- 456
	last_names = { -- 457
		"Forceps", -- 457
		"Scalpel", -- 457
		"Curette", -- 457
		"Rongeur", -- 457
		"Trocar", -- 457
		"Babcock", -- 457
		"Duval", -- 457
		"Hemostat", -- 457
		"Ossis", -- 457
		"Caro", -- 457
		"Cadaver", -- 457
		"Sanguis", -- 457
		"Bilis", -- 457
		"Viscera", -- 457
		"Jugular", -- 457
		"Clavius" -- 457
	}, -- 457
	special_name = "Corpseman", -- 458
	special_name_chance = 1000, -- 459
	ShowSpare1 = open_player_menu, -- 460
	ShowSpare2 = open_action_menu, -- 461
	bar_names = { -- 463
		health = "Bio-reserves" -- 463
	}, -- 462
	PlayerLoadout = function(ply) -- 464
		ply:ClearOddities() -- 465
		ply:AddOddity(ODDITY.list[math.random(#ODDITY.list)]) -- 466
		ply:ClearPersonas() -- 467
		ply:AddPersona(PERSONA.list[math.random(#PERSONA.list)]) -- 468
		if ply:HasOddity(ODDITY_SKUMBORN) then -- 469
			ply:SetModel("models/skum/player/sepsis.mdl") -- 470
		end -- 469
		ply:SetSkin(19) -- 471
		for slot, val in pairs({ -- 474
			[0] = 0, -- 474
			[1] = 0, -- 476
			[2] = 0, -- 478
			[3] = 0, -- 480
			[4] = 0, -- 482
			[5] = { -- 484
				0, -- 484
				2, -- 484
				3, -- 484
				4 -- 484
			}, -- 484
			[6] = 0, -- 486
			[7] = 0, -- 488
			[8] = { -- 490
				0, -- 490
				5 -- 490
			}, -- 490
			[9] = { -- 492
				0, -- 492
				1 -- 492
			} -- 492
		}) do -- 493
			set_bodygroup(ply, slot, val) -- 472
		end -- 472
		return false -- 494
	end -- 464
}) -- 413
TEAM_WARDEN = DarkRP.createJob("Warden", { -- 497
	color = Color(150, 20, 20), -- 497
	model = { -- 498
		"models/skum/player/scurvy.mdl", -- 498
		"models/skum/player/dementia.mdl", -- 499
		"models/skum/player/leprosy.mdl", -- 500
		"models/skum/player/cirrhosis.mdl" -- 501
	}, -- 498
	description = "Rule with an iron fist.", -- 502
	command = "Warden", -- 503
	salary = 1, -- 504
	weapons = { -- 505
		"evilrp_weapon/novoluger" -- 505
	}, -- 505
	max = 1, -- 506
	weapons = { }, -- 507
	hasLicense = true, -- 508
	mayor = true, -- 509
	category = "Bureaukracy", -- 510
	speech_sounds = (function() -- 511
		local _accum_0 = { } -- 511
		local _len_0 = 1 -- 511
		for i = 1, 15 do -- 511
			_accum_0[_len_0] = "placenta/speech/chatter" .. tostring(i) .. ".ogg" -- 511
			_len_0 = _len_0 + 1 -- 511
		end -- 511
		return _accum_0 -- 511
	end)(), -- 511
	become_sounds = { -- 512
		"kidneydagger/broadcast1.wav" -- 512
	}, -- 512
	crosstext = function(ply) -- 513
		local text = "Don't panic." -- 514
		do -- 515
			local _exp_0 = lp:Team() -- 515
			if TEAM_KONVICT == _exp_0 then -- 516
				text = "Listen carefully." -- 517
			elseif TEAM_SOCIOSEC == _exp_0 then -- 518
				text = "Hail, hail!" -- 519
			elseif TEAM_SURGEON == _exp_0 then -- 520
				text = "Is he feeling okay?" -- 521
			elseif TEAM_WARDEN == _exp_0 then -- 522
				text = "Our strength\nshall prevail." -- 523
			elseif TEAM_GHOST == _exp_0 then -- 524
				text = "So full of lies." -- 525
			elseif TEAM_BONEHEAD == _exp_0 then -- 526
				text = "THERE HE IS!!" -- 527
			end -- 527
		end -- 527
		return { -- 528
			text = text, -- 528
			font = "Spleen_Label_Small" -- 528
		}, true -- 528
	end, -- 513
	first_names = ("Kommandant"), -- 529
	special_name = "Kamdonot", -- 530
	special_name_chance = 1000, -- 531
	ShowSpare1 = open_player_menu, -- 532
	ShowSpare2 = open_action_menu, -- 533
	bar_names = { -- 535
		health = "PRIDE" -- 535
	}, -- 534
	PlayerLoadout = function(ply) -- 536
		ply:ClearOddities() -- 537
		local oddities -- 538
		do -- 538
			local _accum_0 = { } -- 538
			local _len_0 = 1 -- 538
			for k, v in pairs(ODDITY.list) do -- 538
				if v ~= ODDITY_ILLITERACY then -- 538
					_accum_0[_len_0] = v -- 538
					_len_0 = _len_0 + 1 -- 538
				end -- 538
			end -- 538
			oddities = _accum_0 -- 538
		end -- 538
		ply:AddOddity(oddities[math.random(#oddities)]) -- 539
		for slot, val in pairs({ -- 542
			[0] = 0, -- 542
			[1] = 3, -- 544
			[2] = 21, -- 546
			[3] = 16, -- 548
			[4] = 0, -- 550
			[5] = 0, -- 552
			[6] = 8, -- 554
			[7] = 0, -- 556
			[8] = 0, -- 558
			[9] = 2 -- 560
		}) do -- 561
			set_bodygroup(ply, slot, val) -- 540
		end -- 540
		ply:SetNWInt("evilrp_gasmask", 4) -- 562
		ply:Give("evilrp_weapon/novoluger") -- 563
		return false -- 564
	end -- 536
}) -- 496
GAMEMODE.CivilProtection = { -- 567
	[TEAM_SOCIOSEC] = true, -- 567
	[TEAM_WARDEN] = true -- 568
} -- 566
GAMEMODE.DefaultTeam = TEAM_GHOST -- 570
