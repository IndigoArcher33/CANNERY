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
	Chat.Announce = function(name, data) -- 172
		return Chat.Send(name, data, player.GetAll()) -- 173
	end -- 172
	GM.PlayerSay = function(self, ply, text, t) -- 175
		Chat.Parse(ply, text) -- 176
		return "" -- 177
	end -- 175
end -- 156
meta.SendChat = function(self, name, data) -- 179
	if CLIENT then -- 180
		assert(self == lp, "Attempt to SendChat to a non-local player") -- 181
		return Chat.Receive(name, data) -- 182
	else -- 184
		return Chat.Send(name, data, self) -- 184
	end -- 180
end -- 179
Chat.StupidMistakes = { -- 187
	["i"] = "I", -- 187
	["u"] = "you", -- 188
	["r"] = "are", -- 189
	["dont"] = "don't", -- 190
	["cant"] = "can't", -- 191
	["wont"] = "won't", -- 192
	["doesnt"] = "doesn't", -- 193
	["didnt"] = "didn't", -- 194
	["youve"] = "you've", -- 195
	["i'll"] = "I'll", -- 196
	["itll"] = "it'll", -- 197
	["wouldnt"] = "wouldn't", -- 198
	["shouldnt"] = "shouldn't", -- 199
	["couldnt"] = "couldn't", -- 200
	["whos"] = "who's", -- 201
	["weve"] = "we've", -- 202
	["arent"] = "aren't", -- 203
	["ive"] = "I've", -- 204
	["i've"] = "I've", -- 205
	["hes"] = "he's", -- 206
	["shes"] = "she's", -- 207
	["her's"] = "hers", -- 208
	["whatre"] = "what're", -- 209
	["wheres"] = "where's", -- 210
	["youre"] = "you're", -- 211
	["theres"] = "there's", -- 212
	["theyre"] = "they're", -- 213
	["theyve"] = "they've", -- 214
	["im"] = "I'm", -- 215
	["i'm"] = "I'm", -- 216
	["youll"] = "you'll", -- 217
	["ol"] = "ol'", -- 218
	["k"] = "okay", -- 219
	["ok"] = "okay", -- 220
	["ye"] = "yeah", -- 221
	["yea"] = "yeah", -- 222
	["idk"] = "I don't know", -- 223
	["wtf"] = "what the fuck", -- 224
	["rn"] = "right now", -- 225
	["gtg"] = "gotta go", -- 226
	["brb"] = "be right back", -- 227
	["cmon"] = "c'mon", -- 228
	["lol"] = "heh", -- 229
	["lel"] = "*gag*", -- 230
	["kek"] = "hrk", -- 231
	["lmao"] = "haha", -- 232
	["lmfao"] = "HAHA", -- 233
	["rofl"] = "pfftaha", -- 234
	["roflmao"] = "PFFFTHAH", -- 235
	["nvm"] = "never mind", -- 236
	["aint"] = "ain't", -- 237
	["killin"] = "killin'", -- 238
	["yknow"] = "y'know", -- 239
	["n"] = "n'", -- 240
	["fuckin"] = "fuckin'", -- 241
	["eatin"] = "eatin'", -- 242
	["drinkin"] = "drinkin'", -- 243
	["huntin"] = "huntin'", -- 244
	["lookin"] = "lookin'", -- 245
	["searchin"] = "searchin'", -- 246
	["shittin"] = "shittin'", -- 247
	["jokin"] = "jokin'", -- 248
	["gettin"] = "gettin'", -- 249
	["lettin"] = "lettin'", -- 250
	["fightin"] = "fightin'", -- 251
	["gettin"] = "gettin'", -- 252
	["motherfuckin"] = "motherfuckin'", -- 253
	["ballin"] = "ballin'", -- 254
	["rockin"] = "rockin'", -- 255
	["bangin"] = "bangin'", -- 256
	["rollin"] = "rollin'", -- 257
	["movin"] = "movin'", -- 258
	["somethin"] = "somethin'", -- 259
	["doin"] = "doin'", -- 260
	["th"] = "th'", -- 261
	["tha"] = "tha'", -- 262
	["tho"] = "though", -- 263
	["frick"] = "fuck", -- 264
	["pls"] = "please", -- 265
	["plz"] = "please", -- 266
	["pwned"] = "ruined", -- 267
	["pwn"] = "ruin", -- 268
	["rekt"] = "ruined", -- 269
	["cuz"] = "because", -- 270
	["dw"] = "don't worry", -- 271
	["ty"] = "thank you", -- 272
	["np"] = "no problem", -- 273
	["omw"] = "on my way", -- 274
	["thx"] = "thanks", -- 275
	["gg"] = "gluh", -- 276
	["money"] = "krona", -- 277
	["would of"] = "would've", -- 278
	["should of"] = "should've", -- 279
	["could of"] = "could've", -- 280
	["alot"] = "a lot", -- 281
	["mb"] = "my bad", -- 282
	["mfer"] = "motherfucker" -- 283
} -- 186
Chat.SkumAccent = { -- 287
	["kommission"] = "BIG K", -- 287
	["urchin"] = "money man", -- 288
	["konvict"] = "wage slave", -- 289
	["gun"] = "whizbang", -- 290
	["guns"] = "whizbangz", -- 291
	["security"] = "soldier boyz", -- 292
	["sociosec"] = "soldier boyz", -- 293
	["cannery"] = "can place", -- 294
	["recycling plant"] = "trash place", -- 295
	["scum"] = "sckum", -- 296
	["skum"] = "sckum", -- 297
	["crap"] = "pooh", -- 298
	["shit"] = "shiet", -- 299
	["bitch"] = "b wurd", -- 300
	["asshole"] = "pooh hole", -- 301
	["fuck"] = "fawk", -- 302
	["motherfucker"] = "mutherfawkah", -- 303
	["slop skull"] = "big head", -- 304
	["slop skulls"] = "big heads", -- 305
	["eyeshine"] = "eyeballshine", -- 306
	["booze barrel"] = "beer buckit", -- 307
	["money"] = "kash", -- 308
	["rat"] = "fuzzfawk", -- 309
	["rats"] = "fuzzfawks", -- 310
	["factory"] = "place" -- 311
} -- 286
Chat.BadWords = { -- 314
	"nigger", -- 314
	"tranny", -- 314
	"nigga", -- 314
	"kike", -- 314
	"autism", -- 314
	"autistic", -- 314
	"autist", -- 314
	"trannies", -- 314
	"faggot", -- 314
	"fag", -- 314
	"fgt", -- 314
	"libtard", -- 314
	"retard", -- 314
	"gmyza", -- 314
	"poggers", -- 314
	"pogchamp", -- 314
	"prole gaming", -- 314
	"omegalol", -- 314
	"kekw", -- 314
	"trihard7", -- 314
	"ur mom", -- 314
	"ur mum", -- 314
	"bri-ish", -- 314
	"bri'ish", -- 314
	"nword", -- 314
	"rdm", -- 314
	"nlr", -- 314
	"failrp", -- 314
	"chad", -- 314
	"hoes mad", -- 314
	"yeet", -- 314
	"corpsed", -- 314
	"kek", -- 314
	"chungus", -- 314
	"pog", -- 314
	"fortnite", -- 314
	"skinwalk", -- 314
	"skinshift", -- 314
	"skin walk", -- 314
	"skin shift", -- 314
	"unbindall", -- 314
	"white walking", -- 314
	"weeb", -- 314
	"weeaboo", -- 314
	"amogus", -- 314
	"amog us", -- 314
	"pretty cringe", -- 314
	"that's cringe", -- 314
	"redpilled", -- 314
	"tradcath", -- 314
	"zoomer", -- 314
	"boomer", -- 314
	"doomer", -- 314
	"groyper", -- 314
	"bluepill", -- 314
	"redpill", -- 314
	"tradwife", -- 314
	"blackpill", -- 314
	"big chungus", -- 314
	"spongebob", -- 314
	"impostor among us", -- 314
	"imposter among us", -- 314
	"ligma", -- 314
	"trolled", -- 314
	"deez", -- 314
	"swag", -- 314
	"font", -- 314
	"bussin", -- 314
	"sussy", -- 314
	"bussy", -- 314
	"meme", -- 314
	"koom", -- 314
	"niglet", -- 314
	"stem cell meat", -- 314
	"make me butcher", -- 314
	"nlgger", -- 314
	"nlgga", -- 314
	"nlg", -- 314
	"bruh", -- 314
	"allah", -- 314
	"akbar", -- 314
	"alahu", -- 314
	"ackbar", -- 314
	"lifeweb", -- 314
	"cuck", -- 314
	"coom", -- 314
	"tryhard", -- 314
	"morbius", -- 314
	"morbin", -- 314
	"/advert", -- 314
	"skibidi", -- 314
	"rizz", -- 314
	"gyatt", -- 314
	"solta" -- 314
} -- 314
do -- 316
	local _class_0 -- 316
	local _parent_0 = CHAT_CMD -- 316
	local _base_0 = { -- 316
		name = "GENERIC", -- 318
		color = Color(200, 200, 200), -- 319
		font = "Spleen_Label", -- 320
		OnReceive = function(self, data) -- 320
			return string.format("<font=%s><c=%s>%s", self.font, self.color, data.text) -- 320
		end -- 316
	} -- 316
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 320
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 316
			_base_0[_key_0] = _val_0 -- 316
		end -- 316
	end -- 320
	if _base_0.__index == nil then -- 316
		_base_0.__index = _base_0 -- 316
	end -- 320
	setmetatable(_base_0, _parent_0.__base) -- 316
	_class_0 = setmetatable({ -- 316
		__init = function(self, ...) -- 316
			return _class_0.__parent.__init(self, ...) -- 316
		end, -- 316
		__base = _base_0, -- 316
		__parent = _parent_0 -- 316
	}, { -- 316
		__index = function(cls, name) -- 316
			local val = rawget(_base_0, name) -- 316
			if val == nil then -- 316
				local parent = rawget(cls, "__parent") -- 316
				if parent then -- 316
					return parent[name] -- 316
				end -- 316
			else -- 316
				return val -- 316
			end -- 316
		end, -- 316
		__call = function(cls, ...) -- 316
			local _self_0 = setmetatable({ }, _base_0) -- 316
			cls.__init(_self_0, ...) -- 316
			return _self_0 -- 316
		end -- 316
	}) -- 316
	_base_0.__class = _class_0 -- 316
	if _parent_0.__inherited then -- 316
		_parent_0.__inherited(_parent_0, _class_0) -- 316
	end -- 316
end -- 320
do -- 322
	local _class_0 -- 322
	local _parent_0 = CHAT_CMD -- 322
	local _base_0 = { -- 322
		name = "SMALL", -- 324
		color = Color(200, 200, 200), -- 325
		font = "Spleen_Label_Small", -- 326
		OnReceive = function(self, data) -- 326
			return string.format("<font=%s><c=%s>%s", self.font, self.color, data.text) -- 326
		end -- 322
	} -- 322
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 326
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 322
			_base_0[_key_0] = _val_0 -- 322
		end -- 322
	end -- 326
	if _base_0.__index == nil then -- 322
		_base_0.__index = _base_0 -- 322
	end -- 326
	setmetatable(_base_0, _parent_0.__base) -- 322
	_class_0 = setmetatable({ -- 322
		__init = function(self, ...) -- 322
			return _class_0.__parent.__init(self, ...) -- 322
		end, -- 322
		__base = _base_0, -- 322
		__parent = _parent_0 -- 322
	}, { -- 322
		__index = function(cls, name) -- 322
			local val = rawget(_base_0, name) -- 322
			if val == nil then -- 322
				local parent = rawget(cls, "__parent") -- 322
				if parent then -- 322
					return parent[name] -- 322
				end -- 322
			else -- 322
				return val -- 322
			end -- 322
		end, -- 322
		__call = function(cls, ...) -- 322
			local _self_0 = setmetatable({ }, _base_0) -- 322
			cls.__init(_self_0, ...) -- 322
			return _self_0 -- 322
		end -- 322
	}) -- 322
	_base_0.__class = _class_0 -- 322
	if _parent_0.__inherited then -- 322
		_parent_0.__inherited(_parent_0, _class_0) -- 322
	end -- 322
end -- 326
do -- 328
	local _class_0 -- 328
	local _parent_0 = CHAT_CMD -- 328
	local _base_0 = { -- 328
		name = "NOTICE", -- 330
		color = Color(229, 201, 98), -- 331
		font = "Spleen_Chat", -- 332
		OnReceive = function(self, data) -- 332
			return string.format("<font=%s><c=%s>%s", self.font, self.color, data.text) -- 332
		end -- 328
	} -- 328
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 332
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 328
			_base_0[_key_0] = _val_0 -- 328
		end -- 328
	end -- 332
	if _base_0.__index == nil then -- 328
		_base_0.__index = _base_0 -- 328
	end -- 332
	setmetatable(_base_0, _parent_0.__base) -- 328
	_class_0 = setmetatable({ -- 328
		__init = function(self, ...) -- 328
			return _class_0.__parent.__init(self, ...) -- 328
		end, -- 328
		__base = _base_0, -- 328
		__parent = _parent_0 -- 328
	}, { -- 328
		__index = function(cls, name) -- 328
			local val = rawget(_base_0, name) -- 328
			if val == nil then -- 328
				local parent = rawget(cls, "__parent") -- 328
				if parent then -- 328
					return parent[name] -- 328
				end -- 328
			else -- 328
				return val -- 328
			end -- 328
		end, -- 328
		__call = function(cls, ...) -- 328
			local _self_0 = setmetatable({ }, _base_0) -- 328
			cls.__init(_self_0, ...) -- 328
			return _self_0 -- 328
		end -- 328
	}) -- 328
	_base_0.__class = _class_0 -- 328
	if _parent_0.__inherited then -- 328
		_parent_0.__inherited(_parent_0, _class_0) -- 328
	end -- 328
end -- 332
do -- 334
	local _class_0 -- 334
	local _parent_0 = CHAT_CMD -- 334
	local _base_0 = { -- 334
		name = "SUCCESS", -- 336
		color = Color(5, 210, 5), -- 337
		font = "Spleen_Chat", -- 338
		OnReceive = function(self, data) -- 338
			return string.format("<font=%s><c=%s>%s", self.font, self.color, data.text) -- 338
		end -- 334
	} -- 334
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 338
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 334
			_base_0[_key_0] = _val_0 -- 334
		end -- 334
	end -- 338
	if _base_0.__index == nil then -- 334
		_base_0.__index = _base_0 -- 334
	end -- 338
	setmetatable(_base_0, _parent_0.__base) -- 334
	_class_0 = setmetatable({ -- 334
		__init = function(self, ...) -- 334
			return _class_0.__parent.__init(self, ...) -- 334
		end, -- 334
		__base = _base_0, -- 334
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
end -- 338
do -- 340
	local _class_0 -- 340
	local _parent_0 = CHAT_CMD -- 340
	local _base_0 = { -- 340
		name = "XOMBOKOM", -- 342
		color = Color(230, 10, 10), -- 343
		font = "Spleen_Chat", -- 344
		OnReceive = function(self, data) -- 344
			return string.format("<font=%s><c=%s>%s", self.font, self.color, data.text) -- 344
		end -- 340
	} -- 340
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 344
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 340
			_base_0[_key_0] = _val_0 -- 340
		end -- 340
	end -- 344
	if _base_0.__index == nil then -- 340
		_base_0.__index = _base_0 -- 340
	end -- 344
	setmetatable(_base_0, _parent_0.__base) -- 340
	_class_0 = setmetatable({ -- 340
		__init = function(self, ...) -- 340
			return _class_0.__parent.__init(self, ...) -- 340
		end, -- 340
		__base = _base_0, -- 340
		__parent = _parent_0 -- 340
	}, { -- 340
		__index = function(cls, name) -- 340
			local val = rawget(_base_0, name) -- 340
			if val == nil then -- 340
				local parent = rawget(cls, "__parent") -- 340
				if parent then -- 340
					return parent[name] -- 340
				end -- 340
			else -- 340
				return val -- 340
			end -- 340
		end, -- 340
		__call = function(cls, ...) -- 340
			local _self_0 = setmetatable({ }, _base_0) -- 340
			cls.__init(_self_0, ...) -- 340
			return _self_0 -- 340
		end -- 340
	}) -- 340
	_base_0.__class = _class_0 -- 340
	if _parent_0.__inherited then -- 340
		_parent_0.__inherited(_parent_0, _class_0) -- 340
	end -- 340
end -- 344
do -- 346
	local _class_0 -- 346
	local _parent_0 = CHAT_CMD -- 346
	local _base_0 = { -- 346
		name = "RADIO", -- 348
		color = Color(230, 10, 10), -- 349
		font = "Spleen_Chat", -- 350
		OnReceive = function(self, data) -- 350
			return string.format("<font=%s><c=%s>%s", self.font, self.color, data.text) -- 350
		end -- 346
	} -- 346
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 350
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 346
			_base_0[_key_0] = _val_0 -- 346
		end -- 346
	end -- 350
	if _base_0.__index == nil then -- 346
		_base_0.__index = _base_0 -- 346
	end -- 350
	setmetatable(_base_0, _parent_0.__base) -- 346
	_class_0 = setmetatable({ -- 346
		__init = function(self, ...) -- 346
			return _class_0.__parent.__init(self, ...) -- 346
		end, -- 346
		__base = _base_0, -- 346
		__parent = _parent_0 -- 346
	}, { -- 346
		__index = function(cls, name) -- 346
			local val = rawget(_base_0, name) -- 346
			if val == nil then -- 346
				local parent = rawget(cls, "__parent") -- 346
				if parent then -- 346
					return parent[name] -- 346
				end -- 346
			else -- 346
				return val -- 346
			end -- 346
		end, -- 346
		__call = function(cls, ...) -- 346
			local _self_0 = setmetatable({ }, _base_0) -- 346
			cls.__init(_self_0, ...) -- 346
			return _self_0 -- 346
		end -- 346
	}) -- 346
	_base_0.__class = _class_0 -- 346
	if _parent_0.__inherited then -- 346
		_parent_0.__inherited(_parent_0, _class_0) -- 346
	end -- 346
end -- 350
do -- 352
	local _class_0 -- 352
	local _parent_0 = CHAT_CMD -- 352
	local _base_0 = { -- 352
		name = "ERROR", -- 354
		color = Color(200, 0, 0), -- 355
		color_console = Color(255, 90, 90), -- 356
		font = "Spleen_Chat", -- 357
		OnReceive = function(self, data) -- 357
			return "<font=" .. tostring(self.font) .. "><c=" .. tostring(self.color) .. ">ERROR: " .. tostring(data.text), "<c=" .. tostring(self.color_console) .. ">ERROR: " .. tostring(data.text) -- 357
		end -- 352
	} -- 352
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 357
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 352
			_base_0[_key_0] = _val_0 -- 352
		end -- 352
	end -- 357
	if _base_0.__index == nil then -- 352
		_base_0.__index = _base_0 -- 352
	end -- 357
	setmetatable(_base_0, _parent_0.__base) -- 352
	_class_0 = setmetatable({ -- 352
		__init = function(self, ...) -- 352
			return _class_0.__parent.__init(self, ...) -- 352
		end, -- 352
		__base = _base_0, -- 352
		__parent = _parent_0 -- 352
	}, { -- 352
		__index = function(cls, name) -- 352
			local val = rawget(_base_0, name) -- 352
			if val == nil then -- 352
				local parent = rawget(cls, "__parent") -- 352
				if parent then -- 352
					return parent[name] -- 352
				end -- 352
			else -- 352
				return val -- 352
			end -- 352
		end, -- 352
		__call = function(cls, ...) -- 352
			local _self_0 = setmetatable({ }, _base_0) -- 352
			cls.__init(_self_0, ...) -- 352
			return _self_0 -- 352
		end -- 352
	}) -- 352
	_base_0.__class = _class_0 -- 352
	if _parent_0.__inherited then -- 352
		_parent_0.__inherited(_parent_0, _class_0) -- 352
	end -- 352
end -- 357
do -- 359
	local _class_0 -- 359
	local _parent_0 = CHAT_CMD -- 359
	local _base_0 = { -- 359
		tabs = TAB_IC, -- 361
		log_category = "ic", -- 363
		Handle = function(self, ply, lang, cmd, text) -- 363
			if not ply:Alive() then -- 364
				ply:SendChat("ERROR", "You're DEAD.") -- 365
				return -- 366
			end -- 364
			return _class_0.__parent.__base.Handle(self, ply, lang, cmd, text) -- 367
		end -- 359
	} -- 359
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 367
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 359
			_base_0[_key_0] = _val_0 -- 359
		end -- 359
	end -- 367
	if _base_0.__index == nil then -- 359
		_base_0.__index = _base_0 -- 359
	end -- 367
	setmetatable(_base_0, _parent_0.__base) -- 359
	_class_0 = setmetatable({ -- 359
		__init = function(self, ...) -- 359
			return _class_0.__parent.__init(self, ...) -- 359
		end, -- 359
		__base = _base_0, -- 359
		__name = "CHAT_CMD_IC", -- 359
		__parent = _parent_0 -- 359
	}, { -- 359
		__index = function(cls, name) -- 359
			local val = rawget(_base_0, name) -- 359
			if val == nil then -- 359
				local parent = rawget(cls, "__parent") -- 359
				if parent then -- 359
					return parent[name] -- 359
				end -- 359
			else -- 359
				return val -- 359
			end -- 359
		end, -- 359
		__call = function(cls, ...) -- 359
			local _self_0 = setmetatable({ }, _base_0) -- 359
			cls.__init(_self_0, ...) -- 359
			return _self_0 -- 359
		end -- 359
	}) -- 359
	_base_0.__class = _class_0 -- 359
	if _parent_0.__inherited then -- 359
		_parent_0.__inherited(_parent_0, _class_0) -- 359
	end -- 359
	CHAT_CMD_IC = _class_0 -- 359
end -- 367
local Action -- 369
do -- 369
	local _class_0 -- 369
	local _parent_0 = CHAT_CMD_IC -- 369
	local _base_0 = { -- 369
		name = "Action", -- 371
		desc = "Do something.", -- 372
		typing = "Performing...", -- 374
		commands = { -- 374
			"me", -- 374
			"em" -- 374
		}, -- 375
		aliases = { -- 375
			":", -- 375
			"*" -- 375
		}, -- 377
		range = 400, -- 378
		range_muffled = 0, -- 380
		font = "Spleen_Chat" -- 369
	} -- 369
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 380
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 369
			_base_0[_key_0] = _val_0 -- 369
		end -- 369
	end -- 380
	if _base_0.__index == nil then -- 369
		_base_0.__index = _base_0 -- 369
	end -- 380
	setmetatable(_base_0, _parent_0.__base) -- 369
	_class_0 = setmetatable({ -- 369
		__init = function(self, ...) -- 369
			return _class_0.__parent.__init(self, ...) -- 369
		end, -- 369
		__base = _base_0, -- 369
		__name = "Action", -- 369
		__parent = _parent_0 -- 369
	}, { -- 369
		__index = function(cls, name) -- 369
			local val = rawget(_base_0, name) -- 369
			if val == nil then -- 369
				local parent = rawget(cls, "__parent") -- 369
				if parent then -- 369
					return parent[name] -- 369
				end -- 369
			else -- 369
				return val -- 369
			end -- 369
		end, -- 369
		__call = function(cls, ...) -- 369
			local _self_0 = setmetatable({ }, _base_0) -- 369
			cls.__init(_self_0, ...) -- 369
			return _self_0 -- 369
		end -- 369
	}) -- 369
	_base_0.__class = _class_0 -- 369
	if _parent_0.__inherited then -- 369
		_parent_0.__inherited(_parent_0, _class_0) -- 369
	end -- 369
	Action = _class_0 -- 369
end -- 380
if CLIENT then -- 382
	Action.OnReceive = function(self, data) -- 383
		local text = data.text -- 384
		if not string.match(text, "^[,.']") then -- 385
			text = " " .. tostring(text) -- 385
		end -- 385
		return "<font=" .. tostring(self.font) .. "><c=" .. tostring(data.color) .. ">** " .. tostring(Chat.DisplayName(data)) .. tostring(text) -- 386
	end -- 383
end -- 382
if SERVER then -- 388
	Action.Parse = function(self, ply, lang, cmd, text) -- 389
		return { -- 390
			name = ply:Name(), -- 390
			sender = ply, -- 390
			color = ply:getJobTable().color, -- 390
			text = text -- 390
		} -- 390
	end -- 389
end -- 388
local Say -- 392
do -- 392
	local _class_0 -- 392
	local _parent_0 = CHAT_CMD_IC -- 392
	local _base_0 = { -- 392
		name = "Say", -- 394
		desc = "Speak out to those around you.", -- 395
		typing = "Lying...", -- 396
		tense = "said", -- 398
		commands = { -- 398
			"say" -- 398
		}, -- 400
		use_language = true, -- 401
		hearable = true, -- 403
		range = 500, -- 404
		range_muffled = 200, -- 406
		font = "Spleen_Chat", -- 408
		color = Color(91, 166, 221), -- 409
		color_lang = Color(255, 167, 73), -- 411
		Process = function(self, ply, text) -- 411
			return Chat.Speech(ply, text) -- 411
		end -- 392
	} -- 392
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 411
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 392
			_base_0[_key_0] = _val_0 -- 392
		end -- 392
	end -- 411
	if _base_0.__index == nil then -- 392
		_base_0.__index = _base_0 -- 392
	end -- 411
	setmetatable(_base_0, _parent_0.__base) -- 392
	_class_0 = setmetatable({ -- 392
		__init = function(self, ...) -- 392
			return _class_0.__parent.__init(self, ...) -- 392
		end, -- 392
		__base = _base_0, -- 392
		__name = "Say", -- 392
		__parent = _parent_0 -- 392
	}, { -- 392
		__index = function(cls, name) -- 392
			local val = rawget(_base_0, name) -- 392
			if val == nil then -- 392
				local parent = rawget(cls, "__parent") -- 392
				if parent then -- 392
					return parent[name] -- 392
				end -- 392
			else -- 392
				return val -- 392
			end -- 392
		end, -- 392
		__call = function(cls, ...) -- 392
			local _self_0 = setmetatable({ }, _base_0) -- 392
			cls.__init(_self_0, ...) -- 392
			return _self_0 -- 392
		end -- 392
	}) -- 392
	_base_0.__class = _class_0 -- 392
	if _parent_0.__inherited then -- 392
		_parent_0.__inherited(_parent_0, _class_0) -- 392
	end -- 392
	Say = _class_0 -- 392
end -- 411
if CLIENT then -- 413
	Say.OnReceive = function(self, data) -- 414
		return "<font=" .. tostring(self.font) .. "><c=" .. tostring(data.name_color) .. ">" .. tostring(Chat.DisplayName(data)) .. " <c=" .. tostring(Color(255, 255, 255)) .. ">" .. tostring(self.tense) .. ", <c=" .. tostring(self.color) .. ">\"" .. tostring(data.text) .. "\"" -- 414
	end -- 414
end -- 413
if SERVER then -- 425
	Say.Parse = function(self, ply, lang, cmd, text) -- 426
		local targets = self:GetTargets(ply) -- 427
		local valid = { } -- 428
		local invalid = { } -- 429
		for _index_0 = 1, #targets do -- 430
			local target = targets[_index_0] -- 430
			if target == ply or true then -- 432
				valid[#valid + 1] = target -- 433
			else -- 435
				invalid[#invalid + 1] = target -- 435
			end -- 432
		end -- 435
		local name_color = ply:getJobTable().color -- 438
		text = self:Process(ply, text) -- 439
		if not self.silent then -- 440
			ply:PlaySpeechSound(text, SNDLVL_65DB) -- 440
		end -- 440
		return Chat.Send(self.name, { -- 442
			name = ply:Name(), -- 442
			sender = ply, -- 443
			name_color = name_color, -- 444
			lang = lang, -- 445
			text = text -- 446
		}, valid) -- 447
	end -- 426
end -- 425
local Yell -- 450
do -- 450
	local _class_0 -- 450
	local _parent_0 = Say -- 450
	local _base_0 = { -- 450
		name = "Yell", -- 452
		desc = "Yell something at the top of your lungs.", -- 453
		typing = "Yelling...", -- 454
		tense = "shouted", -- 456
		commands = { -- 456
			"yell", -- 456
			"y" -- 456
		}, -- 458
		range = 800, -- 459
		range_muffled = 400, -- 461
		color = Color(255, 50, 50), -- 462
		color_lang = Color(255, 167, 73), -- 464
		Process = function(self, ply, text) -- 464
			text = _class_0.__parent.__base.Process(self, ply, text) -- 465
			if ply:HasOddity(ODDITY_SKUMBORN) then -- 467
				return "<wiggle=2>" .. tostring(text) .. "</wiggle>" -- 467
			end -- 467
			text = string.upper(text) -- 468
			local punc = string.sub(text, string.len(text)) -- 469
			if "." == punc then -- 471
				text = tostring(string.sub(text, 1, -2)) .. "!" -- 472
			elseif "?" == punc then -- 473
				text = text .. "!" -- 474
			else -- 476
				text = text .. "!" -- 476
			end -- 476
			return "<wiggle=2>" .. tostring(text) .. "</wiggle>" -- 477
		end -- 450
	} -- 450
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 477
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 450
			_base_0[_key_0] = _val_0 -- 450
		end -- 450
	end -- 477
	if _base_0.__index == nil then -- 450
		_base_0.__index = _base_0 -- 450
	end -- 477
	setmetatable(_base_0, _parent_0.__base) -- 450
	_class_0 = setmetatable({ -- 450
		__init = function(self, ...) -- 450
			return _class_0.__parent.__init(self, ...) -- 450
		end, -- 450
		__base = _base_0, -- 450
		__name = "Yell", -- 450
		__parent = _parent_0 -- 450
	}, { -- 450
		__index = function(cls, name) -- 450
			local val = rawget(_base_0, name) -- 450
			if val == nil then -- 450
				local parent = rawget(cls, "__parent") -- 450
				if parent then -- 450
					return parent[name] -- 450
				end -- 450
			else -- 450
				return val -- 450
			end -- 450
		end, -- 450
		__call = function(cls, ...) -- 450
			local _self_0 = setmetatable({ }, _base_0) -- 450
			cls.__init(_self_0, ...) -- 450
			return _self_0 -- 450
		end -- 450
	}) -- 450
	_base_0.__class = _class_0 -- 450
	if _parent_0.__inherited then -- 450
		_parent_0.__inherited(_parent_0, _class_0) -- 450
	end -- 450
	Yell = _class_0 -- 450
end -- 477
local Whisper -- 479
do -- 479
	local _class_0 -- 479
	local _parent_0 = Say -- 479
	local _base_0 = { -- 479
		name = "Whisper", -- 481
		desc = "Quietly transmit your secrets to your close ones.", -- 482
		typing = "Whispering...", -- 483
		tense = "whispered", -- 485
		silent = true, -- 487
		font = "Spleen_Chat_Small", -- 489
		commands = { -- 489
			"whisper", -- 489
			"w" -- 489
		}, -- 491
		range = 150, -- 492
		range_muffled = 0, -- 494
		color = Color(151, 151, 151), -- 495
		color_lang = Color(255, 167, 73) -- 479
	} -- 479
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 495
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 479
			_base_0[_key_0] = _val_0 -- 479
		end -- 479
	end -- 495
	if _base_0.__index == nil then -- 479
		_base_0.__index = _base_0 -- 479
	end -- 495
	setmetatable(_base_0, _parent_0.__base) -- 479
	_class_0 = setmetatable({ -- 479
		__init = function(self, ...) -- 479
			return _class_0.__parent.__init(self, ...) -- 479
		end, -- 479
		__base = _base_0, -- 479
		__name = "Whisper", -- 479
		__parent = _parent_0 -- 479
	}, { -- 479
		__index = function(cls, name) -- 479
			local val = rawget(_base_0, name) -- 479
			if val == nil then -- 479
				local parent = rawget(cls, "__parent") -- 479
				if parent then -- 479
					return parent[name] -- 479
				end -- 479
			else -- 479
				return val -- 479
			end -- 479
		end, -- 479
		__call = function(cls, ...) -- 479
			local _self_0 = setmetatable({ }, _base_0) -- 479
			cls.__init(_self_0, ...) -- 479
			return _self_0 -- 479
		end -- 479
	}) -- 479
	_base_0.__class = _class_0 -- 479
	if _parent_0.__inherited then -- 479
		_parent_0.__inherited(_parent_0, _class_0) -- 479
	end -- 479
	Whisper = _class_0 -- 479
end -- 495
local Radio -- 497
do -- 497
	local _class_0 -- 497
	local _parent_0 = Say -- 497
	local _base_0 = { -- 497
		name = "Radio", -- 499
		desc = "Call your squad.", -- 500
		typing = "Chattering...", -- 501
		tense = "called", -- 503
		silent = true, -- 505
		font = "Spleen_Chat_Small", -- 507
		commands = { -- 507
			"radio", -- 507
			"r" -- 507
		}, -- 509
		tabs = TAB_RADIO, -- 510
		log_category = "radio", -- 512
		range = 1500, -- 513
		range_muffled = 0, -- 515
		color = Color(151, 151, 151), -- 516
		color_lang = Color(255, 167, 73) -- 497
	} -- 497
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 516
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 497
			_base_0[_key_0] = _val_0 -- 497
		end -- 497
	end -- 516
	if _base_0.__index == nil then -- 497
		_base_0.__index = _base_0 -- 497
	end -- 516
	setmetatable(_base_0, _parent_0.__base) -- 497
	_class_0 = setmetatable({ -- 497
		__init = function(self, ...) -- 497
			return _class_0.__parent.__init(self, ...) -- 497
		end, -- 497
		__base = _base_0, -- 497
		__name = "Radio", -- 497
		__parent = _parent_0 -- 497
	}, { -- 497
		__index = function(cls, name) -- 497
			local val = rawget(_base_0, name) -- 497
			if val == nil then -- 497
				local parent = rawget(cls, "__parent") -- 497
				if parent then -- 497
					return parent[name] -- 497
				end -- 497
			else -- 497
				return val -- 497
			end -- 497
		end, -- 497
		__call = function(cls, ...) -- 497
			local _self_0 = setmetatable({ }, _base_0) -- 497
			cls.__init(_self_0, ...) -- 497
			return _self_0 -- 497
		end -- 497
	}) -- 497
	_base_0.__class = _class_0 -- 497
	if _parent_0.__inherited then -- 497
		_parent_0.__inherited(_parent_0, _class_0) -- 497
	end -- 497
	Radio = _class_0 -- 497
end -- 516
if SERVER then -- 518
	Radio.Parse = function(self, ply, lang, cmd, text) -- 519
		local my_category = ply:getJobTable().category -- 520
		local valid = { } -- 521
		for _, target in pairs(player.GetAll()) do -- 522
			local _continue_0 = false -- 523
			repeat -- 523
				if not (target:getJobTable().category == my_category) then -- 523
					_continue_0 = true -- 523
					break -- 523
				end -- 523
				valid[#valid + 1] = target -- 524
				_continue_0 = true -- 523
			until true -- 524
			if not _continue_0 then -- 524
				break -- 524
			end -- 524
		end -- 524
		local name_color = ply:getJobTable().color -- 526
		text = self:Process(ply, text) -- 527
		return Chat.Send(self.name, { -- 529
			name = ply:Name(), -- 529
			name_color = name_color, -- 530
			lang = lang, -- 531
			text = text -- 532
		}, valid) -- 533
	end -- 519
end -- 518
local XOMBOKOM -- 535
do -- 535
	local _class_0 -- 535
	local _parent_0 = SOUND -- 535
	local _base_0 = { -- 535
		level = SNDLVL_NONE, -- 537
		sound = (function() -- 537
			local _accum_0 = { } -- 537
			local _len_0 = 1 -- 537
			for i = 1, 7 do -- 537
				_accum_0[_len_0] = "kidneydagger/broadcast" .. tostring(i) .. ".wav" -- 537
				_len_0 = _len_0 + 1 -- 537
			end -- 537
			return _accum_0 -- 537
		end)() -- 535
	} -- 535
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 537
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 535
			_base_0[_key_0] = _val_0 -- 535
		end -- 535
	end -- 537
	if _base_0.__index == nil then -- 535
		_base_0.__index = _base_0 -- 535
	end -- 537
	setmetatable(_base_0, _parent_0.__base) -- 535
	_class_0 = setmetatable({ -- 535
		__init = function(self, ...) -- 535
			return _class_0.__parent.__init(self, ...) -- 535
		end, -- 535
		__base = _base_0, -- 535
		__name = "XOMBOKOM", -- 535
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
	XOMBOKOM = _class_0 -- 535
end -- 537
local ADVERTKOM -- 539
do -- 539
	local _class_0 -- 539
	local _parent_0 = SOUND -- 539
	local _base_0 = { -- 539
		level = SNDLVL_NONE, -- 541
		sound = (function() -- 541
			local _accum_0 = { } -- 541
			local _len_0 = 1 -- 541
			for i = 1, 5 do -- 541
				_accum_0[_len_0] = "cannery/xombocom/advertkom" .. tostring(i) .. ".ogg" -- 541
				_len_0 = _len_0 + 1 -- 541
			end -- 541
			return _accum_0 -- 541
		end)() -- 539
	} -- 539
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 541
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 539
			_base_0[_key_0] = _val_0 -- 539
		end -- 539
	end -- 541
	if _base_0.__index == nil then -- 539
		_base_0.__index = _base_0 -- 539
	end -- 541
	setmetatable(_base_0, _parent_0.__base) -- 539
	_class_0 = setmetatable({ -- 539
		__init = function(self, ...) -- 539
			return _class_0.__parent.__init(self, ...) -- 539
		end, -- 539
		__base = _base_0, -- 539
		__name = "ADVERTKOM", -- 539
		__parent = _parent_0 -- 539
	}, { -- 539
		__index = function(cls, name) -- 539
			local val = rawget(_base_0, name) -- 539
			if val == nil then -- 539
				local parent = rawget(cls, "__parent") -- 539
				if parent then -- 539
					return parent[name] -- 539
				end -- 539
			else -- 539
				return val -- 539
			end -- 539
		end, -- 539
		__call = function(cls, ...) -- 539
			local _self_0 = setmetatable({ }, _base_0) -- 539
			cls.__init(_self_0, ...) -- 539
			return _self_0 -- 539
		end -- 539
	}) -- 539
	_base_0.__class = _class_0 -- 539
	if _parent_0.__inherited then -- 539
		_parent_0.__inherited(_parent_0, _class_0) -- 539
	end -- 539
	ADVERTKOM = _class_0 -- 539
end -- 541
local DEUS -- 543
do -- 543
	local _class_0 -- 543
	local _parent_0 = SOUND -- 543
	local _base_0 = { -- 543
		level = SNDLVL_NONE, -- 545
		sound = (function() -- 545
			local _accum_0 = { } -- 545
			local _len_0 = 1 -- 545
			for i = 1, 2 do -- 545
				_accum_0[_len_0] = "changes" .. tostring(i) .. ".ogg" -- 545
				_len_0 = _len_0 + 1 -- 545
			end -- 545
			return _accum_0 -- 545
		end)() -- 543
	} -- 543
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 545
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 543
			_base_0[_key_0] = _val_0 -- 543
		end -- 543
	end -- 545
	if _base_0.__index == nil then -- 543
		_base_0.__index = _base_0 -- 543
	end -- 545
	setmetatable(_base_0, _parent_0.__base) -- 543
	_class_0 = setmetatable({ -- 543
		__init = function(self, ...) -- 543
			return _class_0.__parent.__init(self, ...) -- 543
		end, -- 543
		__base = _base_0, -- 543
		__name = "DEUS", -- 543
		__parent = _parent_0 -- 543
	}, { -- 543
		__index = function(cls, name) -- 543
			local val = rawget(_base_0, name) -- 543
			if val == nil then -- 543
				local parent = rawget(cls, "__parent") -- 543
				if parent then -- 543
					return parent[name] -- 543
				end -- 543
			else -- 543
				return val -- 543
			end -- 543
		end, -- 543
		__call = function(cls, ...) -- 543
			local _self_0 = setmetatable({ }, _base_0) -- 543
			cls.__init(_self_0, ...) -- 543
			return _self_0 -- 543
		end -- 543
	}) -- 543
	_base_0.__class = _class_0 -- 543
	if _parent_0.__inherited then -- 543
		_parent_0.__inherited(_parent_0, _class_0) -- 543
	end -- 543
	DEUS = _class_0 -- 543
end -- 545
local Advertcast -- 547
do -- 547
	local _class_0 -- 547
	local _parent_0 = CHAT_CMD_IC -- 547
	local _base_0 = { -- 547
		name = "ADVERTKOM", -- 549
		color = Color(210, 100, 0), -- 550
		font = "Spleen_Chat", -- 551
		cost = 50, -- 553
		Handle = function(self, ply, lang, cmd, text) -- 553
			if not (ply:Team() == TEAM_URCHIN) then -- 554
				ply:Notify("<c=200,0,0>This power is NOT FOR YOU.") -- 555
				return -- 556
			end -- 554
			if (ply:getDarkRPVar("money") or 0) < self.cost then -- 557
				ply:Notify("<c=200,0,0>Advertising costs " .. tostring(self.cost) .. ". You're poor.") -- 558
				return -- 559
			end -- 557
			return _class_0.__parent.__base.Handle(self, ply, lang, cmd, text) -- 560
		end, -- 562
		Process = function(self, ply, text) -- 562
			return Chat.Autopretty(ply, text:upper()) -- 562
		end -- 547
	} -- 547
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 562
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 547
			_base_0[_key_0] = _val_0 -- 547
		end -- 547
	end -- 562
	if _base_0.__index == nil then -- 547
		_base_0.__index = _base_0 -- 547
	end -- 562
	setmetatable(_base_0, _parent_0.__base) -- 547
	_class_0 = setmetatable({ -- 547
		__init = function(self, ...) -- 547
			return _class_0.__parent.__init(self, ...) -- 547
		end, -- 547
		__base = _base_0, -- 547
		__name = "Advertcast", -- 547
		__parent = _parent_0 -- 547
	}, { -- 547
		__index = function(cls, name) -- 547
			local val = rawget(_base_0, name) -- 547
			if val == nil then -- 547
				local parent = rawget(cls, "__parent") -- 547
				if parent then -- 547
					return parent[name] -- 547
				end -- 547
			else -- 547
				return val -- 547
			end -- 547
		end, -- 547
		__call = function(cls, ...) -- 547
			local _self_0 = setmetatable({ }, _base_0) -- 547
			cls.__init(_self_0, ...) -- 547
			return _self_0 -- 547
		end -- 547
	}) -- 547
	_base_0.__class = _class_0 -- 547
	if _parent_0.__inherited then -- 547
		_parent_0.__inherited(_parent_0, _class_0) -- 547
	end -- 547
	Advertcast = _class_0 -- 547
end -- 562
local Xombocast -- 564
do -- 564
	local _class_0 -- 564
	local _parent_0 = CHAT_CMD_IC -- 564
	local _base_0 = { -- 564
		name = "XOMBOKOM", -- 566
		color = Color(210, 0, 0), -- 567
		font = "Spleen_Chat", -- 569
		Handle = function(self, ply, lang, cmd, text) -- 569
			if not (ply:Team() == TEAM_WARDEN) then -- 570
				ply:Notify("<c=200,0,0>This power is NOT FOR YOU.") -- 571
				return -- 572
			end -- 570
			return _class_0.__parent.__base.Handle(self, ply, lang, cmd, text) -- 573
		end, -- 575
		Process = function(self, ply, text) -- 575
			return Chat.Autopretty(ply, text:upper()) -- 575
		end -- 564
	} -- 564
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 575
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 564
			_base_0[_key_0] = _val_0 -- 564
		end -- 564
	end -- 575
	if _base_0.__index == nil then -- 564
		_base_0.__index = _base_0 -- 564
	end -- 575
	setmetatable(_base_0, _parent_0.__base) -- 564
	_class_0 = setmetatable({ -- 564
		__init = function(self, ...) -- 564
			return _class_0.__parent.__init(self, ...) -- 564
		end, -- 564
		__base = _base_0, -- 564
		__name = "Xombocast", -- 564
		__parent = _parent_0 -- 564
	}, { -- 564
		__index = function(cls, name) -- 564
			local val = rawget(_base_0, name) -- 564
			if val == nil then -- 564
				local parent = rawget(cls, "__parent") -- 564
				if parent then -- 564
					return parent[name] -- 564
				end -- 564
			else -- 564
				return val -- 564
			end -- 564
		end, -- 564
		__call = function(cls, ...) -- 564
			local _self_0 = setmetatable({ }, _base_0) -- 564
			cls.__init(_self_0, ...) -- 564
			return _self_0 -- 564
		end -- 564
	}) -- 564
	_base_0.__class = _class_0 -- 564
	if _parent_0.__inherited then -- 564
		_parent_0.__inherited(_parent_0, _class_0) -- 564
	end -- 564
	Xombocast = _class_0 -- 564
end -- 575
local Broadcast -- 577
do -- 577
	local _class_0 -- 577
	local _parent_0 = CHAT_CMD_IC -- 577
	local _base_0 = { -- 577
		name = "Broadcast", -- 579
		desc = "Make them all listen.", -- 580
		typing = "Decreeing...", -- 582
		commands = { -- 582
			"broadcast", -- 582
			"ad" -- 582
		}, -- 584
		color = Color(200, 0, 0), -- 586
		font = "Spleen_Chat", -- 588
		Handle = function(self, ply, lang, cmd, text) -- 588
			local _exp_0 = ply:Team() -- 589
			if TEAM_URCHIN == _exp_0 then -- 590
				return Advertcast:Handle(ply, lang, cmd, text) -- 591
			elseif TEAM_WARDEN == _exp_0 then -- 592
				return Xombocast:Handle(ply, lang, cmd, text) -- 593
			end -- 593
		end -- 577
	} -- 577
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 593
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 577
			_base_0[_key_0] = _val_0 -- 577
		end -- 577
	end -- 593
	if _base_0.__index == nil then -- 577
		_base_0.__index = _base_0 -- 577
	end -- 593
	setmetatable(_base_0, _parent_0.__base) -- 577
	_class_0 = setmetatable({ -- 577
		__init = function(self, ...) -- 577
			return _class_0.__parent.__init(self, ...) -- 577
		end, -- 577
		__base = _base_0, -- 577
		__name = "Broadcast", -- 577
		__parent = _parent_0 -- 577
	}, { -- 577
		__index = function(cls, name) -- 577
			local val = rawget(_base_0, name) -- 577
			if val == nil then -- 577
				local parent = rawget(cls, "__parent") -- 577
				if parent then -- 577
					return parent[name] -- 577
				end -- 577
			else -- 577
				return val -- 577
			end -- 577
		end, -- 577
		__call = function(cls, ...) -- 577
			local _self_0 = setmetatable({ }, _base_0) -- 577
			cls.__init(_self_0, ...) -- 577
			return _self_0 -- 577
		end -- 577
	}) -- 577
	_base_0.__class = _class_0 -- 577
	if _parent_0.__inherited then -- 577
		_parent_0.__inherited(_parent_0, _class_0) -- 577
	end -- 577
	Broadcast = _class_0 -- 577
end -- 593
local Godcast -- 595
do -- 595
	local _class_0 -- 595
	local _parent_0 = CHAT_CMD_IC -- 595
	local _base_0 = { -- 595
		name = "Godcast", -- 597
		desc = "Make them all listen.", -- 598
		typing = "Decreeing...", -- 600
		commands = { -- 600
			"godcast", -- 600
			"god" -- 600
		}, -- 602
		color = Color(0, 0, 0), -- 604
		font = "Spleen_Chat", -- 606
		Process = function(self, ply, text) -- 606
			return Chat.Autopretty(ply, text:upper()) -- 606
		end, -- 608
		Handle = function(self, ply, lang, cmd, text) -- 608
			if not ply:IsSuperAdmin() then -- 609
				ply:Notify("<c=200,0,0>This power is NOT FOR YOU.") -- 610
				return -- 611
			end -- 609
			return _class_0.__parent.__base.Handle(self, ply, lang, cmd, text) -- 612
		end -- 595
	} -- 595
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 612
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 595
			_base_0[_key_0] = _val_0 -- 595
		end -- 595
	end -- 612
	if _base_0.__index == nil then -- 595
		_base_0.__index = _base_0 -- 595
	end -- 612
	setmetatable(_base_0, _parent_0.__base) -- 595
	_class_0 = setmetatable({ -- 595
		__init = function(self, ...) -- 595
			return _class_0.__parent.__init(self, ...) -- 595
		end, -- 595
		__base = _base_0, -- 595
		__name = "Godcast", -- 595
		__parent = _parent_0 -- 595
	}, { -- 595
		__index = function(cls, name) -- 595
			local val = rawget(_base_0, name) -- 595
			if val == nil then -- 595
				local parent = rawget(cls, "__parent") -- 595
				if parent then -- 595
					return parent[name] -- 595
				end -- 595
			else -- 595
				return val -- 595
			end -- 595
		end, -- 595
		__call = function(cls, ...) -- 595
			local _self_0 = setmetatable({ }, _base_0) -- 595
			cls.__init(_self_0, ...) -- 595
			return _self_0 -- 595
		end -- 595
	}) -- 595
	_base_0.__class = _class_0 -- 595
	if _parent_0.__inherited then -- 595
		_parent_0.__inherited(_parent_0, _class_0) -- 595
	end -- 595
	Godcast = _class_0 -- 595
end -- 612
if CLIENT then -- 614
	Xombocast.OnReceive = function(self, data) -- 615
		return "<font=" .. tostring(self.font) .. "><c=" .. tostring(self.color) .. ">[XOMBOKOM] <wiggle>" .. tostring(data.text) -- 615
	end -- 615
	Godcast.OnReceive = function(self, data) -- 616
		return "<font=" .. tostring(self.font) .. "><c=" .. tostring(self.color) .. ">[ORACLEKOM] <wiggle>" .. tostring(data.text) -- 616
	end -- 616
	Advertcast.OnReceive = function(self, data) -- 617
		return "<font=" .. tostring(self.font) .. "><c=" .. tostring(self.color) .. ">[AD] <wiggle>" .. tostring(data.text) -- 617
	end -- 617
end -- 614
if SERVER then -- 618
	Xombocast.Parse = function(self, ply, lang, cmd, text) -- 619
		text = self:Process(ply, text) -- 620
		ply:EmitSound("XOMBOKOM") -- 621
		return { -- 622
			text = text -- 622
		} -- 622
	end -- 619
	Advertcast.Parse = function(self, ply, lang, cmd, text) -- 624
		text = self:Process(ply, text) -- 625
		ply:AddMoney(-self.cost, "Advertisement") -- 626
		ply:EmitSound("ADVERTKOM") -- 627
		return { -- 628
			text = text -- 628
		} -- 628
	end -- 624
	Godcast.Parse = function(self, ply, lang, cmd, text) -- 630
		text = self:Process(ply, text) -- 631
		ply:EmitSound("DEUS") -- 632
		ply:AddDespair(5) -- 633
		net.Start("evilrp_frighten") -- 634
		net.Send(ply) -- 635
		ply:Notify("<c=200,0,0> " .. tostring(text) .. ".") -- 636
		return { -- 637
			text = text -- 637
		} -- 637
	end -- 630
end -- 618
local OOC -- 640
do -- 640
	local _class_0 -- 640
	local _parent_0 = CHAT_CMD -- 640
	local _base_0 = { -- 640
		name = "OOC", -- 642
		desc = "Global out-of-character chat.", -- 643
		typing = "Typing...", -- 645
		commands = { -- 645
			"ooc" -- 645
		}, -- 646
		aliases = { -- 646
			"//" -- 646
		}, -- 648
		tabs = TAB_OOC, -- 649
		log_category = "ooc", -- 651
		color = Color(200, 0, 0), -- 653
		font = "Spleen_Chat_Small" -- 640
	} -- 640
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 653
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 640
			_base_0[_key_0] = _val_0 -- 640
		end -- 640
	end -- 653
	if _base_0.__index == nil then -- 640
		_base_0.__index = _base_0 -- 640
	end -- 653
	setmetatable(_base_0, _parent_0.__base) -- 640
	_class_0 = setmetatable({ -- 640
		__init = function(self, ...) -- 640
			return _class_0.__parent.__init(self, ...) -- 640
		end, -- 640
		__base = _base_0, -- 640
		__name = "OOC", -- 640
		__parent = _parent_0 -- 640
	}, { -- 640
		__index = function(cls, name) -- 640
			local val = rawget(_base_0, name) -- 640
			if val == nil then -- 640
				local parent = rawget(cls, "__parent") -- 640
				if parent then -- 640
					return parent[name] -- 640
				end -- 640
			else -- 640
				return val -- 640
			end -- 640
		end, -- 640
		__call = function(cls, ...) -- 640
			local _self_0 = setmetatable({ }, _base_0) -- 640
			cls.__init(_self_0, ...) -- 640
			return _self_0 -- 640
		end -- 640
	}) -- 640
	_base_0.__class = _class_0 -- 640
	if _parent_0.__inherited then -- 640
		_parent_0.__inherited(_parent_0, _class_0) -- 640
	end -- 640
	OOC = _class_0 -- 640
end -- 653
if CLIENT then -- 655
	OOC.OnReceive = function(self, data) -- 656
		local prefix -- 657
		if data.rainbow_name then -- 658
			prefix = "<font=" .. tostring(self.font) .. "><c=" .. tostring(self.color) .. ">[OOC]</c> <rgb=1,13,30>" .. tostring(data.name) .. "</rgb>" -- 659
		else -- 661
			prefix = "<font=" .. tostring(self.font) .. "><c=" .. tostring(self.color) .. ">[OOC]</c> <c=" .. tostring(data.color) .. ">" .. tostring(data.name) .. "</c>" -- 661
		end -- 658
		return tostring(prefix) .. ": " .. tostring(data.text) -- 662
	end -- 656
end -- 655
if SERVER then -- 663
	OOC.Parse = function(self, ply, lang, cmd, text) -- 666
		local sid = ply:SteamID() -- 667
		local r = util.SharedRandom(sid, 0, 255, 1) -- 668
		local g = util.SharedRandom(sid, 0, 255, 2) -- 669
		local b = util.SharedRandom(sid, 0, 255, 3) -- 670
		local color = Color(r, g, b) -- 671
		local rainbow_name = ply:HasDonation("rainbow") and (ply:GetInfoNum("lfr_rainbow_username", 1) == 1) -- 672
		return { -- 673
			name = ply:SteamName(), -- 673
			color = color, -- 673
			text = text, -- 673
			rainbow_name = rainbow_name -- 673
		} -- 673
	end -- 666
end -- 663
local LOOC -- 676
do -- 676
	local _class_0 -- 676
	local _parent_0 = CHAT_CMD -- 676
	local _base_0 = { -- 676
		name = "Local OOC", -- 678
		desc = "Local out-of-character chat.", -- 679
		typing = "Typing...", -- 681
		commands = { -- 681
			"looc" -- 681
		}, -- 682
		aliases = { -- 682
			"[[", -- 682
			".//" -- 682
		}, -- 684
		range = 400, -- 686
		tabs = TABS_LOOC, -- 687
		log_category = "ooc", -- 689
		color = Color(138, 185, 209), -- 691
		font = "Spleen_Chat_Small" -- 676
	} -- 676
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 691
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 676
			_base_0[_key_0] = _val_0 -- 676
		end -- 676
	end -- 691
	if _base_0.__index == nil then -- 676
		_base_0.__index = _base_0 -- 676
	end -- 691
	setmetatable(_base_0, _parent_0.__base) -- 676
	_class_0 = setmetatable({ -- 676
		__init = function(self, ...) -- 676
			return _class_0.__parent.__init(self, ...) -- 676
		end, -- 676
		__base = _base_0, -- 676
		__name = "LOOC", -- 676
		__parent = _parent_0 -- 676
	}, { -- 676
		__index = function(cls, name) -- 676
			local val = rawget(_base_0, name) -- 676
			if val == nil then -- 676
				local parent = rawget(cls, "__parent") -- 676
				if parent then -- 676
					return parent[name] -- 676
				end -- 676
			else -- 676
				return val -- 676
			end -- 676
		end, -- 676
		__call = function(cls, ...) -- 676
			local _self_0 = setmetatable({ }, _base_0) -- 676
			cls.__init(_self_0, ...) -- 676
			return _self_0 -- 676
		end -- 676
	}) -- 676
	_base_0.__class = _class_0 -- 676
	if _parent_0.__inherited then -- 676
		_parent_0.__inherited(_parent_0, _class_0) -- 676
	end -- 676
	LOOC = _class_0 -- 676
end -- 691
if CLIENT then -- 693
	LOOC.OnReceive = function(self, data) -- 694
		return "<font=" .. tostring(self.font) .. "><c=" .. tostring(self.color) .. ">[OOC-LOCAL]</c> <c=" .. tostring(data.color) .. ">" .. tostring(data.name) .. "</c>: " .. tostring(data.text) -- 694
	end -- 694
end -- 693
if SERVER then -- 695
	LOOC.Parse = function(self, ply, lang, cmd, text) -- 696
		return { -- 696
			name = ply:Name(), -- 696
			color = team.GetColor(ply:Team()), -- 696
			text = text -- 696
		} -- 696
	end -- 696
end -- 695
