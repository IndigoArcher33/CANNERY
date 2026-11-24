-- [yue]: darkrp_modules\introduce\cl_introduce.yue
EVILRP_INTRODUCE_CACHE = EVILRP_INTRODUCE_CACHE or { } -- 7
EVILRP_INTRODUCE_UNKNOWN_NAME = EVILRP_INTRODUCE_UNKNOWN_NAME or "Stranger" -- 9
EVILRP_INTRODUCE_OVERWRITE_NAME = false -- 12
local plymeta = FindMetaTable("Player") -- 14
local sql_check -- 16
sql_check = function(res) -- 16
	if res == false then -- 17
		ErrorNoHaltWithStack(sql.LastError()) -- 18
		return false -- 19
	end -- 17
	return true -- 20
end -- 16
sql_check(sql.Query("CREATE TABLE IF NOT EXISTS evilrp_introduce(steamid TEXT UNIQUE, metDate TEXT)")) -- 22
EvilRPIntroduceKnows = function(ply) -- 24
	if ply == LocalPlayer() then -- 26
		return true -- 26
	end -- 26
	return EVILRP_INTRODUCE_CACHE[ply:SteamID()] == true -- 27
end -- 24
EvilRPIntroduceSave = function(ply) -- 29
	local steamid = ply:SteamID() -- 30
	if EVILRP_INTRODUCE_CACHE[steamid] then -- 31
		return -- 31
	end -- 31
	EVILRP_INTRODUCE_CACHE[steamid] = true -- 32
	sql_check(sql.Query("REPLACE INTO evilrp_introduce(steamid,metDate) VALUES(" .. tostring(sql.SQLStr(steamid)) .. ",datetime('now','localtime'))")) -- 33
	hook.Run("EvilRPIntroduced", ply, LocalPlayer()) -- 34
	return notification.AddLegacy(tostring(ply:Nick()) .. " introduced themself", NOTIFY_GENERIC, 3) -- 35
end -- 29
net.Receive("evilrp_introduce", function() -- 37
	local ply = net.ReadEntity() -- 38
	if not (IsValid(ply) and ply:IsPlayer()) then -- 39
		return -- 39
	end -- 39
	return EvilRPIntroduceSave(ply) -- 40
end) -- 37
hook.Add("InitPostEntity", "evilrp_introduce", function() -- 42
	EVILRP_INTRODUCE_CACHE[LocalPlayer():SteamID()] = true -- 44
	local res = sql.Query("SELECT * FROM evilrp_introduce") -- 45
	if not sql_check(res) then -- 46
		return -- 46
	end -- 46
	if not (res and res[1]) then -- 47
		return -- 47
	end -- 47
	for _index_0 = 1, #res do -- 48
		local row = res[_index_0] -- 48
		EVILRP_INTRODUCE_CACHE[row.steamid] = true -- 49
	end -- 49
	return print("[evilrp_introduce] known players loaded, count:", #res) -- 50
end) -- 42
plymeta.Interactions = function(self, ply) -- 53
	if self == ply or not self:Alive() then -- 54
		return { } -- 54
	end -- 54
	return { -- 56
		{ -- 57
			desc = "Introduce Yourself", -- 57
			func = function() -- 58
				if not IsValid(self) then -- 59
					return -- 59
				end -- 59
				net.Start("evilrp_introduce") -- 60
				net.WriteEntity(self) -- 61
				return net.SendToServer() -- 62
			end -- 58
		} -- 56
	} -- 64
end -- 53
if EVILRP_INTRODUCE_OVERWRITE_NAME then -- 66
	hook.Add("InitPostEntity", "evilrp_introduce_nick_overwrite", function() -- 67
		return timer.Simple(3, function() -- 68
			plymeta.eiOldNick = plymeta.eiOldNick or plymeta.Nick -- 69
			plymeta.Nick = function(self) -- 70
				if not EvilRPIntroduceKnows(self) then -- 71
					return EVILRP_INTRODUCE_UNKNOWN_NAME -- 71
				end -- 71
				return self:eiOldNick() -- 72
			end -- 70
			plymeta.IName = plymeta.Nick -- 73
		end) -- 73
	end) -- 67
else -- 75
	plymeta.IName = function(self) -- 75
		if not EvilRPIntroduceKnows(self) then -- 76
			return EVILRP_INTRODUCE_UNKNOWN_NAME -- 76
		end -- 76
		return self:Nick() -- 77
	end -- 75
end -- 66
return print("[evilrp_introduce] cl loaded") -- 79
