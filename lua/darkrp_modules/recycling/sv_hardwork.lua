-- [yue]: darkrp_modules\recycling\sv_hardwork.yue
local HARDWORK_DEPOSITS = 6 -- 1
local HARDWORK_WINDOW = 45 -- 2
local HARDWORK_GRACE = 20 -- 3
hook.Add("EvilRP_Deposited", "evilrp_hardwork", function(box, what, submitter) -- 5
	if not box.RecyclingPlant then -- 6
		return -- 6
	end -- 6
	if not (IsValid(submitter) and submitter:IsPlayer() and submitter:Alive()) then -- 7
		return -- 7
	end -- 7
	local ct = CurTime() -- 8
	local times -- 9
	do -- 9
		local _accum_0 = { } -- 9
		local _len_0 = 1 -- 9
		local _list_0 = (submitter.evilrp_deposit_times or { }) -- 9
		for _index_0 = 1, #_list_0 do -- 9
			local t = _list_0[_index_0] -- 9
			if ct - t <= HARDWORK_WINDOW then -- 9
				_accum_0[_len_0] = t -- 9
				_len_0 = _len_0 + 1 -- 9
			end -- 9
		end -- 9
		times = _accum_0 -- 9
	end -- 9
	times[#times + 1] = ct -- 10
	submitter.evilrp_deposit_times = times -- 11
	local working = submitter:GetNWFloat("evilrp_working_hard_until", 0) > ct -- 12
	if working or #times >= HARDWORK_DEPOSITS then -- 13
		return submitter:SetNWFloat("evilrp_working_hard_until", ct + HARDWORK_GRACE) -- 14
	end -- 13
end) -- 5
local stop_working -- 17
stop_working = function(ply) -- 17
	ply:SetNWFloat("evilrp_working_hard_until", 0) -- 18
	ply.evilrp_deposit_times = nil -- 19
	return -- 20
end -- 17
hook.Add("PlayerDeath", "evilrp_hardwork", stop_working) -- 22
return hook.Add("OnPlayerChangedTeam", "evilrp_hardwork", stop_working) -- 23
