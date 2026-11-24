-- [yue]: darkrp_modules\cancounter\sh_cancounter.yue
local CAN_PREFIX = "item/food/can/" -- 1
GAMEMODE.CansStocked = function() -- 3
	return GetGlobalInt("CANS_STOCKED") -- 3
end -- 3
local update_hostname -- 5
update_hostname = function() -- 5
	local cans = GAMEMODE.CansStocked() -- 6
	local noun = cans == 1 and "CAN" or "CANS" -- 7
	return RunConsoleCommand("hostname", tostring(string.english_number(cans):upper()) .. " " .. tostring(noun) .. " STOCKED TODAY") -- 8
end -- 5
local count_can -- 10
count_can = function(item) -- 10
	if not (item:sub(1, #CAN_PREFIX) == CAN_PREFIX) then -- 11
		return -- 11
	end -- 11
	SetGlobalInt("CANS_STOCKED", GAMEMODE.CansStocked() + 1) -- 12
	return update_hostname() -- 13
end -- 10
GAMEMODE.Deaths = function() -- 15
	return GetGlobalInt("DEATH") -- 15
end -- 15
local count_death -- 17
count_death = function(ply) -- 17
	return SetGlobalInt("DEATH", GAMEMODE.Deaths() + 1) -- 18
end -- 17
if SERVER then -- 20
	hook.Add("DoPlayerDeath", "evilrp_death", count_death) -- 21
	hook.Add("EvilRP_StockAdded", "evilrp_cancounter", count_can) -- 22
	return hook.Add("InitPostEntity", "evilrp_cancounter", update_hostname) -- 23
end -- 20
