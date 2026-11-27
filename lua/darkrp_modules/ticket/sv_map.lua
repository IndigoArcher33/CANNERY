-- [yue]: darkrp_modules\ticket\sv_map.yue
local create_tickets -- 1
create_tickets = function() -- 1
	local EVIL_TICKET_POSITIONS = { -- 3
		["rp_kommission"] = { -- 4
			{ -- 4
				pos = Vector(-656, -71, 65), -- 4
				ang = Angle(0, 180, 0) -- 5
			}, -- 4
			{ -- 6
				pos = Vector(-656, -148, 65), -- 6
				ang = Angle(0, 180, 0) -- 7
			} -- 6
		} -- 3
	} -- 2
	local map = game.GetMap() -- 9
	if EVIL_TICKET_POSITIONS[map] then -- 10
		local _list_0 = EVIL_TICKET_POSITIONS[map] -- 11
		for _index_0 = 1, #_list_0 do -- 11
			local v = _list_0[_index_0] -- 11
			local sp = ents.Create("ticketmachine") -- 12
			sp:SetPos(v.pos) -- 14
			sp:SetAngles(v.ang) -- 15
			sp:Spawn() -- 16
			sp:Activate() -- 17
			sp:GetPhysicsObject():EnableMotion(false) -- 18
		end -- 18
	end -- 10
	return -- 19
end -- 1
return hook.Add("InitPostEntity", "evilrp_create_tickets", create_tickets) -- 21
