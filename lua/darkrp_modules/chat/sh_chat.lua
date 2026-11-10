-- [yue]: darkrp_modules\chat\sh_chat.yue
if not Chat then -- 2
	Chat = { } -- 2
end -- 2
local _obj_0 = Chat -- 3
_obj_0.list = _obj_0.list or { } -- 3
local _obj_1 = Chat -- 4
_obj_1.commands = _obj_1.commands or { } -- 4
local _obj_2 = Chat -- 5
_obj_2.aliases = _obj_2.aliases or { } -- 5
local _obj_3 = Chat -- 6
_obj_3.console_commands = _obj_3.console_commands or { } -- 6
local meta = FindMetaTable("Player") -- 8
local emeta = FindMetaTable("Entity") -- 9
meta.Typing = function(self) -- 11
	return self:GetNWString("evilrp_typing", nil) -- 11
end -- 11
meta.SetTyping = function(self, str) -- 12
	return self:SetNWString("evilrp_typing", str) -- 12
end -- 12
Chat.Process = function(ply, str) -- 14
	for alias, command in pairs(Chat.aliases) do -- 15
		if string.Left(str, #alias) == alias then -- 16
			str = string.format("/%s %s", command, string.sub(str, #alias + 1)) -- 17
			break -- 18
		end -- 16
	end -- 18
	local lang, command, args = string.match(str, "^[/!](%w+)%.(%w+)%s*(.-)%s*$") -- 19
	if true or not Language.Lookup[lang] then -- 20
		lang = nil -- 23
		command, args = string.match(str, "^[/!](%w+)%s*(.-)%s*$") -- 24
		if not command then -- 25
			command, args = "say", string.Trim(str) -- 26
		end -- 25
	else -- 28
		lang = string.lower(lang) -- 28
	end -- 20
	return lang, string.lower(command), args -- 29
end -- 14
Chat.GetTargets = function(pos, range, range_muffled, with_entities) -- 31
	local range_max = math.max(range, range_muffled) -- 32
	local targets = { } -- 33
	for _, ent in pairs(ents.FindInSphere(pos, range_max)) do -- 34
		local _continue_0 = false -- 35
		repeat -- 35
			if not ent:IsPlayer() and (not with_entities or not ent.OnHear) then -- 35
				_continue_0 = true -- 35
				break -- 35
			end -- 35
			local dist = ent:GetPos():DistToSqr(pos) -- 36
			if ent:CanHear(pos) then -- 37
				if dist < range_max ^ 2 then -- 38
					targets[#targets + 1] = ent -- 38
				end -- 38
			elseif dist <= range_muffled then -- 39
				if dist <= range_muffled ^ 2 then -- 40
					targets[#targets + 1] = ent -- 40
				end -- 40
			end -- 37
			_continue_0 = true -- 35
		until true -- 40
		if not _continue_0 then -- 40
			break -- 40
		end -- 40
	end -- 40
	return targets -- 41
end -- 31
Chat.Parse = function(ply, str) -- 43
	local lang, cmd, args = Chat.Process(ply, str) -- 44
	if CLIENT then -- 45
		if Chat.console_commands[cmd] then -- 46
			return console.Parse(lp, Chat.console_commands[cmd], args) -- 47
		else -- 49
			return netstream.Send("ParseChat", str) -- 49
		end -- 46
	else -- 51
		if Chat.ThoughtPolice(ply, str) then -- 51
			return -- 51
		end -- 51
		local command = Chat.commands[cmd] -- 52
		if not command then -- 53
			ply:SendChat("ERROR", "Unknown command: " .. tostring(cmd)) -- 54
			return -- 55
		end -- 53
		return command:Handle(ply, lang, cmd, args) -- 56
	end -- 45
end -- 43
Chat.Autopretty = function(ply, text) -- 58
	for k, v in pairs(Chat.StupidMistakes) do -- 59
		local st_start, st_end = string.find(string.lower(text), " " .. tostring(k) .. " ") -- 60
		if st_start then -- 61
			text = tostring(string.sub(text, 1, st_start - 1)) .. " " .. tostring(v) .. " " .. tostring(string.sub(text, st_end + 1)) -- 62
		end -- 61
		local st_start_comma, st_end_comma = string.find(text, " " .. tostring(k) .. ",") -- 63
		if st_start_comma then -- 64
			text = tostring(string.sub(text, 1, st_end_comma - 1)) .. " " .. tostring(v) .. "," .. tostring(string.sub(text, st_end_comma + 1)) -- 65
		end -- 64
		local st_beginning = string.sub(text, 1, string.len(k) + 1) -- 66
		if st_beginning == (tostring(k) .. " ") or string.lower(text) == k then -- 67
			text = tostring(v) .. tostring(string.sub(text, string.len(k) + 1)) -- 68
		end -- 67
		local st_ending = string.sub(text, string.len(text) - string.len(" " .. tostring(k)) + 1) -- 69
		if st_ending == (" " .. tostring(k)) then -- 70
			text = string.sub(text, 1, string.len(text) - string.len(" " .. tostring(k))) .. " " .. tostring(v) -- 71
		end -- 70
	end -- 71
	local fix_illiterate = string.sub(text, 1, 1) -- 72
	text = string.upper(fix_illiterate) .. string.sub(text, 2, string.len(text)) -- 73
	local fix_illiterate_2 = string.sub(text, -1) -- 74
	if "." == fix_illiterate_2 or "!" == fix_illiterate_2 or "?" == fix_illiterate_2 or ":" == fix_illiterate_2 or ";" == fix_illiterate_2 or "," == fix_illiterate_2 then -- 76
	else -- 79
		text = text .. "." -- 80
	end -- 80
	return text -- 81
end -- 58
Chat.SkumSpeak = function(ply, text) -- 84
	text = string.lower(text) -- 85
	text = string.gsub(text, "%p", "") -- 86
	text = string.Trim((string.gsub(text, "%s+", " "))) -- 87
	for k, v in pairs(Chat.SkumAccent) do -- 88
		local st_start, st_end = string.find(text, " " .. tostring(k) .. " ", 1, true) -- 89
		if st_start then -- 90
			text = tostring(string.sub(text, 1, st_start - 1)) .. " " .. tostring(v) .. " " .. tostring(string.sub(text, st_end + 1)) -- 91
		end -- 90
		local st_beginning = string.sub(text, 1, string.len(k) + 1) -- 92
		if st_beginning == (tostring(k) .. " ") or text == k then -- 93
			text = tostring(v) .. tostring(string.sub(text, string.len(k) + 1)) -- 94
		end -- 93
		local st_ending = string.sub(text, string.len(text) - string.len(" " .. tostring(k)) + 1) -- 95
		if st_ending == (" " .. tostring(k)) then -- 96
			text = string.sub(text, 1, string.len(text) - string.len(" " .. tostring(k))) .. " " .. tostring(v) -- 97
		end -- 96
	end -- 97
	return text -- 98
end -- 84
Chat.Speech = function(ply, text) -- 101
	if ply:HasOddity(ODDITY_SKUMBORN) then -- 102
		return Chat.SkumSpeak(ply, text) -- 103
	end -- 102
	return Chat.Autopretty(ply, text) -- 104
end -- 101
Chat.ThoughtPolice = function(ply, text) -- 106
	local _list_0 = Chat.BadWords -- 107
	for _index_0 = 1, #_list_0 do -- 107
		local bad = _list_0[_index_0] -- 107
		if string.find(text:lower(), bad) then -- 108
			net.Start("evilrp_jumpscare") -- 109
			net.Send(ply) -- 110
			ply:SendChat("ERROR", "'" .. tostring(bad) .. "'") -- 111
			CRIMES.thought:CommittedBy(ply) -- 112
			return true -- 113
		end -- 108
	end -- 113
	return false -- 114
end -- 106
if CLIENT then -- 116
	Chat.Create = function() -- 117
		local panel = GUI.Get("Chat") -- 118
		if IsValid(panel) then -- 119
			local buffer = panel:ExportBuffer() -- 120
			return GUI.Open("Chat"):ImportBuffer(buffer) -- 121
		else -- 123
			return GUI.Open("Chat") -- 123
		end -- 119
	end -- 117
	Chat.Bind = function(bind, down) -- 125
		if down and bind:find("messagemode") then -- 126
			Chat.Show() -- 127
			return true -- 128
		end -- 126
	end -- 125
	Chat.Show = function() -- 130
		return GUI.Get("Chat"):Show() -- 130
	end -- 130
	Chat.Hide = function() -- 132
		GUI.Get("Chat"):Hide() -- 133
		if lp:Typing() ~= nil then -- 134
			lp:SetTyping(nil) -- 135
			return netstream.Send("Typing", nil) -- 136
		end -- 134
	end -- 132
	Chat.Receive = function(name, data) -- 138
		if isstring(data) then -- 139
			data = { -- 139
				text = data -- 139
			} -- 139
		end -- 139
		local command = Chat.list[name] -- 140
		local message, console_message = command:OnReceive(data) -- 141
		if isstring(message) then -- 142
			return GUI.Get("Chat"):AddMessage(message, console_message, command.tabs) -- 144
		end -- 142
	end -- 138
	netstream.Hook("SendChat", function(payload) -- 146
		return Chat.Receive(payload.__type, payload) -- 147
	end) -- 146
end -- 116
if SERVER then -- 149
	netstream.Hook("ParseChat", Chat.Parse) -- 150
	netstream.Hook("Typing", function(ply, cmd) -- 152
		if cmd and Chat.commands[cmd] then -- 153
			return ply:SetTyping(cmd) -- 154
		else -- 156
			return ply:SetTyping(nil) -- 156
		end -- 153
	end) -- 152
	Chat.Send = function(name, data, targets) -- 158
		if isstring(data) then -- 159
			data = { -- 159
				text = data -- 159
			} -- 159
		end -- 159
		data.__type = name -- 160
		if not istable(targets) then -- 161
			targets = { -- 161
				targets -- 161
			} -- 161
		end -- 161
		return netstream.Send(targets, "SendChat", data) -- 162
	end -- 158
	GM.PlayerSay = function(self, ply, text, t) -- 164
		Chat.Parse(ply, text) -- 165
		return "" -- 166
	end -- 164
end -- 149
meta.SendChat = function(self, name, data) -- 168
	if CLIENT then -- 169
		assert(self == lp, "Attempt to SendChat to a non-local player") -- 170
		return Chat.Receive(name, data) -- 171
	else -- 173
		return Chat.Send(name, data, self) -- 173
	end -- 169
end -- 168
Chat.StupidMistakes = { -- 176
	["i"] = "I", -- 176
	["u"] = "you", -- 177
	["r"] = "are", -- 178
	["dont"] = "don't", -- 179
	["cant"] = "can't", -- 180
	["wont"] = "won't", -- 181
	["doesnt"] = "doesn't", -- 182
	["didnt"] = "didn't", -- 183
	["youve"] = "you've", -- 184
	["i'll"] = "I'll", -- 185
	["itll"] = "it'll", -- 186
	["wouldnt"] = "wouldn't", -- 187
	["shouldnt"] = "shouldn't", -- 188
	["couldnt"] = "couldn't", -- 189
	["whos"] = "who's", -- 190
	["weve"] = "we've", -- 191
	["arent"] = "aren't", -- 192
	["ive"] = "I've", -- 193
	["i've"] = "I've", -- 194
	["hes"] = "he's", -- 195
	["shes"] = "she's", -- 196
	["her's"] = "hers", -- 197
	["whatre"] = "what're", -- 198
	["wheres"] = "where's", -- 199
	["youre"] = "you're", -- 200
	["theres"] = "there's", -- 201
	["theyre"] = "they're", -- 202
	["theyve"] = "they've", -- 203
	["im"] = "I'm", -- 204
	["i'm"] = "I'm", -- 205
	["youll"] = "you'll", -- 206
	["ol"] = "ol'", -- 207
	["k"] = "okay", -- 208
	["ok"] = "okay", -- 209
	["ye"] = "yeah", -- 210
	["yea"] = "yeah", -- 211
	["idk"] = "I don't know", -- 212
	["wtf"] = "what the fuck", -- 213
	["rn"] = "right now", -- 214
	["gtg"] = "gotta go", -- 215
	["brb"] = "be right back", -- 216
	["cmon"] = "c'mon", -- 217
	["lol"] = "heh", -- 218
	["lel"] = "*gag*", -- 219
	["kek"] = "hrk", -- 220
	["lmao"] = "haha", -- 221
	["lmfao"] = "HAHA", -- 222
	["rofl"] = "pfftaha", -- 223
	["roflmao"] = "PFFFTHAH", -- 224
	["nvm"] = "never mind", -- 225
	["aint"] = "ain't", -- 226
	["killin"] = "killin'", -- 227
	["yknow"] = "y'know", -- 228
	["n"] = "n'", -- 229
	["fuckin"] = "fuckin'", -- 230
	["eatin"] = "eatin'", -- 231
	["drinkin"] = "drinkin'", -- 232
	["huntin"] = "huntin'", -- 233
	["lookin"] = "lookin'", -- 234
	["searchin"] = "searchin'", -- 235
	["shittin"] = "shittin'", -- 236
	["jokin"] = "jokin'", -- 237
	["gettin"] = "gettin'", -- 238
	["lettin"] = "lettin'", -- 239
	["fightin"] = "fightin'", -- 240
	["gettin"] = "gettin'", -- 241
	["motherfuckin"] = "motherfuckin'", -- 242
	["ballin"] = "ballin'", -- 243
	["rockin"] = "rockin'", -- 244
	["bangin"] = "bangin'", -- 245
	["rollin"] = "rollin'", -- 246
	["movin"] = "movin'", -- 247
	["somethin"] = "somethin'", -- 248
	["doin"] = "doin'", -- 249
	["th"] = "th'", -- 250
	["tha"] = "tha'", -- 251
	["tho"] = "though", -- 252
	["frick"] = "fuck", -- 253
	["pls"] = "please", -- 254
	["plz"] = "please", -- 255
	["pwned"] = "ruined", -- 256
	["pwn"] = "ruin", -- 257
	["rekt"] = "ruined", -- 258
	["cuz"] = "because", -- 259
	["dw"] = "don't worry", -- 260
	["ty"] = "thank you", -- 261
	["np"] = "no problem", -- 262
	["omw"] = "on my way", -- 263
	["thx"] = "thanks", -- 264
	["gg"] = "gluh", -- 265
	["money"] = "bone", -- 266
	["would of"] = "would've", -- 267
	["should of"] = "should've", -- 268
	["could of"] = "could've", -- 269
	["alot"] = "a lot", -- 270
	["mb"] = "my bad", -- 271
	["mfer"] = "motherfucker" -- 272
} -- 175
Chat.SkumAccent = { -- 276
	["kommission"] = "BIG K", -- 276
	["urchin"] = "money man", -- 277
	["konvict"] = "wage slave", -- 278
	["gun"] = "whizbang", -- 279
	["guns"] = "whizbangz", -- 280
	["security"] = "soldier boyz", -- 281
	["sociosec"] = "soldier boyz", -- 282
	["cannery"] = "can place", -- 283
	["recycling plant"] = "trash place", -- 284
	["scum"] = "sckum", -- 285
	["skum"] = "sckum", -- 286
	["crap"] = "pooh", -- 287
	["shit"] = "shiet", -- 288
	["bitch"] = "b wurd", -- 289
	["asshole"] = "pooh hole", -- 290
	["fuck"] = "fawk", -- 291
	["motherfucker"] = "mutherfawkah", -- 292
	["slop skull"] = "big head", -- 293
	["slop skulls"] = "big heads", -- 294
	["eyeshine"] = "eyeballshine", -- 295
	["booze barrel"] = "beer buckit", -- 296
	["money"] = "kash", -- 297
	["rat"] = "fuzzfawk", -- 298
	["rats"] = "fuzzfawks", -- 299
	["factory"] = "place" -- 300
} -- 275
Chat.BadWords = { -- 303
	"nigger", -- 303
	"tranny", -- 303
	"nigga", -- 303
	"kike", -- 303
	"autism", -- 303
	"autistic", -- 303
	"autist", -- 303
	"trannies", -- 303
	"faggot", -- 303
	"fag", -- 303
	"fgt", -- 303
	"libtard", -- 303
	"retard", -- 303
	"gmyza", -- 303
	"poggers", -- 303
	"pogchamp", -- 303
	"prole gaming", -- 303
	"omegalol", -- 303
	"kekw", -- 303
	"trihard7", -- 303
	"ur mom", -- 303
	"ur mum", -- 303
	"bri-ish", -- 303
	"bri'ish", -- 303
	"nword", -- 303
	"rdm", -- 303
	"nlr", -- 303
	"failrp", -- 303
	"chad", -- 303
	"hoes mad", -- 303
	"yeet", -- 303
	"corpsed", -- 303
	"kek", -- 303
	"chungus", -- 303
	"pog", -- 303
	"fortnite", -- 303
	"skinwalk", -- 303
	"skinshift", -- 303
	"skin walk", -- 303
	"skin shift", -- 303
	"unbindall", -- 303
	"white walking", -- 303
	"weeb", -- 303
	"weeaboo", -- 303
	"amogus", -- 303
	"amog us", -- 303
	"pretty cringe", -- 303
	"that's cringe", -- 303
	"redpilled", -- 303
	"tradcath", -- 303
	"zoomer", -- 303
	"boomer", -- 303
	"doomer", -- 303
	"groyper", -- 303
	"bluepill", -- 303
	"redpill", -- 303
	"tradwife", -- 303
	"blackpill", -- 303
	"big chungus", -- 303
	"spongebob", -- 303
	"impostor among us", -- 303
	"imposter among us", -- 303
	"ligma", -- 303
	"trolled", -- 303
	"deez", -- 303
	"swag", -- 303
	"font", -- 303
	"bussin", -- 303
	"sussy", -- 303
	"bussy", -- 303
	"meme", -- 303
	"koom", -- 303
	"niglet", -- 303
	"stem cell meat", -- 303
	"make me butcher", -- 303
	"nlgger", -- 303
	"nlgga", -- 303
	"nlg", -- 303
	"bruh", -- 303
	"allah", -- 303
	"akbar", -- 303
	"alahu", -- 303
	"ackbar", -- 303
	"lifeweb", -- 303
	"cuck", -- 303
	"coom", -- 303
	"tryhard", -- 303
	"morbius", -- 303
	"morbin", -- 303
	"/advert", -- 303
	"skibidi", -- 303
	"rizz", -- 303
	"gyatt", -- 303
	"solta" -- 303
} -- 303
do -- 305
	local _class_0 -- 305
	local _parent_0 = CHAT_CMD -- 305
	local _base_0 = { -- 305
		name = "GENERIC", -- 307
		color = Color(200, 200, 200), -- 308
		font = "Spleen_Label", -- 309
		OnReceive = function(self, data) -- 309
			return string.format("<font=%s><c=%s>%s", self.font, self.color, data.text) -- 309
		end -- 305
	} -- 305
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 309
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 305
			_base_0[_key_0] = _val_0 -- 305
		end -- 305
	end -- 309
	if _base_0.__index == nil then -- 305
		_base_0.__index = _base_0 -- 305
	end -- 309
	setmetatable(_base_0, _parent_0.__base) -- 305
	_class_0 = setmetatable({ -- 305
		__init = function(self, ...) -- 305
			return _class_0.__parent.__init(self, ...) -- 305
		end, -- 305
		__base = _base_0, -- 305
		__parent = _parent_0 -- 305
	}, { -- 305
		__index = function(cls, name) -- 305
			local val = rawget(_base_0, name) -- 305
			if val == nil then -- 305
				local parent = rawget(cls, "__parent") -- 305
				if parent then -- 305
					return parent[name] -- 305
				end -- 305
			else -- 305
				return val -- 305
			end -- 305
		end, -- 305
		__call = function(cls, ...) -- 305
			local _self_0 = setmetatable({ }, _base_0) -- 305
			cls.__init(_self_0, ...) -- 305
			return _self_0 -- 305
		end -- 305
	}) -- 305
	_base_0.__class = _class_0 -- 305
	if _parent_0.__inherited then -- 305
		_parent_0.__inherited(_parent_0, _class_0) -- 305
	end -- 305
end -- 309
do -- 311
	local _class_0 -- 311
	local _parent_0 = CHAT_CMD -- 311
	local _base_0 = { -- 311
		name = "NOTICE", -- 313
		color = Color(229, 201, 98), -- 314
		font = "Spleen_Chat", -- 315
		OnReceive = function(self, data) -- 315
			return string.format("<font=%s><c=%s>%s", self.font, self.color, data.text) -- 315
		end -- 311
	} -- 311
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 315
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 311
			_base_0[_key_0] = _val_0 -- 311
		end -- 311
	end -- 315
	if _base_0.__index == nil then -- 311
		_base_0.__index = _base_0 -- 311
	end -- 315
	setmetatable(_base_0, _parent_0.__base) -- 311
	_class_0 = setmetatable({ -- 311
		__init = function(self, ...) -- 311
			return _class_0.__parent.__init(self, ...) -- 311
		end, -- 311
		__base = _base_0, -- 311
		__parent = _parent_0 -- 311
	}, { -- 311
		__index = function(cls, name) -- 311
			local val = rawget(_base_0, name) -- 311
			if val == nil then -- 311
				local parent = rawget(cls, "__parent") -- 311
				if parent then -- 311
					return parent[name] -- 311
				end -- 311
			else -- 311
				return val -- 311
			end -- 311
		end, -- 311
		__call = function(cls, ...) -- 311
			local _self_0 = setmetatable({ }, _base_0) -- 311
			cls.__init(_self_0, ...) -- 311
			return _self_0 -- 311
		end -- 311
	}) -- 311
	_base_0.__class = _class_0 -- 311
	if _parent_0.__inherited then -- 311
		_parent_0.__inherited(_parent_0, _class_0) -- 311
	end -- 311
end -- 315
do -- 317
	local _class_0 -- 317
	local _parent_0 = CHAT_CMD -- 317
	local _base_0 = { -- 317
		name = "ERROR", -- 319
		color = Color(200, 0, 0), -- 320
		color_console = Color(255, 90, 90), -- 321
		font = "Spleen_Chat", -- 322
		OnReceive = function(self, data) -- 322
			return "<font=" .. tostring(self.font) .. "><c=" .. tostring(self.color) .. ">ERROR: " .. tostring(data.text), "<c=" .. tostring(self.color_console) .. ">ERROR: " .. tostring(data.text) -- 322
		end -- 317
	} -- 317
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 322
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 317
			_base_0[_key_0] = _val_0 -- 317
		end -- 317
	end -- 322
	if _base_0.__index == nil then -- 317
		_base_0.__index = _base_0 -- 317
	end -- 322
	setmetatable(_base_0, _parent_0.__base) -- 317
	_class_0 = setmetatable({ -- 317
		__init = function(self, ...) -- 317
			return _class_0.__parent.__init(self, ...) -- 317
		end, -- 317
		__base = _base_0, -- 317
		__parent = _parent_0 -- 317
	}, { -- 317
		__index = function(cls, name) -- 317
			local val = rawget(_base_0, name) -- 317
			if val == nil then -- 317
				local parent = rawget(cls, "__parent") -- 317
				if parent then -- 317
					return parent[name] -- 317
				end -- 317
			else -- 317
				return val -- 317
			end -- 317
		end, -- 317
		__call = function(cls, ...) -- 317
			local _self_0 = setmetatable({ }, _base_0) -- 317
			cls.__init(_self_0, ...) -- 317
			return _self_0 -- 317
		end -- 317
	}) -- 317
	_base_0.__class = _class_0 -- 317
	if _parent_0.__inherited then -- 317
		_parent_0.__inherited(_parent_0, _class_0) -- 317
	end -- 317
end -- 322
do -- 324
	local _class_0 -- 324
	local _parent_0 = CHAT_CMD -- 324
	local _base_0 = { -- 324
		tabs = TAB_IC, -- 326
		log_category = "ic", -- 328
		Handle = function(self, ply, lang, cmd, text) -- 328
			if not ply:Alive() then -- 329
				ply:SendChat("ERROR", "You're DEAD.") -- 330
				return -- 331
			end -- 329
			return _class_0.__parent.__base.Handle(self, ply, lang, cmd, text) -- 332
		end -- 324
	} -- 324
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 332
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 324
			_base_0[_key_0] = _val_0 -- 324
		end -- 324
	end -- 332
	if _base_0.__index == nil then -- 324
		_base_0.__index = _base_0 -- 324
	end -- 332
	setmetatable(_base_0, _parent_0.__base) -- 324
	_class_0 = setmetatable({ -- 324
		__init = function(self, ...) -- 324
			return _class_0.__parent.__init(self, ...) -- 324
		end, -- 324
		__base = _base_0, -- 324
		__name = "CHAT_CMD_IC", -- 324
		__parent = _parent_0 -- 324
	}, { -- 324
		__index = function(cls, name) -- 324
			local val = rawget(_base_0, name) -- 324
			if val == nil then -- 324
				local parent = rawget(cls, "__parent") -- 324
				if parent then -- 324
					return parent[name] -- 324
				end -- 324
			else -- 324
				return val -- 324
			end -- 324
		end, -- 324
		__call = function(cls, ...) -- 324
			local _self_0 = setmetatable({ }, _base_0) -- 324
			cls.__init(_self_0, ...) -- 324
			return _self_0 -- 324
		end -- 324
	}) -- 324
	_base_0.__class = _class_0 -- 324
	if _parent_0.__inherited then -- 324
		_parent_0.__inherited(_parent_0, _class_0) -- 324
	end -- 324
	CHAT_CMD_IC = _class_0 -- 324
end -- 332
local Action -- 334
do -- 334
	local _class_0 -- 334
	local _parent_0 = CHAT_CMD_IC -- 334
	local _base_0 = { -- 334
		name = "Action", -- 336
		desc = "Do something.", -- 337
		typing = "Performing...", -- 339
		commands = { -- 339
			"me", -- 339
			"em" -- 339
		}, -- 340
		aliases = { -- 340
			":", -- 340
			"*" -- 340
		}, -- 342
		range = 400, -- 343
		range_muffled = 0, -- 345
		font = "Spleen_Chat" -- 334
	} -- 334
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 345
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 334
			_base_0[_key_0] = _val_0 -- 334
		end -- 334
	end -- 345
	if _base_0.__index == nil then -- 334
		_base_0.__index = _base_0 -- 334
	end -- 345
	setmetatable(_base_0, _parent_0.__base) -- 334
	_class_0 = setmetatable({ -- 334
		__init = function(self, ...) -- 334
			return _class_0.__parent.__init(self, ...) -- 334
		end, -- 334
		__base = _base_0, -- 334
		__name = "Action", -- 334
		__parent = _parent_0 -- 334
	}, { -- 334
		__index = function(cls, name) -- 334
			local val = rawget(_base_0, name) -- 334
			if val == nil then -- 334
				local parent = rawget(cls, "__parent") -- 334
				if parent then -- 334
					return parent[name] -- 334
				end -- 334
			else -- 334
				return val -- 334
			end -- 334
		end, -- 334
		__call = function(cls, ...) -- 334
			local _self_0 = setmetatable({ }, _base_0) -- 334
			cls.__init(_self_0, ...) -- 334
			return _self_0 -- 334
		end -- 334
	}) -- 334
	_base_0.__class = _class_0 -- 334
	if _parent_0.__inherited then -- 334
		_parent_0.__inherited(_parent_0, _class_0) -- 334
	end -- 334
	Action = _class_0 -- 334
end -- 345
if CLIENT then -- 347
	Action.OnReceive = function(self, data) -- 348
		local text = data.text -- 349
		if not string.match(text, "^[,.']") then -- 350
			text = " " .. tostring(text) -- 350
		end -- 350
		return "<font=" .. tostring(self.font) .. "><c=" .. tostring(data.color) .. ">** " .. tostring(data.name) .. tostring(text) -- 351
	end -- 348
end -- 347
if SERVER then -- 353
	Action.Parse = function(self, ply, lang, cmd, text) -- 354
		return { -- 355
			name = ply:Name(), -- 355
			color = ply:getJobTable().color, -- 355
			text = text -- 355
		} -- 355
	end -- 354
end -- 353
local Say -- 357
do -- 357
	local _class_0 -- 357
	local _parent_0 = CHAT_CMD_IC -- 357
	local _base_0 = { -- 357
		name = "Say", -- 359
		desc = "Speak out to those around you.", -- 360
		typing = "Lying...", -- 361
		tense = "said", -- 363
		commands = { -- 363
			"say" -- 363
		}, -- 365
		use_language = true, -- 366
		hearable = true, -- 368
		range = 400, -- 369
		range_muffled = 150, -- 371
		font = "Spleen_Chat", -- 373
		color = Color(91, 166, 221), -- 374
		color_lang = Color(255, 167, 73), -- 376
		Process = function(self, ply, text) -- 376
			return Chat.Speech(ply, text) -- 376
		end -- 357
	} -- 357
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 376
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 357
			_base_0[_key_0] = _val_0 -- 357
		end -- 357
	end -- 376
	if _base_0.__index == nil then -- 357
		_base_0.__index = _base_0 -- 357
	end -- 376
	setmetatable(_base_0, _parent_0.__base) -- 357
	_class_0 = setmetatable({ -- 357
		__init = function(self, ...) -- 357
			return _class_0.__parent.__init(self, ...) -- 357
		end, -- 357
		__base = _base_0, -- 357
		__name = "Say", -- 357
		__parent = _parent_0 -- 357
	}, { -- 357
		__index = function(cls, name) -- 357
			local val = rawget(_base_0, name) -- 357
			if val == nil then -- 357
				local parent = rawget(cls, "__parent") -- 357
				if parent then -- 357
					return parent[name] -- 357
				end -- 357
			else -- 357
				return val -- 357
			end -- 357
		end, -- 357
		__call = function(cls, ...) -- 357
			local _self_0 = setmetatable({ }, _base_0) -- 357
			cls.__init(_self_0, ...) -- 357
			return _self_0 -- 357
		end -- 357
	}) -- 357
	_base_0.__class = _class_0 -- 357
	if _parent_0.__inherited then -- 357
		_parent_0.__inherited(_parent_0, _class_0) -- 357
	end -- 357
	Say = _class_0 -- 357
end -- 376
if CLIENT then -- 378
	Say.OnReceive = function(self, data) -- 379
		return "<font=" .. tostring(self.font) .. "><c=" .. tostring(data.name_color) .. ">" .. tostring(data.name) .. " <c=" .. tostring(Color(255, 255, 255)) .. ">" .. tostring(self.tense) .. ", <c=" .. tostring(self.color) .. ">\"" .. tostring(data.text) .. "\"" -- 379
	end -- 379
end -- 378
if SERVER then -- 390
	Say.Parse = function(self, ply, lang, cmd, text) -- 391
		local targets = self:GetTargets(ply) -- 392
		local valid = { } -- 393
		local invalid = { } -- 394
		for _index_0 = 1, #targets do -- 395
			local target = targets[_index_0] -- 395
			if target == ply or true then -- 397
				valid[#valid + 1] = target -- 398
			else -- 400
				invalid[#invalid + 1] = target -- 400
			end -- 397
		end -- 400
		local name_color = ply:getJobTable().color -- 403
		text = self:Process(ply, text) -- 404
		if not self.silent then -- 405
			ply:PlaySpeechSound(text, SNDLVL_65DB) -- 405
		end -- 405
		return Chat.Send(self.name, { -- 407
			name = ply:Name(), -- 407
			name_color = name_color, -- 408
			lang = lang, -- 409
			text = text -- 410
		}, valid) -- 411
	end -- 391
end -- 390
local Yell -- 414
do -- 414
	local _class_0 -- 414
	local _parent_0 = Say -- 414
	local _base_0 = { -- 414
		name = "Yell", -- 416
		desc = "Yell something at the top of your lungs.", -- 417
		typing = "Yelling...", -- 418
		tense = "shouted", -- 420
		commands = { -- 420
			"yell", -- 420
			"y" -- 420
		}, -- 422
		range = 800, -- 423
		range_muffled = 400, -- 425
		color = Color(255, 50, 50), -- 426
		color_lang = Color(255, 167, 73), -- 428
		Process = function(self, ply, text) -- 428
			text = _class_0.__parent.__base.Process(self, ply, text) -- 429
			if ply:HasOddity(ODDITY_SKUMBORN) then -- 431
				return "<wiggle=2>" .. tostring(text) .. "</wiggle>" -- 431
			end -- 431
			text = string.upper(text) -- 432
			local punc = string.sub(text, string.len(text)) -- 433
			if "." == punc then -- 435
				text = tostring(string.sub(text, 1, -2)) .. "!" -- 436
			elseif "?" == punc then -- 437
				text = text .. "!" -- 438
			else -- 440
				text = text .. "!" -- 440
			end -- 440
			return "<wiggle=2>" .. tostring(text) .. "</wiggle>" -- 441
		end -- 414
	} -- 414
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 441
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 414
			_base_0[_key_0] = _val_0 -- 414
		end -- 414
	end -- 441
	if _base_0.__index == nil then -- 414
		_base_0.__index = _base_0 -- 414
	end -- 441
	setmetatable(_base_0, _parent_0.__base) -- 414
	_class_0 = setmetatable({ -- 414
		__init = function(self, ...) -- 414
			return _class_0.__parent.__init(self, ...) -- 414
		end, -- 414
		__base = _base_0, -- 414
		__name = "Yell", -- 414
		__parent = _parent_0 -- 414
	}, { -- 414
		__index = function(cls, name) -- 414
			local val = rawget(_base_0, name) -- 414
			if val == nil then -- 414
				local parent = rawget(cls, "__parent") -- 414
				if parent then -- 414
					return parent[name] -- 414
				end -- 414
			else -- 414
				return val -- 414
			end -- 414
		end, -- 414
		__call = function(cls, ...) -- 414
			local _self_0 = setmetatable({ }, _base_0) -- 414
			cls.__init(_self_0, ...) -- 414
			return _self_0 -- 414
		end -- 414
	}) -- 414
	_base_0.__class = _class_0 -- 414
	if _parent_0.__inherited then -- 414
		_parent_0.__inherited(_parent_0, _class_0) -- 414
	end -- 414
	Yell = _class_0 -- 414
end -- 441
local Whisper -- 443
do -- 443
	local _class_0 -- 443
	local _parent_0 = Say -- 443
	local _base_0 = { -- 443
		name = "Whisper", -- 445
		desc = "Quietly transmit your secrets to your close ones.", -- 446
		typing = "Whispering...", -- 447
		tense = "whispered", -- 449
		silent = true, -- 451
		font = "Spleen_Chat_Small", -- 453
		commands = { -- 453
			"whisper", -- 453
			"w" -- 453
		}, -- 455
		range = 150, -- 456
		range_muffled = 0, -- 458
		color = Color(151, 151, 151), -- 459
		color_lang = Color(255, 167, 73) -- 443
	} -- 443
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 459
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 443
			_base_0[_key_0] = _val_0 -- 443
		end -- 443
	end -- 459
	if _base_0.__index == nil then -- 443
		_base_0.__index = _base_0 -- 443
	end -- 459
	setmetatable(_base_0, _parent_0.__base) -- 443
	_class_0 = setmetatable({ -- 443
		__init = function(self, ...) -- 443
			return _class_0.__parent.__init(self, ...) -- 443
		end, -- 443
		__base = _base_0, -- 443
		__name = "Whisper", -- 443
		__parent = _parent_0 -- 443
	}, { -- 443
		__index = function(cls, name) -- 443
			local val = rawget(_base_0, name) -- 443
			if val == nil then -- 443
				local parent = rawget(cls, "__parent") -- 443
				if parent then -- 443
					return parent[name] -- 443
				end -- 443
			else -- 443
				return val -- 443
			end -- 443
		end, -- 443
		__call = function(cls, ...) -- 443
			local _self_0 = setmetatable({ }, _base_0) -- 443
			cls.__init(_self_0, ...) -- 443
			return _self_0 -- 443
		end -- 443
	}) -- 443
	_base_0.__class = _class_0 -- 443
	if _parent_0.__inherited then -- 443
		_parent_0.__inherited(_parent_0, _class_0) -- 443
	end -- 443
	Whisper = _class_0 -- 443
end -- 459
local XOMBOKOM -- 461
do -- 461
	local _class_0 -- 461
	local _parent_0 = SOUND -- 461
	local _base_0 = { -- 461
		level = SNDLVL_NONE, -- 463
		sound = (function() -- 463
			local _accum_0 = { } -- 463
			local _len_0 = 1 -- 463
			for i = 1, 7 do -- 463
				_accum_0[_len_0] = "kidneydagger/broadcast" .. tostring(i) .. ".wav" -- 463
				_len_0 = _len_0 + 1 -- 463
			end -- 463
			return _accum_0 -- 463
		end)() -- 461
	} -- 461
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 463
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 461
			_base_0[_key_0] = _val_0 -- 461
		end -- 461
	end -- 463
	if _base_0.__index == nil then -- 461
		_base_0.__index = _base_0 -- 461
	end -- 463
	setmetatable(_base_0, _parent_0.__base) -- 461
	_class_0 = setmetatable({ -- 461
		__init = function(self, ...) -- 461
			return _class_0.__parent.__init(self, ...) -- 461
		end, -- 461
		__base = _base_0, -- 461
		__name = "XOMBOKOM", -- 461
		__parent = _parent_0 -- 461
	}, { -- 461
		__index = function(cls, name) -- 461
			local val = rawget(_base_0, name) -- 461
			if val == nil then -- 461
				local parent = rawget(cls, "__parent") -- 461
				if parent then -- 461
					return parent[name] -- 461
				end -- 461
			else -- 461
				return val -- 461
			end -- 461
		end, -- 461
		__call = function(cls, ...) -- 461
			local _self_0 = setmetatable({ }, _base_0) -- 461
			cls.__init(_self_0, ...) -- 461
			return _self_0 -- 461
		end -- 461
	}) -- 461
	_base_0.__class = _class_0 -- 461
	if _parent_0.__inherited then -- 461
		_parent_0.__inherited(_parent_0, _class_0) -- 461
	end -- 461
	XOMBOKOM = _class_0 -- 461
end -- 463
local Broadcast -- 465
do -- 465
	local _class_0 -- 465
	local _parent_0 = CHAT_CMD_IC -- 465
	local _base_0 = { -- 465
		name = "Broadcast", -- 467
		desc = "Make them all listen.", -- 468
		typing = "Decreeing...", -- 470
		color = Color(200, 0, 0), -- 472
		font = "Spleen_Chat", -- 474
		Process = function(self, ply, text) -- 474
			return Chat.Autopretty(ply, text:upper()) -- 474
		end, -- 476
		Handle = function(self, ply, lang, cmd, text) -- 476
			if not (ply:Team() == TEAM_KOMMANDANT) then -- 477
				ply:Notify("<c=200,0,0>This power is NOT FOR YOU.") -- 478
				return -- 479
			end -- 477
			return _class_0.__parent.__base.Handle(self, ply, lang, cmd, text) -- 480
		end -- 465
	} -- 465
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 480
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 465
			_base_0[_key_0] = _val_0 -- 465
		end -- 465
	end -- 480
	if _base_0.__index == nil then -- 465
		_base_0.__index = _base_0 -- 465
	end -- 480
	setmetatable(_base_0, _parent_0.__base) -- 465
	_class_0 = setmetatable({ -- 465
		__init = function(self, ...) -- 465
			return _class_0.__parent.__init(self, ...) -- 465
		end, -- 465
		__base = _base_0, -- 465
		__name = "Broadcast", -- 465
		__parent = _parent_0 -- 465
	}, { -- 465
		__index = function(cls, name) -- 465
			local val = rawget(_base_0, name) -- 465
			if val == nil then -- 465
				local parent = rawget(cls, "__parent") -- 465
				if parent then -- 465
					return parent[name] -- 465
				end -- 465
			else -- 465
				return val -- 465
			end -- 465
		end, -- 465
		__call = function(cls, ...) -- 465
			local _self_0 = setmetatable({ }, _base_0) -- 465
			cls.__init(_self_0, ...) -- 465
			return _self_0 -- 465
		end -- 465
	}) -- 465
	_base_0.__class = _class_0 -- 465
	if _parent_0.__inherited then -- 465
		_parent_0.__inherited(_parent_0, _class_0) -- 465
	end -- 465
	Broadcast = _class_0 -- 465
end -- 480
if CLIENT then -- 482
	Broadcast.OnReceive = function(self, data) -- 483
		return "<font=" .. tostring(self.font) .. "><c=" .. tostring(self.color) .. ">[XOMBOKOM] <wiggle>" .. tostring(data.text) -- 483
	end -- 483
end -- 482
if SERVER then -- 484
	Broadcast.Parse = function(self, ply, lang, cmd, text) -- 485
		text = self:Process(ply, text) -- 486
		ply:EmitSound("XOMBOKOM") -- 487
		return { -- 488
			text = text -- 488
		} -- 488
	end -- 485
end -- 484
local OOC -- 491
do -- 491
	local _class_0 -- 491
	local _parent_0 = CHAT_CMD -- 491
	local _base_0 = { -- 491
		name = "OOC", -- 493
		desc = "Global out-of-character chat.", -- 494
		typing = "Typing...", -- 496
		commands = { -- 496
			"ooc" -- 496
		}, -- 497
		aliases = { -- 497
			"//" -- 497
		}, -- 499
		tabs = TAB_OOC, -- 500
		log_category = "ooc", -- 502
		color = Color(200, 0, 0), -- 504
		font = "Spleen_Chat_Small" -- 491
	} -- 491
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 504
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 491
			_base_0[_key_0] = _val_0 -- 491
		end -- 491
	end -- 504
	if _base_0.__index == nil then -- 491
		_base_0.__index = _base_0 -- 491
	end -- 504
	setmetatable(_base_0, _parent_0.__base) -- 491
	_class_0 = setmetatable({ -- 491
		__init = function(self, ...) -- 491
			return _class_0.__parent.__init(self, ...) -- 491
		end, -- 491
		__base = _base_0, -- 491
		__name = "OOC", -- 491
		__parent = _parent_0 -- 491
	}, { -- 491
		__index = function(cls, name) -- 491
			local val = rawget(_base_0, name) -- 491
			if val == nil then -- 491
				local parent = rawget(cls, "__parent") -- 491
				if parent then -- 491
					return parent[name] -- 491
				end -- 491
			else -- 491
				return val -- 491
			end -- 491
		end, -- 491
		__call = function(cls, ...) -- 491
			local _self_0 = setmetatable({ }, _base_0) -- 491
			cls.__init(_self_0, ...) -- 491
			return _self_0 -- 491
		end -- 491
	}) -- 491
	_base_0.__class = _class_0 -- 491
	if _parent_0.__inherited then -- 491
		_parent_0.__inherited(_parent_0, _class_0) -- 491
	end -- 491
	OOC = _class_0 -- 491
end -- 504
if CLIENT then -- 506
	OOC.OnReceive = function(self, data) -- 507
		local prefix -- 508
		if data.rainbow_name then -- 509
			prefix = "<font=" .. tostring(self.font) .. "><c=" .. tostring(self.color) .. ">[OOC]</c> <rgb=1,13,30>" .. tostring(data.name) .. "</rgb>" -- 510
		else -- 512
			prefix = "<font=" .. tostring(self.font) .. "><c=" .. tostring(self.color) .. ">[OOC]</c> <c=" .. tostring(data.color) .. ">" .. tostring(data.name) .. "</c>" -- 512
		end -- 509
		return tostring(prefix) .. ": " .. tostring(data.text) -- 513
	end -- 507
end -- 506
if SERVER then -- 514
	OOC.Parse = function(self, ply, lang, cmd, text) -- 517
		local sid = ply:SteamID() -- 518
		local r = util.SharedRandom(sid, 0, 255, 1) -- 519
		local g = util.SharedRandom(sid, 0, 255, 2) -- 520
		local b = util.SharedRandom(sid, 0, 255, 3) -- 521
		local color = Color(r, g, b) -- 522
		local rainbow_name = ply:HasDonation("rainbow") and (ply:GetInfoNum("lfr_rainbow_username", 1) == 1) -- 523
		return { -- 524
			name = ply:SteamName(), -- 524
			color = color, -- 524
			text = text, -- 524
			rainbow_name = rainbow_name -- 524
		} -- 524
	end -- 517
end -- 514
local LOOC -- 527
do -- 527
	local _class_0 -- 527
	local _parent_0 = CHAT_CMD -- 527
	local _base_0 = { -- 527
		name = "Local OOC", -- 529
		desc = "Local out-of-character chat.", -- 530
		typing = "Typing...", -- 532
		commands = { -- 532
			"looc" -- 532
		}, -- 533
		aliases = { -- 533
			"[[", -- 533
			".//" -- 533
		}, -- 535
		range = 400, -- 537
		tabs = TABS_LOOC, -- 538
		log_category = "ooc", -- 540
		color = Color(138, 185, 209), -- 542
		font = "Spleen_Chat_Small" -- 527
	} -- 527
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 542
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 527
			_base_0[_key_0] = _val_0 -- 527
		end -- 527
	end -- 542
	if _base_0.__index == nil then -- 527
		_base_0.__index = _base_0 -- 527
	end -- 542
	setmetatable(_base_0, _parent_0.__base) -- 527
	_class_0 = setmetatable({ -- 527
		__init = function(self, ...) -- 527
			return _class_0.__parent.__init(self, ...) -- 527
		end, -- 527
		__base = _base_0, -- 527
		__name = "LOOC", -- 527
		__parent = _parent_0 -- 527
	}, { -- 527
		__index = function(cls, name) -- 527
			local val = rawget(_base_0, name) -- 527
			if val == nil then -- 527
				local parent = rawget(cls, "__parent") -- 527
				if parent then -- 527
					return parent[name] -- 527
				end -- 527
			else -- 527
				return val -- 527
			end -- 527
		end, -- 527
		__call = function(cls, ...) -- 527
			local _self_0 = setmetatable({ }, _base_0) -- 527
			cls.__init(_self_0, ...) -- 527
			return _self_0 -- 527
		end -- 527
	}) -- 527
	_base_0.__class = _class_0 -- 527
	if _parent_0.__inherited then -- 527
		_parent_0.__inherited(_parent_0, _class_0) -- 527
	end -- 527
	LOOC = _class_0 -- 527
end -- 542
if CLIENT then -- 544
	LOOC.OnReceive = function(self, data) -- 545
		return "<font=" .. tostring(self.font) .. "><c=" .. tostring(self.color) .. ">[OOC-LOCAL]</c> <c=" .. tostring(data.color) .. ">" .. tostring(data.name) .. "</c>: " .. tostring(data.text) -- 545
	end -- 545
end -- 544
if SERVER then -- 546
	LOOC.Parse = function(self, ply, lang, cmd, text) -- 547
		return { -- 547
			name = ply:Name(), -- 547
			color = team.GetColor(ply:Team()), -- 547
			text = text -- 547
		} -- 547
	end -- 547
end -- 546
