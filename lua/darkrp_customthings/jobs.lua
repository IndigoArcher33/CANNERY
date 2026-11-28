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
			elseif TEAM_URCHIN == _exp_0 then -- 116
				text = "Wouldn't have let that happen to me." -- 117
			elseif TEAM_SOCIOSEC == _exp_0 then -- 118
				text = "Oops, not again." -- 119
			elseif TEAM_SURGEON == _exp_0 then -- 120
				text = "How am I supposed to fix... this?" -- 121
			elseif TEAM_WARDEN == _exp_0 then -- 122
				text = "Ha. It happened again." -- 123
			elseif TEAM_GHOST == _exp_0 then -- 124
				text = "Lookin' good." -- 125
			elseif TEAM_BONEHEAD == _exp_0 then -- 126
				text = "THERE'S ANOTHER ONE." -- 127
			end -- 127
		end -- 127
		return { -- 128
			text = text, -- 128
			font = "Spleen_Label_Small" -- 128
		}, false -- 128
	end, -- 111
	first_names = { -- 129
		"The" -- 129
	}, -- 129
	last_names = { -- 130
		"Accident" -- 130
	}, -- 130
	no_needs = true, -- 131
	hint = "You are a truly pissed off zombie. Go get 'em!", -- 132
	bar_names = { -- 134
		health = "WILLPOWER" -- 134
	}, -- 133
	bar_colors = { -- 136
		health = Color(200, 0, 0) -- 136
	}, -- 135
	RenderScreenspaceEffects = function(ply) -- 137
		local ct = CurTime() -- 138
		DrawMotionBlur(0.25, 0.2, 0.3) -- 139
		return DrawSharpen(1 * math.sin(ct), 2 * math.random(0.8, 1.2)) -- 140
	end, -- 137
	ColorMod = function(ply) -- 141
		local abs, cos, sin = math.abs, math.cos, math.sin -- 142
		local ct = CurTime() -- 143
		local tab = { -- 145
			["$pp_colour_addr"] = 0.1, -- 145
			["$pp_colour_addg"] = 0, -- 146
			["$pp_colour_addb"] = 0, -- 147
			["$pp_colour_brightness"] = 0 + (-0.01 * cos(ct)), -- 148
			["$pp_colour_contrast"] = 1.6 + (abs(sin(ct * 0.166)) * 0.5), -- 149
			["$pp_colour_colour"] = 0, -- 150
			["$pp_colour_mulr"] = 0 + abs(sin(ct * 0.789)), -- 151
			["$pp_colour_mulg"] = 0, -- 152
			["$pp_colour_mulb"] = 0 -- 153
		} -- 144
		return tab -- 154
	end, -- 141
	ShowSpare1 = function() -- 155
		if CLIENT then -- 156
			return GAMEMODE:Frighten() -- 157
		end -- 156
	end, -- 155
	ShowSpare2 = function() -- 158
		if CLIENT then -- 159
			return GAMEMODE:Frighten() -- 160
		end -- 159
	end, -- 158
	PlayerLoadout = function(ply) -- 161
		ply:SetNWInt("evilrp_gasmask", 0) -- 162
		ply:Give("evilrp_melee/hands/boneclaws") -- 163
		return true -- 164
	end, -- 161
	HandleRagdoll = function(rag, ply) -- 165
		return rag:SetNWInt("decomp_stage", DSTAGE_BONES) -- 166
	end -- 165
}) -- 100
TEAM_KONVICT = DarkRP.createJob("Konvict", { -- 169
	color = Color(20, 150, 20), -- 169
	model = { -- 170
		"models/skum/player/scurvy.mdl", -- 170
		"models/skum/player/dementia.mdl", -- 171
		"models/skum/player/leprosy.mdl", -- 172
		"models/skum/player/cirrhosis.mdl" -- 173
	}, -- 170
	description = "Common inmate.\nThe citizens of the station.", -- 174
	weapons = { }, -- 175
	command = "konvict", -- 176
	salary = 1, -- 177
	max = 0, -- 178
	hasLicense = false, -- 179
	candemote = false, -- 180
	category = "Indebted Inmates", -- 181
	speech_sounds = function(ply) -- 182
		local sounds -- 183
		do -- 183
			local _exp_0 = ply:GetModel() -- 183
			if "models/skum/player/scurvy.mdl" == _exp_0 then -- 184
				do -- 185
					local _accum_0 = { } -- 185
					local _len_0 = 1 -- 185
					for i = 1, 4 do -- 185
						_accum_0[_len_0] = "cannery/vocal/speech/sepsis_vox" .. tostring(i) .. ".wav" -- 185
						_len_0 = _len_0 + 1 -- 185
					end -- 185
					sounds = _accum_0 -- 185
				end -- 185
			elseif "models/skum/player/dementia.mdl" == _exp_0 then -- 186
				do -- 187
					local _accum_0 = { } -- 187
					local _len_0 = 1 -- 187
					for i = 1, 4 do -- 187
						_accum_0[_len_0] = "cannery/vocal/speech/gruffprole_" .. tostring(i) .. ".wav" -- 187
						_len_0 = _len_0 + 1 -- 187
					end -- 187
					sounds = _accum_0 -- 187
				end -- 187
			elseif "models/skum/player/leprosy.mdl" == _exp_0 then -- 188
				do -- 189
					local _accum_0 = { } -- 189
					local _len_0 = 1 -- 189
					for i = 1, 4 do -- 189
						_accum_0[_len_0] = "cannery/vocal/speech/oldprole_" .. tostring(i) .. ".wav" -- 189
						_len_0 = _len_0 + 1 -- 189
					end -- 189
					sounds = _accum_0 -- 189
				end -- 189
			elseif "models/skum/player/cirrhosis.mdl" == _exp_0 then -- 190
				do -- 191
					local _accum_0 = { } -- 191
					local _len_0 = 1 -- 191
					for i = 1, 4 do -- 191
						_accum_0[_len_0] = "placenta/speech/prisoner" .. tostring(i) .. ".wav" -- 191
						_len_0 = _len_0 + 1 -- 191
					end -- 191
					sounds = _accum_0 -- 191
				end -- 191
			end -- 192
		end -- 192
		return sounds[math.random(1, #sounds)] -- 193
	end, -- 182
	hurt_sounds = (function() -- 194
		local _accum_0 = { } -- 194
		local _len_0 = 1 -- 194
		for i = 1, 5 do -- 194
			_accum_0[_len_0] = "placenta/pain/prole" .. tostring(i) .. ".wav" -- 194
			_len_0 = _len_0 + 1 -- 194
		end -- 194
		return _accum_0 -- 194
	end)(), -- 194
	become_sounds = (function() -- 195
		local _accum_0 = { } -- 195
		local _len_0 = 1 -- 195
		for i = 1, 3 do -- 195
			_accum_0[_len_0] = "npc/zombie/zombie_alert" .. tostring(i) .. ".wav" -- 195
			_len_0 = _len_0 + 1 -- 195
		end -- 195
		return _accum_0 -- 195
	end)(), -- 195
	death_sounds = (function() -- 196
		local _accum_0 = { } -- 196
		local _len_0 = 1 -- 196
		for i = 1, 3 do -- 196
			_accum_0[_len_0] = "placenta/death/prole" .. tostring(i) .. ".wav" -- 196
			_len_0 = _len_0 + 1 -- 196
		end -- 196
		return _accum_0 -- 196
	end)(), -- 196
	crosstext = function(ply) -- 197
		local text = "Don't panic." -- 198
		do -- 199
			local _exp_0 = lp:Team() -- 199
			if TEAM_KONVICT == _exp_0 then -- 200
				text = "United in labor?" -- 201
			elseif TEAM_URCHIN == _exp_0 then -- 202
				text = "A valuable customer." -- 203
			elseif TEAM_SOCIOSEC == _exp_0 then -- 204
				text = "Keep the fear\nin their hearts." -- 205
			elseif TEAM_SURGEON == _exp_0 then -- 206
				text = "United in konviction?" -- 207
			elseif TEAM_WARDEN == _exp_0 then -- 208
				text = "Is he working hard enough?" -- 209
			elseif TEAM_GHOST == _exp_0 then -- 210
				text = "Sad, but funny." -- 211
			elseif TEAM_BONEHEAD == _exp_0 then -- 212
				text = "SKIN...!" -- 213
			end -- 213
		end -- 213
		return { -- 214
			text = text, -- 214
			font = "Spleen_Label_Small" -- 214
		}, false -- 214
	end, -- 197
	first_names = { -- 215
		"Karcass", -- 215
		"Milo", -- 215
		"Deanir", -- 215
		"Claytin", -- 215
		"Kilter", -- 215
		"Buddy", -- 215
		"Scrapen", -- 215
		"Galliver", -- 215
		"Bulken", -- 215
		"Satan", -- 215
		"Nern", -- 215
		"Jilm", -- 215
		"Bognis", -- 215
		"Maxium", -- 215
		"Buckets", -- 215
		"Muckey", -- 215
		"Queen", -- 215
		"Pribar", -- 215
		"Sil", -- 215
		"Tektor", -- 215
		"Dick", -- 215
		"Stryder", -- 215
		"Crysp", -- 215
		"Jeaner", -- 215
		"Bulli", -- 215
		"Kaesar", -- 215
		"Carp", -- 215
		"Randoh", -- 215
		"Miller", -- 215
		"Hienie", -- 215
		"Vaudka", -- 215
		"Olan", -- 215
		"Crax", -- 215
		"Jibs", -- 215
		"Billee", -- 215
		"Angel", -- 215
		"Andri", -- 215
		"Potluck", -- 215
		"Ely", -- 215
		"Henrey", -- 215
		"Kim", -- 215
		"Gymp", -- 215
		"Laytex", -- 215
		"Coksmoke", -- 215
		"Coghead", -- 215
		"Axel", -- 215
		"Greasy", -- 215
		"Sindy", -- 215
		"Bo" -- 215
	}, -- 215
	last_names = { -- 216
		"Dynamyte", -- 216
		"Sludge", -- 216
		"Armstrong", -- 216
		"Grzyby", -- 216
		"Mandeep", -- 216
		"Van Dyke", -- 216
		"Ironhead", -- 216
		"Columbo", -- 216
		"Forge", -- 216
		"Benzo", -- 216
		"Hirnandex", -- 216
		"Egburnt", -- 216
		"Shoklord", -- 216
		"Datura", -- 216
		"Hintz", -- 216
		"Dickson", -- 216
		"Dragline", -- 216
		"Jack", -- 216
		"Dog", -- 216
		"Pumice", -- 216
		"Matchlock", -- 216
		"Buckit", -- 216
		"Wright", -- 216
		"Timburr", -- 216
		"Rustur", -- 216
		"Typhus", -- 216
		"Laquer", -- 216
		"Dilinger", -- 216
		"Velvet", -- 216
		"Churchlynd", -- 216
		"Hydra", -- 216
		"Flatland", -- 216
		"Guncotton", -- 216
		"Serv", -- 216
		"Vah Lah", -- 216
		"Hacksaw", -- 216
		"Whyte", -- 216
		"Moopi", -- 216
		"Cannar", -- 216
		"Tooley", -- 216
		"Ratman", -- 216
		"Griffith", -- 216
		"Swanton", -- 216
		"Deathtrap", -- 216
		"Faelyure", -- 216
		"Mud", -- 216
		"Sludge", -- 216
		"Greese", -- 216
		"Eyeshine", -- 216
		"Vi Cera", -- 216
		"Lambda", -- 216
		"Torson", -- 216
		"Grusom" -- 216
	}, -- 216
	special_name = "Meatwad", -- 217
	special_name_chance = 1000, -- 218
	ShowSpare1 = open_player_menu, -- 219
	ShowSpare2 = open_action_menu, -- 220
	PlayerLoadout = function(ply) -- 221
		ply:ClearOddities() -- 222
		ply:AddOddity(ODDITY.list[math.random(#ODDITY.list)]) -- 223
		ply:ClearPersonas() -- 224
		ply:AddPersona(PERSONA.list[math.random(#PERSONA.list)]) -- 225
		if ply:HasOddity(ODDITY_SKUMBORN) then -- 226
			ply:SetModel("models/skum/player/sepsis.mdl") -- 227
		end -- 226
		for slot, val in pairs({ -- 230
			[0] = 0, -- 230
			[1] = 0, -- 232
			[2] = 0, -- 234
			[3] = { -- 236
				0, -- 236
				2, -- 236
				6, -- 236
				9 -- 236
			}, -- 236
			[4] = 0, -- 238
			[5] = 0, -- 240
			[6] = 0, -- 242
			[7] = 0, -- 244
			[8] = { -- 246
				0, -- 246
				1, -- 246
				2, -- 246
				3, -- 246
				4, -- 246
				5 -- 246
			}, -- 246
			[9] = 0 -- 248
		}) do -- 249
			set_bodygroup(ply, slot, val) -- 228
		end -- 228
		local skins = { -- 250
			1, -- 250
			2, -- 250
			3, -- 250
			5, -- 250
			6, -- 250
			7, -- 250
			8, -- 250
			9, -- 250
			10 -- 250
		} -- 250
		ply:SetSkin(skins[math.random(1, #skins)]) -- 251
		return false -- 252
	end -- 221
}) -- 168
TEAM_SOCIOSEC = DarkRP.createJob("SocioSec", { -- 255
	color = Color(25, 170, 0), -- 255
	model = { -- 256
		"models/skum/player/scurvy.mdl", -- 256
		"models/skum/player/dementia.mdl", -- 257
		"models/skum/player/leprosy.mdl", -- 258
		"models/skum/player/cirrhosis.mdl" -- 259
	}, -- 256
	description = "The Kommission's security.\nPrevents social disorder,\ncompany property is above life.", -- 260
	weapons = { -- 261
		"simple_hl2_stunstick", -- 261
		"door_ram" -- 261
	}, -- 261
	command = "ss", -- 262
	salary = 1, -- 263
	max = 6, -- 264
	hasLicense = true, -- 265
	ammo = { -- 267
		pistol = 24 -- 267
	}, -- 266
	category = "Kommission", -- 268
	speech_sounds = function(ply) -- 269
		local sounds -- 270
		do -- 270
			local _exp_0 = ply:GetModel() -- 270
			if "models/skum/player/scurvy.mdl" == _exp_0 then -- 271
				do -- 272
					local _accum_0 = { } -- 272
					local _len_0 = 1 -- 272
					for i = 1, 4 do -- 272
						_accum_0[_len_0] = "cannery/vocal/speech/sepsis_vox" .. tostring(i) .. ".wav" -- 272
						_len_0 = _len_0 + 1 -- 272
					end -- 272
					sounds = _accum_0 -- 272
				end -- 272
			elseif "models/skum/player/dementia.mdl" == _exp_0 then -- 273
				do -- 274
					local _accum_0 = { } -- 274
					local _len_0 = 1 -- 274
					for i = 1, 4 do -- 274
						_accum_0[_len_0] = "cannery/vocal/speech/gruffprole_" .. tostring(i) .. ".wav" -- 274
						_len_0 = _len_0 + 1 -- 274
					end -- 274
					sounds = _accum_0 -- 274
				end -- 274
			elseif "models/skum/player/leprosy.mdl" == _exp_0 then -- 275
				do -- 276
					local _accum_0 = { } -- 276
					local _len_0 = 1 -- 276
					for i = 1, 4 do -- 276
						_accum_0[_len_0] = "cannery/vocal/speech/oldprole_" .. tostring(i) .. ".wav" -- 276
						_len_0 = _len_0 + 1 -- 276
					end -- 276
					sounds = _accum_0 -- 276
				end -- 276
			elseif "models/skum/player/cirrhosis.mdl" == _exp_0 then -- 277
				do -- 278
					local _accum_0 = { } -- 278
					local _len_0 = 1 -- 278
					for i = 1, 4 do -- 278
						_accum_0[_len_0] = "placenta/speech/prisoner" .. tostring(i) .. ".wav" -- 278
						_len_0 = _len_0 + 1 -- 278
					end -- 278
					sounds = _accum_0 -- 278
				end -- 278
			end -- 278
		end -- 278
		return sounds[math.random(1, #sounds)] -- 279
	end, -- 269
	hurt_sounds = (function() -- 280
		local _accum_0 = { } -- 280
		local _len_0 = 1 -- 280
		for i = 1, 4 do -- 280
			_accum_0[_len_0] = "placenta/pain/sanitar" .. tostring(i) .. ".wav" -- 280
			_len_0 = _len_0 + 1 -- 280
		end -- 280
		return _accum_0 -- 280
	end)(), -- 280
	become_sounds = (function() -- 281
		local _accum_0 = { } -- 281
		local _len_0 = 1 -- 281
		for i = 1, 15 do -- 281
			_accum_0[_len_0] = "ambient/levels/prison/radio_random" .. tostring(i) .. ".wav" -- 281
			_len_0 = _len_0 + 1 -- 281
		end -- 281
		return _accum_0 -- 281
	end)(), -- 281
	crosstext = function(ply) -- 282
		local text = "Don't panic." -- 283
		do -- 284
			local _exp_0 = lp:Team() -- 284
			if TEAM_KONVICT == _exp_0 then -- 285
				text = "The Sec is here." -- 286
			elseif TEAM_URCHIN == _exp_0 then -- 287
				text = "Keep me safe, \nI'll empty your pockets." -- 288
			elseif TEAM_SOCIOSEC == _exp_0 then -- 289
				text = "One of my only\n friends here." -- 290
			elseif TEAM_SURGEON == _exp_0 then -- 291
				text = "Oh great, these brutes." -- 292
			elseif TEAM_WARDEN == _exp_0 then -- 293
				text = "A tentacle of mine." -- 294
			elseif TEAM_GHOST == _exp_0 then -- 295
				text = "Evil, stupid,\n maybe both." -- 296
			elseif TEAM_BONEHEAD == _exp_0 then -- 297
				text = "DANGER." -- 298
			end -- 298
		end -- 298
		return { -- 299
			text = text, -- 299
			font = "Spleen_Label_Small" -- 299
		}, true -- 299
	end, -- 282
	first_names = { -- 300
		"Kontractor", -- 300
		"Sektor Guard", -- 300
		"Lawbringer", -- 300
		"Stasis Agent", -- 300
		"Operator", -- 300
		"Sociostatikor", -- 300
		"Konvictor" -- 300
	}, -- 300
	arms_model = "models/weapons/c_arms_refugee.mdl", -- 301
	GenerateName = function(self, ply) -- 302
		local unit_id = math.random(1, 999) -- 303
		if unit_id < 10 then -- 304
			unit_id = "00" .. tostring(unit_id) -- 305
		elseif unit_id < 100 then -- 306
			unit_id = "0" .. tostring(unit_id) -- 307
		else -- 309
			unit_id = tostring(unit_id) -- 309
		end -- 304
		return self.first_names[math.random(1, #self.first_names)] .. " #" .. unit_id -- 310
	end, -- 302
	ShowSpare1 = open_player_menu, -- 311
	ShowSpare2 = open_action_menu, -- 312
	bar_names = { -- 314
		health = "resolve" -- 314
	}, -- 313
	PlayerLoadout = function(ply) -- 315
		ply:ClearOddities() -- 316
		ply:AddOddity(ODDITY.list[math.random(#ODDITY.list)]) -- 317
		ply:ClearPersonas() -- 318
		ply:AddPersona(PERSONA.list[math.random(#PERSONA.list)]) -- 319
		if ply:HasOddity(ODDITY_SKUMBORN) then -- 320
			ply:SetModel("models/skum/player/sepsis.mdl") -- 321
		end -- 320
		for slot, val in pairs({ -- 324
			[0] = 0, -- 324
			[1] = { -- 326
				0, -- 326
				2 -- 326
			}, -- 326
			[2] = 0, -- 328
			[3] = 11, -- 330
			[4] = 0, -- 332
			[5] = 0, -- 334
			[6] = 1, -- 336
			[7] = 0, -- 338
			[8] = { -- 340
				7, -- 340
				8 -- 340
			}, -- 340
			[9] = { -- 342
				1, -- 342
				2 -- 342
			} -- 342
		}) do -- 343
			set_bodygroup(ply, slot, val) -- 322
		end -- 322
		local skins = { -- 344
			4, -- 344
			17 -- 344
		} -- 344
		ply:SetSkin(skins[math.random(1, #skins)]) -- 345
		ply:Give(sociosec_weapons[math.random(1, #sociosec_weapons)]) -- 346
		return false -- 347
	end -- 315
}) -- 254
TEAM_URCHIN = DarkRP.createJob("Urchin", { -- 350
	color = Color(255, 140, 0), -- 350
	model = { -- 351
		"models/skum/player/scurvy.mdl", -- 351
		"models/skum/player/dementia.mdl", -- 352
		"models/skum/player/leprosy.mdl", -- 353
		"models/skum/player/cirrhosis.mdl" -- 354
	}, -- 351
	description = "A Kommission-sponsored merchant.\nControl them through their money.", -- 355
	weapons = { }, -- 356
	command = "urchin", -- 357
	salary = 1, -- 358
	max = 4, -- 359
	can_sell = true, -- 360
	can_build = true, -- 361
	hasLicense = false, -- 362
	category = "Indebted Inmates", -- 363
	speech_sounds = function(ply) -- 364
		local sounds -- 365
		do -- 365
			local _exp_0 = ply:GetModel() -- 365
			if "models/skum/player/scurvy.mdl" == _exp_0 then -- 366
				do -- 367
					local _accum_0 = { } -- 367
					local _len_0 = 1 -- 367
					for i = 1, 4 do -- 367
						_accum_0[_len_0] = "cannery/vocal/speech/sepsis_vox" .. tostring(i) .. ".wav" -- 367
						_len_0 = _len_0 + 1 -- 367
					end -- 367
					sounds = _accum_0 -- 367
				end -- 367
			elseif "models/skum/player/dementia.mdl" == _exp_0 then -- 368
				do -- 369
					local _accum_0 = { } -- 369
					local _len_0 = 1 -- 369
					for i = 1, 4 do -- 369
						_accum_0[_len_0] = "cannery/vocal/speech/gruffprole_" .. tostring(i) .. ".wav" -- 369
						_len_0 = _len_0 + 1 -- 369
					end -- 369
					sounds = _accum_0 -- 369
				end -- 369
			elseif "models/skum/player/leprosy.mdl" == _exp_0 then -- 370
				do -- 371
					local _accum_0 = { } -- 371
					local _len_0 = 1 -- 371
					for i = 1, 4 do -- 371
						_accum_0[_len_0] = "cannery/vocal/speech/oldprole_" .. tostring(i) .. ".wav" -- 371
						_len_0 = _len_0 + 1 -- 371
					end -- 371
					sounds = _accum_0 -- 371
				end -- 371
			elseif "models/skum/player/cirrhosis.mdl" == _exp_0 then -- 372
				do -- 373
					local _accum_0 = { } -- 373
					local _len_0 = 1 -- 373
					for i = 1, 4 do -- 373
						_accum_0[_len_0] = "placenta/speech/prisoner" .. tostring(i) .. ".wav" -- 373
						_len_0 = _len_0 + 1 -- 373
					end -- 373
					sounds = _accum_0 -- 373
				end -- 373
			end -- 373
		end -- 373
		return sounds[math.random(1, #sounds)] -- 374
	end, -- 364
	hurt_sounds = (function() -- 375
		local _accum_0 = { } -- 375
		local _len_0 = 1 -- 375
		for i = 1, 5 do -- 375
			_accum_0[_len_0] = "placenta/pain/prole" .. tostring(i) .. ".wav" -- 375
			_len_0 = _len_0 + 1 -- 375
		end -- 375
		return _accum_0 -- 375
	end)(), -- 375
	become_sounds = { -- 376
		"kidneydagger/radio.wav" -- 376
	}, -- 376
	death_sounds = (function() -- 377
		local _accum_0 = { } -- 377
		local _len_0 = 1 -- 377
		for i = 1, 3 do -- 377
			_accum_0[_len_0] = "placenta/death/prole" .. tostring(i) .. ".wav" -- 377
			_len_0 = _len_0 + 1 -- 377
		end -- 377
		return _accum_0 -- 377
	end)(), -- 377
	crosstext = function(ply) -- 378
		local text = "Don't panic." -- 379
		local _exp_0 = lp:Team() -- 380
		if TEAM_KONVICT == _exp_0 then -- 381
			text = "A merchant? Here?" -- 382
		elseif TEAM_URCHIN == _exp_0 then -- 383
			text = "Competition or comrade?" -- 384
		elseif TEAM_SOCIOSEC == _exp_0 then -- 385
			text = "Keep them alive \nand under watch." -- 386
		elseif TEAM_SURGEON == _exp_0 then -- 387
			text = "Sells medicine \nwith no prescription." -- 388
		elseif TEAM_WARDEN == _exp_0 then -- 389
			text = "Is he selling enough?" -- 390
		elseif TEAM_GHOST == _exp_0 then -- 391
			text = "A legal thief." -- 392
		elseif TEAM_BONEHEAD == _exp_0 then -- 393
			text = "ROTTEN SOUL!" -- 394
		end -- 394
	end, -- 378
	first_names = { -- 395
		"Drebin", -- 395
		"Bubs", -- 395
		"Duke", -- 395
		"Imp", -- 395
		"Beetle", -- 395
		"Markus", -- 395
		"Toeknee", -- 395
		"Benjamin", -- 395
		"Sylki", -- 395
		"Klaude", -- 395
		"Roland", -- 395
		"Nubb", -- 395
		"Stubb", -- 395
		"Klepto", -- 395
		"Yado", -- 395
		"Georgi" -- 395
	}, -- 395
	last_names = { -- 396
		"Kindchild", -- 396
		"Versace", -- 396
		"Von Buckingham", -- 396
		"Babbage", -- 396
		"de Maistre", -- 396
		"Belluci", -- 396
		"Minetti", -- 396
		"Kroner", -- 396
		"Greenback", -- 396
		"Salvation", -- 396
		"Nickels", -- 396
		"Penny", -- 396
		"Watto", -- 396
		"Barghouti", -- 396
		"Thompson", -- 396
		"Wally", -- 396
		"Gunhause" -- 396
	}, -- 396
	special_name = "Morshu Reupee", -- 397
	special_name_chance = 1000, -- 398
	ShowSpare1 = open_player_menu, -- 399
	ShowSpare2 = open_action_menu, -- 400
	bar_names = { -- 402
		health = "insurance" -- 402
	}, -- 401
	PlayerLoadout = function(ply) -- 403
		ply:ClearOddities() -- 404
		ply:AddOddity(ODDITY.list[math.random(#ODDITY.list)]) -- 405
		ply:ClearPersonas() -- 406
		ply:AddPersona(PERSONA.list[math.random(#PERSONA.list)]) -- 407
		if ply:HasOddity(ODDITY_SKUMBORN) then -- 408
			ply:SetModel("models/skum/player/sepsis.mdl") -- 409
		end -- 408
		for slot, val in pairs({ -- 412
			[0] = 0, -- 412
			[1] = 0, -- 414
			[2] = { -- 416
				3, -- 416
				5, -- 416
				7, -- 416
				9, -- 416
				15, -- 416
				16 -- 416
			}, -- 416
			[3] = { -- 418
				21, -- 418
				22, -- 418
				23 -- 418
			}, -- 418
			[4] = 0, -- 420
			[5] = 0, -- 422
			[6] = 0, -- 424
			[7] = 0, -- 426
			[8] = { -- 428
				0, -- 428
				2, -- 428
				3, -- 428
				4, -- 428
				5 -- 428
			}, -- 428
			[9] = 0 -- 430
		}) do -- 431
			set_bodygroup(ply, slot, val) -- 410
		end -- 410
		local skins = { -- 432
			2, -- 432
			4, -- 432
			5, -- 432
			6, -- 432
			7, -- 432
			8, -- 432
			9, -- 432
			10, -- 432
			11, -- 432
			12, -- 432
			13, -- 432
			14, -- 432
			15 -- 432
		} -- 432
		ply:SetSkin(skins[math.random(1, #skins)]) -- 433
		local money = ply:getDarkRPVar("money") or 0 -- 434
		if money < 150 then -- 435
			ply:addMoney(150 - money) -- 435
		end -- 435
		return false -- 436
	end -- 403
}) -- 349
TEAM_SURGEON = DarkRP.createJob("Surgeon", { -- 439
	color = Color(79, 150, 150), -- 439
	model = { -- 440
		"models/skum/player/scurvy.mdl", -- 440
		"models/skum/player/dementia.mdl", -- 441
		"models/skum/player/leprosy.mdl", -- 442
		"models/skum/player/cirrhosis.mdl" -- 443
	}, -- 440
	description = "You keep people alive in this prison.\nYou're still an inmate, self-preservation above all.", -- 444
	weapons = { -- 445
		"evilrp/medkit" -- 445
	}, -- 445
	command = "medic", -- 446
	salary = 1, -- 447
	max = 3, -- 448
	hasLicense = false, -- 449
	medic = true, -- 450
	category = "Indebted Inmates", -- 451
	speech_sounds = function(ply) -- 452
		local sounds -- 453
		do -- 453
			local _exp_0 = ply:GetModel() -- 453
			if "models/skum/player/scurvy.mdl" == _exp_0 then -- 454
				do -- 455
					local _accum_0 = { } -- 455
					local _len_0 = 1 -- 455
					for i = 1, 4 do -- 455
						_accum_0[_len_0] = "cannery/vocal/speech/sepsis_vox" .. tostring(i) .. ".wav" -- 455
						_len_0 = _len_0 + 1 -- 455
					end -- 455
					sounds = _accum_0 -- 455
				end -- 455
			elseif "models/skum/player/dementia.mdl" == _exp_0 then -- 456
				do -- 457
					local _accum_0 = { } -- 457
					local _len_0 = 1 -- 457
					for i = 1, 4 do -- 457
						_accum_0[_len_0] = "cannery/vocal/speech/gruffprole_" .. tostring(i) .. ".wav" -- 457
						_len_0 = _len_0 + 1 -- 457
					end -- 457
					sounds = _accum_0 -- 457
				end -- 457
			elseif "models/skum/player/leprosy.mdl" == _exp_0 then -- 458
				do -- 459
					local _accum_0 = { } -- 459
					local _len_0 = 1 -- 459
					for i = 1, 4 do -- 459
						_accum_0[_len_0] = "cannery/vocal/speech/oldprole_" .. tostring(i) .. ".wav" -- 459
						_len_0 = _len_0 + 1 -- 459
					end -- 459
					sounds = _accum_0 -- 459
				end -- 459
			elseif "models/skum/player/cirrhosis.mdl" == _exp_0 then -- 460
				do -- 461
					local _accum_0 = { } -- 461
					local _len_0 = 1 -- 461
					for i = 1, 4 do -- 461
						_accum_0[_len_0] = "placenta/speech/prisoner" .. tostring(i) .. ".wav" -- 461
						_len_0 = _len_0 + 1 -- 461
					end -- 461
					sounds = _accum_0 -- 461
				end -- 461
			end -- 461
		end -- 461
		return sounds[math.random(1, #sounds)] -- 462
	end, -- 452
	hurt_sounds = (function() -- 463
		local _accum_0 = { } -- 463
		local _len_0 = 1 -- 463
		for i = 1, 4 do -- 463
			_accum_0[_len_0] = "placenta/pain/sanitar" .. tostring(i) .. ".wav" -- 463
			_len_0 = _len_0 + 1 -- 463
		end -- 463
		return _accum_0 -- 463
	end)(), -- 463
	become_sounds = { -- 464
		"items/suitchargeok1.wav" -- 464
	}, -- 464
	death_sounds = (function() -- 465
		local _accum_0 = { } -- 465
		local _len_0 = 1 -- 465
		for i = 1, 3 do -- 465
			_accum_0[_len_0] = "placenta/death/prole" .. tostring(i) .. ".wav" -- 465
			_len_0 = _len_0 + 1 -- 465
		end -- 465
		return _accum_0 -- 465
	end)(), -- 465
	crosstext = function(ply) -- 466
		local text = "Don't panic." -- 467
		do -- 468
			local _exp_0 = lp:Team() -- 468
			if TEAM_KONVICT == _exp_0 then -- 469
				text = "Why are you even here?" -- 470
			elseif TEAM_URCHIN == _exp_0 then -- 471
				text = "Has to sell their blood \nand body to live." -- 472
			elseif TEAM_SOCIOSEC == _exp_0 then -- 473
				text = "Better remember\nwho lets them live." -- 474
			elseif TEAM_SURGEON == _exp_0 then -- 475
				text = "Something to\nbe happy about." -- 476
			elseif TEAM_WARDEN == _exp_0 then -- 477
				text = "What a strange,\nselfless thing." -- 478
			elseif TEAM_GHOST == _exp_0 then -- 479
				text = "A respectable mortal." -- 480
			elseif TEAM_BONEHEAD == _exp_0 then -- 481
				text = "CONFUSING." -- 482
			end -- 482
		end -- 482
		return { -- 483
			text = text, -- 483
			font = "Spleen_Label_Small" -- 483
		}, true -- 483
	end, -- 466
	first_names = { -- 484
		"Dissector", -- 484
		"Retractor", -- 484
		"Suture", -- 484
		"Femur", -- 484
		"Cystic", -- 484
		"Rasp", -- 484
		"Ferrum", -- 484
		"Fascia", -- 484
		"Marrow", -- 484
		"Lienis", -- 484
		"Aorta", -- 484
		"Tunica", -- 484
		"Maxilla", -- 484
		"Sacrum", -- 484
		"Leach" -- 484
	}, -- 484
	last_names = { -- 485
		"Forceps", -- 485
		"Scalpel", -- 485
		"Curette", -- 485
		"Rongeur", -- 485
		"Trocar", -- 485
		"Prizmik", -- 485
		"Vintchenzo", -- 485
		"Hemostat", -- 485
		"Mutatis", -- 485
		"Caro", -- 485
		"Cadaver", -- 485
		"Sanguis", -- 485
		"Sinclaire", -- 485
		"Viscera", -- 485
		"Jugular", -- 485
		"Clavius" -- 485
	}, -- 485
	special_name = "Corpseman", -- 486
	special_name_chance = 1000, -- 487
	ShowSpare1 = open_player_menu, -- 488
	ShowSpare2 = open_action_menu, -- 489
	bar_names = { -- 491
		health = "Bio-reserves" -- 491
	}, -- 490
	PlayerLoadout = function(ply) -- 492
		ply:ClearOddities() -- 493
		ply:AddOddity(ODDITY.list[math.random(#ODDITY.list)]) -- 494
		ply:ClearPersonas() -- 495
		ply:AddPersona(PERSONA.list[math.random(#PERSONA.list)]) -- 496
		if ply:HasOddity(ODDITY_SKUMBORN) then -- 497
			ply:SetModel("models/skum/player/sepsis.mdl") -- 498
		end -- 497
		ply:SetSkin(19) -- 499
		for slot, val in pairs({ -- 502
			[0] = 0, -- 502
			[1] = 0, -- 504
			[2] = 0, -- 506
			[3] = 0, -- 508
			[4] = 0, -- 510
			[5] = { -- 512
				0, -- 512
				2, -- 512
				3, -- 512
				4 -- 512
			}, -- 512
			[6] = 0, -- 514
			[7] = 0, -- 516
			[8] = { -- 518
				0, -- 518
				5 -- 518
			}, -- 518
			[9] = { -- 520
				0, -- 520
				1 -- 520
			} -- 520
		}) do -- 521
			set_bodygroup(ply, slot, val) -- 500
		end -- 500
		return false -- 522
	end -- 492
}) -- 438
TEAM_WARDEN = DarkRP.createJob("Warden", { -- 525
	color = Color(150, 20, 20), -- 525
	model = { -- 526
		"models/skum/player/scurvy.mdl", -- 526
		"models/skum/player/dementia.mdl", -- 527
		"models/skum/player/leprosy.mdl", -- 528
		"models/skum/player/cirrhosis.mdl" -- 529
	}, -- 526
	description = "Rule with an iron fist.", -- 530
	command = "Warden", -- 531
	salary = 1, -- 532
	weapons = { -- 533
		"evilrp_weapon/novoluger" -- 533
	}, -- 533
	max = 1, -- 534
	weapons = { }, -- 535
	hasLicense = true, -- 536
	mayor = true, -- 537
	category = "Bureaukracy", -- 538
	speech_sounds = (function() -- 539
		local _accum_0 = { } -- 539
		local _len_0 = 1 -- 539
		for i = 1, 15 do -- 539
			_accum_0[_len_0] = "placenta/speech/chatter" .. tostring(i) .. ".ogg" -- 539
			_len_0 = _len_0 + 1 -- 539
		end -- 539
		return _accum_0 -- 539
	end)(), -- 539
	become_sounds = { -- 540
		"kidneydagger/broadcast1.wav" -- 540
	}, -- 540
	crosstext = function(ply) -- 541
		local text = "Don't panic." -- 542
		do -- 543
			local _exp_0 = lp:Team() -- 543
			if TEAM_KONVICT == _exp_0 then -- 544
				text = "Listen carefully." -- 545
			elseif TEAM_SOCIOSEC == _exp_0 then -- 546
				text = "Hail, hail!" -- 547
			elseif TEAM_SURGEON == _exp_0 then -- 548
				text = "Is he feeling okay?" -- 549
			elseif TEAM_WARDEN == _exp_0 then -- 550
				text = "Our strength\nshall prevail." -- 551
			elseif TEAM_GHOST == _exp_0 then -- 552
				text = "So full of lies." -- 553
			elseif TEAM_BONEHEAD == _exp_0 then -- 554
				text = "THERE HE IS!!" -- 555
			end -- 555
		end -- 555
		return { -- 556
			text = text, -- 556
			font = "Spleen_Label_Small" -- 556
		}, true -- 556
	end, -- 541
	first_names = ("Kommandant"), -- 557
	special_name = "Kamdonot", -- 558
	special_name_chance = 1000, -- 559
	ShowSpare1 = open_player_menu, -- 560
	ShowSpare2 = open_action_menu, -- 561
	bar_names = { -- 563
		health = "PRIDE" -- 563
	}, -- 562
	PlayerLoadout = function(ply) -- 564
		ply:ClearOddities() -- 565
		local oddities -- 566
		do -- 566
			local _accum_0 = { } -- 566
			local _len_0 = 1 -- 566
			for k, v in pairs(ODDITY.list) do -- 566
				if v ~= ODDITY_ILLITERACY then -- 566
					_accum_0[_len_0] = v -- 566
					_len_0 = _len_0 + 1 -- 566
				end -- 566
			end -- 566
			oddities = _accum_0 -- 566
		end -- 566
		ply:AddOddity(oddities[math.random(#oddities)]) -- 567
		for slot, val in pairs({ -- 570
			[0] = 0, -- 570
			[1] = 3, -- 572
			[2] = 21, -- 574
			[3] = 16, -- 576
			[4] = 0, -- 578
			[5] = 0, -- 580
			[6] = 8, -- 582
			[7] = 0, -- 584
			[8] = 0, -- 586
			[9] = 2 -- 588
		}) do -- 589
			set_bodygroup(ply, slot, val) -- 568
		end -- 568
		ply:SetNWInt("evilrp_gasmask", 4) -- 590
		ply:Give("evilrp_weapon/novoluger") -- 591
		return false -- 592
	end -- 564
}) -- 524
GAMEMODE.CivilProtection = { -- 595
	[TEAM_SOCIOSEC] = true, -- 595
	[TEAM_WARDEN] = true -- 596
} -- 594
GAMEMODE.DefaultTeam = TEAM_GHOST -- 598
