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
		local text = "OH SOTLA,\nTHE HORROR." -- 49
		do -- 50
			local _exp_0 = lp:Team() -- 50
			if TEAM_KORPSMAN == _exp_0 then -- 51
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
TEAM_BONEHEAD = DarkRP.createJob("Bonehead", { -- 101
	color = Color(150, 150, 150), -- 101
	model = "models/splinks/thug2/skaters/phil.mdl", -- 102
	description = "my big dirty azz.", -- 103
	instant_respawn = true, -- 104
	command = "bonehead", -- 105
	salary = 1, -- 106
	max = 0, -- 107
	speech_sounds = "SpeechBonehead", -- 108
	hurt_sounds = (function() -- 109
		local _accum_0 = { } -- 109
		local _len_0 = 1 -- 109
		for i = 1, 2 do -- 109
			_accum_0[_len_0] = "placenta/bonehead_slice" .. tostring(i) .. ".wav" -- 109
			_len_0 = _len_0 + 1 -- 109
		end -- 109
		return _accum_0 -- 109
	end)(), -- 109
	become_sounds = (function() -- 110
		local _accum_0 = { } -- 110
		local _len_0 = 1 -- 110
		for i = 1, 4 do -- 110
			_accum_0[_len_0] = "placenta/bonehead_aggrod" .. tostring(i) .. ".wav" -- 110
			_len_0 = _len_0 + 1 -- 110
		end -- 110
		return _accum_0 -- 110
	end)(), -- 110
	crosstext = function(ply) -- 111
		local text = "Don't panic." -- 112
		do -- 113
			local _exp_0 = lp:Team() -- 113
			if TEAM_KONVICT == _exp_0 then -- 114
				text = "Oh no! He's real!" -- 115
			elseif TEAM_SOCIOSEC == _exp_0 then -- 116
				text = "Oh boy." -- 117
			elseif TEAM_SURGEON == _exp_0 then -- 118
				text = "Oh no! It happened again!" -- 119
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
		"Phil" -- 127
	}, -- 127
	last_names = { -- 128
		"Margera" -- 128
	}, -- 128
	no_needs = true, -- 129
	hint = "You are a truly pissed off skeleton. Go get 'em!", -- 130
	bar_names = { -- 132
		health = "MARGERA POWER" -- 132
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
					for i = 1, 3 do -- 268
						_accum_0[_len_0] = "placenta/speech/korps" .. tostring(i) .. ".wav" -- 268
						_len_0 = _len_0 + 1 -- 268
					end -- 268
					sounds = _accum_0 -- 268
				end -- 268
			elseif "models/skum/player/dementia.mdl" == _exp_0 then -- 269
				do -- 270
					local _accum_0 = { } -- 270
					local _len_0 = 1 -- 270
					for i = 1, 4 do -- 270
						_accum_0[_len_0] = "placenta/speech/sentinel" .. tostring(i) .. ".wav" -- 270
						_len_0 = _len_0 + 1 -- 270
					end -- 270
					sounds = _accum_0 -- 270
				end -- 270
			elseif "models/skum/player/leprosy.mdl" == _exp_0 then -- 271
				do -- 272
					local _accum_0 = { } -- 272
					local _len_0 = 1 -- 272
					for i = 1, 4 do -- 272
						_accum_0[_len_0] = "placenta/speech/cult" .. tostring(i) .. ".wav" -- 272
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
		if ply:HasOddity(ODDITY_SKUMBORN) then -- 312
			ply:SetModel("models/skum/player/sepsis.mdl") -- 313
		end -- 312
		for slot, val in pairs({ -- 316
			[0] = 0, -- 316
			[1] = { -- 318
				0, -- 318
				2 -- 318
			}, -- 318
			[2] = 0, -- 320
			[3] = 11, -- 322
			[4] = 0, -- 324
			[5] = 0, -- 326
			[6] = 1, -- 328
			[7] = 0, -- 330
			[8] = { -- 332
				7, -- 332
				8 -- 332
			}, -- 332
			[9] = { -- 334
				1, -- 334
				2 -- 334
			} -- 334
		}) do -- 335
			set_bodygroup(ply, slot, val) -- 314
		end -- 314
		local skins = { -- 336
			4, -- 336
			17 -- 336
		} -- 336
		ply:SetSkin(skins[math.random(1, #skins)]) -- 337
		ply:Give(sociosec_weapons[math.random(1, #sociosec_weapons)]) -- 338
		return false -- 339
	end -- 309
}) -- 250
TEAM_URCHIN = DarkRP.createJob("Urchin", { -- 342
	color = Color(255, 140, 0), -- 342
	model = { -- 343
		"models/skum/player/scurvy.mdl", -- 343
		"models/skum/player/dementia.mdl", -- 344
		"models/skum/player/leprosy.mdl", -- 345
		"models/skum/player/cirrhosis.mdl" -- 346
	}, -- 343
	description = "A Kommission-sponsored merchant.\nControl them through their money.", -- 347
	weapons = { }, -- 348
	command = "urchin", -- 349
	salary = 1, -- 350
	max = 4, -- 351
	hasLicense = false, -- 352
	category = "Indebted Inmates", -- 353
	speech_sounds = function(ply) -- 354
		local sounds -- 355
		do -- 355
			local _exp_0 = ply:GetModel() -- 355
			if "models/skum/player/scurvy.mdl" == _exp_0 then -- 356
				do -- 357
					local _accum_0 = { } -- 357
					local _len_0 = 1 -- 357
					for i = 1, 3 do -- 357
						_accum_0[_len_0] = "placenta/speech/korps" .. tostring(i) .. ".wav" -- 357
						_len_0 = _len_0 + 1 -- 357
					end -- 357
					sounds = _accum_0 -- 357
				end -- 357
			elseif "models/skum/player/dementia.mdl" == _exp_0 then -- 358
				do -- 359
					local _accum_0 = { } -- 359
					local _len_0 = 1 -- 359
					for i = 1, 4 do -- 359
						_accum_0[_len_0] = "placenta/speech/sentinel" .. tostring(i) .. ".wav" -- 359
						_len_0 = _len_0 + 1 -- 359
					end -- 359
					sounds = _accum_0 -- 359
				end -- 359
			elseif "models/skum/player/leprosy.mdl" == _exp_0 then -- 360
				do -- 361
					local _accum_0 = { } -- 361
					local _len_0 = 1 -- 361
					for i = 1, 4 do -- 361
						_accum_0[_len_0] = "placenta/speech/cult" .. tostring(i) .. ".wav" -- 361
						_len_0 = _len_0 + 1 -- 361
					end -- 361
					sounds = _accum_0 -- 361
				end -- 361
			elseif "models/skum/player/cirrhosis.mdl" == _exp_0 then -- 362
				do -- 363
					local _accum_0 = { } -- 363
					local _len_0 = 1 -- 363
					for i = 1, 4 do -- 363
						_accum_0[_len_0] = "placenta/speech/prisoner" .. tostring(i) .. ".wav" -- 363
						_len_0 = _len_0 + 1 -- 363
					end -- 363
					sounds = _accum_0 -- 363
				end -- 363
			else -- 365
				do -- 365
					local _accum_0 = { } -- 365
					local _len_0 = 1 -- 365
					for i = 1, 3 do -- 365
						_accum_0[_len_0] = "npc/stalker/stalker_pain" .. tostring(i) .. ".wav" -- 365
						_len_0 = _len_0 + 1 -- 365
					end -- 365
					sounds = _accum_0 -- 365
				end -- 365
			end -- 365
		end -- 365
	end, -- 354
	first_names = { -- 366
		"Kanan", -- 366
		"Merce", -- 366
		"Ameel", -- 366
		"Otis", -- 366
		"Cedric", -- 366
		"Edwin", -- 366
		"Floy", -- 366
		"Benjamin", -- 366
		"Fortune", -- 366
		"William", -- 366
		"Thomas", -- 366
		"Dean", -- 366
		"Aurum", -- 366
		"Klep" -- 366
	}, -- 366
	last_names = { -- 367
		"Chapman", -- 367
		"Merchant", -- 367
		"Cash", -- 367
		"Keeper", -- 367
		"Bones", -- 367
		"Ryker", -- 367
		"Plutarch", -- 367
		"Nasir", -- 367
		"Greenback", -- 367
		"Grocer", -- 367
		"Flanders", -- 367
		"Hooper", -- 367
		"Watto", -- 367
		"Loman", -- 367
		"Stehlen", -- 367
		"Reichmann", -- 367
		"Kaufmann" -- 367
	}, -- 367
	special_name = "Morshu Reupee", -- 368
	special_name_chance = 1000, -- 369
	ShowSpare1 = open_player_menu, -- 370
	ShowSpare2 = open_action_menu, -- 371
	bar_names = { -- 373
		health = "insurance" -- 373
	}, -- 372
	PlayerLoadout = function(ply) -- 374
		ply:ClearOddities() -- 375
		ply:AddOddity(ODDITY.list[math.random(#ODDITY.list)]) -- 376
		if ply:HasOddity(ODDITY_SKUMBORN) then -- 377
			ply:SetModel("models/skum/player/sepsis.mdl") -- 378
		end -- 377
		for slot, val in pairs({ -- 381
			[0] = 0, -- 381
			[1] = 0, -- 383
			[2] = { -- 385
				3, -- 385
				5, -- 385
				7, -- 385
				9, -- 385
				15, -- 385
				16 -- 385
			}, -- 385
			[3] = { -- 387
				21, -- 387
				22, -- 387
				23 -- 387
			}, -- 387
			[4] = 0, -- 389
			[5] = 0, -- 391
			[6] = 0, -- 393
			[7] = 0, -- 395
			[8] = { -- 397
				0, -- 397
				2, -- 397
				3, -- 397
				4, -- 397
				5 -- 397
			}, -- 397
			[9] = 0 -- 399
		}) do -- 400
			set_bodygroup(ply, slot, val) -- 379
		end -- 379
		local skins = { -- 401
			2, -- 401
			4, -- 401
			5, -- 401
			6, -- 401
			7, -- 401
			8, -- 401
			9, -- 401
			10, -- 401
			11, -- 401
			12, -- 401
			13, -- 401
			14, -- 401
			15 -- 401
		} -- 401
		ply:SetSkin(skins[math.random(1, #skins)]) -- 402
		return false -- 403
	end -- 374
}) -- 341
TEAM_SURGEON = DarkRP.createJob("Surgeon", { -- 406
	color = Color(79, 150, 150), -- 406
	model = { -- 407
		"models/skum/player/scurvy.mdl", -- 407
		"models/skum/player/dementia.mdl", -- 408
		"models/skum/player/leprosy.mdl", -- 409
		"models/skum/player/cirrhosis.mdl" -- 410
	}, -- 407
	description = "You keep people alive in this prison.\nYou're still an inmate, self-preservation above all.", -- 411
	weapons = { -- 412
		"evilrp/medkit" -- 412
	}, -- 412
	command = "medic", -- 413
	salary = 1, -- 414
	max = 3, -- 415
	hasLicense = false, -- 416
	medic = true, -- 417
	category = "Indebted Inmates", -- 418
	speech_sounds = function(ply) -- 419
		local sounds -- 420
		do -- 420
			local _exp_0 = ply:GetModel() -- 420
			if "models/skum/player/scurvy.mdl" == _exp_0 then -- 421
				do -- 422
					local _accum_0 = { } -- 422
					local _len_0 = 1 -- 422
					for i = 1, 3 do -- 422
						_accum_0[_len_0] = "placenta/speech/korps" .. tostring(i) .. ".wav" -- 422
						_len_0 = _len_0 + 1 -- 422
					end -- 422
					sounds = _accum_0 -- 422
				end -- 422
			elseif "models/skum/player/dementia.mdl" == _exp_0 then -- 423
				do -- 424
					local _accum_0 = { } -- 424
					local _len_0 = 1 -- 424
					for i = 1, 4 do -- 424
						_accum_0[_len_0] = "placenta/speech/sentinel" .. tostring(i) .. ".wav" -- 424
						_len_0 = _len_0 + 1 -- 424
					end -- 424
					sounds = _accum_0 -- 424
				end -- 424
			elseif "models/skum/player/leprosy.mdl" == _exp_0 then -- 425
				do -- 426
					local _accum_0 = { } -- 426
					local _len_0 = 1 -- 426
					for i = 1, 4 do -- 426
						_accum_0[_len_0] = "placenta/speech/cult" .. tostring(i) .. ".wav" -- 426
						_len_0 = _len_0 + 1 -- 426
					end -- 426
					sounds = _accum_0 -- 426
				end -- 426
			elseif "models/skum/player/cirrhosis.mdl" == _exp_0 then -- 427
				do -- 428
					local _accum_0 = { } -- 428
					local _len_0 = 1 -- 428
					for i = 1, 4 do -- 428
						_accum_0[_len_0] = "placenta/speech/prisoner" .. tostring(i) .. ".wav" -- 428
						_len_0 = _len_0 + 1 -- 428
					end -- 428
					sounds = _accum_0 -- 428
				end -- 428
			end -- 428
		end -- 428
	end, -- 419
	hurt_sounds = (function() -- 429
		local _accum_0 = { } -- 429
		local _len_0 = 1 -- 429
		for i = 1, 4 do -- 429
			_accum_0[_len_0] = "placenta/pain/sanitar" .. tostring(i) .. ".wav" -- 429
			_len_0 = _len_0 + 1 -- 429
		end -- 429
		return _accum_0 -- 429
	end)(), -- 429
	become_sounds = { -- 430
		"items/suitchargeok1.wav" -- 430
	}, -- 430
	crosstext = function(ply) -- 431
		local text = "Don't panic." -- 432
		do -- 433
			local _exp_0 = lp:Team() -- 433
			if TEAM_KONVICT == _exp_0 then -- 434
				text = "Why are you even here?" -- 435
			elseif TEAM_SOCIOSEC == _exp_0 then -- 436
				text = "Better remember\nwho lets them live." -- 437
			elseif TEAM_SURGEON == _exp_0 then -- 438
				text = "Something to\nbe happy about." -- 439
			elseif TEAM_WARDEN == _exp_0 then -- 440
				text = "What a strange,\nselfless thing." -- 441
			elseif TEAM_GHOST == _exp_0 then -- 442
				text = "A respectable mortal." -- 443
			elseif TEAM_BONEHEAD == _exp_0 then -- 444
				text = "CONFUSING." -- 445
			end -- 445
		end -- 445
		return { -- 446
			text = text, -- 446
			font = "Spleen_Label_Small" -- 446
		}, true -- 446
	end, -- 431
	first_names = { -- 447
		"Dissector", -- 447
		"Retractor", -- 447
		"Suture", -- 447
		"Femur", -- 447
		"Cystic", -- 447
		"Rasp", -- 447
		"Ferrum", -- 447
		"Fascia", -- 447
		"Marrow", -- 447
		"Lienis", -- 447
		"Aorta", -- 447
		"Tunica", -- 447
		"Maxilla", -- 447
		"Sacrum", -- 447
		"Leach" -- 447
	}, -- 447
	last_names = { -- 448
		"Forceps", -- 448
		"Scalpel", -- 448
		"Curette", -- 448
		"Rongeur", -- 448
		"Trocar", -- 448
		"Babcock", -- 448
		"Duval", -- 448
		"Hemostat", -- 448
		"Ossis", -- 448
		"Caro", -- 448
		"Cadaver", -- 448
		"Sanguis", -- 448
		"Bilis", -- 448
		"Viscera", -- 448
		"Jugular", -- 448
		"Clavius" -- 448
	}, -- 448
	special_name = "Corpseman", -- 449
	special_name_chance = 1000, -- 450
	ShowSpare1 = open_player_menu, -- 451
	ShowSpare2 = open_action_menu, -- 452
	bar_names = { -- 454
		health = "Bio-reserves" -- 454
	}, -- 453
	PlayerLoadout = function(ply) -- 455
		ply:ClearOddities() -- 456
		ply:AddOddity(ODDITY.list[math.random(#ODDITY.list)]) -- 457
		if ply:HasOddity(ODDITY_SKUMBORN) then -- 458
			ply:SetModel("models/skum/player/sepsis.mdl") -- 459
		end -- 458
		ply:SetSkin(19) -- 460
		for slot, val in pairs({ -- 463
			[0] = 0, -- 463
			[1] = 0, -- 465
			[2] = 0, -- 467
			[3] = 0, -- 469
			[4] = 0, -- 471
			[5] = 0, -- 473
			[6] = 0, -- 475
			[7] = 0, -- 477
			[8] = 0, -- 479
			[9] = { -- 481
				0, -- 481
				1 -- 481
			} -- 481
		}) do -- 482
			set_bodygroup(ply, slot, val) -- 461
		end -- 461
		return false -- 483
	end -- 455
}) -- 405
TEAM_WARDEN = DarkRP.createJob("Warden", { -- 486
	color = Color(150, 20, 20), -- 486
	model = { -- 487
		"models/skum/player/scurvy.mdl", -- 487
		"models/skum/player/dementia.mdl", -- 488
		"models/skum/player/leprosy.mdl", -- 489
		"models/skum/player/cirrhosis.mdl" -- 490
	}, -- 487
	description = "Rule with an iron fist.", -- 491
	command = "Warden", -- 492
	salary = 1, -- 493
	weapons = { -- 494
		"evilrp_weapon/novoluger" -- 494
	}, -- 494
	max = 1, -- 495
	weapons = { }, -- 496
	hasLicense = true, -- 497
	mayor = true, -- 498
	category = "Bureaukracy", -- 499
	speech_sounds = (function() -- 500
		local _accum_0 = { } -- 500
		local _len_0 = 1 -- 500
		for i = 1, 15 do -- 500
			_accum_0[_len_0] = "placenta/speech/chatter" .. tostring(i) .. ".ogg" -- 500
			_len_0 = _len_0 + 1 -- 500
		end -- 500
		return _accum_0 -- 500
	end)(), -- 500
	become_sounds = { -- 501
		"kidneydagger/broadcast1.wav" -- 501
	}, -- 501
	crosstext = function(ply) -- 502
		local text = "Don't panic." -- 503
		do -- 504
			local _exp_0 = lp:Team() -- 504
			if TEAM_KONVICT == _exp_0 then -- 505
				text = "Listen carefully." -- 506
			elseif TEAM_SOCIOSEC == _exp_0 then -- 507
				text = "Hail, hail!" -- 508
			elseif TEAM_SURGEON == _exp_0 then -- 509
				text = "Is he feeling okay?" -- 510
			elseif TEAM_WARDEN == _exp_0 then -- 511
				text = "Our strength\nshall prevail." -- 512
			elseif TEAM_GHOST == _exp_0 then -- 513
				text = "So full of lies." -- 514
			elseif TEAM_BONEHEAD == _exp_0 then -- 515
				text = "THERE HE IS!!" -- 516
			end -- 516
		end -- 516
		return { -- 517
			text = text, -- 517
			font = "Spleen_Label_Small" -- 517
		}, true -- 517
	end, -- 502
	first_names = ("Kommandant"), -- 518
	special_name = "Kamdonot", -- 519
	special_name_chance = 1000, -- 520
	ShowSpare1 = open_player_menu, -- 521
	ShowSpare2 = open_action_menu, -- 522
	bar_names = { -- 524
		health = "PRIDE" -- 524
	}, -- 523
	PlayerLoadout = function(ply) -- 525
		ply:ClearOddities() -- 526
		local oddities -- 527
		do -- 527
			local _accum_0 = { } -- 527
			local _len_0 = 1 -- 527
			for k, v in pairs(ODDITY.list) do -- 527
				if v ~= ODDITY_ILLITERACY then -- 527
					_accum_0[_len_0] = v -- 527
					_len_0 = _len_0 + 1 -- 527
				end -- 527
			end -- 527
			oddities = _accum_0 -- 527
		end -- 527
		ply:AddOddity(oddities[math.random(#oddities)]) -- 528
		for slot, val in pairs({ -- 531
			[0] = 0, -- 531
			[1] = 3, -- 533
			[2] = 21, -- 535
			[3] = 16, -- 537
			[4] = 0, -- 539
			[5] = 0, -- 541
			[6] = 8, -- 543
			[7] = 0, -- 545
			[8] = 0, -- 547
			[9] = 2 -- 549
		}) do -- 550
			set_bodygroup(ply, slot, val) -- 529
		end -- 529
		ply:SetNWInt("evilrp_gasmask", 4) -- 551
		ply:Give("evilrp_weapon/novoluger") -- 552
		return false -- 553
	end -- 525
}) -- 485
GAMEMODE.CivilProtection = { -- 556
	[TEAM_SOCIOSEC] = true, -- 556
	[TEAM_WARDEN] = true -- 557
} -- 555
GAMEMODE.DefaultTeam = TEAM_GHOST -- 559
