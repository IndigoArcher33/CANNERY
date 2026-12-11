-- [yue]: darkrp_modules\crime\sh_player.yue
local meta = FindMetaTable("Player") -- 1
for k, v in pairs({ -- 4
	MakeWanted = function(self, dur, why) -- 4
		if CLIENT then -- 5
			return -- 5
		end -- 5
		local ct = CurTime() -- 6
		self:SetWantedSince(ct) -- 7
		self:SetWantedUntil(ct + dur) -- 8
		Chat.Announce("GENERIC", "<c=230,0,0>" .. tostring(self:Name()) .. " is WANTED for " .. tostring(why) .. "!") -- 9
		local _list_0 = ents.FindByClass("terminal*") -- 10
		for _index_0 = 1, #_list_0 do -- 10
			local term = _list_0[_index_0] -- 10
			local _continue_0 = false -- 11
			repeat -- 11
				if not IsValid(term) then -- 11
					_continue_0 = true -- 11
					break -- 11
				end -- 11
				do -- 12
					local _exp_0 = term:GetOS() -- 12
					if "public" == _exp_0 then -- 13
						net.Start("evilrp_terminal_flicker") -- 14
						net.WriteUInt(term:EntIndex(), 16) -- 15
						net.Broadcast() -- 16
						gterm:Broadcast(term, tostring(self:Name()) .. " IS WANTED FOR " .. tostring(why:upper()) .. ".", GT_COL_ERR) -- 17
					end -- 17
				end -- 17
				_continue_0 = true -- 11
			until true -- 17
			if not _continue_0 then -- 17
				break -- 17
			end -- 17
		end -- 17
		for i = 1, 3 do -- 18
			self:EmitSound("ambient/alarms/manhack_alert_pass1.wav", 0, math.random(60, 80)) -- 18
		end -- 18
	end, -- 4
	Wanted = function(self) -- 19
		local wanted_until = self:WantedUntil() -- 20
		if wanted_until and wanted_until > 0 then -- 21
			return CurTime() <= wanted_until -- 22
		end -- 21
	end, -- 19
	MakeUnwanted = function(self) -- 23
		self:SetWantedSince(0) -- 24
		return self:SetWantedUntil(0) -- 25
	end, -- 23
	SetWantedSince = function(self, since) -- 26
		return self:SetNWFloat("evilrp_wanted_since", since) -- 26
	end, -- 26
	SetWantedUntil = function(self, dur) -- 27
		return self:SetNWFloat("evilrp_wanted_until", dur) -- 27
	end, -- 27
	WantedSince = function(self) -- 28
		return self:GetNWFloat("evilrp_wanted_since", 0) -- 28
	end, -- 28
	WantedUntil = function(self) -- 29
		return self:GetNWFloat("evilrp_wanted_until", 0) -- 29
	end, -- 29
	WantedLength = function(self) -- 30
		return self:WantedUntil() - self:WantedSince() -- 30
	end -- 30
}) do -- 31
	meta[k] = v -- 3
end -- 3
