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
	speech_sounds = { -- 37
		"ambient/voices/squeal1.wav" -- 37
	}, -- 37
	crosstext = function(ply) -- 38
		local text = "OH SOTLA,\nTHE HORROR." -- 40
		do -- 41
			local _exp_0 = lp:Team() -- 41
			if TEAM_SURGEON == _exp_0 then -- 42
				text = "Evil spirits wander!\n<wiggle>Not on my shift." -- 43
			elseif TEAM_GHOST == _exp_0 then -- 44
				text = "We're the same,\nyou and I." -- 45
			end -- 45
		end -- 45
		return { -- 46
			text = text, -- 46
			font = "Spleen_Label_Small" -- 46
		} -- 46
	end, -- 38
	first_names = { -- 47
		"Suffering", -- 47
		"Fear", -- 47
		"Agony", -- 47
		"Malice", -- 47
		"Hatred", -- 47
		"Grief", -- 47
		"Pain", -- 47
		"Despair", -- 47
		"Rage" -- 47
	}, -- 47
	ShowSpare1 = function(ply) -- 50
		if CLIENT then -- 51
			return GAMEMODE:Frighten() -- 52
		end -- 51
	end, -- 50
	ShowSpare2 = function(ply) -- 53
		local nearby = ents.FindInSphere(ply:GetPos(), 16) -- 54
		local found -- 55
		for _index_0 = 1, #nearby do -- 56
			local ent = nearby[_index_0] -- 56
			if ent:GetClass():find("portal/spawn") then -- 57
				found = ent -- 58
				break -- 59
			end -- 57
		end -- 59
		if not (found and IsValid(found)) then -- 60
			if CLIENT then -- 61
				return GAMEMODE:Frighten() -- 62
			else -- 64
				return ply:Notify("<c=200,0,0>There is no purpose in life near me.") -- 64
			end -- 61
		elseif SERVER then -- 65
			return found:Use(ply) -- 66
		end -- 60
	end, -- 53
	PlayerLoadout = function(ply) -- 67
		ply:ClearOddities() -- 69
		ply:SetNWInt("evilrp_gasmask", 0) -- 70
		return true -- 71
	end, -- 67
	ColorMod = function(ply) -- 72
		local abs, cos, sin = math.abs, math.cos, math.sin -- 73
		local ct = CurTime() -- 74
		local tab = { -- 76
			["$pp_colour_addr"] = 0, -- 76
			["$pp_colour_addg"] = 0, -- 77
			["$pp_colour_addb"] = 0, -- 78
			["$pp_colour_brightness"] = 0 + (-0.01 * cos(ct)), -- 79
			["$pp_colour_contrast"] = 0.6 + (abs(sin(ct * 0.166)) * 0.5), -- 80
			["$pp_colour_colour"] = 0, -- 81
			["$pp_colour_mulr"] = 0 + abs(sin(ct * 0.789)), -- 82
			["$pp_colour_mulg"] = 0, -- 83
			["$pp_colour_mulb"] = 0 -- 84
		} -- 75
		return tab -- 85
	end -- 72
}) -- 28
do -- 87
	local _class_0 -- 87
	local _parent_0 = SOUND -- 87
	local _base_0 = { -- 87
		sound = "placenta/bonehead_aggrod4.wav", -- 89
		pitch = { -- 89
			200, -- 89
			250 -- 89
		} -- 87
	} -- 87
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 89
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 87
			_base_0[_key_0] = _val_0 -- 87
		end -- 87
	end -- 89
	if _base_0.__index == nil then -- 87
		_base_0.__index = _base_0 -- 87
	end -- 89
	setmetatable(_base_0, _parent_0.__base) -- 87
	_class_0 = setmetatable({ -- 87
		__init = function(self, ...) -- 87
			return _class_0.__parent.__init(self, ...) -- 87
		end, -- 87
		__base = _base_0, -- 87
		__name = "SpeechBonehead", -- 87
		__parent = _parent_0 -- 87
	}, { -- 87
		__index = function(cls, name) -- 87
			local val = rawget(_base_0, name) -- 87
			if val == nil then -- 87
				local parent = rawget(cls, "__parent") -- 87
				if parent then -- 87
					return parent[name] -- 87
				end -- 87
			else -- 87
				return val -- 87
			end -- 87
		end, -- 87
		__call = function(cls, ...) -- 87
			local _self_0 = setmetatable({ }, _base_0) -- 87
			cls.__init(_self_0, ...) -- 87
			return _self_0 -- 87
		end -- 87
	}) -- 87
	_base_0.__class = _class_0 -- 87
	if _parent_0.__inherited then -- 87
		_parent_0.__inherited(_parent_0, _class_0) -- 87
	end -- 87
	SpeechBonehead = _class_0 -- 87
end -- 89
TEAM_BONEHEAD = DarkRP.createJob("Bonehead", { -- 92
	color = Color(150, 150, 150), -- 92
	model = "models/splinks/thug2/skaters/phil.mdl", -- 93
	description = "my big dirty azz.", -- 94
	instant_respawn = true, -- 95
	command = "bonehead", -- 96
	salary = 1, -- 97
	max = 0, -- 98
	speech_sounds = "SpeechBonehead", -- 99
	hurt_sounds = (function() -- 100
		local _accum_0 = { } -- 100
		local _len_0 = 1 -- 100
		for i = 1, 2 do -- 100
			_accum_0[_len_0] = "placenta/bonehead_slice" .. tostring(i) .. ".wav" -- 100
			_len_0 = _len_0 + 1 -- 100
		end -- 100
		return _accum_0 -- 100
	end)(), -- 100
	become_sounds = (function() -- 101
		local _accum_0 = { } -- 101
		local _len_0 = 1 -- 101
		for i = 1, 4 do -- 101
			_accum_0[_len_0] = "placenta/bonehead_aggrod" .. tostring(i) .. ".wav" -- 101
			_len_0 = _len_0 + 1 -- 101
		end -- 101
		return _accum_0 -- 101
	end)(), -- 101
	crosstext = function(ply) -- 102
		local text = "Don't panic." -- 103
		do -- 104
			local _exp_0 = lp:Team() -- 104
			if TEAM_KONVICT == _exp_0 then -- 105
				text = "Oh no! He's real!" -- 106
			elseif TEAM_SOCIOSEC == _exp_0 then -- 107
				text = "Oh boy." -- 108
			elseif TEAM_SURGEON == _exp_0 then -- 109
				text = "Oh no! It happened again!" -- 110
			elseif TEAM_WARDEN == _exp_0 then -- 111
				text = "Ha. It happened again." -- 112
			elseif TEAM_GHOST == _exp_0 then -- 113
				text = "Lookin' good." -- 114
			elseif TEAM_BONEHEAD == _exp_0 then -- 115
				text = "THERE'S ANOTHER ONE." -- 116
			end -- 116
		end -- 116
		return { -- 117
			text = text, -- 117
			font = "Spleen_Label_Small" -- 117
		}, false -- 117
	end, -- 102
	first_names = { -- 118
		"Phil" -- 118
	}, -- 118
	last_names = { -- 119
		"Margera" -- 119
	}, -- 119
	no_needs = true, -- 120
	hint = "You are a truly pissed off skeleton. Go get 'em!", -- 121
	bar_names = { -- 123
		health = "MARGERA POWER" -- 123
	}, -- 122
	bar_colors = { -- 125
		health = Color(200, 0, 0) -- 125
	}, -- 124
	RenderScreenspaceEffects = function(ply) -- 126
		local ct = CurTime() -- 127
		DrawMotionBlur(0.25, 0.2, 0.3) -- 128
		return DrawSharpen(1 * math.sin(ct), 2 * math.random(0.8, 1.2)) -- 129
	end, -- 126
	ColorMod = function(ply) -- 130
		local abs, cos, sin = math.abs, math.cos, math.sin -- 131
		local ct = CurTime() -- 132
		local tab = { -- 134
			["$pp_colour_addr"] = 0.1, -- 134
			["$pp_colour_addg"] = 0, -- 135
			["$pp_colour_addb"] = 0, -- 136
			["$pp_colour_brightness"] = 0 + (-0.01 * cos(ct)), -- 137
			["$pp_colour_contrast"] = 1.6 + (abs(sin(ct * 0.166)) * 0.5), -- 138
			["$pp_colour_colour"] = 0, -- 139
			["$pp_colour_mulr"] = 0 + abs(sin(ct * 0.789)), -- 140
			["$pp_colour_mulg"] = 0, -- 141
			["$pp_colour_mulb"] = 0 -- 142
		} -- 133
		return tab -- 143
	end, -- 130
	ShowSpare1 = function() -- 144
		if CLIENT then -- 145
			return GAMEMODE:Frighten() -- 146
		end -- 145
	end, -- 144
	ShowSpare2 = function() -- 147
		if CLIENT then -- 148
			return GAMEMODE:Frighten() -- 149
		end -- 148
	end, -- 147
	PlayerLoadout = function(ply) -- 150
		ply:SetNWInt("evilrp_gasmask", 0) -- 151
		ply:Give("evilrp_melee/hands/boneclaws") -- 152
		return true -- 153
	end, -- 150
	HandleRagdoll = function(rag, ply) -- 154
		return rag:SetNWInt("decomp_stage", DSTAGE_BONES) -- 155
	end -- 154
}) -- 91
TEAM_KONVICT = DarkRP.createJob("Konvict", { -- 158
	color = Color(20, 150, 20), -- 158
	model = { -- 159
		"models/skum/player/scurvy.mdl", -- 159
		"models/skum/player/dementia.mdl", -- 160
		"models/skum/player/leprosy.mdl", -- 161
		"models/skum/player/cirrhosis.mdl" -- 162
	}, -- 159
	description = "Common inmate.\nThe citizens of the station.", -- 163
	weapons = { }, -- 164
	command = "konvict", -- 165
	salary = 1, -- 166
	max = 0, -- 167
	hasLicense = false, -- 168
	candemote = false, -- 169
	category = "Indebted Inmates", -- 170
	speech_sounds = function(ply) -- 171
		local sounds -- 172
		do -- 172
			local _exp_0 = ply:GetModel() -- 172
			if "models/skum/player/scurvy.mdl" == _exp_0 then -- 173
				do -- 174
					local _accum_0 = { } -- 174
					local _len_0 = 1 -- 174
					for i = 1, 3 do -- 174
						_accum_0[_len_0] = "placenta/speech/prole" .. tostring(i) .. ".wav" -- 174
						_len_0 = _len_0 + 1 -- 174
					end -- 174
					sounds = _accum_0 -- 174
				end -- 174
			elseif "models/skum/player/dementia.mdl" == _exp_0 then -- 175
				do -- 176
					local _accum_0 = { } -- 176
					local _len_0 = 1 -- 176
					for i = 1, 4 do -- 176
						_accum_0[_len_0] = "placenta/speech/sentinel" .. tostring(i) .. ".wav" -- 176
						_len_0 = _len_0 + 1 -- 176
					end -- 176
					sounds = _accum_0 -- 176
				end -- 176
			elseif "models/skum/player/leprosy.mdl" == _exp_0 then -- 177
				do -- 178
					local _accum_0 = { } -- 178
					local _len_0 = 1 -- 178
					for i = 1, 3 do -- 178
						_accum_0[_len_0] = "placenta/speech/dealer" .. tostring(i) .. ".wav" -- 178
						_len_0 = _len_0 + 1 -- 178
					end -- 178
					sounds = _accum_0 -- 178
				end -- 178
			elseif "models/skum/player/cirrhosis.mdl" == _exp_0 then -- 179
				do -- 180
					local _accum_0 = { } -- 180
					local _len_0 = 1 -- 180
					for i = 1, 4 do -- 180
						_accum_0[_len_0] = "placenta/speech/prisoner" .. tostring(i) .. ".wav" -- 180
						_len_0 = _len_0 + 1 -- 180
					end -- 180
					sounds = _accum_0 -- 180
				end -- 180
			else -- 182
				do -- 182
					local _accum_0 = { } -- 182
					local _len_0 = 1 -- 182
					for i = 1, 3 do -- 182
						_accum_0[_len_0] = "npc/stalker/stalker_pain" .. tostring(i) .. ".wav" -- 182
						_len_0 = _len_0 + 1 -- 182
					end -- 182
					sounds = _accum_0 -- 182
				end -- 182
			end -- 183
		end -- 183
		return sounds[math.random(1, #sounds)] -- 184
	end, -- 171
	hurt_sounds = (function() -- 185
		local _accum_0 = { } -- 185
		local _len_0 = 1 -- 185
		for i = 1, 5 do -- 185
			_accum_0[_len_0] = "placenta/pain/prole" .. tostring(i) .. ".wav" -- 185
			_len_0 = _len_0 + 1 -- 185
		end -- 185
		return _accum_0 -- 185
	end)(), -- 185
	become_sounds = (function() -- 186
		local _accum_0 = { } -- 186
		local _len_0 = 1 -- 186
		for i = 1, 3 do -- 186
			_accum_0[_len_0] = "npc/zombie/zombie_alert" .. tostring(i) .. ".wav" -- 186
			_len_0 = _len_0 + 1 -- 186
		end -- 186
		return _accum_0 -- 186
	end)(), -- 186
	death_sounds = (function() -- 187
		local _accum_0 = { } -- 187
		local _len_0 = 1 -- 187
		for i = 1, 3 do -- 187
			_accum_0[_len_0] = "placenta/death/prole" .. tostring(i) .. ".wav" -- 187
			_len_0 = _len_0 + 1 -- 187
		end -- 187
		return _accum_0 -- 187
	end)(), -- 187
	crosstext = function(ply) -- 188
		local text = "Don't panic." -- 189
		do -- 190
			local _exp_0 = lp:Team() -- 190
			if TEAM_KONVICT == _exp_0 then -- 191
				text = "United in labor?" -- 192
			elseif TEAM_SOCIOSEC == _exp_0 then -- 193
				text = "Keep the fear\nin their hearts." -- 194
			elseif TEAM_SURGEON == _exp_0 then -- 195
				text = "United in konviction?" -- 196
			elseif TEAM_WARDEN == _exp_0 then -- 197
				text = "Is he working hard enough?" -- 198
			elseif TEAM_GHOST == _exp_0 then -- 199
				text = "Sad, but funny." -- 200
			elseif TEAM_BONEHEAD == _exp_0 then -- 201
				text = "SKIN...!" -- 202
			end -- 202
		end -- 202
		return { -- 203
			text = text, -- 203
			font = "Spleen_Label_Small" -- 203
		}, false -- 203
	end, -- 188
	first_names = { -- 204
		"Bender", -- 204
		"Daimler", -- 204
		"Hammer", -- 204
		"Clay", -- 204
		"Coker", -- 204
		"Cutter", -- 204
		"Scrapper", -- 204
		"Glover", -- 204
		"Butcher", -- 204
		"Brick", -- 204
		"Mortar", -- 204
		"Slab", -- 204
		"Rebar", -- 204
		"Rotor", -- 204
		"Morphine", -- 204
		"Orphan", -- 204
		"Retch", -- 204
		"Prybar", -- 204
		"Heckler", -- 204
		"Meter", -- 204
		"Driver", -- 204
		"Strabag", -- 204
		"Crusher", -- 204
		"Rolf", -- 204
		"Dozer", -- 204
		"Ratchet", -- 204
		"Plier", -- 204
		"Loader", -- 204
		"Miller", -- 204
		"Welder", -- 204
		"Striker", -- 204
		"Grinder", -- 204
		"Crash", -- 204
		"Squibs", -- 204
		"Butch", -- 204
		"Guy", -- 204
		"Kyler", -- 204
		"Clark", -- 204
		"Eisen", -- 204
		"Elsen", -- 204
		"Stoker", -- 204
		"Twakky", -- 204
		"Chip", -- 204
		"Rick", -- 204
		"Klack", -- 204
		"Axel", -- 204
		"Greasy", -- 204
		"Sin", -- 204
		"Korb" -- 204
	}, -- 204
	last_names = { -- 205
		"Dynamite", -- 205
		"Sledge", -- 205
		"Stamp", -- 205
		"Morgue", -- 205
		"Graves", -- 205
		"Drone", -- 205
		"Drill", -- 205
		"Chain", -- 205
		"Forge", -- 205
		"Benzo", -- 205
		"Oxide", -- 205
		"Memantine", -- 205
		"Dextrom", -- 205
		"Datura", -- 205
		"Beatnik", -- 205
		"Dasa", -- 205
		"Dragline", -- 205
		"Jack", -- 205
		"Pan", -- 205
		"Pumice", -- 205
		"Groovelock", -- 205
		"Mallet", -- 205
		"Wright", -- 205
		"Timbrend", -- 205
		"Peat", -- 205
		"Typhus", -- 205
		"Mumps", -- 205
		"Diligent", -- 205
		"Hexogen", -- 205
		"Semtex", -- 205
		"Pentolite", -- 205
		"Torpex", -- 205
		"Guncotton", -- 205
		"Serf", -- 205
		"Pilot", -- 205
		"Hackbone", -- 205
		"Hacksalt", -- 205
		"Hackstone", -- 205
		"Lunchman", -- 205
		"Toolman", -- 205
		"Pitman", -- 205
		"Steele", -- 205
		"Swanton", -- 205
		"Deathtrap", -- 205
		"Failure", -- 205
		"Mud", -- 205
		"Sludge", -- 205
		"Grease", -- 205
		"Moonshine", -- 205
		"Viscera", -- 205
		"Leech", -- 205
		"Torson", -- 205
		"Gruesome", -- 205
		"Corpsington", -- 205
		"Cadaverelli" -- 205
	}, -- 205
	special_name = "Meatwad", -- 206
	special_name_chance = 1000, -- 207
	ShowSpare1 = open_player_menu, -- 208
	ShowSpare2 = open_action_menu, -- 209
	PlayerLoadout = function(ply) -- 210
		ply:ClearOddities() -- 211
		ply:AddOddity(ODDITY.list[math.random(#ODDITY.list)]) -- 212
		if ply:HasOddity(ODDITY_SKUMBORN) then -- 213
			ply:SetModel("models/skum/player/sepsis.mdl") -- 214
		end -- 213
		ply:ClearPersonas() -- 215
		ply:AddPersona(PERSONA.list[math.random(#PERSONA.list)]) -- 216
		for slot, val in pairs({ -- 219
			[0] = 0, -- 219
			[1] = 0, -- 221
			[2] = 0, -- 223
			[3] = { -- 225
				0, -- 225
				2, -- 225
				6, -- 225
				9 -- 225
			}, -- 225
			[4] = 0, -- 227
			[5] = 0, -- 229
			[6] = 0, -- 231
			[7] = 0, -- 233
			[8] = { -- 235
				0, -- 235
				1, -- 235
				2, -- 235
				3, -- 235
				4, -- 235
				5 -- 235
			}, -- 235
			[9] = 0 -- 237
		}) do -- 238
			set_bodygroup(ply, slot, val) -- 217
		end -- 217
		local skins = { -- 239
			1, -- 239
			2, -- 239
			3, -- 239
			5, -- 239
			6, -- 239
			7, -- 239
			8, -- 239
			9, -- 239
			10 -- 239
		} -- 239
		ply:SetSkin(skins[math.random(1, #skins)]) -- 240
		return false -- 241
	end -- 210
}) -- 157
TEAM_SOCIOSEC = DarkRP.createJob("SocioSec", { -- 244
	color = Color(25, 170, 0), -- 244
	model = "models/liver_failure/liverish/liverish.mdl", -- 245
	description = "The Kommission's security.\nPrevents social disorder,\ncompany property is above life.", -- 246
	weapons = { -- 247
		"evilrp_weapon/pacifier", -- 247
		"simple_hl2_stunstick", -- 247
		"door_ram" -- 247
	}, -- 247
	command = "ss", -- 248
	salary = 1, -- 249
	max = 6, -- 250
	hasLicense = true, -- 251
	ammo = { -- 253
		pistol = 60 -- 253
	}, -- 252
	category = "Kommission", -- 254
	speech_sounds = (function() -- 255
		local _accum_0 = { } -- 255
		local _len_0 = 1 -- 255
		for i = 1, 15 do -- 255
			_accum_0[_len_0] = "placenta/speech/chatter" .. tostring(i) .. ".ogg" -- 255
			_len_0 = _len_0 + 1 -- 255
		end -- 255
		return _accum_0 -- 255
	end)(), -- 255
	hurt_sounds = (function() -- 256
		local _accum_0 = { } -- 256
		local _len_0 = 1 -- 256
		for i = 1, 4 do -- 256
			_accum_0[_len_0] = "placenta/pain/sanitar" .. tostring(i) .. ".wav" -- 256
			_len_0 = _len_0 + 1 -- 256
		end -- 256
		return _accum_0 -- 256
	end)(), -- 256
	become_sounds = (function() -- 257
		local _accum_0 = { } -- 257
		local _len_0 = 1 -- 257
		for i = 1, 15 do -- 257
			_accum_0[_len_0] = "ambient/levels/prison/radio_random" .. tostring(i) .. ".wav" -- 257
			_len_0 = _len_0 + 1 -- 257
		end -- 257
		return _accum_0 -- 257
	end)(), -- 257
	crosstext = function(ply) -- 258
		local text = "Don't panic." -- 259
		do -- 260
			local _exp_0 = lp:Team() -- 260
			if TEAM_KONVICT == _exp_0 then -- 261
				text = "The Cell is here." -- 262
			elseif TEAM_SOCIOSEC == _exp_0 then -- 263
				text = "One of my only\n friends here." -- 264
			elseif TEAM_SURGEON == _exp_0 then -- 265
				text = "Beware of the PIGS." -- 266
			elseif TEAM_WARDEN == _exp_0 then -- 267
				text = "A tentacle of mine." -- 268
			elseif TEAM_GHOST == _exp_0 then -- 269
				text = "Evil, stupid,\n maybe both." -- 270
			elseif TEAM_BONEHEAD == _exp_0 then -- 271
				text = "DANGER." -- 272
			end -- 272
		end -- 272
		return { -- 273
			text = text, -- 273
			font = "Spleen_Label_Small" -- 273
		}, true -- 273
	end, -- 258
	first_names = { -- 274
		"Cleaner", -- 274
		"Janitor", -- 274
		"Officer", -- 274
		"Sanitator", -- 274
		"Purifier", -- 274
		"Filter", -- 274
		"Operator", -- 274
		"Enforcer", -- 274
		"Disinfectant", -- 274
		"Antiseptic", -- 274
		"Cleanser", -- 274
		"Sentry", -- 274
		"Scrub" -- 274
	}, -- 274
	arms_model = "models/weapons/c_arms_refugee.mdl", -- 275
	GenerateName = function(self, ply) -- 276
		local unit_id = math.random(1, 999) -- 277
		if unit_id < 10 then -- 278
			unit_id = "00" .. tostring(unit_id) -- 279
		elseif unit_id < 100 then -- 280
			unit_id = "0" .. tostring(unit_id) -- 281
		else -- 283
			unit_id = tostring(unit_id) -- 283
		end -- 278
		return self.first_names[math.random(1, #self.first_names)] .. " #" .. unit_id -- 284
	end, -- 276
	ShowSpare1 = open_player_menu, -- 285
	ShowSpare2 = open_action_menu, -- 286
	bar_names = { -- 288
		health = "resolve" -- 288
	}, -- 287
	PlayerLoadout = function(ply) -- 289
		ply:ClearOddities() -- 290
		ply:AddOddity(ODDITY.list[math.random(#ODDITY.list)]) -- 291
		if ply:HasOddity(ODDITY_SKUMBORN) then -- 292
			ply:SetModel("models/skum/player/sepsis.mdl") -- 293
		end -- 292
		for slot, val in pairs({ -- 296
			[0] = 0, -- 296
			[1] = 2, -- 298
			[2] = 11, -- 300
			[3] = 1, -- 302
			[4] = 0, -- 304
			[5] = 0, -- 306
			[6] = 1, -- 308
			[7] = 0, -- 310
			[8] = { -- 312
				7, -- 312
				8 -- 312
			}, -- 312
			[9] = { -- 314
				1, -- 314
				2 -- 314
			} -- 314
		}) do -- 315
			set_bodygroup(ply, slot, val) -- 294
		end -- 294
		ply:SetSkin(4) -- 316
		ply:SetNWInt("evilrp_gasmask", 1) -- 317
		return false -- 318
	end -- 289
}) -- 243
TEAM_DEALER = DarkRP.createJob("Urchin", { -- 321
	color = Color(255, 140, 0), -- 321
	model = { -- 322
		"models/liver_failure/liverish/liverish.mdl", -- 322
		"models/liver_failure/kidneystani/kidneystani.mdl", -- 323
		"models/liver_failure/arrythmian/arrythmian.mdl" -- 324
	}, -- 322
	description = "A Kommission-sponsored merchant.\nControl them through their money.", -- 325
	weapons = { }, -- 326
	command = "urchin", -- 327
	salary = 1, -- 328
	max = 2, -- 329
	hasLicense = false, -- 330
	category = "Indebted Inmates", -- 331
	speech_sounds = (function() -- 332
		local _accum_0 = { } -- 332
		local _len_0 = 1 -- 332
		for i = 1, 3 do -- 332
			_accum_0[_len_0] = "placenta/speech/dealer" .. tostring(i) .. ".wav" -- 332
			_len_0 = _len_0 + 1 -- 332
		end -- 332
		return _accum_0 -- 332
	end)(), -- 332
	first_names = { -- 333
		"Kanan", -- 333
		"Merce", -- 333
		"Ameel", -- 333
		"Otis", -- 333
		"Cedric", -- 333
		"Edwin", -- 333
		"Floy", -- 333
		"Benjamin", -- 333
		"Fortune", -- 333
		"William", -- 333
		"Thomas", -- 333
		"Dean", -- 333
		"Aurum", -- 333
		"Klep" -- 333
	}, -- 333
	last_names = { -- 334
		"Chapman", -- 334
		"Merchant", -- 334
		"Cash", -- 334
		"Keeper", -- 334
		"Bones", -- 334
		"Ryker", -- 334
		"Plutarch", -- 334
		"Nasir", -- 334
		"Greenback", -- 334
		"Grocer", -- 334
		"Flanders", -- 334
		"Hooper", -- 334
		"Watto", -- 334
		"Loman", -- 334
		"Stehlen", -- 334
		"Reichmann", -- 334
		"Kaufmann" -- 334
	}, -- 334
	special_name = "Unfortunate Shopkeep", -- 335
	special_name_chance = 1000, -- 336
	ShowSpare1 = open_player_menu, -- 337
	ShowSpare2 = open_action_menu, -- 338
	bar_names = { -- 340
		health = "insurance" -- 340
	}, -- 339
	PlayerLoadout = function(ply) -- 341
		ply:ClearOddities() -- 342
		ply:AddOddity(ODDITY.list[math.random(#ODDITY.list)]) -- 343
		if ply:HasOddity(ODDITY_SKUMBORN) then -- 344
			ply:SetModel("models/skum/player/sepsis.mdl") -- 345
		end -- 344
		for slot, val in pairs({ -- 348
			[0] = 0, -- 348
			[1] = 0, -- 350
			[2] = { -- 352
				3, -- 352
				5, -- 352
				16 -- 352
			}, -- 352
			[3] = 22, -- 354
			[4] = 0, -- 356
			[5] = 0, -- 358
			[6] = 1, -- 360
			[7] = 0, -- 362
			[8] = { -- 364
				0, -- 364
				1, -- 364
				2, -- 364
				3, -- 364
				4, -- 364
				5 -- 364
			}, -- 364
			[9] = 0 -- 366
		}) do -- 367
			set_bodygroup(ply, slot, val) -- 346
		end -- 346
		local skins = { -- 368
			2, -- 368
			4, -- 368
			5, -- 368
			6, -- 368
			7, -- 368
			8, -- 368
			9, -- 368
			10, -- 368
			11, -- 368
			12, -- 368
			13, -- 368
			14, -- 368
			15 -- 368
		} -- 368
		ply:SetSkin(skins[math.random(1, #skins)]) -- 369
		return false -- 370
	end -- 341
}) -- 320
TEAM_SURGEON = DarkRP.createJob("Surgeon", { -- 373
	color = Color(79, 150, 150), -- 373
	model = { -- 374
		"models/liver_failure/liverish/liverish.mdl", -- 374
		"models/liver_failure/kidneystani/kidneystani.mdl", -- 375
		"models/liver_failure/arrythmian/arrythmian.mdl" -- 376
	}, -- 374
	description = "You keep people alive in this prison.\nYou're still an inmate, self-preservation above all.", -- 377
	weapons = { -- 378
		"evilrp/medkit" -- 378
	}, -- 378
	command = "medic", -- 379
	salary = 1, -- 380
	max = 3, -- 381
	hasLicense = false, -- 382
	medic = true, -- 383
	category = "Indebted Inmates", -- 384
	speech_sounds = (function() -- 385
		local _accum_0 = { } -- 385
		local _len_0 = 1 -- 385
		for i = 1, 4 do -- 385
			_accum_0[_len_0] = "placenta/speech/korps" .. tostring(i) .. ".wav" -- 385
			_len_0 = _len_0 + 1 -- 385
		end -- 385
		return _accum_0 -- 385
	end)(), -- 385
	hurt_sounds = (function() -- 386
		local _accum_0 = { } -- 386
		local _len_0 = 1 -- 386
		for i = 1, 4 do -- 386
			_accum_0[_len_0] = "placenta/pain/sanitar" .. tostring(i) .. ".wav" -- 386
			_len_0 = _len_0 + 1 -- 386
		end -- 386
		return _accum_0 -- 386
	end)(), -- 386
	become_sounds = { -- 387
		"items/suitchargeok1.wav" -- 387
	}, -- 387
	crosstext = function(ply) -- 388
		local text = "Don't panic." -- 389
		do -- 390
			local _exp_0 = lp:Team() -- 390
			if TEAM_KONVICT == _exp_0 then -- 391
				text = "Why are you even here?" -- 392
			elseif TEAM_SOCIOSEC == _exp_0 then -- 393
				text = "Better remember\nwho lets them live." -- 394
			elseif TEAM_SURGEON == _exp_0 then -- 395
				text = "Something to\nbe happy about." -- 396
			elseif TEAM_WARDEN == _exp_0 then -- 397
				text = "What a strange,\nselfless thing." -- 398
			elseif TEAM_GHOST == _exp_0 then -- 399
				text = "A respectable mortal." -- 400
			elseif TEAM_BONEHEAD == _exp_0 then -- 401
				text = "CONFUSING." -- 402
			end -- 402
		end -- 402
		return { -- 403
			text = text, -- 403
			font = "Spleen_Label_Small" -- 403
		}, true -- 403
	end, -- 388
	first_names = { -- 404
		"Dissector", -- 404
		"Retractor", -- 404
		"Suture", -- 404
		"Femur", -- 404
		"Cystic", -- 404
		"Rasp", -- 404
		"Ferrum", -- 404
		"Fascia", -- 404
		"Marrow", -- 404
		"Lienis", -- 404
		"Aorta", -- 404
		"Tunica", -- 404
		"Maxilla", -- 404
		"Sacrum", -- 404
		"Leach" -- 404
	}, -- 404
	last_names = { -- 405
		"Forceps", -- 405
		"Scalpel", -- 405
		"Curette", -- 405
		"Rongeur", -- 405
		"Trocar", -- 405
		"Babcock", -- 405
		"Duval", -- 405
		"Hemostat", -- 405
		"Ossis", -- 405
		"Caro", -- 405
		"Cadaver", -- 405
		"Sanguis", -- 405
		"Bilis", -- 405
		"Viscera", -- 405
		"Jugular", -- 405
		"Clavius" -- 405
	}, -- 405
	special_name = "Corpseman", -- 406
	special_name_chance = 1000, -- 407
	ShowSpare1 = open_player_menu, -- 408
	ShowSpare2 = open_action_menu, -- 409
	bar_names = { -- 411
		health = "Bio-reserves" -- 411
	}, -- 410
	PlayerLoadout = function(ply) -- 412
		ply:ClearOddities() -- 413
		ply:AddOddity(ODDITY.list[math.random(#ODDITY.list)]) -- 414
		if ply:HasOddity(ODDITY_SKUMBORN) then -- 415
			ply:SetModel("models/skum/player/sepsis.mdl") -- 416
		end -- 415
		ply:SetSkin(4) -- 417
		for slot, val in pairs({ -- 420
			[0] = 0, -- 420
			[1] = 0, -- 422
			[2] = { -- 424
				0, -- 424
				0, -- 424
				5, -- 424
				0 -- 424
			}, -- 424
			[3] = 0, -- 426
			[4] = 0, -- 428
			[5] = 0, -- 430
			[6] = 0, -- 432
			[7] = 2, -- 434
			[8] = 0, -- 436
			[9] = 2 -- 438
		}) do -- 439
			set_bodygroup(ply, slot, val) -- 418
		end -- 418
		return false -- 440
	end -- 412
}) -- 372
TEAM_WARDEN = DarkRP.createJob("Warden", { -- 443
	color = Color(150, 20, 20), -- 443
	model = "models/liver_failure/liverish/liverish.mdl", -- 444
	description = "Rule with an iron fist.", -- 445
	command = "Warden", -- 446
	salary = 1, -- 447
	weapons = { -- 448
		"evilrp_weapon/novoluger" -- 448
	}, -- 448
	max = 1, -- 449
	weapons = { }, -- 450
	hasLicense = true, -- 451
	mayor = true, -- 452
	category = "Bureaukracy", -- 453
	speech_sounds = (function() -- 454
		local _accum_0 = { } -- 454
		local _len_0 = 1 -- 454
		for i = 1, 15 do -- 454
			_accum_0[_len_0] = "placenta/speech/chatter" .. tostring(i) .. ".ogg" -- 454
			_len_0 = _len_0 + 1 -- 454
		end -- 454
		return _accum_0 -- 454
	end)(), -- 454
	become_sounds = { -- 455
		"kidneydagger/broadcast1.wav" -- 455
	}, -- 455
	crosstext = function(ply) -- 456
		local text = "Don't panic." -- 457
		do -- 458
			local _exp_0 = lp:Team() -- 458
			if TEAM_KONVICT == _exp_0 then -- 459
				text = "Listen carefully." -- 460
			elseif TEAM_SOCIOSEC == _exp_0 then -- 461
				text = "Hail, hail!" -- 462
			elseif TEAM_SURGEON == _exp_0 then -- 463
				text = "Is he feeling okay?" -- 464
			elseif TEAM_WARDEN == _exp_0 then -- 465
				text = "Our strength\nshall prevail." -- 466
			elseif TEAM_GHOST == _exp_0 then -- 467
				text = "So full of lies." -- 468
			elseif TEAM_BONEHEAD == _exp_0 then -- 469
				text = "THERE HE IS!!" -- 470
			end -- 470
		end -- 470
		return { -- 471
			text = text, -- 471
			font = "Spleen_Label_Small" -- 471
		}, true -- 471
	end, -- 456
	first_names = ("Kommandant"), -- 472
	special_name = "Kamdonot", -- 473
	special_name_chance = 1000, -- 474
	ShowSpare1 = open_player_menu, -- 475
	ShowSpare2 = open_action_menu, -- 476
	bar_names = { -- 478
		health = "PRIDE" -- 478
	}, -- 477
	PlayerLoadout = function(ply) -- 479
		ply:ClearOddities() -- 480
		local oddities -- 481
		do -- 481
			local _accum_0 = { } -- 481
			local _len_0 = 1 -- 481
			for k, v in pairs(ODDITY.list) do -- 481
				if v ~= ODDITY_ILLITERACY then -- 481
					_accum_0[_len_0] = v -- 481
					_len_0 = _len_0 + 1 -- 481
				end -- 481
			end -- 481
			oddities = _accum_0 -- 481
		end -- 481
		ply:AddOddity(oddities[math.random(#oddities)]) -- 482
		for slot, val in pairs({ -- 485
			[0] = 0, -- 485
			[1] = 3, -- 487
			[2] = 21, -- 489
			[3] = 16, -- 491
			[4] = 0, -- 493
			[5] = 0, -- 495
			[6] = 8, -- 497
			[7] = 0, -- 499
			[8] = 0, -- 501
			[9] = 2 -- 503
		}) do -- 504
			set_bodygroup(ply, slot, val) -- 483
		end -- 483
		ply:SetNWInt("evilrp_gasmask", 4) -- 505
		ply:Give("evilrp_weapon/novoluger") -- 506
		return false -- 507
	end -- 479
}) -- 442
GAMEMODE.CivilProtection = { -- 510
	[TEAM_SOCIOSEC] = true, -- 510
	[TEAM_WARDEN] = true -- 511
} -- 509
GAMEMODE.DefaultTeam = TEAM_GHOST -- 513
