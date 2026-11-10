-- [yue]: darkrp_modules\spawnpoints\sv_map.yue
local create_spawnpoints -- 1
create_spawnpoints = function() -- 1
	local EVIL_SPAWN_POSITIONS = { -- 3
		["rp_kommission"] = { -- 4
			{ -- 4
				pos = Vector(192, 1311, 82), -- 4
				job = TEAM_KONVICT -- 5
			}, -- 4
			{ -- 6
				pos = Vector(-762, 895, 75), -- 6
				job = TEAM_KONVICT -- 7
			}, -- 6
			{ -- 8
				pos = Vector(-78, -1723, 90), -- 8
				job = TEAM_KONVICT -- 9
			}, -- 8
			{ -- 10
				pos = Vector(-1556, -801, 121), -- 10
				job = TEAM_KONVICT -- 11
			}, -- 10
			{ -- 12
				pos = Vector(151, -981, 87), -- 12
				job = TEAM_URCHIN -- 13
			}, -- 12
			{ -- 14
				pos = Vector(181, 642, 41), -- 14
				job = TEAM_URCHIN -- 15
			}, -- 14
			{ -- 16
				pos = Vector(-664, -1839, 87), -- 16
				job = TEAM_SOCIOSEC -- 17
			}, -- 16
			{ -- 18
				pos = Vector(-1730, 521, 56), -- 18
				job = TEAM_SOCIOSEC -- 19
			}, -- 18
			{ -- 20
				pos = Vector(671, -139, 94), -- 20
				job = TEAM_SURGEON -- 21
			}, -- 20
			{ -- 22
				pos = Vector(-10868, 13022, 194), -- 22
				job = TEAM_WARDEN -- 23
			} -- 22
		} -- 3
	} -- 2
	local _list_0 = ents.FindByClass("portal/spawn") -- 25
	for _index_0 = 1, #_list_0 do -- 25
		local portal = _list_0[_index_0] -- 25
		portal:Remove() -- 26
	end -- 26
	MsgC(Color(200, 200, 0), "Preparing to create spawnpoints.\n") -- 27
	local map = game.GetMap() -- 28
	if EVIL_SPAWN_POSITIONS[map] then -- 29
		local _list_1 = EVIL_SPAWN_POSITIONS[map] -- 30
		for _index_0 = 1, #_list_1 do -- 30
			local v = _list_1[_index_0] -- 30
			local sp = ents.Create(v.cls or "portal/spawn") -- 31
			sp:SetPos(v.pos) -- 33
			sp:SetFate(v.job) -- 34
			sp:Spawn() -- 35
			sp:Activate() -- 36
			sp:GetPhysicsObject():EnableMotion(false) -- 37
			MsgC(Color(0, 200, 0), tostring(sp) .. " created for '", Color(200, 200, 200), RPExtraTeams[v.job].name, Color(0, 200, 0), "'.\n") -- 38
		end -- 43
	end -- 29
	return -- 44
end -- 1
return hook.Add("InitPostEntity", "evilrp_create_spawnpoints", create_spawnpoints) -- 46
