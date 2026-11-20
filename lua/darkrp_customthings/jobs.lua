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
	hasLicense = false, -- 354
	category = "Indebted Inmates", -- 355
	speech_sounds = function(ply) -- 356
		local sounds -- 357
		do -- 357
			local _exp_0 = ply:GetModel() -- 357
			if "models/skum/player/scurvy.mdl" == _exp_0 then -- 358
				do -- 359
					local _accum_0 = { } -- 359
					local _len_0 = 1 -- 359
					for i = 1, 4 do -- 359
						_accum_0[_len_0] = "cannery/vocal/speech/sepsis_vox" .. tostring(i) .. ".wav" -- 359
						_len_0 = _len_0 + 1 -- 359
					end -- 359
					sounds = _accum_0 -- 359
				end -- 359
			elseif "models/skum/player/dementia.mdl" == _exp_0 then -- 360
				do -- 361
					local _accum_0 = { } -- 361
					local _len_0 = 1 -- 361
					for i = 1, 4 do -- 361
						_accum_0[_len_0] = "cannery/vocal/speech/gruffprole_" .. tostring(i) .. ".wav" -- 361
						_len_0 = _len_0 + 1 -- 361
					end -- 361
					sounds = _accum_0 -- 361
				end -- 361
			elseif "models/skum/player/leprosy.mdl" == _exp_0 then -- 362
				do -- 363
					local _accum_0 = { } -- 363
					local _len_0 = 1 -- 363
					for i = 1, 4 do -- 363
						_accum_0[_len_0] = "cannery/vocal/speech/oldprole_" .. tostring(i) .. ".wav" -- 363
						_len_0 = _len_0 + 1 -- 363
					end -- 363
					sounds = _accum_0 -- 363
				end -- 363
			elseif "models/skum/player/cirrhosis.mdl" == _exp_0 then -- 364
				do -- 365
					local _accum_0 = { } -- 365
					local _len_0 = 1 -- 365
					for i = 1, 4 do -- 365
						_accum_0[_len_0] = "placenta/speech/prisoner" .. tostring(i) .. ".wav" -- 365
						_len_0 = _len_0 + 1 -- 365
					end -- 365
					sounds = _accum_0 -- 365
				end -- 365
			end -- 365
		end -- 365
		return sounds[math.random(1, #sounds)] -- 366
	end, -- 356
	hurt_sounds = (function() -- 367
		local _accum_0 = { } -- 367
		local _len_0 = 1 -- 367
		for i = 1, 5 do -- 367
			_accum_0[_len_0] = "placenta/pain/prole" .. tostring(i) .. ".wav" -- 367
			_len_0 = _len_0 + 1 -- 367
		end -- 367
		return _accum_0 -- 367
	end)(), -- 367
	become_sounds = { -- 368
		"kidneydagger/radio.wav" -- 368
	}, -- 368
	death_sounds = (function() -- 369
		local _accum_0 = { } -- 369
		local _len_0 = 1 -- 369
		for i = 1, 3 do -- 369
			_accum_0[_len_0] = "placenta/death/prole" .. tostring(i) .. ".wav" -- 369
			_len_0 = _len_0 + 1 -- 369
		end -- 369
		return _accum_0 -- 369
	end)(), -- 369
	first_names = { -- 370
		"Kanan", -- 370
		"Merce", -- 370
		"Ameel", -- 370
		"Otis", -- 370
		"Cedric", -- 370
		"Edwin", -- 370
		"Floy", -- 370
		"Benjamin", -- 370
		"Fortune", -- 370
		"William", -- 370
		"Thomas", -- 370
		"Dean", -- 370
		"Aurum", -- 370
		"Klep" -- 370
	}, -- 370
	last_names = { -- 371
		"Chapman", -- 371
		"Merchant", -- 371
		"Cash", -- 371
		"Keeper", -- 371
		"Bones", -- 371
		"Ryker", -- 371
		"Plutarch", -- 371
		"Nasir", -- 371
		"Greenback", -- 371
		"Grocer", -- 371
		"Flanders", -- 371
		"Hooper", -- 371
		"Watto", -- 371
		"Loman", -- 371
		"Stehlen", -- 371
		"Reichmann", -- 371
		"Kaufmann" -- 371
	}, -- 371
	special_name = "Morshu Reupee", -- 372
	special_name_chance = 1000, -- 373
	ShowSpare1 = open_player_menu, -- 374
	ShowSpare2 = open_action_menu, -- 375
	bar_names = { -- 377
		health = "insurance" -- 377
	}, -- 376
	PlayerLoadout = function(ply) -- 378
		ply:ClearOddities() -- 379
		ply:AddOddity(ODDITY.list[math.random(#ODDITY.list)]) -- 380
		ply:ClearPersonas() -- 381
		ply:AddPersona(PERSONA.list[math.random(#PERSONA.list)]) -- 382
		if ply:HasOddity(ODDITY_SKUMBORN) then -- 383
			ply:SetModel("models/skum/player/sepsis.mdl") -- 384
		end -- 383
		for slot, val in pairs({ -- 387
			[0] = 0, -- 387
			[1] = 0, -- 389
			[2] = { -- 391
				3, -- 391
				5, -- 391
				7, -- 391
				9, -- 391
				15, -- 391
				16 -- 391
			}, -- 391
			[3] = { -- 393
				21, -- 393
				22, -- 393
				23 -- 393
			}, -- 393
			[4] = 0, -- 395
			[5] = 0, -- 397
			[6] = 0, -- 399
			[7] = 0, -- 401
			[8] = { -- 403
				0, -- 403
				2, -- 403
				3, -- 403
				4, -- 403
				5 -- 403
			}, -- 403
			[9] = 0 -- 405
		}) do -- 406
			set_bodygroup(ply, slot, val) -- 385
		end -- 385
		local skins = { -- 407
			2, -- 407
			4, -- 407
			5, -- 407
			6, -- 407
			7, -- 407
			8, -- 407
			9, -- 407
			10, -- 407
			11, -- 407
			12, -- 407
			13, -- 407
			14, -- 407
			15 -- 407
		} -- 407
		ply:SetSkin(skins[math.random(1, #skins)]) -- 408
		return false -- 409
	end -- 378
}) -- 343
TEAM_SURGEON = DarkRP.createJob("Surgeon", { -- 412
	color = Color(79, 150, 150), -- 412
	model = { -- 413
		"models/skum/player/scurvy.mdl", -- 413
		"models/skum/player/dementia.mdl", -- 414
		"models/skum/player/leprosy.mdl", -- 415
		"models/skum/player/cirrhosis.mdl" -- 416
	}, -- 413
	description = "You keep people alive in this prison.\nYou're still an inmate, self-preservation above all.", -- 417
	weapons = { -- 418
		"evilrp/medkit" -- 418
	}, -- 418
	command = "medic", -- 419
	salary = 1, -- 420
	max = 3, -- 421
	hasLicense = false, -- 422
	medic = true, -- 423
	category = "Indebted Inmates", -- 424
	speech_sounds = function(ply) -- 425
		local sounds -- 426
		do -- 426
			local _exp_0 = ply:GetModel() -- 426
			if "models/skum/player/scurvy.mdl" == _exp_0 then -- 427
				do -- 428
					local _accum_0 = { } -- 428
					local _len_0 = 1 -- 428
					for i = 1, 3 do -- 428
						_accum_0[_len_0] = "placenta/speech/korps" .. tostring(i) .. ".wav" -- 428
						_len_0 = _len_0 + 1 -- 428
					end -- 428
					sounds = _accum_0 -- 428
				end -- 428
			elseif "models/skum/player/dementia.mdl" == _exp_0 then -- 429
				do -- 430
					local _accum_0 = { } -- 430
					local _len_0 = 1 -- 430
					for i = 1, 4 do -- 430
						_accum_0[_len_0] = "placenta/speech/sentinel" .. tostring(i) .. ".wav" -- 430
						_len_0 = _len_0 + 1 -- 430
					end -- 430
					sounds = _accum_0 -- 430
				end -- 430
			elseif "models/skum/player/leprosy.mdl" == _exp_0 then -- 431
				do -- 432
					local _accum_0 = { } -- 432
					local _len_0 = 1 -- 432
					for i = 1, 4 do -- 432
						_accum_0[_len_0] = "placenta/speech/cult" .. tostring(i) .. ".wav" -- 432
						_len_0 = _len_0 + 1 -- 432
					end -- 432
					sounds = _accum_0 -- 432
				end -- 432
			elseif "models/skum/player/cirrhosis.mdl" == _exp_0 then -- 433
				do -- 434
					local _accum_0 = { } -- 434
					local _len_0 = 1 -- 434
					for i = 1, 4 do -- 434
						_accum_0[_len_0] = "placenta/speech/prisoner" .. tostring(i) .. ".wav" -- 434
						_len_0 = _len_0 + 1 -- 434
					end -- 434
					sounds = _accum_0 -- 434
				end -- 434
			end -- 434
		end -- 434
	end, -- 425
	hurt_sounds = (function() -- 435
		local _accum_0 = { } -- 435
		local _len_0 = 1 -- 435
		for i = 1, 4 do -- 435
			_accum_0[_len_0] = "placenta/pain/sanitar" .. tostring(i) .. ".wav" -- 435
			_len_0 = _len_0 + 1 -- 435
		end -- 435
		return _accum_0 -- 435
	end)(), -- 435
	become_sounds = { -- 436
		"items/suitchargeok1.wav" -- 436
	}, -- 436
	death_sounds = (function() -- 437
		local _accum_0 = { } -- 437
		local _len_0 = 1 -- 437
		for i = 1, 3 do -- 437
			_accum_0[_len_0] = "placenta/death/prole" .. tostring(i) .. ".wav" -- 437
			_len_0 = _len_0 + 1 -- 437
		end -- 437
		return _accum_0 -- 437
	end)(), -- 437
	crosstext = function(ply) -- 438
		local text = "Don't panic." -- 439
		do -- 440
			local _exp_0 = lp:Team() -- 440
			if TEAM_KONVICT == _exp_0 then -- 441
				text = "Why are you even here?" -- 442
			elseif TEAM_SOCIOSEC == _exp_0 then -- 443
				text = "Better remember\nwho lets them live." -- 444
			elseif TEAM_SURGEON == _exp_0 then -- 445
				text = "Something to\nbe happy about." -- 446
			elseif TEAM_WARDEN == _exp_0 then -- 447
				text = "What a strange,\nselfless thing." -- 448
			elseif TEAM_GHOST == _exp_0 then -- 449
				text = "A respectable mortal." -- 450
			elseif TEAM_BONEHEAD == _exp_0 then -- 451
				text = "CONFUSING." -- 452
			end -- 452
		end -- 452
		return { -- 453
			text = text, -- 453
			font = "Spleen_Label_Small" -- 453
		}, true -- 453
	end, -- 438
	first_names = { -- 454
		"Dissector", -- 454
		"Retractor", -- 454
		"Suture", -- 454
		"Femur", -- 454
		"Cystic", -- 454
		"Rasp", -- 454
		"Ferrum", -- 454
		"Fascia", -- 454
		"Marrow", -- 454
		"Lienis", -- 454
		"Aorta", -- 454
		"Tunica", -- 454
		"Maxilla", -- 454
		"Sacrum", -- 454
		"Leach" -- 454
	}, -- 454
	last_names = { -- 455
		"Forceps", -- 455
		"Scalpel", -- 455
		"Curette", -- 455
		"Rongeur", -- 455
		"Trocar", -- 455
		"Babcock", -- 455
		"Duval", -- 455
		"Hemostat", -- 455
		"Ossis", -- 455
		"Caro", -- 455
		"Cadaver", -- 455
		"Sanguis", -- 455
		"Bilis", -- 455
		"Viscera", -- 455
		"Jugular", -- 455
		"Clavius" -- 455
	}, -- 455
	special_name = "Corpseman", -- 456
	special_name_chance = 1000, -- 457
	ShowSpare1 = open_player_menu, -- 458
	ShowSpare2 = open_action_menu, -- 459
	bar_names = { -- 461
		health = "Bio-reserves" -- 461
	}, -- 460
	PlayerLoadout = function(ply) -- 462
		ply:ClearOddities() -- 463
		ply:AddOddity(ODDITY.list[math.random(#ODDITY.list)]) -- 464
		ply:ClearPersonas() -- 465
		ply:AddPersona(PERSONA.list[math.random(#PERSONA.list)]) -- 466
		if ply:HasOddity(ODDITY_SKUMBORN) then -- 467
			ply:SetModel("models/skum/player/sepsis.mdl") -- 468
		end -- 467
		ply:SetSkin(19) -- 469
		for slot, val in pairs({ -- 472
			[0] = 0, -- 472
			[1] = 0, -- 474
			[2] = 0, -- 476
			[3] = 0, -- 478
			[4] = 0, -- 480
			[5] = { -- 482
				0, -- 482
				2, -- 482
				3, -- 482
				4 -- 482
			}, -- 482
			[6] = 0, -- 484
			[7] = 0, -- 486
			[8] = { -- 488
				0, -- 488
				5 -- 488
			}, -- 488
			[9] = { -- 490
				0, -- 490
				1 -- 490
			} -- 490
		}) do -- 491
			set_bodygroup(ply, slot, val) -- 470
		end -- 470
		return false -- 492
	end -- 462
}) -- 411
TEAM_WARDEN = DarkRP.createJob("Warden", { -- 495
	color = Color(150, 20, 20), -- 495
	model = { -- 496
		"models/skum/player/scurvy.mdl", -- 496
		"models/skum/player/dementia.mdl", -- 497
		"models/skum/player/leprosy.mdl", -- 498
		"models/skum/player/cirrhosis.mdl" -- 499
	}, -- 496
	description = "Rule with an iron fist.", -- 500
	command = "Warden", -- 501
	salary = 1, -- 502
	weapons = { -- 503
		"evilrp_weapon/novoluger" -- 503
	}, -- 503
	max = 1, -- 504
	weapons = { }, -- 505
	hasLicense = true, -- 506
	mayor = true, -- 507
	category = "Bureaukracy", -- 508
	speech_sounds = (function() -- 509
		local _accum_0 = { } -- 509
		local _len_0 = 1 -- 509
		for i = 1, 15 do -- 509
			_accum_0[_len_0] = "placenta/speech/chatter" .. tostring(i) .. ".ogg" -- 509
			_len_0 = _len_0 + 1 -- 509
		end -- 509
		return _accum_0 -- 509
	end)(), -- 509
	become_sounds = { -- 510
		"kidneydagger/broadcast1.wav" -- 510
	}, -- 510
	crosstext = function(ply) -- 511
		local text = "Don't panic." -- 512
		do -- 513
			local _exp_0 = lp:Team() -- 513
			if TEAM_KONVICT == _exp_0 then -- 514
				text = "Listen carefully." -- 515
			elseif TEAM_SOCIOSEC == _exp_0 then -- 516
				text = "Hail, hail!" -- 517
			elseif TEAM_SURGEON == _exp_0 then -- 518
				text = "Is he feeling okay?" -- 519
			elseif TEAM_WARDEN == _exp_0 then -- 520
				text = "Our strength\nshall prevail." -- 521
			elseif TEAM_GHOST == _exp_0 then -- 522
				text = "So full of lies." -- 523
			elseif TEAM_BONEHEAD == _exp_0 then -- 524
				text = "THERE HE IS!!" -- 525
			end -- 525
		end -- 525
		return { -- 526
			text = text, -- 526
			font = "Spleen_Label_Small" -- 526
		}, true -- 526
	end, -- 511
	first_names = ("Kommandant"), -- 527
	special_name = "Kamdonot", -- 528
	special_name_chance = 1000, -- 529
	ShowSpare1 = open_player_menu, -- 530
	ShowSpare2 = open_action_menu, -- 531
	bar_names = { -- 533
		health = "PRIDE" -- 533
	}, -- 532
	PlayerLoadout = function(ply) -- 534
		ply:ClearOddities() -- 535
		local oddities -- 536
		do -- 536
			local _accum_0 = { } -- 536
			local _len_0 = 1 -- 536
			for k, v in pairs(ODDITY.list) do -- 536
				if v ~= ODDITY_ILLITERACY then -- 536
					_accum_0[_len_0] = v -- 536
					_len_0 = _len_0 + 1 -- 536
				end -- 536
			end -- 536
			oddities = _accum_0 -- 536
		end -- 536
		ply:AddOddity(oddities[math.random(#oddities)]) -- 537
		for slot, val in pairs({ -- 540
			[0] = 0, -- 540
			[1] = 3, -- 542
			[2] = 21, -- 544
			[3] = 16, -- 546
			[4] = 0, -- 548
			[5] = 0, -- 550
			[6] = 8, -- 552
			[7] = 0, -- 554
			[8] = 0, -- 556
			[9] = 2 -- 558
		}) do -- 559
			set_bodygroup(ply, slot, val) -- 538
		end -- 538
		ply:SetNWInt("evilrp_gasmask", 4) -- 560
		ply:Give("evilrp_weapon/novoluger") -- 561
		return false -- 562
	end -- 534
}) -- 494
GAMEMODE.CivilProtection = { -- 565
	[TEAM_SOCIOSEC] = true, -- 565
	[TEAM_WARDEN] = true -- 566
} -- 564
GAMEMODE.DefaultTeam = TEAM_GHOST -- 568
