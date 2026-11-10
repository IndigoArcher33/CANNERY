-- [yue]: darkrp_modules\mainmenu\sv_mainmenu.yue
if CLIENT then -- 1
	return -- 2
end -- 1
util.AddNetworkString("MainMenu_RequestSpawn") -- 4
hook.Add("PlayerInitialSpawn", "MainMenu_Hold", function(ply) -- 6
	ply.InMainMenu = true -- 7
	return -- 8
end) -- 6
hook.Add("PlayerSpawn", "MainMenu_HoldSpawn", function(ply) -- 10
	if ply.InMainMenu then -- 11
		ply:Spectate(OBS_MODE_ROAMING) -- 12
	end -- 11
	return -- 13
end) -- 10
return net.Receive("MainMenu_RequestSpawn", function(_, ply) -- 15
	if not ply.InMainMenu then -- 16
		return -- 17
	end -- 16
	ply.InMainMenu = false -- 18
	ply:UnSpectate() -- 19
	return ply:Spawn() -- 20
end) -- 20
