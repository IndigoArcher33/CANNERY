-- [yue]: darkrp_modules\disabling\cl_spawnmenu.yue
return hook.Add("SpawnMenuOpen", "evilrp_superadmin_spawnmenu", function() -- 2
	if not LocalPlayer():IsSuperAdmin() then -- 3
		return false -- 3
	end -- 3
end) -- 3
