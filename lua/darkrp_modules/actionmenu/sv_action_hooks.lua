-- [yue]: darkrp_modules\actionmenu\sv_action_hooks.yue
netstream.Hook("PocketItem", function(ply, item) -- 1
	if item.Pocketable == false then -- 2
		return -- 2
	end -- 2
	local can_pickup, message = hook.Call("canPocket", GAMEMODE, ply, item) -- 3
	if not can_pickup then -- 4
		if message and SERVER then -- 5
			ply:Notify(message) -- 5
		end -- 5
		return -- 6
	end -- 4
	ply:PlaySignal(ACT_GMOD_GESTURE_ITEM_GIVE, true) -- 7
	ply:EmitSound("Pocket_Item") -- 8
	return ply:addPocketItem(item) -- 9
end) -- 1
netstream.Hook("ToggleDoorLock", function(ply, door) -- 13
	if not (IsValid(door) and door:isDoor()) then -- 14
		return -- 14
	end -- 14
	if not door:isKeysOwnedBy(ply) then -- 15
		return -- 15
	end -- 15
	if not (ply:Alive() and ply:EyePos():DistToSqr(door:NearestPoint(ply:EyePos())) <= 120 ^ 2) then -- 16
		return -- 16
	end -- 16
	local locked = door:GetInternalVariable("m_bLocked") -- 17
	if locked then -- 18
		door:keysUnLock() -- 19
	else -- 21
		door:keysLock() -- 21
	end -- 18
	door:SetNWBool("evilrp_locked", not locked) -- 22
	ply:EmitSound("doors/door_latch3.wav") -- 23
	return ply:PlaySignal(ACT_GMOD_GESTURE_ITEM_PLACE, true) -- 24
end) -- 13
hook.Add("onKeysLocked", "evilrp_door_lockstate", function(door) -- 27
	return door:SetNWBool("evilrp_locked", true) -- 27
end) -- 27
return hook.Add("onKeysUnlocked", "evilrp_door_lockstate", function(door) -- 28
	return door:SetNWBool("evilrp_locked", false) -- 28
end) -- 28
