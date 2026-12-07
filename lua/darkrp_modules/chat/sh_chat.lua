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
	["money"] = "krona", -- 273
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
		name = "SMALL", -- 320
		color = Color(200, 200, 200), -- 321
		font = "Spleen_Label_Small", -- 322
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
		name = "NOTICE", -- 326
		color = Color(229, 201, 98), -- 327
		font = "Spleen_Chat", -- 328
		OnReceive = function(self, data) -- 328
			return string.format("<font=%s><c=%s>%s", self.font, self.color, data.text) -- 328
		end -- 324
	} -- 324
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 328
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 324
			_base_0[_key_0] = _val_0 -- 324
		end -- 324
	end -- 328
	if _base_0.__index == nil then -- 324
		_base_0.__index = _base_0 -- 324
	end -- 328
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
end -- 328
do -- 330
	local _class_0 -- 330
	local _parent_0 = CHAT_CMD -- 330
	local _base_0 = { -- 330
		name = "SUCCESS", -- 332
		color = Color(5, 210, 5), -- 333
		font = "Spleen_Chat", -- 334
		OnReceive = function(self, data) -- 334
			return string.format("<font=%s><c=%s>%s", self.font, self.color, data.text) -- 334
		end -- 330
	} -- 330
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 334
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 330
			_base_0[_key_0] = _val_0 -- 330
		end -- 330
	end -- 334
	if _base_0.__index == nil then -- 330
		_base_0.__index = _base_0 -- 330
	end -- 334
	setmetatable(_base_0, _parent_0.__base) -- 330
	_class_0 = setmetatable({ -- 330
		__init = function(self, ...) -- 330
			return _class_0.__parent.__init(self, ...) -- 330
		end, -- 330
		__base = _base_0, -- 330
		__parent = _parent_0 -- 330
	}, { -- 330
		__index = function(cls, name) -- 330
			local val = rawget(_base_0, name) -- 330
			if val == nil then -- 330
				local parent = rawget(cls, "__parent") -- 330
				if parent then -- 330
					return parent[name] -- 330
				end -- 330
			else -- 330
				return val -- 330
			end -- 330
		end, -- 330
		__call = function(cls, ...) -- 330
			local _self_0 = setmetatable({ }, _base_0) -- 330
			cls.__init(_self_0, ...) -- 330
			return _self_0 -- 330
		end -- 330
	}) -- 330
	_base_0.__class = _class_0 -- 330
	if _parent_0.__inherited then -- 330
		_parent_0.__inherited(_parent_0, _class_0) -- 330
	end -- 330
end -- 334
do -- 336
	local _class_0 -- 336
	local _parent_0 = CHAT_CMD -- 336
	local _base_0 = { -- 336
		name = "XOMBOKOM", -- 338
		color = Color(230, 10, 10), -- 339
		font = "Spleen_Chat", -- 340
		OnReceive = function(self, data) -- 340
			return string.format("<font=%s><c=%s>%s", self.font, self.color, data.text) -- 340
		end -- 336
	} -- 336
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 340
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 336
			_base_0[_key_0] = _val_0 -- 336
		end -- 336
	end -- 340
	if _base_0.__index == nil then -- 336
		_base_0.__index = _base_0 -- 336
	end -- 340
	setmetatable(_base_0, _parent_0.__base) -- 336
	_class_0 = setmetatable({ -- 336
		__init = function(self, ...) -- 336
			return _class_0.__parent.__init(self, ...) -- 336
		end, -- 336
		__base = _base_0, -- 336
		__parent = _parent_0 -- 336
	}, { -- 336
		__index = function(cls, name) -- 336
			local val = rawget(_base_0, name) -- 336
			if val == nil then -- 336
				local parent = rawget(cls, "__parent") -- 336
				if parent then -- 336
					return parent[name] -- 336
				end -- 336
			else -- 336
				return val -- 336
			end -- 336
		end, -- 336
		__call = function(cls, ...) -- 336
			local _self_0 = setmetatable({ }, _base_0) -- 336
			cls.__init(_self_0, ...) -- 336
			return _self_0 -- 336
		end -- 336
	}) -- 336
	_base_0.__class = _class_0 -- 336
	if _parent_0.__inherited then -- 336
		_parent_0.__inherited(_parent_0, _class_0) -- 336
	end -- 336
end -- 340
do -- 342
	local _class_0 -- 342
	local _parent_0 = CHAT_CMD -- 342
	local _base_0 = { -- 342
		name = "RADIO", -- 344
		color = Color(230, 10, 10), -- 345
		font = "Spleen_Chat", -- 346
		OnReceive = function(self, data) -- 346
			return string.format("<font=%s><c=%s>%s", self.font, self.color, data.text) -- 346
		end -- 342
	} -- 342
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 346
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 342
			_base_0[_key_0] = _val_0 -- 342
		end -- 342
	end -- 346
	if _base_0.__index == nil then -- 342
		_base_0.__index = _base_0 -- 342
	end -- 346
	setmetatable(_base_0, _parent_0.__base) -- 342
	_class_0 = setmetatable({ -- 342
		__init = function(self, ...) -- 342
			return _class_0.__parent.__init(self, ...) -- 342
		end, -- 342
		__base = _base_0, -- 342
		__parent = _parent_0 -- 342
	}, { -- 342
		__index = function(cls, name) -- 342
			local val = rawget(_base_0, name) -- 342
			if val == nil then -- 342
				local parent = rawget(cls, "__parent") -- 342
				if parent then -- 342
					return parent[name] -- 342
				end -- 342
			else -- 342
				return val -- 342
			end -- 342
		end, -- 342
		__call = function(cls, ...) -- 342
			local _self_0 = setmetatable({ }, _base_0) -- 342
			cls.__init(_self_0, ...) -- 342
			return _self_0 -- 342
		end -- 342
	}) -- 342
	_base_0.__class = _class_0 -- 342
	if _parent_0.__inherited then -- 342
		_parent_0.__inherited(_parent_0, _class_0) -- 342
	end -- 342
end -- 346
do -- 348
	local _class_0 -- 348
	local _parent_0 = CHAT_CMD -- 348
	local _base_0 = { -- 348
		name = "ERROR", -- 350
		color = Color(200, 0, 0), -- 351
		color_console = Color(255, 90, 90), -- 352
		font = "Spleen_Chat", -- 353
		OnReceive = function(self, data) -- 353
			return "<font=" .. tostring(self.font) .. "><c=" .. tostring(self.color) .. ">ERROR: " .. tostring(data.text), "<c=" .. tostring(self.color_console) .. ">ERROR: " .. tostring(data.text) -- 353
		end -- 348
	} -- 348
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 353
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 348
			_base_0[_key_0] = _val_0 -- 348
		end -- 348
	end -- 353
	if _base_0.__index == nil then -- 348
		_base_0.__index = _base_0 -- 348
	end -- 353
	setmetatable(_base_0, _parent_0.__base) -- 348
	_class_0 = setmetatable({ -- 348
		__init = function(self, ...) -- 348
			return _class_0.__parent.__init(self, ...) -- 348
		end, -- 348
		__base = _base_0, -- 348
		__parent = _parent_0 -- 348
	}, { -- 348
		__index = function(cls, name) -- 348
			local val = rawget(_base_0, name) -- 348
			if val == nil then -- 348
				local parent = rawget(cls, "__parent") -- 348
				if parent then -- 348
					return parent[name] -- 348
				end -- 348
			else -- 348
				return val -- 348
			end -- 348
		end, -- 348
		__call = function(cls, ...) -- 348
			local _self_0 = setmetatable({ }, _base_0) -- 348
			cls.__init(_self_0, ...) -- 348
			return _self_0 -- 348
		end -- 348
	}) -- 348
	_base_0.__class = _class_0 -- 348
	if _parent_0.__inherited then -- 348
		_parent_0.__inherited(_parent_0, _class_0) -- 348
	end -- 348
end -- 353
do -- 355
	local _class_0 -- 355
	local _parent_0 = CHAT_CMD -- 355
	local _base_0 = { -- 355
		tabs = TAB_IC, -- 357
		log_category = "ic", -- 359
		Handle = function(self, ply, lang, cmd, text) -- 359
			if not ply:Alive() then -- 360
				ply:SendChat("ERROR", "You're DEAD.") -- 361
				return -- 362
			end -- 360
			return _class_0.__parent.__base.Handle(self, ply, lang, cmd, text) -- 363
		end -- 355
	} -- 355
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 363
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 355
			_base_0[_key_0] = _val_0 -- 355
		end -- 355
	end -- 363
	if _base_0.__index == nil then -- 355
		_base_0.__index = _base_0 -- 355
	end -- 363
	setmetatable(_base_0, _parent_0.__base) -- 355
	_class_0 = setmetatable({ -- 355
		__init = function(self, ...) -- 355
			return _class_0.__parent.__init(self, ...) -- 355
		end, -- 355
		__base = _base_0, -- 355
		__name = "CHAT_CMD_IC", -- 355
		__parent = _parent_0 -- 355
	}, { -- 355
		__index = function(cls, name) -- 355
			local val = rawget(_base_0, name) -- 355
			if val == nil then -- 355
				local parent = rawget(cls, "__parent") -- 355
				if parent then -- 355
					return parent[name] -- 355
				end -- 355
			else -- 355
				return val -- 355
			end -- 355
		end, -- 355
		__call = function(cls, ...) -- 355
			local _self_0 = setmetatable({ }, _base_0) -- 355
			cls.__init(_self_0, ...) -- 355
			return _self_0 -- 355
		end -- 355
	}) -- 355
	_base_0.__class = _class_0 -- 355
	if _parent_0.__inherited then -- 355
		_parent_0.__inherited(_parent_0, _class_0) -- 355
	end -- 355
	CHAT_CMD_IC = _class_0 -- 355
end -- 363
local Action -- 365
do -- 365
	local _class_0 -- 365
	local _parent_0 = CHAT_CMD_IC -- 365
	local _base_0 = { -- 365
		name = "Action", -- 367
		desc = "Do something.", -- 368
		typing = "Performing...", -- 370
		commands = { -- 370
			"me", -- 370
			"em" -- 370
		}, -- 371
		aliases = { -- 371
			":", -- 371
			"*" -- 371
		}, -- 373
		range = 400, -- 374
		range_muffled = 0, -- 376
		font = "Spleen_Chat" -- 365
	} -- 365
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 376
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 365
			_base_0[_key_0] = _val_0 -- 365
		end -- 365
	end -- 376
	if _base_0.__index == nil then -- 365
		_base_0.__index = _base_0 -- 365
	end -- 376
	setmetatable(_base_0, _parent_0.__base) -- 365
	_class_0 = setmetatable({ -- 365
		__init = function(self, ...) -- 365
			return _class_0.__parent.__init(self, ...) -- 365
		end, -- 365
		__base = _base_0, -- 365
		__name = "Action", -- 365
		__parent = _parent_0 -- 365
	}, { -- 365
		__index = function(cls, name) -- 365
			local val = rawget(_base_0, name) -- 365
			if val == nil then -- 365
				local parent = rawget(cls, "__parent") -- 365
				if parent then -- 365
					return parent[name] -- 365
				end -- 365
			else -- 365
				return val -- 365
			end -- 365
		end, -- 365
		__call = function(cls, ...) -- 365
			local _self_0 = setmetatable({ }, _base_0) -- 365
			cls.__init(_self_0, ...) -- 365
			return _self_0 -- 365
		end -- 365
	}) -- 365
	_base_0.__class = _class_0 -- 365
	if _parent_0.__inherited then -- 365
		_parent_0.__inherited(_parent_0, _class_0) -- 365
	end -- 365
	Action = _class_0 -- 365
end -- 376
if CLIENT then -- 378
	Action.OnReceive = function(self, data) -- 379
		local text = data.text -- 380
		if not string.match(text, "^[,.']") then -- 381
			text = " " .. tostring(text) -- 381
		end -- 381
		return "<font=" .. tostring(self.font) .. "><c=" .. tostring(data.color) .. ">** " .. tostring(Chat.DisplayName(data)) .. tostring(text) -- 382
	end -- 379
end -- 378
if SERVER then -- 384
	Action.Parse = function(self, ply, lang, cmd, text) -- 385
		return { -- 386
			name = ply:Name(), -- 386
			sender = ply, -- 386
			color = ply:getJobTable().color, -- 386
			text = text -- 386
		} -- 386
	end -- 385
end -- 384
local Say -- 388
do -- 388
	local _class_0 -- 388
	local _parent_0 = CHAT_CMD_IC -- 388
	local _base_0 = { -- 388
		name = "Say", -- 390
		desc = "Speak out to those around you.", -- 391
		typing = "Lying...", -- 392
		tense = "said", -- 394
		commands = { -- 394
			"say" -- 394
		}, -- 396
		use_language = true, -- 397
		hearable = true, -- 399
		range = 500, -- 400
		range_muffled = 200, -- 402
		font = "Spleen_Chat", -- 404
		color = Color(91, 166, 221), -- 405
		color_lang = Color(255, 167, 73), -- 407
		Process = function(self, ply, text) -- 407
			return Chat.Speech(ply, text) -- 407
		end -- 388
	} -- 388
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 407
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 388
			_base_0[_key_0] = _val_0 -- 388
		end -- 388
	end -- 407
	if _base_0.__index == nil then -- 388
		_base_0.__index = _base_0 -- 388
	end -- 407
	setmetatable(_base_0, _parent_0.__base) -- 388
	_class_0 = setmetatable({ -- 388
		__init = function(self, ...) -- 388
			return _class_0.__parent.__init(self, ...) -- 388
		end, -- 388
		__base = _base_0, -- 388
		__name = "Say", -- 388
		__parent = _parent_0 -- 388
	}, { -- 388
		__index = function(cls, name) -- 388
			local val = rawget(_base_0, name) -- 388
			if val == nil then -- 388
				local parent = rawget(cls, "__parent") -- 388
				if parent then -- 388
					return parent[name] -- 388
				end -- 388
			else -- 388
				return val -- 388
			end -- 388
		end, -- 388
		__call = function(cls, ...) -- 388
			local _self_0 = setmetatable({ }, _base_0) -- 388
			cls.__init(_self_0, ...) -- 388
			return _self_0 -- 388
		end -- 388
	}) -- 388
	_base_0.__class = _class_0 -- 388
	if _parent_0.__inherited then -- 388
		_parent_0.__inherited(_parent_0, _class_0) -- 388
	end -- 388
	Say = _class_0 -- 388
end -- 407
if CLIENT then -- 409
	Say.OnReceive = function(self, data) -- 410
		return "<font=" .. tostring(self.font) .. "><c=" .. tostring(data.name_color) .. ">" .. tostring(Chat.DisplayName(data)) .. " <c=" .. tostring(Color(255, 255, 255)) .. ">" .. tostring(self.tense) .. ", <c=" .. tostring(self.color) .. ">\"" .. tostring(data.text) .. "\"" -- 410
	end -- 410
end -- 409
if SERVER then -- 421
	Say.Parse = function(self, ply, lang, cmd, text) -- 422
		local targets = self:GetTargets(ply) -- 423
		local valid = { } -- 424
		local invalid = { } -- 425
		for _index_0 = 1, #targets do -- 426
			local target = targets[_index_0] -- 426
			if target == ply or true then -- 428
				valid[#valid + 1] = target -- 429
			else -- 431
				invalid[#invalid + 1] = target -- 431
			end -- 428
		end -- 431
		local name_color = ply:getJobTable().color -- 434
		text = self:Process(ply, text) -- 435
		if not self.silent then -- 436
			ply:PlaySpeechSound(text, SNDLVL_65DB) -- 436
		end -- 436
		return Chat.Send(self.name, { -- 438
			name = ply:Name(), -- 438
			sender = ply, -- 439
			name_color = name_color, -- 440
			lang = lang, -- 441
			text = text -- 442
		}, valid) -- 443
	end -- 422
end -- 421
local Yell -- 446
do -- 446
	local _class_0 -- 446
	local _parent_0 = Say -- 446
	local _base_0 = { -- 446
		name = "Yell", -- 448
		desc = "Yell something at the top of your lungs.", -- 449
		typing = "Yelling...", -- 450
		tense = "shouted", -- 452
		commands = { -- 452
			"yell", -- 452
			"y" -- 452
		}, -- 454
		range = 800, -- 455
		range_muffled = 400, -- 457
		color = Color(255, 50, 50), -- 458
		color_lang = Color(255, 167, 73), -- 460
		Process = function(self, ply, text) -- 460
			text = _class_0.__parent.__base.Process(self, ply, text) -- 461
			if ply:HasOddity(ODDITY_SKUMBORN) then -- 463
				return "<wiggle=2>" .. tostring(text) .. "</wiggle>" -- 463
			end -- 463
			text = string.upper(text) -- 464
			local punc = string.sub(text, string.len(text)) -- 465
			if "." == punc then -- 467
				text = tostring(string.sub(text, 1, -2)) .. "!" -- 468
			elseif "?" == punc then -- 469
				text = text .. "!" -- 470
			else -- 472
				text = text .. "!" -- 472
			end -- 472
			return "<wiggle=2>" .. tostring(text) .. "</wiggle>" -- 473
		end -- 446
	} -- 446
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 473
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 446
			_base_0[_key_0] = _val_0 -- 446
		end -- 446
	end -- 473
	if _base_0.__index == nil then -- 446
		_base_0.__index = _base_0 -- 446
	end -- 473
	setmetatable(_base_0, _parent_0.__base) -- 446
	_class_0 = setmetatable({ -- 446
		__init = function(self, ...) -- 446
			return _class_0.__parent.__init(self, ...) -- 446
		end, -- 446
		__base = _base_0, -- 446
		__name = "Yell", -- 446
		__parent = _parent_0 -- 446
	}, { -- 446
		__index = function(cls, name) -- 446
			local val = rawget(_base_0, name) -- 446
			if val == nil then -- 446
				local parent = rawget(cls, "__parent") -- 446
				if parent then -- 446
					return parent[name] -- 446
				end -- 446
			else -- 446
				return val -- 446
			end -- 446
		end, -- 446
		__call = function(cls, ...) -- 446
			local _self_0 = setmetatable({ }, _base_0) -- 446
			cls.__init(_self_0, ...) -- 446
			return _self_0 -- 446
		end -- 446
	}) -- 446
	_base_0.__class = _class_0 -- 446
	if _parent_0.__inherited then -- 446
		_parent_0.__inherited(_parent_0, _class_0) -- 446
	end -- 446
	Yell = _class_0 -- 446
end -- 473
local Whisper -- 475
do -- 475
	local _class_0 -- 475
	local _parent_0 = Say -- 475
	local _base_0 = { -- 475
		name = "Whisper", -- 477
		desc = "Quietly transmit your secrets to your close ones.", -- 478
		typing = "Whispering...", -- 479
		tense = "whispered", -- 481
		silent = true, -- 483
		font = "Spleen_Chat_Small", -- 485
		commands = { -- 485
			"whisper", -- 485
			"w" -- 485
		}, -- 487
		range = 150, -- 488
		range_muffled = 0, -- 490
		color = Color(151, 151, 151), -- 491
		color_lang = Color(255, 167, 73) -- 475
	} -- 475
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 491
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 475
			_base_0[_key_0] = _val_0 -- 475
		end -- 475
	end -- 491
	if _base_0.__index == nil then -- 475
		_base_0.__index = _base_0 -- 475
	end -- 491
	setmetatable(_base_0, _parent_0.__base) -- 475
	_class_0 = setmetatable({ -- 475
		__init = function(self, ...) -- 475
			return _class_0.__parent.__init(self, ...) -- 475
		end, -- 475
		__base = _base_0, -- 475
		__name = "Whisper", -- 475
		__parent = _parent_0 -- 475
	}, { -- 475
		__index = function(cls, name) -- 475
			local val = rawget(_base_0, name) -- 475
			if val == nil then -- 475
				local parent = rawget(cls, "__parent") -- 475
				if parent then -- 475
					return parent[name] -- 475
				end -- 475
			else -- 475
				return val -- 475
			end -- 475
		end, -- 475
		__call = function(cls, ...) -- 475
			local _self_0 = setmetatable({ }, _base_0) -- 475
			cls.__init(_self_0, ...) -- 475
			return _self_0 -- 475
		end -- 475
	}) -- 475
	_base_0.__class = _class_0 -- 475
	if _parent_0.__inherited then -- 475
		_parent_0.__inherited(_parent_0, _class_0) -- 475
	end -- 475
	Whisper = _class_0 -- 475
end -- 491
local Radio -- 493
do -- 493
	local _class_0 -- 493
	local _parent_0 = Say -- 493
	local _base_0 = { -- 493
		name = "Radio", -- 495
		desc = "Call your squad.", -- 496
		typing = "Chattering...", -- 497
		tense = "called", -- 499
		silent = true, -- 501
		font = "Spleen_Chat_Small", -- 503
		commands = { -- 503
			"radio", -- 503
			"r" -- 503
		}, -- 505
		tabs = TAB_RADIO, -- 506
		log_category = "radio", -- 508
		range = 1500, -- 509
		range_muffled = 0, -- 511
		color = Color(151, 151, 151), -- 512
		color_lang = Color(255, 167, 73) -- 493
	} -- 493
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 512
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 493
			_base_0[_key_0] = _val_0 -- 493
		end -- 493
	end -- 512
	if _base_0.__index == nil then -- 493
		_base_0.__index = _base_0 -- 493
	end -- 512
	setmetatable(_base_0, _parent_0.__base) -- 493
	_class_0 = setmetatable({ -- 493
		__init = function(self, ...) -- 493
			return _class_0.__parent.__init(self, ...) -- 493
		end, -- 493
		__base = _base_0, -- 493
		__name = "Radio", -- 493
		__parent = _parent_0 -- 493
	}, { -- 493
		__index = function(cls, name) -- 493
			local val = rawget(_base_0, name) -- 493
			if val == nil then -- 493
				local parent = rawget(cls, "__parent") -- 493
				if parent then -- 493
					return parent[name] -- 493
				end -- 493
			else -- 493
				return val -- 493
			end -- 493
		end, -- 493
		__call = function(cls, ...) -- 493
			local _self_0 = setmetatable({ }, _base_0) -- 493
			cls.__init(_self_0, ...) -- 493
			return _self_0 -- 493
		end -- 493
	}) -- 493
	_base_0.__class = _class_0 -- 493
	if _parent_0.__inherited then -- 493
		_parent_0.__inherited(_parent_0, _class_0) -- 493
	end -- 493
	Radio = _class_0 -- 493
end -- 512
if SERVER then -- 514
	Radio.Parse = function(self, ply, lang, cmd, text) -- 515
		local my_category = ply:getJobTable().category -- 516
		local valid = { } -- 517
		for _, target in pairs(player.GetAll()) do -- 518
			local _continue_0 = false -- 519
			repeat -- 519
				if not (target:getJobTable().category == my_category) then -- 519
					_continue_0 = true -- 519
					break -- 519
				end -- 519
				valid[#valid + 1] = target -- 520
				_continue_0 = true -- 519
			until true -- 520
			if not _continue_0 then -- 520
				break -- 520
			end -- 520
		end -- 520
		local name_color = ply:getJobTable().color -- 522
		text = self:Process(ply, text) -- 523
		return Chat.Send(self.name, { -- 525
			name = ply:Name(), -- 525
			name_color = name_color, -- 526
			lang = lang, -- 527
			text = text -- 528
		}, valid) -- 529
	end -- 515
end -- 514
local XOMBOKOM -- 531
do -- 531
	local _class_0 -- 531
	local _parent_0 = SOUND -- 531
	local _base_0 = { -- 531
		level = SNDLVL_NONE, -- 533
		sound = (function() -- 533
			local _accum_0 = { } -- 533
			local _len_0 = 1 -- 533
			for i = 1, 7 do -- 533
				_accum_0[_len_0] = "kidneydagger/broadcast" .. tostring(i) .. ".wav" -- 533
				_len_0 = _len_0 + 1 -- 533
			end -- 533
			return _accum_0 -- 533
		end)() -- 531
	} -- 531
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 533
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 531
			_base_0[_key_0] = _val_0 -- 531
		end -- 531
	end -- 533
	if _base_0.__index == nil then -- 531
		_base_0.__index = _base_0 -- 531
	end -- 533
	setmetatable(_base_0, _parent_0.__base) -- 531
	_class_0 = setmetatable({ -- 531
		__init = function(self, ...) -- 531
			return _class_0.__parent.__init(self, ...) -- 531
		end, -- 531
		__base = _base_0, -- 531
		__name = "XOMBOKOM", -- 531
		__parent = _parent_0 -- 531
	}, { -- 531
		__index = function(cls, name) -- 531
			local val = rawget(_base_0, name) -- 531
			if val == nil then -- 531
				local parent = rawget(cls, "__parent") -- 531
				if parent then -- 531
					return parent[name] -- 531
				end -- 531
			else -- 531
				return val -- 531
			end -- 531
		end, -- 531
		__call = function(cls, ...) -- 531
			local _self_0 = setmetatable({ }, _base_0) -- 531
			cls.__init(_self_0, ...) -- 531
			return _self_0 -- 531
		end -- 531
	}) -- 531
	_base_0.__class = _class_0 -- 531
	if _parent_0.__inherited then -- 531
		_parent_0.__inherited(_parent_0, _class_0) -- 531
	end -- 531
	XOMBOKOM = _class_0 -- 531
end -- 533
local ADVERTKOM -- 535
do -- 535
	local _class_0 -- 535
	local _parent_0 = SOUND -- 535
	local _base_0 = { -- 535
		level = SNDLVL_NONE, -- 537
		sound = (function() -- 537
			local _accum_0 = { } -- 537
			local _len_0 = 1 -- 537
			for i = 1, 5 do -- 537
				_accum_0[_len_0] = "cannery/xombocom/advertkom" .. tostring(i) .. ".ogg" -- 537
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
		__name = "ADVERTKOM", -- 535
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
	ADVERTKOM = _class_0 -- 535
end -- 537
local DEUS -- 539
do -- 539
	local _class_0 -- 539
	local _parent_0 = SOUND -- 539
	local _base_0 = { -- 539
		level = SNDLVL_NONE, -- 541
		sound = (function() -- 541
			local _accum_0 = { } -- 541
			local _len_0 = 1 -- 541
			for i = 1, 2 do -- 541
				_accum_0[_len_0] = "changes" .. tostring(i) .. ".ogg" -- 541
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
		__name = "DEUS", -- 539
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
	DEUS = _class_0 -- 539
end -- 541
local Advertcast -- 543
do -- 543
	local _class_0 -- 543
	local _parent_0 = CHAT_CMD_IC -- 543
	local _base_0 = { -- 543
		name = "ADVERTKOM", -- 545
		color = Color(210, 100, 0), -- 546
		font = "Spleen_Chat", -- 547
		cost = 50, -- 549
		Handle = function(self, ply, lang, cmd, text) -- 549
			if not (ply:Team() == TEAM_URCHIN) then -- 550
				ply:Notify("<c=200,0,0>This power is NOT FOR YOU.") -- 551
				return -- 552
			end -- 550
			if (ply:getDarkRPVar("money") or 0) < self.cost then -- 553
				ply:Notify("<c=200,0,0>Advertising costs " .. tostring(self.cost) .. ". You're poor.") -- 554
				return -- 555
			end -- 553
			return _class_0.__parent.__base.Handle(self, ply, lang, cmd, text) -- 556
		end, -- 558
		Process = function(self, ply, text) -- 558
			return Chat.Autopretty(ply, text:upper()) -- 558
		end -- 543
	} -- 543
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 558
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 543
			_base_0[_key_0] = _val_0 -- 543
		end -- 543
	end -- 558
	if _base_0.__index == nil then -- 543
		_base_0.__index = _base_0 -- 543
	end -- 558
	setmetatable(_base_0, _parent_0.__base) -- 543
	_class_0 = setmetatable({ -- 543
		__init = function(self, ...) -- 543
			return _class_0.__parent.__init(self, ...) -- 543
		end, -- 543
		__base = _base_0, -- 543
		__name = "Advertcast", -- 543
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
	Advertcast = _class_0 -- 543
end -- 558
local Xombocast -- 560
do -- 560
	local _class_0 -- 560
	local _parent_0 = CHAT_CMD_IC -- 560
	local _base_0 = { -- 560
		name = "XOMBOKOM", -- 562
		color = Color(210, 0, 0), -- 563
		font = "Spleen_Chat", -- 565
		Handle = function(self, ply, lang, cmd, text) -- 565
			if not (ply:Team() == TEAM_WARDEN) then -- 566
				ply:Notify("<c=200,0,0>This power is NOT FOR YOU.") -- 567
				return -- 568
			end -- 566
			return _class_0.__parent.__base.Handle(self, ply, lang, cmd, text) -- 569
		end, -- 571
		Process = function(self, ply, text) -- 571
			return Chat.Autopretty(ply, text:upper()) -- 571
		end -- 560
	} -- 560
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 571
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 560
			_base_0[_key_0] = _val_0 -- 560
		end -- 560
	end -- 571
	if _base_0.__index == nil then -- 560
		_base_0.__index = _base_0 -- 560
	end -- 571
	setmetatable(_base_0, _parent_0.__base) -- 560
	_class_0 = setmetatable({ -- 560
		__init = function(self, ...) -- 560
			return _class_0.__parent.__init(self, ...) -- 560
		end, -- 560
		__base = _base_0, -- 560
		__name = "Xombocast", -- 560
		__parent = _parent_0 -- 560
	}, { -- 560
		__index = function(cls, name) -- 560
			local val = rawget(_base_0, name) -- 560
			if val == nil then -- 560
				local parent = rawget(cls, "__parent") -- 560
				if parent then -- 560
					return parent[name] -- 560
				end -- 560
			else -- 560
				return val -- 560
			end -- 560
		end, -- 560
		__call = function(cls, ...) -- 560
			local _self_0 = setmetatable({ }, _base_0) -- 560
			cls.__init(_self_0, ...) -- 560
			return _self_0 -- 560
		end -- 560
	}) -- 560
	_base_0.__class = _class_0 -- 560
	if _parent_0.__inherited then -- 560
		_parent_0.__inherited(_parent_0, _class_0) -- 560
	end -- 560
	Xombocast = _class_0 -- 560
end -- 571
local Broadcast -- 573
do -- 573
	local _class_0 -- 573
	local _parent_0 = CHAT_CMD_IC -- 573
	local _base_0 = { -- 573
		name = "Broadcast", -- 575
		desc = "Make them all listen.", -- 576
		typing = "Decreeing...", -- 578
		commands = { -- 578
			"broadcast", -- 578
			"ad" -- 578
		}, -- 580
		color = Color(200, 0, 0), -- 582
		font = "Spleen_Chat", -- 584
		Handle = function(self, ply, lang, cmd, text) -- 584
			local _exp_0 = ply:Team() -- 585
			if TEAM_URCHIN == _exp_0 then -- 586
				return Advertcast:Handle(ply, lang, cmd, text) -- 587
			elseif TEAM_WARDEN == _exp_0 then -- 588
				return Xombocast:Handle(ply, lang, cmd, text) -- 589
			end -- 589
		end -- 573
	} -- 573
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 589
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 573
			_base_0[_key_0] = _val_0 -- 573
		end -- 573
	end -- 589
	if _base_0.__index == nil then -- 573
		_base_0.__index = _base_0 -- 573
	end -- 589
	setmetatable(_base_0, _parent_0.__base) -- 573
	_class_0 = setmetatable({ -- 573
		__init = function(self, ...) -- 573
			return _class_0.__parent.__init(self, ...) -- 573
		end, -- 573
		__base = _base_0, -- 573
		__name = "Broadcast", -- 573
		__parent = _parent_0 -- 573
	}, { -- 573
		__index = function(cls, name) -- 573
			local val = rawget(_base_0, name) -- 573
			if val == nil then -- 573
				local parent = rawget(cls, "__parent") -- 573
				if parent then -- 573
					return parent[name] -- 573
				end -- 573
			else -- 573
				return val -- 573
			end -- 573
		end, -- 573
		__call = function(cls, ...) -- 573
			local _self_0 = setmetatable({ }, _base_0) -- 573
			cls.__init(_self_0, ...) -- 573
			return _self_0 -- 573
		end -- 573
	}) -- 573
	_base_0.__class = _class_0 -- 573
	if _parent_0.__inherited then -- 573
		_parent_0.__inherited(_parent_0, _class_0) -- 573
	end -- 573
	Broadcast = _class_0 -- 573
end -- 589
local Godcast -- 591
do -- 591
	local _class_0 -- 591
	local _parent_0 = CHAT_CMD_IC -- 591
	local _base_0 = { -- 591
		name = "Godcast", -- 593
		desc = "Make them all listen.", -- 594
		typing = "Decreeing...", -- 596
		commands = { -- 596
			"godcast", -- 596
			"god" -- 596
		}, -- 598
		color = Color(0, 0, 0), -- 600
		font = "Spleen_Chat", -- 602
		Process = function(self, ply, text) -- 602
			return Chat.Autopretty(ply, text:upper()) -- 602
		end, -- 604
		Handle = function(self, ply, lang, cmd, text) -- 604
			if not ply:IsSuperAdmin() then -- 605
				ply:Notify("<c=200,0,0>This power is NOT FOR YOU.") -- 606
				return -- 607
			end -- 605
			return _class_0.__parent.__base.Handle(self, ply, lang, cmd, text) -- 608
		end -- 591
	} -- 591
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 608
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 591
			_base_0[_key_0] = _val_0 -- 591
		end -- 591
	end -- 608
	if _base_0.__index == nil then -- 591
		_base_0.__index = _base_0 -- 591
	end -- 608
	setmetatable(_base_0, _parent_0.__base) -- 591
	_class_0 = setmetatable({ -- 591
		__init = function(self, ...) -- 591
			return _class_0.__parent.__init(self, ...) -- 591
		end, -- 591
		__base = _base_0, -- 591
		__name = "Godcast", -- 591
		__parent = _parent_0 -- 591
	}, { -- 591
		__index = function(cls, name) -- 591
			local val = rawget(_base_0, name) -- 591
			if val == nil then -- 591
				local parent = rawget(cls, "__parent") -- 591
				if parent then -- 591
					return parent[name] -- 591
				end -- 591
			else -- 591
				return val -- 591
			end -- 591
		end, -- 591
		__call = function(cls, ...) -- 591
			local _self_0 = setmetatable({ }, _base_0) -- 591
			cls.__init(_self_0, ...) -- 591
			return _self_0 -- 591
		end -- 591
	}) -- 591
	_base_0.__class = _class_0 -- 591
	if _parent_0.__inherited then -- 591
		_parent_0.__inherited(_parent_0, _class_0) -- 591
	end -- 591
	Godcast = _class_0 -- 591
end -- 608
if CLIENT then -- 610
	Xombocast.OnReceive = function(self, data) -- 611
		return "<font=" .. tostring(self.font) .. "><c=" .. tostring(self.color) .. ">[XOMBOKOM] <wiggle>" .. tostring(data.text) -- 611
	end -- 611
	Godcast.OnReceive = function(self, data) -- 612
		return "<font=" .. tostring(self.font) .. "><c=" .. tostring(self.color) .. ">[ORACLEKOM] <wiggle>" .. tostring(data.text) -- 612
	end -- 612
	Advertcast.OnReceive = function(self, data) -- 613
		return "<font=" .. tostring(self.font) .. "><c=" .. tostring(self.color) .. ">[AD] <wiggle>" .. tostring(data.text) -- 613
	end -- 613
end -- 610
if SERVER then -- 614
	Xombocast.Parse = function(self, ply, lang, cmd, text) -- 615
		text = self:Process(ply, text) -- 616
		ply:EmitSound("XOMBOKOM") -- 617
		return { -- 618
			text = text -- 618
		} -- 618
	end -- 615
	Advertcast.Parse = function(self, ply, lang, cmd, text) -- 620
		text = self:Process(ply, text) -- 621
		ply:AddMoney(-self.cost, "Advertisement") -- 622
		ply:EmitSound("ADVERTKOM") -- 623
		return { -- 624
			text = text -- 624
		} -- 624
	end -- 620
	Godcast.Parse = function(self, ply, lang, cmd, text) -- 626
		text = self:Process(ply, text) -- 627
		ply:EmitSound("DEUS") -- 628
		ply:AddDespair(5) -- 629
		net.Start("evilrp_frighten") -- 630
		net.Send(ply) -- 631
		ply:Notify("<c=200,0,0> " .. tostring(text) .. ".") -- 632
		return { -- 633
			text = text -- 633
		} -- 633
	end -- 626
end -- 614
local OOC -- 636
do -- 636
	local _class_0 -- 636
	local _parent_0 = CHAT_CMD -- 636
	local _base_0 = { -- 636
		name = "OOC", -- 638
		desc = "Global out-of-character chat.", -- 639
		typing = "Typing...", -- 641
		commands = { -- 641
			"ooc" -- 641
		}, -- 642
		aliases = { -- 642
			"//" -- 642
		}, -- 644
		tabs = TAB_OOC, -- 645
		log_category = "ooc", -- 647
		color = Color(200, 0, 0), -- 649
		font = "Spleen_Chat_Small" -- 636
	} -- 636
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 649
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 636
			_base_0[_key_0] = _val_0 -- 636
		end -- 636
	end -- 649
	if _base_0.__index == nil then -- 636
		_base_0.__index = _base_0 -- 636
	end -- 649
	setmetatable(_base_0, _parent_0.__base) -- 636
	_class_0 = setmetatable({ -- 636
		__init = function(self, ...) -- 636
			return _class_0.__parent.__init(self, ...) -- 636
		end, -- 636
		__base = _base_0, -- 636
		__name = "OOC", -- 636
		__parent = _parent_0 -- 636
	}, { -- 636
		__index = function(cls, name) -- 636
			local val = rawget(_base_0, name) -- 636
			if val == nil then -- 636
				local parent = rawget(cls, "__parent") -- 636
				if parent then -- 636
					return parent[name] -- 636
				end -- 636
			else -- 636
				return val -- 636
			end -- 636
		end, -- 636
		__call = function(cls, ...) -- 636
			local _self_0 = setmetatable({ }, _base_0) -- 636
			cls.__init(_self_0, ...) -- 636
			return _self_0 -- 636
		end -- 636
	}) -- 636
	_base_0.__class = _class_0 -- 636
	if _parent_0.__inherited then -- 636
		_parent_0.__inherited(_parent_0, _class_0) -- 636
	end -- 636
	OOC = _class_0 -- 636
end -- 649
if CLIENT then -- 651
	OOC.OnReceive = function(self, data) -- 652
		local prefix -- 653
		if data.rainbow_name then -- 654
			prefix = "<font=" .. tostring(self.font) .. "><c=" .. tostring(self.color) .. ">[OOC]</c> <rgb=1,13,30>" .. tostring(data.name) .. "</rgb>" -- 655
		else -- 657
			prefix = "<font=" .. tostring(self.font) .. "><c=" .. tostring(self.color) .. ">[OOC]</c> <c=" .. tostring(data.color) .. ">" .. tostring(data.name) .. "</c>" -- 657
		end -- 654
		return tostring(prefix) .. ": " .. tostring(data.text) -- 658
	end -- 652
end -- 651
if SERVER then -- 659
	OOC.Parse = function(self, ply, lang, cmd, text) -- 662
		local sid = ply:SteamID() -- 663
		local r = util.SharedRandom(sid, 0, 255, 1) -- 664
		local g = util.SharedRandom(sid, 0, 255, 2) -- 665
		local b = util.SharedRandom(sid, 0, 255, 3) -- 666
		local color = Color(r, g, b) -- 667
		local rainbow_name = ply:HasDonation("rainbow") and (ply:GetInfoNum("lfr_rainbow_username", 1) == 1) -- 668
		return { -- 669
			name = ply:SteamName(), -- 669
			color = color, -- 669
			text = text, -- 669
			rainbow_name = rainbow_name -- 669
		} -- 669
	end -- 662
end -- 659
local LOOC -- 672
do -- 672
	local _class_0 -- 672
	local _parent_0 = CHAT_CMD -- 672
	local _base_0 = { -- 672
		name = "Local OOC", -- 674
		desc = "Local out-of-character chat.", -- 675
		typing = "Typing...", -- 677
		commands = { -- 677
			"looc" -- 677
		}, -- 678
		aliases = { -- 678
			"[[", -- 678
			".//" -- 678
		}, -- 680
		range = 400, -- 682
		tabs = TABS_LOOC, -- 683
		log_category = "ooc", -- 685
		color = Color(138, 185, 209), -- 687
		font = "Spleen_Chat_Small" -- 672
	} -- 672
	for _key_0, _val_0 in pairs(_parent_0.__base) do -- 687
		if _base_0[_key_0] == nil and _key_0:match("^__") and not (_key_0 == "__index" and _val_0 == _parent_0.__base) then -- 672
			_base_0[_key_0] = _val_0 -- 672
		end -- 672
	end -- 687
	if _base_0.__index == nil then -- 672
		_base_0.__index = _base_0 -- 672
	end -- 687
	setmetatable(_base_0, _parent_0.__base) -- 672
	_class_0 = setmetatable({ -- 672
		__init = function(self, ...) -- 672
			return _class_0.__parent.__init(self, ...) -- 672
		end, -- 672
		__base = _base_0, -- 672
		__name = "LOOC", -- 672
		__parent = _parent_0 -- 672
	}, { -- 672
		__index = function(cls, name) -- 672
			local val = rawget(_base_0, name) -- 672
			if val == nil then -- 672
				local parent = rawget(cls, "__parent") -- 672
				if parent then -- 672
					return parent[name] -- 672
				end -- 672
			else -- 672
				return val -- 672
			end -- 672
		end, -- 672
		__call = function(cls, ...) -- 672
			local _self_0 = setmetatable({ }, _base_0) -- 672
			cls.__init(_self_0, ...) -- 672
			return _self_0 -- 672
		end -- 672
	}) -- 672
	_base_0.__class = _class_0 -- 672
	if _parent_0.__inherited then -- 672
		_parent_0.__inherited(_parent_0, _class_0) -- 672
	end -- 672
	LOOC = _class_0 -- 672
end -- 687
if CLIENT then -- 689
	LOOC.OnReceive = function(self, data) -- 690
		return "<font=" .. tostring(self.font) .. "><c=" .. tostring(self.color) .. ">[OOC-LOCAL]</c> <c=" .. tostring(data.color) .. ">" .. tostring(data.name) .. "</c>: " .. tostring(data.text) -- 690
	end -- 690
end -- 689
if SERVER then -- 691
	LOOC.Parse = function(self, ply, lang, cmd, text) -- 692
		return { -- 692
			name = ply:Name(), -- 692
			color = team.GetColor(ply:Team()), -- 692
			text = text -- 692
		} -- 692
	end -- 692
end -- 691
