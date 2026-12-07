-- [yue]: darkrp_modules\workbench\sv_map.yue
local create_sweatshop -- 1
create_sweatshop = function() -- 1
	local EVIL_SWEATSHOP_POSITIONS = { -- 3
		["rp_kommission"] = { -- 4
			{ -- 4
				pos = Vector(812, 1200, 60), -- 4
				ang = Angle(0, 180, 0) -- 5
			}, -- 4
			{ -- 6
				pos = Vector(812, 1100, 60), -- 6
				ang = Angle(0, 180, 0) -- 7
			}, -- 6
			{ -- 8
				pos = Vector(812, 1000, 60), -- 8
				ang = Angle(0, 180, 0) -- 9
			}, -- 8
			{ -- 10
				pos = Vector(660, 1200, 60), -- 10
				ang = Angle(0, 0, 0) -- 11
			}, -- 10
			{ -- 12
				pos = Vector(660, 1100, 60), -- 12
				ang = Angle(0, 0, 0) -- 13
			}, -- 12
			{ -- 14
				pos = Vector(660, 1000, 60), -- 14
				ang = Angle(0, 0, 0) -- 15
			} -- 14
		} -- 3
	} -- 2
	local map = game.GetMap() -- 17
	if EVIL_SWEATSHOP_POSITIONS[map] then -- 18
		local _list_0 = EVIL_SWEATSHOP_POSITIONS[map] -- 19
		for _index_0 = 1, #_list_0 do -- 19
			local v = _list_0[_index_0] -- 19
			local sp = ents.Create("workbench") -- 20
			sp:SetPos(v.pos) -- 22
			sp:SetAngles(v.ang) -- 23
			sp:Spawn() -- 24
			sp:Activate() -- 25
			sp:GetPhysicsObject():EnableMotion(false) -- 26
		end -- 26
	end -- 18
	return -- 27
end -- 1
return hook.Add("InitPostEntity", "evilrp_create_sweatshop", create_sweatshop) -- 29
