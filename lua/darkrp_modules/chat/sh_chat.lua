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
	Chat.DisplayName = function(data) -- 139
		local sender = data.sender -- 140
		if IsValid(sender) and sender:IsPlayer() and sender.IName then -- 141
			return sender:IName() -- 142
		end -- 141
		return data.name -- 143
	end -- 139
	Chat.Receive = function(name, data) -- 145
		if isstring(data) then -- 146
			data = { -- 146
				text = data -- 146
			} -- 146
		end -- 146
		local command = Chat.list[name] -- 147
		local message, console_message = command:OnReceive(data) -- 148
		if isstring(message) then -- 149
			return GUI.Get("Chat"):AddMessage(message, console_message, command.tabs) -- 151
		end -- 149
	end -- 145
	netstream.Hook("SendChat", function(payload) -- 153
		return Chat.Receive(payload.__type, payload) -- 154
	end) -- 153
end -- 116
if SERVER then -- 156
	netstream.Hook("ParseChat", Chat.Parse) -- 157
	netstream.Hook("Typing", function(ply, cmd) -- 159
		if cmd and Chat.commands[cmd] then -- 160
			return ply:SetTyping(cmd) -- 161
		else -- 163
			return ply:SetTyping(nil) -- 163
		end -- 160
	end) -- 159
	Chat.Send = function(name, data, targets) -- 165
		if isstring(data) then -- 166
			data = { -- 166
				text = data -- 166
			} -- 166
		end -- 166
		data.__type = name -- 167
		if not istable(targets) then -- 168
			targets = { -- 168
				targets -- 168
			} -- 168
		end -- 168
		return netstream.Send(targets, "SendChat", data) -- 169
	end -- 165
	GM.PlayerSay = function(self, ply, text, t) -- 171
		Chat.Parse(ply, text) -- 172
		return "" -- 173
	end -- 171
end -- 156
meta.SendChat = function(self, name, data) -- 175
	if CLIENT then -- 176
		assert(self == lp, "Attempt to SendChat to a non-local player") -- 177
		return Chat.Receive(name, data) -- 178
	else -- 180
		return Chat.Send(name, data, self) -- 180
	end -- 176
end -- 175
Chat.StupidMistakes = { -- 183
	["i"] = "I", -- 183
	["u"] = "you", -- 184
	["r"] = "are", -- 185
	["dont"] = "don't", -- 186
	["cant"] = "can't", -- 187
	["wont"] = "won't", -- 188
	["doesnt"] = "doesn't", -- 189
	["didnt"] = "didn't", -- 190
	["youve"] = "you've", -- 191
	["i'll"] = "I'll", -- 192
	["itll"] = "it'll", -- 193
	["wouldnt"] = "wouldn't", -- 194
	["shouldnt"] = "shouldn't", -- 195
	["couldnt"] = "couldn't", -- 196
	["whos"] = "who's", -- 197
	["weve"] = "we've", -- 198
	["arent"] = "aren't", -- 199
	["ive"] = "I've", -- 200
	["i've"] = "I've", -- 201
	["hes"] = "he's", -- 202
	["shes"] = "she's", -- 203
	["her's"] = "hers", -- 204
	["whatre"] = "what're", -- 205
	["wheres"] = "where's", -- 206
	["youre"] = "you're", -- 207
	["theres"] = "there's", -- 208
	["theyre"] = "they're", -- 209
	["theyve"] = "they've", -- 210
	["im"] = "I'm", -- 211
	["i'm"] = "I'm", -- 212
	["youll"] = "you'll", -- 213
	["ol"] = "ol'", -- 214
	["k"] = "okay", -- 215
	["ok"] = "okay", -- 216
	["ye"] = "yeah", -- 217
	["yea"] = "yeah", -- 218
	["idk"] = "I don't know", -- 219
	["wtf"] = "what the fuck", -- 220
	["rn"] = "right now", -- 221
	["gtg"] = "gotta go", -- 222
	["brb"] = "be right back", -- 223
	["cmon"] = "c'mon", -- 224
	["lol"] = "heh", -- 225
	["lel"] = "*gag*", -- 226
	["kek"] = "hrk", -- 227
	["lmao"] = "haha", -- 228
	["lmfao"] = "HAHA", -- 229
	["rofl"] = "pfftaha", -- 230
	["roflmao"] = "PFFFTHAH", -- 231
	["nvm"] = "never mind", -- 232
	["aint"] = "ain't", -- 233
	["killin"] = "killin'", -- 234
	["yknow"] = "y'know", -- 235
	["n"] = "n'", -- 236
	["fuckin"] = "fuckin'", -- 237
	["eatin"] = "eatin'", -- 238
	["drinkin"] = "drinkin'", -- 239
	["huntin"] = "huntin'", -- 240
	["lookin"] = "lookin'", -- 241
	["searchin"] = "searchin'", -- 242
	["shittin"] = "shittin'", -- 243
	["jokin"] = "jokin'", -- 244
	["gettin"] = "gettin'", -- 245
	["lettin"] = "lettin'", -- 246
	["fightin"] = "fightin'", -- 247
	["gettin"] = "gettin'", -- 248
	["motherfuckin"] = "motherfuckin'", -- 249
	["ballin"] = "ballin'", -- 250
	["rockin"] = "rockin'", -- 251
	["bangin"] = "bangin'", -- 252
	["rollin"] = "rollin'", -- 253
	["movin"] = "movin'", -- 254
	["somethin"] = "somethin'", -- 255
	["doin"] = "doin'", -- 256
	["th"] = "th'", -- 257
	["tha"] = "tha'", -- 258
	["tho"] = "though", -- 259
	["frick"] = "fuck", -- 260
	["pls"] = "please", -- 261
	["plz"] = "please", -- 262
	["pwned"] = "ruined", -- 263
	["pwn"] = "ruin", -- 264
	["rekt"] = "ruined", -- 265
	["cuz"] = "because", -- 266
	["dw"] = "don't worry", -- 267
	["ty"] = "thank you", -- 268
	["np"] = "no problem", -- 269
	["omw"] = "on my way", -- 270
	["thx"] = "thanks", -- 271
	["gg"] = "gluh", -- 272
	["money"] = "bone", -- 273
	["would of"] = "would've", -- 274
	["should of"] = "should've", -- 275
	["could of"] = "could've", -- 276
	["alot"] = "a lot", -- 277
	["mb"] = "my bad", -- 278
	["mfer"] = "motherfucker" -- 279
} -- 182
Chat.SkumAccent = { -- 283
	["kommission"] = "BIG K", -- 283
	["urchin"] = "money man", -- 284
	["konvict"] = "wage slave", -- 285
	["gun"] = "whizbang", -- 286
	["guns"] = "whizbangz", -- 287
	["security"] = "soldier boyz", -- 288
	["sociosec"] = "soldier boyz", -- 289
	["cannery"] = "can place", -- 290
	["recycling plant"] = "trash place", -- 291
	["scum"] = "sckum", -- 292
	["skum"] = "sckum", -- 293
	["crap"] = "pooh", -- 294
	["shit"] = "shiet", -- 295
	["bitch"] = "b wurd", -- 296
	["asshole"] = "pooh hole", -- 297
	["fuck"] = "fawk", -- 298
	["motherfucker"] = "mutherfawkah", -- 299
	["slop skull"] = "big head", -- 300
	["slop skulls"] = "big heads", -- 301
	["eyeshine"] = "eyeballshine", -- 302
	["booze barrel"] = "beer buckit", -- 303
	["money"] = "kash", -- 304
	["rat"] = "fuzzfawk", -- 305
	["rats"] = "fuzzfawks", -- 306
	["factory"] = "place" -- 307
} -- 282
Chat.BadWords = { -- 310
	"nigger", -- 310
	"tranny", -- 310
	"nigga", -- 310
	"kike", -- 310
	"autism", -- 310
	"autistic", -- 310
	"autist", -- 310
	"trannies", -- 310
	"faggot", -- 310
	"fag", -- 310
	"fgt", -- 310
	"libtard", -- 310
	"retard", -- 310
	"gmyza", -- 310
	"poggers", -- 310
	"pogchamp", -- 310
	"prole gaming", -- 310
	"omegalol", -- 310
	"kekw", -- 310
	"trihard7", -- 310
	"ur mom", -- 310
	"ur mum", -- 310
	"bri-ish", -- 310
	"bri'ish", -- 310
	"nword", -- 310
	"rdm", -- 310
	"nlr", -- 310
	"failrp", -- 310
	"chad", -- 310
	"hoes mad", -- 310
	"yeet", -- 310
	"corpsed", -- 310
	"kek", -- 310
	"chungus", -- 310
	"pog", -- 310
	"fortnite", -- 310
	"skinwalk", -- 310
	"skinshift", -- 310
	"skin walk", -- 310
	"skin shift", -- 310
	"unbindall", -- 310
	"white walking", -- 310
	"weeb", -- 310
	"weeaboo", -- 310
	"amogus", -- 310
	"amog us", -- 310
	"pretty cringe", -- 310
	"that's cringe", -- 310
	"redpilled", -- 310
	"tradcath", -- 310
	"zoomer", -- 310
	"boomer", -- 310
	"doomer", -- 310
	"groyper", -- 310
	"bluepill", -- 310
	"redpill", -- 310
	"tradwife", -- 310
	"blackpill", -- 310
	"big chungus", -- 310
	"spongebob", -- 310
	"impostor among us", -- 310
	"imposter among us", -- 310
	"ligma", -- 310
	"trolled", -- 310
	"deez", -- 310
	"swag", -- 310
	"font", -- 310
	"bussin", -- 310
	"sussy", -- 310
	"bussy", -- 310
	"meme", -- 310
	"koom", -- 310
	"niglet", -- 310
	"stem cell meat", -- 310
	"make me butcher", -- 310
	"nlgger", -- 310
	"nlgga", -- 310
	"nlg", -- 310
	"bruh", -- 310
	"allah", -- 310
	"akbar", -- 310
	"alahu", -- 310
	"ackbar", -- 310
	"lifeweb", -- 310
	"cuck", -- 310
	"coom", -- 310
	"tryhard", -- 310
	"morbius", -- 310
	"morbin", -- 310
	"/advert", -- 310
	"skibidi", -- 310
	"rizz", -- 310
	"gyatt", -- 310
	"solta" -- 310
} -- 310
do -- 312
	local _class_0 -- 312
	local _parent_0 = CHAT_CMD -- 312
	local _base_0 = { -- 312
		name = "GENERIC", -- 314
		color = Color(200, 200, 200), -- 315
		font = "Spleen_Label", -- 316
		OnReceive = function(self, data) -- 316
			return string.format("<font=%s><c=%s>%s", self.font, self.color, data.text) -- 316
		end -- 312
	} -- 312
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 316
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 312
			_base_0[_key_0] = _val_0 -- 312
		end -- 312
	end -- 316
	if _base_0.__index == nil then -- 312
		_base_0.__index = _base_0 -- 312
	end -- 316
	setmetatable(_base_0, _parent_0.__base) -- 312
	_class_0 = setmetatable({ -- 312
		__init = function(self, ...) -- 312
			return _class_0.__parent.__init(self, ...) -- 312
		end, -- 312
		__base = _base_0, -- 312
		__parent = _parent_0 -- 312
	}, { -- 312
		__index = function(cls, name) -- 312
			local val = rawget(_base_0, name) -- 312
			if val == nil then -- 312
				local parent = rawget(cls, "__parent") -- 312
				if parent then -- 312
					return parent[name] -- 312
				end -- 312
			else -- 312
				return val -- 312
			end -- 312
		end, -- 312
		__call = function(cls, ...) -- 312
			local _self_0 = setmetatable({ }, _base_0) -- 312
			cls.__init(_self_0, ...) -- 312
			return _self_0 -- 312
		end -- 312
	}) -- 312
	_base_0.__class = _class_0 -- 312
	if _parent_0.__inherited then -- 312
		_parent_0.__inherited(_parent_0, _class_0) -- 312
	end -- 312
end -- 316
do -- 318
	local _class_0 -- 318
	local _parent_0 = CHAT_CMD -- 318
	local _base_0 = { -- 318
		name = "NOTICE", -- 320
		color = Color(229, 201, 98), -- 321
		font = "Spleen_Chat", -- 322
		OnReceive = function(self, data) -- 322
			return string.format("<font=%s><c=%s>%s", self.font, self.color, data.text) -- 322
		end -- 318
	} -- 318
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 322
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 318
			_base_0[_key_0] = _val_0 -- 318
		end -- 318
	end -- 322
	if _base_0.__index == nil then -- 318
		_base_0.__index = _base_0 -- 318
	end -- 322
	setmetatable(_base_0, _parent_0.__base) -- 318
	_class_0 = setmetatable({ -- 318
		__init = function(self, ...) -- 318
			return _class_0.__parent.__init(self, ...) -- 318
		end, -- 318
		__base = _base_0, -- 318
		__parent = _parent_0 -- 318
	}, { -- 318
		__index = function(cls, name) -- 318
			local val = rawget(_base_0, name) -- 318
			if val == nil then -- 318
				local parent = rawget(cls, "__parent") -- 318
				if parent then -- 318
					return parent[name] -- 318
				end -- 318
			else -- 318
				return val -- 318
			end -- 318
		end, -- 318
		__call = function(cls, ...) -- 318
			local _self_0 = setmetatable({ }, _base_0) -- 318
			cls.__init(_self_0, ...) -- 318
			return _self_0 -- 318
		end -- 318
	}) -- 318
	_base_0.__class = _class_0 -- 318
	if _parent_0.__inherited then -- 318
		_parent_0.__inherited(_parent_0, _class_0) -- 318
	end -- 318
end -- 322
do -- 324
	local _class_0 -- 324
	local _parent_0 = CHAT_CMD -- 324
	local _base_0 = { -- 324
		name = "ERROR", -- 326
		color = Color(200, 0, 0), -- 327
		color_console = Color(255, 90, 90), -- 328
		font = "Spleen_Chat", -- 329
		OnReceive = function(self, data) -- 329
			return "<font=" .. tostring(self.font) .. "><c=" .. tostring(self.color) .. ">ERROR: " .. tostring(data.text), "<c=" .. tostring(self.color_console) .. ">ERROR: " .. tostring(data.text) -- 329
		end -- 324
	} -- 324
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 329
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 324
			_base_0[_key_0] = _val_0 -- 324
		end -- 324
	end -- 329
	if _base_0.__index == nil then -- 324
		_base_0.__index = _base_0 -- 324
	end -- 329
	setmetatable(_base_0, _parent_0.__base) -- 324
	_class_0 = setmetatable({ -- 324
		__init = function(self, ...) -- 324
			return _class_0.__parent.__init(self, ...) -- 324
		end, -- 324
		__base = _base_0, -- 324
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
end -- 329
do -- 331
	local _class_0 -- 331
	local _parent_0 = CHAT_CMD -- 331
	local _base_0 = { -- 331
		tabs = TAB_IC, -- 333
		log_category = "ic", -- 335
		Handle = function(self, ply, lang, cmd, text) -- 335
			if not ply:Alive() then -- 336
				ply:SendChat("ERROR", "You're DEAD.") -- 337
				return -- 338
			end -- 336
			return _class_0.__parent.__base.Handle(self, ply, lang, cmd, text) -- 339
		end -- 331
	} -- 331
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 339
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 331
			_base_0[_key_0] = _val_0 -- 331
		end -- 331
	end -- 339
	if _base_0.__index == nil then -- 331
		_base_0.__index = _base_0 -- 331
	end -- 339
	setmetatable(_base_0, _parent_0.__base) -- 331
	_class_0 = setmetatable({ -- 331
		__init = function(self, ...) -- 331
			return _class_0.__parent.__init(self, ...) -- 331
		end, -- 331
		__base = _base_0, -- 331
		__name = "CHAT_CMD_IC", -- 331
		__parent = _parent_0 -- 331
	}, { -- 331
		__index = function(cls, name) -- 331
			local val = rawget(_base_0, name) -- 331
			if val == nil then -- 331
				local parent = rawget(cls, "__parent") -- 331
				if parent then -- 331
					return parent[name] -- 331
				end -- 331
			else -- 331
				return val -- 331
			end -- 331
		end, -- 331
		__call = function(cls, ...) -- 331
			local _self_0 = setmetatable({ }, _base_0) -- 331
			cls.__init(_self_0, ...) -- 331
			return _self_0 -- 331
		end -- 331
	}) -- 331
	_base_0.__class = _class_0 -- 331
	if _parent_0.__inherited then -- 331
		_parent_0.__inherited(_parent_0, _class_0) -- 331
	end -- 331
	CHAT_CMD_IC = _class_0 -- 331
end -- 339
local Action -- 341
do -- 341
	local _class_0 -- 341
	local _parent_0 = CHAT_CMD_IC -- 341
	local _base_0 = { -- 341
		name = "Action", -- 343
		desc = "Do something.", -- 344
		typing = "Performing...", -- 346
		commands = { -- 346
			"me", -- 346
			"em" -- 346
		}, -- 347
		aliases = { -- 347
			":", -- 347
			"*" -- 347
		}, -- 349
		range = 400, -- 350
		range_muffled = 0, -- 352
		font = "Spleen_Chat" -- 341
	} -- 341
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 352
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 341
			_base_0[_key_0] = _val_0 -- 341
		end -- 341
	end -- 352
	if _base_0.__index == nil then -- 341
		_base_0.__index = _base_0 -- 341
	end -- 352
	setmetatable(_base_0, _parent_0.__base) -- 341
	_class_0 = setmetatable({ -- 341
		__init = function(self, ...) -- 341
			return _class_0.__parent.__init(self, ...) -- 341
		end, -- 341
		__base = _base_0, -- 341
		__name = "Action", -- 341
		__parent = _parent_0 -- 341
	}, { -- 341
		__index = function(cls, name) -- 341
			local val = rawget(_base_0, name) -- 341
			if val == nil then -- 341
				local parent = rawget(cls, "__parent") -- 341
				if parent then -- 341
					return parent[name] -- 341
				end -- 341
			else -- 341
				return val -- 341
			end -- 341
		end, -- 341
		__call = function(cls, ...) -- 341
			local _self_0 = setmetatable({ }, _base_0) -- 341
			cls.__init(_self_0, ...) -- 341
			return _self_0 -- 341
		end -- 341
	}) -- 341
	_base_0.__class = _class_0 -- 341
	if _parent_0.__inherited then -- 341
		_parent_0.__inherited(_parent_0, _class_0) -- 341
	end -- 341
	Action = _class_0 -- 341
end -- 352
if CLIENT then -- 354
	Action.OnReceive = function(self, data) -- 355
		local text = data.text -- 356
		if not string.match(text, "^[,.']") then -- 357
			text = " " .. tostring(text) -- 357
		end -- 357
		return "<font=" .. tostring(self.font) .. "><c=" .. tostring(data.color) .. ">** " .. tostring(Chat.DisplayName(data)) .. tostring(text) -- 358
	end -- 355
end -- 354
if SERVER then -- 360
	Action.Parse = function(self, ply, lang, cmd, text) -- 361
		return { -- 362
			name = ply:Name(), -- 362
			sender = ply, -- 362
			color = ply:getJobTable().color, -- 362
			text = text -- 362
		} -- 362
	end -- 361
end -- 360
local Say -- 364
do -- 364
	local _class_0 -- 364
	local _parent_0 = CHAT_CMD_IC -- 364
	local _base_0 = { -- 364
		name = "Say", -- 366
		desc = "Speak out to those around you.", -- 367
		typing = "Lying...", -- 368
		tense = "said", -- 370
		commands = { -- 370
			"say" -- 370
		}, -- 372
		use_language = true, -- 373
		hearable = true, -- 375
		range = 400, -- 376
		range_muffled = 150, -- 378
		font = "Spleen_Chat", -- 380
		color = Color(91, 166, 221), -- 381
		color_lang = Color(255, 167, 73), -- 383
		Process = function(self, ply, text) -- 383
			return Chat.Speech(ply, text) -- 383
		end -- 364
	} -- 364
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 383
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 364
			_base_0[_key_0] = _val_0 -- 364
		end -- 364
	end -- 383
	if _base_0.__index == nil then -- 364
		_base_0.__index = _base_0 -- 364
	end -- 383
	setmetatable(_base_0, _parent_0.__base) -- 364
	_class_0 = setmetatable({ -- 364
		__init = function(self, ...) -- 364
			return _class_0.__parent.__init(self, ...) -- 364
		end, -- 364
		__base = _base_0, -- 364
		__name = "Say", -- 364
		__parent = _parent_0 -- 364
	}, { -- 364
		__index = function(cls, name) -- 364
			local val = rawget(_base_0, name) -- 364
			if val == nil then -- 364
				local parent = rawget(cls, "__parent") -- 364
				if parent then -- 364
					return parent[name] -- 364
				end -- 364
			else -- 364
				return val -- 364
			end -- 364
		end, -- 364
		__call = function(cls, ...) -- 364
			local _self_0 = setmetatable({ }, _base_0) -- 364
			cls.__init(_self_0, ...) -- 364
			return _self_0 -- 364
		end -- 364
	}) -- 364
	_base_0.__class = _class_0 -- 364
	if _parent_0.__inherited then -- 364
		_parent_0.__inherited(_parent_0, _class_0) -- 364
	end -- 364
	Say = _class_0 -- 364
end -- 383
if CLIENT then -- 385
	Say.OnReceive = function(self, data) -- 386
		return "<font=" .. tostring(self.font) .. "><c=" .. tostring(data.name_color) .. ">" .. tostring(Chat.DisplayName(data)) .. " <c=" .. tostring(Color(255, 255, 255)) .. ">" .. tostring(self.tense) .. ", <c=" .. tostring(self.color) .. ">\"" .. tostring(data.text) .. "\"" -- 386
	end -- 386
end -- 385
if SERVER then -- 397
	Say.Parse = function(self, ply, lang, cmd, text) -- 398
		local targets = self:GetTargets(ply) -- 399
		local valid = { } -- 400
		local invalid = { } -- 401
		for _index_0 = 1, #targets do -- 402
			local target = targets[_index_0] -- 402
			if target == ply or true then -- 404
				valid[#valid + 1] = target -- 405
			else -- 407
				invalid[#invalid + 1] = target -- 407
			end -- 404
		end -- 407
		local name_color = ply:getJobTable().color -- 410
		text = self:Process(ply, text) -- 411
		if not self.silent then -- 412
			ply:PlaySpeechSound(text, SNDLVL_65DB) -- 412
		end -- 412
		return Chat.Send(self.name, { -- 414
			name = ply:Name(), -- 414
			sender = ply, -- 415
			name_color = name_color, -- 416
			lang = lang, -- 417
			text = text -- 418
		}, valid) -- 419
	end -- 398
end -- 397
local Yell -- 422
do -- 422
	local _class_0 -- 422
	local _parent_0 = Say -- 422
	local _base_0 = { -- 422
		name = "Yell", -- 424
		desc = "Yell something at the top of your lungs.", -- 425
		typing = "Yelling...", -- 426
		tense = "shouted", -- 428
		commands = { -- 428
			"yell", -- 428
			"y" -- 428
		}, -- 430
		range = 800, -- 431
		range_muffled = 400, -- 433
		color = Color(255, 50, 50), -- 434
		color_lang = Color(255, 167, 73), -- 436
		Process = function(self, ply, text) -- 436
			text = _class_0.__parent.__base.Process(self, ply, text) -- 437
			if ply:HasOddity(ODDITY_SKUMBORN) then -- 439
				return "<wiggle=2>" .. tostring(text) .. "</wiggle>" -- 439
			end -- 439
			text = string.upper(text) -- 440
			local punc = string.sub(text, string.len(text)) -- 441
			if "." == punc then -- 443
				text = tostring(string.sub(text, 1, -2)) .. "!" -- 444
			elseif "?" == punc then -- 445
				text = text .. "!" -- 446
			else -- 448
				text = text .. "!" -- 448
			end -- 448
			return "<wiggle=2>" .. tostring(text) .. "</wiggle>" -- 449
		end -- 422
	} -- 422
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 449
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 422
			_base_0[_key_0] = _val_0 -- 422
		end -- 422
	end -- 449
	if _base_0.__index == nil then -- 422
		_base_0.__index = _base_0 -- 422
	end -- 449
	setmetatable(_base_0, _parent_0.__base) -- 422
	_class_0 = setmetatable({ -- 422
		__init = function(self, ...) -- 422
			return _class_0.__parent.__init(self, ...) -- 422
		end, -- 422
		__base = _base_0, -- 422
		__name = "Yell", -- 422
		__parent = _parent_0 -- 422
	}, { -- 422
		__index = function(cls, name) -- 422
			local val = rawget(_base_0, name) -- 422
			if val == nil then -- 422
				local parent = rawget(cls, "__parent") -- 422
				if parent then -- 422
					return parent[name] -- 422
				end -- 422
			else -- 422
				return val -- 422
			end -- 422
		end, -- 422
		__call = function(cls, ...) -- 422
			local _self_0 = setmetatable({ }, _base_0) -- 422
			cls.__init(_self_0, ...) -- 422
			return _self_0 -- 422
		end -- 422
	}) -- 422
	_base_0.__class = _class_0 -- 422
	if _parent_0.__inherited then -- 422
		_parent_0.__inherited(_parent_0, _class_0) -- 422
	end -- 422
	Yell = _class_0 -- 422
end -- 449
local Whisper -- 451
do -- 451
	local _class_0 -- 451
	local _parent_0 = Say -- 451
	local _base_0 = { -- 451
		name = "Whisper", -- 453
		desc = "Quietly transmit your secrets to your close ones.", -- 454
		typing = "Whispering...", -- 455
		tense = "whispered", -- 457
		silent = true, -- 459
		font = "Spleen_Chat_Small", -- 461
		commands = { -- 461
			"whisper", -- 461
			"w" -- 461
		}, -- 463
		range = 150, -- 464
		range_muffled = 0, -- 466
		color = Color(151, 151, 151), -- 467
		color_lang = Color(255, 167, 73) -- 451
	} -- 451
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 467
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 451
			_base_0[_key_0] = _val_0 -- 451
		end -- 451
	end -- 467
	if _base_0.__index == nil then -- 451
		_base_0.__index = _base_0 -- 451
	end -- 467
	setmetatable(_base_0, _parent_0.__base) -- 451
	_class_0 = setmetatable({ -- 451
		__init = function(self, ...) -- 451
			return _class_0.__parent.__init(self, ...) -- 451
		end, -- 451
		__base = _base_0, -- 451
		__name = "Whisper", -- 451
		__parent = _parent_0 -- 451
	}, { -- 451
		__index = function(cls, name) -- 451
			local val = rawget(_base_0, name) -- 451
			if val == nil then -- 451
				local parent = rawget(cls, "__parent") -- 451
				if parent then -- 451
					return parent[name] -- 451
				end -- 451
			else -- 451
				return val -- 451
			end -- 451
		end, -- 451
		__call = function(cls, ...) -- 451
			local _self_0 = setmetatable({ }, _base_0) -- 451
			cls.__init(_self_0, ...) -- 451
			return _self_0 -- 451
		end -- 451
	}) -- 451
	_base_0.__class = _class_0 -- 451
	if _parent_0.__inherited then -- 451
		_parent_0.__inherited(_parent_0, _class_0) -- 451
	end -- 451
	Whisper = _class_0 -- 451
end -- 467
local XOMBOKOM -- 469
do -- 469
	local _class_0 -- 469
	local _parent_0 = SOUND -- 469
	local _base_0 = { -- 469
		level = SNDLVL_NONE, -- 471
		sound = (function() -- 471
			local _accum_0 = { } -- 471
			local _len_0 = 1 -- 471
			for i = 1, 7 do -- 471
				_accum_0[_len_0] = "kidneydagger/broadcast" .. tostring(i) .. ".wav" -- 471
				_len_0 = _len_0 + 1 -- 471
			end -- 471
			return _accum_0 -- 471
		end)() -- 469
	} -- 469
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 471
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 469
			_base_0[_key_0] = _val_0 -- 469
		end -- 469
	end -- 471
	if _base_0.__index == nil then -- 469
		_base_0.__index = _base_0 -- 469
	end -- 471
	setmetatable(_base_0, _parent_0.__base) -- 469
	_class_0 = setmetatable({ -- 469
		__init = function(self, ...) -- 469
			return _class_0.__parent.__init(self, ...) -- 469
		end, -- 469
		__base = _base_0, -- 469
		__name = "XOMBOKOM", -- 469
		__parent = _parent_0 -- 469
	}, { -- 469
		__index = function(cls, name) -- 469
			local val = rawget(_base_0, name) -- 469
			if val == nil then -- 469
				local parent = rawget(cls, "__parent") -- 469
				if parent then -- 469
					return parent[name] -- 469
				end -- 469
			else -- 469
				return val -- 469
			end -- 469
		end, -- 469
		__call = function(cls, ...) -- 469
			local _self_0 = setmetatable({ }, _base_0) -- 469
			cls.__init(_self_0, ...) -- 469
			return _self_0 -- 469
		end -- 469
	}) -- 469
	_base_0.__class = _class_0 -- 469
	if _parent_0.__inherited then -- 469
		_parent_0.__inherited(_parent_0, _class_0) -- 469
	end -- 469
	XOMBOKOM = _class_0 -- 469
end -- 471
local Broadcast -- 473
do -- 473
	local _class_0 -- 473
	local _parent_0 = CHAT_CMD_IC -- 473
	local _base_0 = { -- 473
		name = "Broadcast", -- 475
		desc = "Make them all listen.", -- 476
		typing = "Decreeing...", -- 478
		color = Color(200, 0, 0), -- 480
		font = "Spleen_Chat", -- 482
		Process = function(self, ply, text) -- 482
			return Chat.Autopretty(ply, text:upper()) -- 482
		end, -- 484
		Handle = function(self, ply, lang, cmd, text) -- 484
			if not (ply:Team() == TEAM_KOMMANDANT) then -- 485
				ply:Notify("<c=200,0,0>This power is NOT FOR YOU.") -- 486
				return -- 487
			end -- 485
			return _class_0.__parent.__base.Handle(self, ply, lang, cmd, text) -- 488
		end -- 473
	} -- 473
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 488
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 473
			_base_0[_key_0] = _val_0 -- 473
		end -- 473
	end -- 488
	if _base_0.__index == nil then -- 473
		_base_0.__index = _base_0 -- 473
	end -- 488
	setmetatable(_base_0, _parent_0.__base) -- 473
	_class_0 = setmetatable({ -- 473
		__init = function(self, ...) -- 473
			return _class_0.__parent.__init(self, ...) -- 473
		end, -- 473
		__base = _base_0, -- 473
		__name = "Broadcast", -- 473
		__parent = _parent_0 -- 473
	}, { -- 473
		__index = function(cls, name) -- 473
			local val = rawget(_base_0, name) -- 473
			if val == nil then -- 473
				local parent = rawget(cls, "__parent") -- 473
				if parent then -- 473
					return parent[name] -- 473
				end -- 473
			else -- 473
				return val -- 473
			end -- 473
		end, -- 473
		__call = function(cls, ...) -- 473
			local _self_0 = setmetatable({ }, _base_0) -- 473
			cls.__init(_self_0, ...) -- 473
			return _self_0 -- 473
		end -- 473
	}) -- 473
	_base_0.__class = _class_0 -- 473
	if _parent_0.__inherited then -- 473
		_parent_0.__inherited(_parent_0, _class_0) -- 473
	end -- 473
	Broadcast = _class_0 -- 473
end -- 488
if CLIENT then -- 490
	Broadcast.OnReceive = function(self, data) -- 491
		return "<font=" .. tostring(self.font) .. "><c=" .. tostring(self.color) .. ">[XOMBOKOM] <wiggle>" .. tostring(data.text) -- 491
	end -- 491
end -- 490
if SERVER then -- 492
	Broadcast.Parse = function(self, ply, lang, cmd, text) -- 493
		text = self:Process(ply, text) -- 494
		ply:EmitSound("XOMBOKOM") -- 495
		return { -- 496
			text = text -- 496
		} -- 496
	end -- 493
end -- 492
local OOC -- 499
do -- 499
	local _class_0 -- 499
	local _parent_0 = CHAT_CMD -- 499
	local _base_0 = { -- 499
		name = "OOC", -- 501
		desc = "Global out-of-character chat.", -- 502
		typing = "Typing...", -- 504
		commands = { -- 504
			"ooc" -- 504
		}, -- 505
		aliases = { -- 505
			"//" -- 505
		}, -- 507
		tabs = TAB_OOC, -- 508
		log_category = "ooc", -- 510
		color = Color(200, 0, 0), -- 512
		font = "Spleen_Chat_Small" -- 499
	} -- 499
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 512
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 499
			_base_0[_key_0] = _val_0 -- 499
		end -- 499
	end -- 512
	if _base_0.__index == nil then -- 499
		_base_0.__index = _base_0 -- 499
	end -- 512
	setmetatable(_base_0, _parent_0.__base) -- 499
	_class_0 = setmetatable({ -- 499
		__init = function(self, ...) -- 499
			return _class_0.__parent.__init(self, ...) -- 499
		end, -- 499
		__base = _base_0, -- 499
		__name = "OOC", -- 499
		__parent = _parent_0 -- 499
	}, { -- 499
		__index = function(cls, name) -- 499
			local val = rawget(_base_0, name) -- 499
			if val == nil then -- 499
				local parent = rawget(cls, "__parent") -- 499
				if parent then -- 499
					return parent[name] -- 499
				end -- 499
			else -- 499
				return val -- 499
			end -- 499
		end, -- 499
		__call = function(cls, ...) -- 499
			local _self_0 = setmetatable({ }, _base_0) -- 499
			cls.__init(_self_0, ...) -- 499
			return _self_0 -- 499
		end -- 499
	}) -- 499
	_base_0.__class = _class_0 -- 499
	if _parent_0.__inherited then -- 499
		_parent_0.__inherited(_parent_0, _class_0) -- 499
	end -- 499
	OOC = _class_0 -- 499
end -- 512
if CLIENT then -- 514
	OOC.OnReceive = function(self, data) -- 515
		local prefix -- 516
		if data.rainbow_name then -- 517
			prefix = "<font=" .. tostring(self.font) .. "><c=" .. tostring(self.color) .. ">[OOC]</c> <rgb=1,13,30>" .. tostring(data.name) .. "</rgb>" -- 518
		else -- 520
			prefix = "<font=" .. tostring(self.font) .. "><c=" .. tostring(self.color) .. ">[OOC]</c> <c=" .. tostring(data.color) .. ">" .. tostring(data.name) .. "</c>" -- 520
		end -- 517
		return tostring(prefix) .. ": " .. tostring(data.text) -- 521
	end -- 515
end -- 514
if SERVER then -- 522
	OOC.Parse = function(self, ply, lang, cmd, text) -- 525
		local sid = ply:SteamID() -- 526
		local r = util.SharedRandom(sid, 0, 255, 1) -- 527
		local g = util.SharedRandom(sid, 0, 255, 2) -- 528
		local b = util.SharedRandom(sid, 0, 255, 3) -- 529
		local color = Color(r, g, b) -- 530
		local rainbow_name = ply:HasDonation("rainbow") and (ply:GetInfoNum("lfr_rainbow_username", 1) == 1) -- 531
		return { -- 532
			name = ply:SteamName(), -- 532
			color = color, -- 532
			text = text, -- 532
			rainbow_name = rainbow_name -- 532
		} -- 532
	end -- 525
end -- 522
local LOOC -- 535
do -- 535
	local _class_0 -- 535
	local _parent_0 = CHAT_CMD -- 535
	local _base_0 = { -- 535
		name = "Local OOC", -- 537
		desc = "Local out-of-character chat.", -- 538
		typing = "Typing...", -- 540
		commands = { -- 540
			"looc" -- 540
		}, -- 541
		aliases = { -- 541
			"[[", -- 541
			".//" -- 541
		}, -- 543
		range = 400, -- 545
		tabs = TABS_LOOC, -- 546
		log_category = "ooc", -- 548
		color = Color(138, 185, 209), -- 550
		font = "Spleen_Chat_Small" -- 535
	} -- 535
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 550
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 535
			_base_0[_key_0] = _val_0 -- 535
		end -- 535
	end -- 550
	if _base_0.__index == nil then -- 535
		_base_0.__index = _base_0 -- 535
	end -- 550
	setmetatable(_base_0, _parent_0.__base) -- 535
	_class_0 = setmetatable({ -- 535
		__init = function(self, ...) -- 535
			return _class_0.__parent.__init(self, ...) -- 535
		end, -- 535
		__base = _base_0, -- 535
		__name = "LOOC", -- 535
		__parent = _parent_0 -- 535
	}, { -- 535
		__index = function(cls, name) -- 535
			local val = rawget(_base_0, name) -- 535
			if val == nil then -- 535
				local parent = rawget(cls, "__parent") -- 535
				if parent then -- 535
					return parent[name] -- 535
				end -- 535
			else -- 535
				return val -- 535
			end -- 535
		end, -- 535
		__call = function(cls, ...) -- 535
			local _self_0 = setmetatable({ }, _base_0) -- 535
			cls.__init(_self_0, ...) -- 535
			return _self_0 -- 535
		end -- 535
	}) -- 535
	_base_0.__class = _class_0 -- 535
	if _parent_0.__inherited then -- 535
		_parent_0.__inherited(_parent_0, _class_0) -- 535
	end -- 535
	LOOC = _class_0 -- 535
end -- 550
if CLIENT then -- 552
	LOOC.OnReceive = function(self, data) -- 553
		return "<font=" .. tostring(self.font) .. "><c=" .. tostring(self.color) .. ">[OOC-LOCAL]</c> <c=" .. tostring(data.color) .. ">" .. tostring(data.name) .. "</c>: " .. tostring(data.text) -- 553
	end -- 553
end -- 552
if SERVER then -- 554
	LOOC.Parse = function(self, ply, lang, cmd, text) -- 555
		return { -- 555
			name = ply:Name(), -- 555
			color = team.GetColor(ply:Team()), -- 555
			text = text -- 555
		} -- 555
	end -- 555
end -- 554
