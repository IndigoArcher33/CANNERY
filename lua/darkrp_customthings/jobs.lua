-- [yue]: darkrp_customthings\jobs.yue
local Config = GAMEMODE.Config -- 4
local set_bodygroup -- 10
set_bodygroup = function(ply, slot, val) -- 10
	if type(val) == "table" then -- 11
		val = val[math.random(1, #val)] -- 13
	end -- 11
	return ply:SetBodygroup(slot, val) -- 14
end -- 10
local open_player_menu -- 16
open_player_menu = function(ply) -- 16
	if not CLIENT then -- 17
		return -- 17
	end -- 17
	if lp:Alive() then -- 18
		return GAMEMODE:CreatePlayerMenu() -- 19
	else -- 21
		return GAMEMODE:Frighten() -- 21
	end -- 18
end -- 16
local open_action_menu -- 23
open_action_menu = function(ply) -- 23
	if not CLIENT then -- 24
		return -- 24
	end -- 24
	local tr = GAMEMODE:GetHandTrace(ply, 80) -- 25
	return GAMEMODE:OpenActionMenu(tr.HitPos, tr.Entity) -- 26
end -- 23
TEAM_GHOST = DarkRP.createJob("Ghost", { -- 29
	color = Color(150, 150, 150), -- 29
	model = "models/player/skeleton.mdl", -- 30
	description = "A lost soul.", -- 31
	instant_respawn = true, -- 32
	weapons = { }, -- 33
	command = "ghost", -- 34
	salary = 1, -- 35
	max = 0, -- 36
	cost = 0, -- 37
	use_machines = false, -- 38
	speech_sounds = { -- 39
		"ambient/voices/squeal1.wav" -- 39
	}, -- 39
	crosstext = function(ply) -- 40
		local text = "OH SOTLA,\nTHE HORROR." -- 42
		do -- 43
			local _exp_0 = lp:Team() -- 43
			if TEAM_KORPSMAN == _exp_0 then -- 44
				text = "Evil spirits wander!\n<wiggle>Not on my shift." -- 45
			elseif TEAM_GHOST == _exp_0 then -- 46
				text = "We're the same,\nyou and I." -- 47
			end -- 47
		end -- 47
		return { -- 48
			text = text, -- 48
			font = "Spleen_Label_Small" -- 48
		} -- 48
	end, -- 40
	first_names = { -- 49
		"Suffering", -- 49
		"Fear", -- 49
		"Agony", -- 49
		"Malice", -- 49
		"Hatred", -- 49
		"Grief", -- 49
		"Pain", -- 49
		"Despair", -- 49
		"Rage" -- 49
	}, -- 49
	ShowSpare1 = function(ply) -- 52
		if CLIENT then -- 53
			return ply:Notify("<c=0,200,0>YOU HAVE " .. tostring(ply:GetStemCells()) .. " STEM CELLS.") -- 54
		end -- 53
	end, -- 52
	ShowSpare2 = function(ply) -- 55
		local nearby = ents.FindInSphere(ply:GetPos(), 16) -- 56
		local found -- 57
		for _index_0 = 1, #nearby do -- 58
			local ent = nearby[_index_0] -- 58
			if ent:GetClass():find("portal/spawn") then -- 59
				found = ent -- 60
				break -- 61
			end -- 59
		end -- 61
		if not (found and IsValid(found)) then -- 62
			if CLIENT then -- 63
				return GAMEMODE:Frighten() -- 64
			else -- 66
				return ply:Notify("<c=200,0,0>There is no purpose in life near me.") -- 66
			end -- 63
		elseif SERVER then -- 67
			return found:Use(ply) -- 68
		end -- 62
	end, -- 55
	PlayerLoadout = function(ply) -- 69
		ply:ClearOddities() -- 71
		ply:SetNWInt("evilrp_gasmask", 0) -- 72
		return true -- 73
	end, -- 69
	ColorMod = function(ply) -- 74
		local abs, cos, sin = math.abs, math.cos, math.sin -- 75
		local ct = CurTime() -- 76
		local tab = { -- 78
			["$pp_colour_addr"] = 0, -- 78
			["$pp_colour_addg"] = 0, -- 79
			["$pp_colour_addb"] = 0, -- 80
			["$pp_colour_brightness"] = 0 + (-0.01 * cos(ct)), -- 81
			["$pp_colour_contrast"] = 0.6 + (abs(sin(ct * 0.166)) * 0.5), -- 82
			["$pp_colour_colour"] = 0, -- 83
			["$pp_colour_mulr"] = 0 + abs(sin(ct * 0.789)), -- 84
			["$pp_colour_mulg"] = 0, -- 85
			["$pp_colour_mulb"] = 0 -- 86
		} -- 77
		return tab -- 87
	end -- 74
}) -- 28
do -- 89
	local _class_0 -- 89
	local _parent_0 = SOUND -- 89
	local _base_0 = { -- 89
		sound = "placenta/bonehead_aggrod4.wav", -- 91
		pitch = { -- 91
			200, -- 91
			250 -- 91
		} -- 89
	} -- 89
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 91
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 89
			_base_0[_key_0] = _val_0 -- 89
		end -- 89
	end -- 91
	if _base_0.__index == nil then -- 89
		_base_0.__index = _base_0 -- 89
	end -- 91
	setmetatable(_base_0, _parent_0.__base) -- 89
	_class_0 = setmetatable({ -- 89
		__init = function(self, ...) -- 89
			return _class_0.__parent.__init(self, ...) -- 89
		end, -- 89
		__base = _base_0, -- 89
		__name = "SpeechBonehead", -- 89
		__parent = _parent_0 -- 89
	}, { -- 89
		__index = function(cls, name) -- 89
			local val = rawget(_base_0, name) -- 89
			if val == nil then -- 89
				local parent = rawget(cls, "__parent") -- 89
				if parent then -- 89
					return parent[name] -- 89
				end -- 89
			else -- 89
				return val -- 89
			end -- 89
		end, -- 89
		__call = function(cls, ...) -- 89
			local _self_0 = setmetatable({ }, _base_0) -- 89
			cls.__init(_self_0, ...) -- 89
			return _self_0 -- 89
		end -- 89
	}) -- 89
	_base_0.__class = _class_0 -- 89
	if _parent_0.__inherited then -- 89
		_parent_0.__inherited(_parent_0, _class_0) -- 89
	end -- 89
	SpeechBonehead = _class_0 -- 89
end -- 91
TEAM_BONEHEAD = DarkRP.createJob("Bonehead", { -- 94
	color = Color(150, 150, 150), -- 94
	model = "models/splinks/thug2/skaters/phil.mdl", -- 95
	description = "my big dirty azz.", -- 96
	instant_respawn = true, -- 97
	command = "bonehead", -- 98
	salary = 1, -- 99
	max = 0, -- 100
	speech_sounds = "SpeechBonehead", -- 101
	hurt_sounds = (function() -- 102
		local _accum_0 = { } -- 102
		local _len_0 = 1 -- 102
		for i = 1, 2 do -- 102
			_accum_0[_len_0] = "placenta/bonehead_slice" .. tostring(i) .. ".wav" -- 102
			_len_0 = _len_0 + 1 -- 102
		end -- 102
		return _accum_0 -- 102
	end)(), -- 102
	become_sounds = (function() -- 103
		local _accum_0 = { } -- 103
		local _len_0 = 1 -- 103
		for i = 1, 4 do -- 103
			_accum_0[_len_0] = "placenta/bonehead_aggrod" .. tostring(i) .. ".wav" -- 103
			_len_0 = _len_0 + 1 -- 103
		end -- 103
		return _accum_0 -- 103
	end)(), -- 103
	crosstext = function(ply) -- 104
		local text = "Don't panic." -- 105
		do -- 106
			local _exp_0 = lp:Team() -- 106
			if TEAM_KONVICT == _exp_0 then -- 107
				text = "Oh no! He's real!" -- 108
			elseif TEAM_SOCIOSEC == _exp_0 then -- 109
				text = "Oh boy." -- 110
			elseif TEAM_SURGEON == _exp_0 then -- 111
				text = "Oh no! It happened again!" -- 112
			elseif TEAM_WARDEN == _exp_0 then -- 113
				text = "Ha. It happened again." -- 114
			elseif TEAM_GHOST == _exp_0 then -- 115
				text = "Lookin' good." -- 116
			elseif TEAM_BONEHEAD == _exp_0 then -- 117
				text = "THERE'S ANOTHER ONE." -- 118
			end -- 118
		end -- 118
		return { -- 119
			text = text, -- 119
			font = "Spleen_Label_Small" -- 119
		}, false -- 119
	end, -- 104
	first_names = { -- 120
		"Phil" -- 120
	}, -- 120
	last_names = { -- 121
		"Margera" -- 121
	}, -- 121
	no_needs = true, -- 122
	hint = "You are a truly pissed off skeleton. Go get 'em!", -- 123
	bar_names = { -- 125
		health = "MARGERA POWER" -- 125
	}, -- 124
	bar_colors = { -- 127
		health = Color(200, 0, 0) -- 127
	}, -- 126
	RenderScreenspaceEffects = function(ply) -- 128
		local ct = CurTime() -- 129
		DrawMotionBlur(0.25, 0.2, 0.3) -- 130
		return DrawSharpen(1 * math.sin(ct), 2 * math.random(0.8, 1.2)) -- 131
	end, -- 128
	ColorMod = function(ply) -- 132
		local abs, cos, sin = math.abs, math.cos, math.sin -- 133
		local ct = CurTime() -- 134
		local tab = { -- 136
			["$pp_colour_addr"] = 0.1, -- 136
			["$pp_colour_addg"] = 0, -- 137
			["$pp_colour_addb"] = 0, -- 138
			["$pp_colour_brightness"] = 0 + (-0.01 * cos(ct)), -- 139
			["$pp_colour_contrast"] = 1.6 + (abs(sin(ct * 0.166)) * 0.5), -- 140
			["$pp_colour_colour"] = 0, -- 141
			["$pp_colour_mulr"] = 0 + abs(sin(ct * 0.789)), -- 142
			["$pp_colour_mulg"] = 0, -- 143
			["$pp_colour_mulb"] = 0 -- 144
		} -- 135
		return tab -- 145
	end, -- 132
	ShowSpare1 = function() -- 146
		if CLIENT then -- 147
			return GAMEMODE:Frighten() -- 148
		end -- 147
	end, -- 146
	ShowSpare2 = function() -- 149
		if CLIENT then -- 150
			return GAMEMODE:Frighten() -- 151
		end -- 150
	end, -- 149
	PlayerLoadout = function(ply) -- 152
		ply:SetNWInt("evilrp_gasmask", 0) -- 153
		ply:Give("evilrp_melee/hands/boneclaws") -- 154
		return true -- 155
	end, -- 152
	HandleRagdoll = function(rag, ply) -- 156
		return rag:SetNWInt("decomp_stage", DSTAGE_BONES) -- 157
	end -- 156
}) -- 93
TEAM_KONVICT = DarkRP.createJob("Konvict", { -- 160
	color = Color(20, 150, 20), -- 160
	model = { -- 161
		"models/skum/player/scurvy.mdl", -- 161
		"models/skum/player/dementia.mdl", -- 162
		"models/skum/player/leprosy.mdl", -- 163
		"models/skum/player/cirrhosis.mdl" -- 164
	}, -- 161
	description = "Common inmate.\nThe citizens of the station.", -- 165
	weapons = { }, -- 166
	command = "konvict", -- 167
	salary = 1, -- 168
	max = 0, -- 169
	hasLicense = false, -- 170
	candemote = false, -- 171
	category = "Indebted Inmates", -- 172
	speech_sounds = function(ply) -- 173
		local sounds -- 174
		do -- 174
			local _exp_0 = ply:GetModel() -- 174
			if "models/skum/player/scurvy.mdl" == _exp_0 then -- 175
				do -- 176
					local _accum_0 = { } -- 176
					local _len_0 = 1 -- 176
					for i = 1, 3 do -- 176
						_accum_0[_len_0] = "placenta/speech/korps" .. tostring(i) .. ".wav" -- 176
						_len_0 = _len_0 + 1 -- 176
					end -- 176
					sounds = _accum_0 -- 176
				end -- 176
			elseif "models/skum/player/dementia.mdl" == _exp_0 then -- 177
				do -- 178
					local _accum_0 = { } -- 178
					local _len_0 = 1 -- 178
					for i = 1, 4 do -- 178
						_accum_0[_len_0] = "placenta/speech/sentinel" .. tostring(i) .. ".wav" -- 178
						_len_0 = _len_0 + 1 -- 178
					end -- 178
					sounds = _accum_0 -- 178
				end -- 178
			elseif "models/skum/player/leprosy.mdl" == _exp_0 then -- 179
				do -- 180
					local _accum_0 = { } -- 180
					local _len_0 = 1 -- 180
					for i = 1, 4 do -- 180
						_accum_0[_len_0] = "placenta/speech/cult" .. tostring(i) .. ".wav" -- 180
						_len_0 = _len_0 + 1 -- 180
					end -- 180
					sounds = _accum_0 -- 180
				end -- 180
			elseif "models/skum/player/cirrhosis.mdl" == _exp_0 then -- 181
				do -- 182
					local _accum_0 = { } -- 182
					local _len_0 = 1 -- 182
					for i = 1, 4 do -- 182
						_accum_0[_len_0] = "placenta/speech/prisoner" .. tostring(i) .. ".wav" -- 182
						_len_0 = _len_0 + 1 -- 182
					end -- 182
					sounds = _accum_0 -- 182
				end -- 182
			else -- 184
				do -- 184
					local _accum_0 = { } -- 184
					local _len_0 = 1 -- 184
					for i = 1, 3 do -- 184
						_accum_0[_len_0] = "npc/stalker/stalker_pain" .. tostring(i) .. ".wav" -- 184
						_len_0 = _len_0 + 1 -- 184
					end -- 184
					sounds = _accum_0 -- 184
				end -- 184
			end -- 185
		end -- 185
		return sounds[math.random(1, #sounds)] -- 186
	end, -- 173
	hurt_sounds = (function() -- 187
		local _accum_0 = { } -- 187
		local _len_0 = 1 -- 187
		for i = 1, 5 do -- 187
			_accum_0[_len_0] = "placenta/pain/prole" .. tostring(i) .. ".wav" -- 187
			_len_0 = _len_0 + 1 -- 187
		end -- 187
		return _accum_0 -- 187
	end)(), -- 187
	become_sounds = (function() -- 188
		local _accum_0 = { } -- 188
		local _len_0 = 1 -- 188
		for i = 1, 3 do -- 188
			_accum_0[_len_0] = "npc/zombie/zombie_alert" .. tostring(i) .. ".wav" -- 188
			_len_0 = _len_0 + 1 -- 188
		end -- 188
		return _accum_0 -- 188
	end)(), -- 188
	death_sounds = (function() -- 189
		local _accum_0 = { } -- 189
		local _len_0 = 1 -- 189
		for i = 1, 3 do -- 189
			_accum_0[_len_0] = "placenta/death/prole" .. tostring(i) .. ".wav" -- 189
			_len_0 = _len_0 + 1 -- 189
		end -- 189
		return _accum_0 -- 189
	end)(), -- 189
	crosstext = function(ply) -- 190
		local text = "Don't panic." -- 191
		do -- 192
			local _exp_0 = lp:Team() -- 192
			if TEAM_KONVICT == _exp_0 then -- 193
				text = "United in labor?" -- 194
			elseif TEAM_SOCIOSEC == _exp_0 then -- 195
				text = "Keep the fear\nin their hearts." -- 196
			elseif TEAM_SURGEON == _exp_0 then -- 197
				text = "United in konviction?" -- 198
			elseif TEAM_WARDEN == _exp_0 then -- 199
				text = "Is he working hard enough?" -- 200
			elseif TEAM_GHOST == _exp_0 then -- 201
				text = "Sad, but funny." -- 202
			elseif TEAM_BONEHEAD == _exp_0 then -- 203
				text = "SKIN...!" -- 204
			end -- 204
		end -- 204
		return { -- 205
			text = text, -- 205
			font = "Spleen_Label_Small" -- 205
		}, false -- 205
	end, -- 190
	first_names = { -- 206
		"Bender", -- 206
		"Daimler", -- 206
		"Hammer", -- 206
		"Clay", -- 206
		"Coker", -- 206
		"Cutter", -- 206
		"Scrapper", -- 206
		"Glover", -- 206
		"Butcher", -- 206
		"Brick", -- 206
		"Mortar", -- 206
		"Slab", -- 206
		"Rebar", -- 206
		"Rotor", -- 206
		"Morphine", -- 206
		"Orphan", -- 206
		"Retch", -- 206
		"Prybar", -- 206
		"Heckler", -- 206
		"Meter", -- 206
		"Driver", -- 206
		"Strabag", -- 206
		"Crusher", -- 206
		"Rolf", -- 206
		"Dozer", -- 206
		"Ratchet", -- 206
		"Plier", -- 206
		"Loader", -- 206
		"Miller", -- 206
		"Welder", -- 206
		"Striker", -- 206
		"Grinder", -- 206
		"Crash", -- 206
		"Squibs", -- 206
		"Butch", -- 206
		"Guy", -- 206
		"Kyler", -- 206
		"Clark", -- 206
		"Eisen", -- 206
		"Elsen", -- 206
		"Stoker", -- 206
		"Twakky", -- 206
		"Chip", -- 206
		"Rick", -- 206
		"Klack", -- 206
		"Axel", -- 206
		"Greasy", -- 206
		"Sin", -- 206
		"Korb" -- 206
	}, -- 206
	last_names = { -- 207
		"Dynamite", -- 207
		"Sledge", -- 207
		"Stamp", -- 207
		"Morgue", -- 207
		"Graves", -- 207
		"Drone", -- 207
		"Drill", -- 207
		"Chain", -- 207
		"Forge", -- 207
		"Benzo", -- 207
		"Oxide", -- 207
		"Memantine", -- 207
		"Dextrom", -- 207
		"Datura", -- 207
		"Beatnik", -- 207
		"Dasa", -- 207
		"Dragline", -- 207
		"Jack", -- 207
		"Pan", -- 207
		"Pumice", -- 207
		"Groovelock", -- 207
		"Mallet", -- 207
		"Wright", -- 207
		"Timbrend", -- 207
		"Peat", -- 207
		"Typhus", -- 207
		"Mumps", -- 207
		"Diligent", -- 207
		"Hexogen", -- 207
		"Semtex", -- 207
		"Pentolite", -- 207
		"Torpex", -- 207
		"Guncotton", -- 207
		"Serf", -- 207
		"Pilot", -- 207
		"Hackbone", -- 207
		"Hacksalt", -- 207
		"Hackstone", -- 207
		"Lunchman", -- 207
		"Toolman", -- 207
		"Pitman", -- 207
		"Steele", -- 207
		"Swanton", -- 207
		"Deathtrap", -- 207
		"Failure", -- 207
		"Mud", -- 207
		"Sludge", -- 207
		"Grease", -- 207
		"Moonshine", -- 207
		"Viscera", -- 207
		"Leech", -- 207
		"Torson", -- 207
		"Gruesome", -- 207
		"Corpsington", -- 207
		"Cadaverelli" -- 207
	}, -- 207
	special_name = "Meatwad", -- 208
	special_name_chance = 1000, -- 209
	ShowSpare1 = open_player_menu, -- 210
	ShowSpare2 = open_action_menu, -- 211
	PlayerLoadout = function(ply) -- 212
		ply:ClearOddities() -- 213
		ply:AddOddity(ODDITY.list[math.random(#ODDITY.list)]) -- 214
		ply:ClearPersonas() -- 215
		ply:AddPersona(PERSONA.list[math.random(#PERSONA.list)]) -- 216
		if ply:HasOddity(ODDITY_SKUMBORN) then -- 217
			ply:SetModel("models/skum/player/sepsis.mdl") -- 218
		end -- 217
		for slot, val in pairs({ -- 221
			[0] = 0, -- 221
			[1] = 0, -- 223
			[2] = 0, -- 225
			[3] = { -- 227
				0, -- 227
				2, -- 227
				6, -- 227
				9 -- 227
			}, -- 227
			[4] = 0, -- 229
			[5] = 0, -- 231
			[6] = 0, -- 233
			[7] = 0, -- 235
			[8] = { -- 237
				0, -- 237
				1, -- 237
				2, -- 237
				3, -- 237
				4, -- 237
				5 -- 237
			}, -- 237
			[9] = 0 -- 239
		}) do -- 240
			set_bodygroup(ply, slot, val) -- 219
		end -- 219
		local skins = { -- 241
			1, -- 241
			2, -- 241
			3, -- 241
			5, -- 241
			6, -- 241
			7, -- 241
			8, -- 241
			9, -- 241
			10 -- 241
		} -- 241
		ply:SetSkin(skins[math.random(1, #skins)]) -- 242
		return false -- 243
	end -- 212
}) -- 159
TEAM_SOCIOSEC = DarkRP.createJob("SocioSec", { -- 246
	color = Color(25, 170, 0), -- 246
	model = { -- 247
		"models/skum/player/scurvy.mdl", -- 247
		"models/skum/player/dementia.mdl", -- 248
		"models/skum/player/leprosy.mdl", -- 249
		"models/skum/player/cirrhosis.mdl" -- 250
	}, -- 247
	description = "The Kommission's security.\nPrevents social disorder,\ncompany property is above life.", -- 251
	weapons = { -- 252
		"evilrp_weapon/pacifier", -- 252
		"simple_hl2_stunstick", -- 252
		"door_ram" -- 252
	}, -- 252
	command = "ss", -- 253
	salary = 1, -- 254
	max = 6, -- 255
	hasLicense = true, -- 256
	ammo = { -- 258
		pistol = 60 -- 258
	}, -- 257
	category = "Kommission", -- 259
	speech_sounds = function(ply) -- 260
		local sounds -- 261
		do -- 261
			local _exp_0 = ply:GetModel() -- 261
			if "models/skum/player/scurvy.mdl" == _exp_0 then -- 262
				do -- 263
					local _accum_0 = { } -- 263
					local _len_0 = 1 -- 263
					for i = 1, 3 do -- 263
						_accum_0[_len_0] = "placenta/speech/korps" .. tostring(i) .. ".wav" -- 263
						_len_0 = _len_0 + 1 -- 263
					end -- 263
					sounds = _accum_0 -- 263
				end -- 263
			elseif "models/skum/player/dementia.mdl" == _exp_0 then -- 264
				do -- 265
					local _accum_0 = { } -- 265
					local _len_0 = 1 -- 265
					for i = 1, 4 do -- 265
						_accum_0[_len_0] = "placenta/speech/sentinel" .. tostring(i) .. ".wav" -- 265
						_len_0 = _len_0 + 1 -- 265
					end -- 265
					sounds = _accum_0 -- 265
				end -- 265
			elseif "models/skum/player/leprosy.mdl" == _exp_0 then -- 266
				do -- 267
					local _accum_0 = { } -- 267
					local _len_0 = 1 -- 267
					for i = 1, 4 do -- 267
						_accum_0[_len_0] = "placenta/speech/cult" .. tostring(i) .. ".wav" -- 267
						_len_0 = _len_0 + 1 -- 267
					end -- 267
					sounds = _accum_0 -- 267
				end -- 267
			elseif "models/skum/player/cirrhosis.mdl" == _exp_0 then -- 268
				do -- 269
					local _accum_0 = { } -- 269
					local _len_0 = 1 -- 269
					for i = 1, 4 do -- 269
						_accum_0[_len_0] = "placenta/speech/prisoner" .. tostring(i) .. ".wav" -- 269
						_len_0 = _len_0 + 1 -- 269
					end -- 269
					sounds = _accum_0 -- 269
				end -- 269
			else -- 271
				do -- 271
					local _accum_0 = { } -- 271
					local _len_0 = 1 -- 271
					for i = 1, 3 do -- 271
						_accum_0[_len_0] = "npc/stalker/stalker_pain" .. tostring(i) .. ".wav" -- 271
						_len_0 = _len_0 + 1 -- 271
					end -- 271
					sounds = _accum_0 -- 271
				end -- 271
			end -- 272
		end -- 272
		return sounds[math.random(1, #sounds)] -- 273
	end, -- 260
	hurt_sounds = (function() -- 274
		local _accum_0 = { } -- 274
		local _len_0 = 1 -- 274
		for i = 1, 4 do -- 274
			_accum_0[_len_0] = "placenta/pain/sanitar" .. tostring(i) .. ".wav" -- 274
			_len_0 = _len_0 + 1 -- 274
		end -- 274
		return _accum_0 -- 274
	end)(), -- 274
	become_sounds = (function() -- 275
		local _accum_0 = { } -- 275
		local _len_0 = 1 -- 275
		for i = 1, 15 do -- 275
			_accum_0[_len_0] = "ambient/levels/prison/radio_random" .. tostring(i) .. ".wav" -- 275
			_len_0 = _len_0 + 1 -- 275
		end -- 275
		return _accum_0 -- 275
	end)(), -- 275
	crosstext = function(ply) -- 276
		local text = "Don't panic." -- 277
		do -- 278
			local _exp_0 = lp:Team() -- 278
			if TEAM_KONVICT == _exp_0 then -- 279
				text = "The Cell is here." -- 280
			elseif TEAM_SOCIOSEC == _exp_0 then -- 281
				text = "One of my only\n friends here." -- 282
			elseif TEAM_SURGEON == _exp_0 then -- 283
				text = "Beware of the PIGS." -- 284
			elseif TEAM_WARDEN == _exp_0 then -- 285
				text = "A tentacle of mine." -- 286
			elseif TEAM_GHOST == _exp_0 then -- 287
				text = "Evil, stupid,\n maybe both." -- 288
			elseif TEAM_BONEHEAD == _exp_0 then -- 289
				text = "DANGER." -- 290
			end -- 290
		end -- 290
		return { -- 291
			text = text, -- 291
			font = "Spleen_Label_Small" -- 291
		}, true -- 291
	end, -- 276
	first_names = { -- 292
		"Cleaner", -- 292
		"Janitor", -- 292
		"Officer", -- 292
		"Sanitator", -- 292
		"Purifier", -- 292
		"Filter", -- 292
		"Operator", -- 292
		"Enforcer", -- 292
		"Disinfectant", -- 292
		"Antiseptic", -- 292
		"Cleanser", -- 292
		"Sentry", -- 292
		"Scrub" -- 292
	}, -- 292
	arms_model = "models/weapons/c_arms_refugee.mdl", -- 293
	GenerateName = function(self, ply) -- 294
		local unit_id = math.random(1, 999) -- 295
		if unit_id < 10 then -- 296
			unit_id = "00" .. tostring(unit_id) -- 297
		elseif unit_id < 100 then -- 298
			unit_id = "0" .. tostring(unit_id) -- 299
		else -- 301
			unit_id = tostring(unit_id) -- 301
		end -- 296
		return self.first_names[math.random(1, #self.first_names)] .. " #" .. unit_id -- 302
	end, -- 294
	ShowSpare1 = open_player_menu, -- 303
	ShowSpare2 = open_action_menu, -- 304
	bar_names = { -- 306
		health = "resolve" -- 306
	}, -- 305
	PlayerLoadout = function(ply) -- 307
		ply:ClearOddities() -- 308
		ply:AddOddity(ODDITY.list[math.random(#ODDITY.list)]) -- 309
		if ply:HasOddity(ODDITY_SKUMBORN) then -- 310
			ply:SetModel("models/skum/player/sepsis.mdl") -- 311
		end -- 310
		for slot, val in pairs({ -- 314
			[0] = 0, -- 314
			[1] = 2, -- 316
			[2] = 11, -- 318
			[3] = 1, -- 320
			[4] = 0, -- 322
			[5] = 0, -- 324
			[6] = 1, -- 326
			[7] = 0, -- 328
			[8] = { -- 330
				7, -- 330
				8 -- 330
			}, -- 330
			[9] = { -- 332
				1, -- 332
				2 -- 332
			} -- 332
		}) do -- 333
			set_bodygroup(ply, slot, val) -- 312
		end -- 312
		ply:SetSkin(4) -- 334
		ply:SetNWInt("evilrp_gasmask", 1) -- 335
		return false -- 336
	end -- 307
}) -- 245
TEAM_URCHIN = DarkRP.createJob("Urchin", { -- 339
	color = Color(255, 140, 0), -- 339
	model = { -- 340
		"models/skum/player/scurvy.mdl", -- 340
		"models/skum/player/dementia.mdl", -- 341
		"models/skum/player/leprosy.mdl", -- 342
		"models/skum/player/cirrhosis.mdl" -- 343
	}, -- 340
	description = "A Kommission-sponsored merchant.\nControl them through their money.", -- 344
	weapons = { }, -- 345
	command = "urchin", -- 346
	salary = 1, -- 347
	max = 4, -- 348
	hasLicense = false, -- 349
	category = "Indebted Inmates", -- 350
	speech_sounds = function(ply) -- 351
		local sounds -- 352
		do -- 352
			local _exp_0 = ply:GetModel() -- 352
			if "models/skum/player/scurvy.mdl" == _exp_0 then -- 353
				do -- 354
					local _accum_0 = { } -- 354
					local _len_0 = 1 -- 354
					for i = 1, 3 do -- 354
						_accum_0[_len_0] = "placenta/speech/korps" .. tostring(i) .. ".wav" -- 354
						_len_0 = _len_0 + 1 -- 354
					end -- 354
					sounds = _accum_0 -- 354
				end -- 354
			elseif "models/skum/player/dementia.mdl" == _exp_0 then -- 355
				do -- 356
					local _accum_0 = { } -- 356
					local _len_0 = 1 -- 356
					for i = 1, 4 do -- 356
						_accum_0[_len_0] = "placenta/speech/sentinel" .. tostring(i) .. ".wav" -- 356
						_len_0 = _len_0 + 1 -- 356
					end -- 356
					sounds = _accum_0 -- 356
				end -- 356
			elseif "models/skum/player/leprosy.mdl" == _exp_0 then -- 357
				do -- 358
					local _accum_0 = { } -- 358
					local _len_0 = 1 -- 358
					for i = 1, 4 do -- 358
						_accum_0[_len_0] = "placenta/speech/cult" .. tostring(i) .. ".wav" -- 358
						_len_0 = _len_0 + 1 -- 358
					end -- 358
					sounds = _accum_0 -- 358
				end -- 358
			elseif "models/skum/player/cirrhosis.mdl" == _exp_0 then -- 359
				do -- 360
					local _accum_0 = { } -- 360
					local _len_0 = 1 -- 360
					for i = 1, 4 do -- 360
						_accum_0[_len_0] = "placenta/speech/prisoner" .. tostring(i) .. ".wav" -- 360
						_len_0 = _len_0 + 1 -- 360
					end -- 360
					sounds = _accum_0 -- 360
				end -- 360
			else -- 362
				do -- 362
					local _accum_0 = { } -- 362
					local _len_0 = 1 -- 362
					for i = 1, 3 do -- 362
						_accum_0[_len_0] = "npc/stalker/stalker_pain" .. tostring(i) .. ".wav" -- 362
						_len_0 = _len_0 + 1 -- 362
					end -- 362
					sounds = _accum_0 -- 362
				end -- 362
			end -- 362
		end -- 362
	end, -- 351
	first_names = { -- 363
		"Kanan", -- 363
		"Merce", -- 363
		"Ameel", -- 363
		"Otis", -- 363
		"Cedric", -- 363
		"Edwin", -- 363
		"Floy", -- 363
		"Benjamin", -- 363
		"Fortune", -- 363
		"William", -- 363
		"Thomas", -- 363
		"Dean", -- 363
		"Aurum", -- 363
		"Klep" -- 363
	}, -- 363
	last_names = { -- 364
		"Chapman", -- 364
		"Merchant", -- 364
		"Cash", -- 364
		"Keeper", -- 364
		"Bones", -- 364
		"Ryker", -- 364
		"Plutarch", -- 364
		"Nasir", -- 364
		"Greenback", -- 364
		"Grocer", -- 364
		"Flanders", -- 364
		"Hooper", -- 364
		"Watto", -- 364
		"Loman", -- 364
		"Stehlen", -- 364
		"Reichmann", -- 364
		"Kaufmann" -- 364
	}, -- 364
	special_name = "Unfortunate Shopkeep", -- 365
	special_name_chance = 1000, -- 366
	ShowSpare1 = open_player_menu, -- 367
	ShowSpare2 = open_action_menu, -- 368
	bar_names = { -- 370
		health = "insurance" -- 370
	}, -- 369
	PlayerLoadout = function(ply) -- 371
		ply:ClearOddities() -- 372
		ply:AddOddity(ODDITY.list[math.random(#ODDITY.list)]) -- 373
		if ply:HasOddity(ODDITY_SKUMBORN) then -- 374
			ply:SetModel("models/skum/player/sepsis.mdl") -- 375
		end -- 374
		for slot, val in pairs({ -- 378
			[0] = 0, -- 378
			[1] = 0, -- 380
			[2] = { -- 382
				3, -- 382
				5, -- 382
				16 -- 382
			}, -- 382
			[3] = 22, -- 384
			[4] = 0, -- 386
			[5] = 0, -- 388
			[6] = 1, -- 390
			[7] = 0, -- 392
			[8] = { -- 394
				0, -- 394
				1, -- 394
				2, -- 394
				3, -- 394
				4, -- 394
				5 -- 394
			}, -- 394
			[9] = 0 -- 396
		}) do -- 397
			set_bodygroup(ply, slot, val) -- 376
		end -- 376
		local skins = { -- 398
			2, -- 398
			4, -- 398
			5, -- 398
			6, -- 398
			7, -- 398
			8, -- 398
			9, -- 398
			10, -- 398
			11, -- 398
			12, -- 398
			13, -- 398
			14, -- 398
			15 -- 398
		} -- 398
		ply:SetSkin(skins[math.random(1, #skins)]) -- 399
		return false -- 400
	end -- 371
}) -- 338
TEAM_SURGEON = DarkRP.createJob("Surgeon", { -- 403
	color = Color(79, 150, 150), -- 403
	model = { -- 404
		"models/skum/player/scurvy.mdl", -- 404
		"models/skum/player/dementia.mdl", -- 405
		"models/skum/player/leprosy.mdl", -- 406
		"models/skum/player/cirrhosis.mdl" -- 407
	}, -- 404
	description = "You keep people alive in this prison.\nYou're still an inmate, self-preservation above all.", -- 408
	weapons = { -- 409
		"evilrp/medkit" -- 409
	}, -- 409
	command = "medic", -- 410
	salary = 1, -- 411
	max = 3, -- 412
	hasLicense = false, -- 413
	medic = true, -- 414
	category = "Indebted Inmates", -- 415
	speech_sounds = function(ply) -- 416
		local sounds -- 417
		do -- 417
			local _exp_0 = ply:GetModel() -- 417
			if "models/skum/player/scurvy.mdl" == _exp_0 then -- 418
				do -- 419
					local _accum_0 = { } -- 419
					local _len_0 = 1 -- 419
					for i = 1, 3 do -- 419
						_accum_0[_len_0] = "placenta/speech/korps" .. tostring(i) .. ".wav" -- 419
						_len_0 = _len_0 + 1 -- 419
					end -- 419
					sounds = _accum_0 -- 419
				end -- 419
			elseif "models/skum/player/dementia.mdl" == _exp_0 then -- 420
				do -- 421
					local _accum_0 = { } -- 421
					local _len_0 = 1 -- 421
					for i = 1, 4 do -- 421
						_accum_0[_len_0] = "placenta/speech/sentinel" .. tostring(i) .. ".wav" -- 421
						_len_0 = _len_0 + 1 -- 421
					end -- 421
					sounds = _accum_0 -- 421
				end -- 421
			elseif "models/skum/player/leprosy.mdl" == _exp_0 then -- 422
				do -- 423
					local _accum_0 = { } -- 423
					local _len_0 = 1 -- 423
					for i = 1, 4 do -- 423
						_accum_0[_len_0] = "placenta/speech/cult" .. tostring(i) .. ".wav" -- 423
						_len_0 = _len_0 + 1 -- 423
					end -- 423
					sounds = _accum_0 -- 423
				end -- 423
			elseif "models/skum/player/cirrhosis.mdl" == _exp_0 then -- 424
				do -- 425
					local _accum_0 = { } -- 425
					local _len_0 = 1 -- 425
					for i = 1, 4 do -- 425
						_accum_0[_len_0] = "placenta/speech/prisoner" .. tostring(i) .. ".wav" -- 425
						_len_0 = _len_0 + 1 -- 425
					end -- 425
					sounds = _accum_0 -- 425
				end -- 425
			elseif "models/skum/player/sepsis.mdl" == _exp_0 then -- 426
				do -- 427
					local _accum_0 = { } -- 427
					local _len_0 = 1 -- 427
					for i = 1, 4 do -- 427
						_accum_0[_len_0] = "placenta/speech/kommissar" .. tostring(i) .. ".wav" -- 427
						_len_0 = _len_0 + 1 -- 427
					end -- 427
					sounds = _accum_0 -- 427
				end -- 427
			end -- 427
		end -- 427
	end, -- 416
	hurt_sounds = (function() -- 428
		local _accum_0 = { } -- 428
		local _len_0 = 1 -- 428
		for i = 1, 4 do -- 428
			_accum_0[_len_0] = "placenta/pain/sanitar" .. tostring(i) .. ".wav" -- 428
			_len_0 = _len_0 + 1 -- 428
		end -- 428
		return _accum_0 -- 428
	end)(), -- 428
	become_sounds = { -- 429
		"items/suitchargeok1.wav" -- 429
	}, -- 429
	crosstext = function(ply) -- 430
		local text = "Don't panic." -- 431
		do -- 432
			local _exp_0 = lp:Team() -- 432
			if TEAM_KONVICT == _exp_0 then -- 433
				text = "Why are you even here?" -- 434
			elseif TEAM_SOCIOSEC == _exp_0 then -- 435
				text = "Better remember\nwho lets them live." -- 436
			elseif TEAM_SURGEON == _exp_0 then -- 437
				text = "Something to\nbe happy about." -- 438
			elseif TEAM_WARDEN == _exp_0 then -- 439
				text = "What a strange,\nselfless thing." -- 440
			elseif TEAM_GHOST == _exp_0 then -- 441
				text = "A respectable mortal." -- 442
			elseif TEAM_BONEHEAD == _exp_0 then -- 443
				text = "CONFUSING." -- 444
			end -- 444
		end -- 444
		return { -- 445
			text = text, -- 445
			font = "Spleen_Label_Small" -- 445
		}, true -- 445
	end, -- 430
	first_names = { -- 446
		"Dissector", -- 446
		"Retractor", -- 446
		"Suture", -- 446
		"Femur", -- 446
		"Cystic", -- 446
		"Rasp", -- 446
		"Ferrum", -- 446
		"Fascia", -- 446
		"Marrow", -- 446
		"Lienis", -- 446
		"Aorta", -- 446
		"Tunica", -- 446
		"Maxilla", -- 446
		"Sacrum", -- 446
		"Leach" -- 446
	}, -- 446
	last_names = { -- 447
		"Forceps", -- 447
		"Scalpel", -- 447
		"Curette", -- 447
		"Rongeur", -- 447
		"Trocar", -- 447
		"Babcock", -- 447
		"Duval", -- 447
		"Hemostat", -- 447
		"Ossis", -- 447
		"Caro", -- 447
		"Cadaver", -- 447
		"Sanguis", -- 447
		"Bilis", -- 447
		"Viscera", -- 447
		"Jugular", -- 447
		"Clavius" -- 447
	}, -- 447
	special_name = "Corpseman", -- 448
	special_name_chance = 1000, -- 449
	ShowSpare1 = open_player_menu, -- 450
	ShowSpare2 = open_action_menu, -- 451
	bar_names = { -- 453
		health = "Bio-reserves" -- 453
	}, -- 452
	PlayerLoadout = function(ply) -- 454
		ply:ClearOddities() -- 455
		ply:AddOddity(ODDITY.list[math.random(#ODDITY.list)]) -- 456
		if ply:HasOddity(ODDITY_SKUMBORN) then -- 457
			ply:SetModel("models/skum/player/sepsis.mdl") -- 458
		end -- 457
		ply:SetSkin(4) -- 459
		for slot, val in pairs({ -- 462
			[0] = 0, -- 462
			[1] = 0, -- 464
			[2] = { -- 466
				0, -- 466
				0, -- 466
				5, -- 466
				0 -- 466
			}, -- 466
			[3] = 0, -- 468
			[4] = 0, -- 470
			[5] = 0, -- 472
			[6] = 0, -- 474
			[7] = 2, -- 476
			[8] = 0, -- 478
			[9] = 2 -- 480
		}) do -- 481
			set_bodygroup(ply, slot, val) -- 460
		end -- 460
		return false -- 482
	end -- 454
}) -- 402
TEAM_WARDEN = DarkRP.createJob("Warden", { -- 485
	color = Color(150, 20, 20), -- 485
	model = { -- 486
		"models/skum/player/scurvy.mdl", -- 486
		"models/skum/player/dementia.mdl", -- 487
		"models/skum/player/leprosy.mdl", -- 488
		"models/skum/player/cirrhosis.mdl" -- 489
	}, -- 486
	description = "Rule with an iron fist.", -- 490
	command = "Warden", -- 491
	salary = 1, -- 492
	weapons = { -- 493
		"evilrp_weapon/novoluger" -- 493
	}, -- 493
	max = 1, -- 494
	weapons = { }, -- 495
	hasLicense = true, -- 496
	mayor = true, -- 497
	category = "Bureaukracy", -- 498
	speech_sounds = (function() -- 499
		local _accum_0 = { } -- 499
		local _len_0 = 1 -- 499
		for i = 1, 15 do -- 499
			_accum_0[_len_0] = "placenta/speech/chatter" .. tostring(i) .. ".ogg" -- 499
			_len_0 = _len_0 + 1 -- 499
		end -- 499
		return _accum_0 -- 499
	end)(), -- 499
	become_sounds = { -- 500
		"kidneydagger/broadcast1.wav" -- 500
	}, -- 500
	crosstext = function(ply) -- 501
		local text = "Don't panic." -- 502
		do -- 503
			local _exp_0 = lp:Team() -- 503
			if TEAM_KONVICT == _exp_0 then -- 504
				text = "Listen carefully." -- 505
			elseif TEAM_SOCIOSEC == _exp_0 then -- 506
				text = "Hail, hail!" -- 507
			elseif TEAM_SURGEON == _exp_0 then -- 508
				text = "Is he feeling okay?" -- 509
			elseif TEAM_WARDEN == _exp_0 then -- 510
				text = "Our strength\nshall prevail." -- 511
			elseif TEAM_GHOST == _exp_0 then -- 512
				text = "So full of lies." -- 513
			elseif TEAM_BONEHEAD == _exp_0 then -- 514
				text = "THERE HE IS!!" -- 515
			end -- 515
		end -- 515
		return { -- 516
			text = text, -- 516
			font = "Spleen_Label_Small" -- 516
		}, true -- 516
	end, -- 501
	first_names = ("Kommandant"), -- 517
	special_name = "Kamdonot", -- 518
	special_name_chance = 1000, -- 519
	ShowSpare1 = open_player_menu, -- 520
	ShowSpare2 = open_action_menu, -- 521
	bar_names = { -- 523
		health = "PRIDE" -- 523
	}, -- 522
	PlayerLoadout = function(ply) -- 524
		ply:ClearOddities() -- 525
		local oddities -- 526
		do -- 526
			local _accum_0 = { } -- 526
			local _len_0 = 1 -- 526
			for k, v in pairs(ODDITY.list) do -- 526
				if v ~= ODDITY_ILLITERACY then -- 526
					_accum_0[_len_0] = v -- 526
					_len_0 = _len_0 + 1 -- 526
				end -- 526
			end -- 526
			oddities = _accum_0 -- 526
		end -- 526
		ply:AddOddity(oddities[math.random(#oddities)]) -- 527
		for slot, val in pairs({ -- 530
			[0] = 0, -- 530
			[1] = 3, -- 532
			[2] = 21, -- 534
			[3] = 16, -- 536
			[4] = 0, -- 538
			[5] = 0, -- 540
			[6] = 8, -- 542
			[7] = 0, -- 544
			[8] = 0, -- 546
			[9] = 2 -- 548
		}) do -- 549
			set_bodygroup(ply, slot, val) -- 528
		end -- 528
		ply:SetNWInt("evilrp_gasmask", 4) -- 550
		ply:Give("evilrp_weapon/novoluger") -- 551
		return false -- 552
	end -- 524
}) -- 484
GAMEMODE.CivilProtection = { -- 555
	[TEAM_SOCIOSEC] = true, -- 555
	[TEAM_WARDEN] = true -- 556
} -- 554
GAMEMODE.DefaultTeam = TEAM_GHOST -- 558
