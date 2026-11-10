-- [yue]: darkrp_modules\recycling\sv_map.yue
EVIL_RECYCLING_POSITIONS = { -- 2
	["rp_kommission"] = { -- 3
		{ -- 3
			pos = Vector(-2533, 1191, 90), -- 3
			ang = Angle(0, 0, 0), -- 4
			cls = "dropbox/plastic" -- 5
		}, -- 3
		{ -- 6
			pos = Vector(-2533, 1058, 90), -- 6
			ang = Angle(0, 0, 0), -- 7
			cls = "dropbox/glass" -- 8
		}, -- 6
		{ -- 9
			pos = Vector(-2533, 937, 90), -- 9
			ang = Angle(0, 0, 0), -- 10
			cls = "dropbox/tech" -- 11
		}, -- 9
		{ -- 12
			pos = Vector(-1151, 1342, 739), -- 12
			ang = Angle(0, 0, 0), -- 13
			cls = "dropper/bin" -- 14
		} -- 12
	} -- 2
} -- 1
local is_recycling_ent -- 17
is_recycling_ent = function(e) -- 17
	local cls = e:GetClass() -- 18
	return cls:sub(1, 8) == "dropbox/" or cls == "dropper" or cls:sub(1, 8) == "dropper/" -- 19
end -- 17
local create_recycling -- 21
create_recycling = function() -- 21
	local _list_0 = ents.GetAll() -- 22
	for _index_0 = 1, #_list_0 do -- 22
		local e = _list_0[_index_0] -- 22
		if IsValid(e) and is_recycling_ent(e) then -- 23
			e:Remove() -- 23
		end -- 23
	end -- 23
	local positions = EVIL_RECYCLING_POSITIONS[game.GetMap()] -- 24
	if not positions then -- 25
		return -- 25
	end -- 25
	for _index_0 = 1, #positions do -- 26
		local v = positions[_index_0] -- 26
		local _continue_0 = false -- 27
		repeat -- 27
			local sp = ents.Create(v.cls) -- 27
			if not IsValid(sp) then -- 28
				MsgC(Color(200, 0, 0), "recycling: couldn't create '" .. tostring(v.cls) .. "'.\n") -- 29
				_continue_0 = true -- 30
				break -- 30
			end -- 28
			do -- 31
				sp:SetPos(v.pos) -- 32
				sp:SetAngles(v.ang) -- 33
				sp:Spawn() -- 34
				sp:Activate() -- 35
				local phys = sp:GetPhysicsObject() -- 36
				if IsValid(phys) then -- 37
					phys:EnableMotion(false) -- 37
				end -- 37
			end -- 31
			MsgC(Color(0, 200, 0), tostring(sp) .. " spawned.\n") -- 38
			_continue_0 = true -- 27
		until true -- 38
		if not _continue_0 then -- 38
			break -- 38
		end -- 38
	end -- 38
	return -- 39
end -- 21
hook.Add("InitPostEntity", "evilrp_create_recycling", function() -- 41
	EVIL_RECYCLING_READY = true -- 42
	return create_recycling() -- 43
end) -- 41
hook.Add("PostCleanupMap", "evilrp_create_recycling", create_recycling) -- 44
if EVIL_RECYCLING_READY then -- 46
	return create_recycling() -- 46
end -- 46
