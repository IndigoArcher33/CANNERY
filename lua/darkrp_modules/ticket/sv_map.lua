-- [yue]: darkrp_modules\ticket\sv_map.yue
local create_tickets -- 1
create_tickets = function() -- 1
	local EVIL_TICKET_POSITIONS = { -- 3
		["rp_kommission"] = { -- 4
			{ -- 4
				pos = Vector(-647, -115, 120), -- 4
				ang = Angle(0, -180, 0) -- 5
			} -- 4
		} -- 3
	} -- 2
	local map = game.GetMap() -- 7
	if EVIL_TICKET_POSITIONS[map] then -- 8
		local _list_0 = EVIL_TICKET_POSITIONS[map] -- 9
		for _index_0 = 1, #_list_0 do -- 9
			local v = _list_0[_index_0] -- 9
			local sp = ents.Create("ticketmachine") -- 10
			sp:SetPos(v.pos) -- 12
			sp:SetAngles(v.ang) -- 13
			sp:Spawn() -- 14
			sp:Activate() -- 15
			sp:GetPhysicsObject():EnableMotion(false) -- 16
		end -- 16
	end -- 8
	return -- 17
end -- 1
return hook.Add("InitPostEntity", "evilrp_create_tickets", create_tickets) -- 19
