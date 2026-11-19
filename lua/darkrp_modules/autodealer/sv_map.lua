-- [yue]: darkrp_modules\autodealer\sv_map.yue
local create_autodealers -- 1
create_autodealers = function() -- 1
	local EVIL_AUTODEALER_POSITIONS = { -- 3
		["rp_kommission"] = { -- 4
			{ -- 4
				pos = Vector(3, -172, 99), -- 4
				ang = Angle(0, -180, 0) -- 5
			}, -- 4
			{ -- 6
				pos = Vector(540, -224, 109), -- 6
				ang = Angle(0, 0, 0) -- 7
			}, -- 6
			{ -- 8
				pos = Vector(-468, -215, 107), -- 8
				ang = Angle(0, 180, 0) -- 9
			}, -- 8
			{ -- 10
				pos = Vector(394, -915, 106), -- 10
				ang = Angle(0, -90, 0) -- 11
			}, -- 10
			{ -- 12
				pos = Vector(-676, 597, 66), -- 12
				ang = Angle(0, 90, 0) -- 13
			}, -- 12
			{ -- 14
				pos = Vector(-310, 598, 66), -- 14
				ang = Angle(0, 90, 0) -- 15
			} -- 14
		} -- 3
	} -- 2
	local map = game.GetMap() -- 17
	if EVIL_AUTODEALER_POSITIONS[map] then -- 18
		local _list_0 = EVIL_AUTODEALER_POSITIONS[map] -- 19
		for _index_0 = 1, #_list_0 do -- 19
			local v = _list_0[_index_0] -- 19
			local sp = ents.Create("autodealer") -- 20
			sp:SetPos(v.pos) -- 22
			sp:SetAngles(v.ang) -- 23
			sp:Spawn() -- 24
			sp:Activate() -- 25
			sp:GetPhysicsObject():EnableMotion(false) -- 26
		end -- 26
	end -- 18
	return -- 27
end -- 1
return hook.Add("InitPostEntity", "evilrp_create_autodealers", create_autodealers) -- 29
