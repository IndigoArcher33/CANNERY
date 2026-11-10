--[[ take this stuff ]]--

-- TODO: Yuescript rewrite. This is a mess; no offense to SweptThrone.

local EMPTY_KEY = Material( "gui/key.png" )

-- SRC: https://gist.github.com/theawesomecoder61/d2c3a3d42bbce809ca446a85b4dda754

function draw.Arc(cx,cy,radius,thickness,startang,endang,roughness,color)
   surface.SetDrawColor(color)
   surface.DrawArc(surface.PrecacheArc(cx,cy,radius,thickness,startang,endang,roughness))
end

function surface.PrecacheArc(cx,cy,radius,thickness,startang,endang,roughness)
   local triarc = {}
   -- local deg2rad = math.pi / 180
   
   -- Define step
   local roughness = math.max(roughness or 1, 1)
   local step = roughness
   
   -- Correct start/end ang
   local startang,endang = startang or 0, endang or 0
   
   if startang > endang then
      step = math.abs(step) * -1
   end
   
   -- Create the inner circle's points.
   local inner = {}
   local r = radius - thickness
   for deg=startang, endang, step do
      local rad = math.rad(deg)
      -- local rad = deg2rad * deg
      local ox, oy = cx+(math.cos(rad)*r), cy+(-math.sin(rad)*r)
      table.insert(inner, {
		      x=ox,
		      y=oy,
		      u=(ox-cx)/radius + .5,
		      v=(oy-cy)/radius + .5,
      })
   end	
   
   -- Create the outer circle's points.
   local outer = {}
   for deg=startang, endang, step do
      local rad = math.rad(deg)
      -- local rad = deg2rad * deg
      local ox, oy = cx+(math.cos(rad)*radius), cy+(-math.sin(rad)*radius)
      table.insert(outer, {
		      x=ox,
		      y=oy,
		      u=(ox-cx)/radius + .5,
		      v=(oy-cy)/radius + .5,
      })
   end	
   
   -- script was 
   for i=1,#inner-1 do
      table.insert(triarc, {outer[i], inner[i], inner[i+1]})
      table.insert(triarc, {outer[i+1], outer[i], inner[i+1]})
   end
   
   -- Return a table of triangles to draw.
   return triarc
end

function surface.DrawArc(arc) --Draw a premade arc.
   for k,v in ipairs(arc) do
      surface.DrawPoly(v)
   end
end

hook.Add( "HUDPaint", "DrawUsablePrompt", function()
	     local useable = LocalPlayer():GetUseEntity()

	     if useable.IsProgressUsable and useable:IsProgressUsable() then
		if useable:GetDrawProgress() and useable:GetUser() == LocalPlayer() and LocalPlayer():KeyDown( IN_USE ) and CurTime() < useable:GetEndTime() then
		   local rgb = HSVToColor((CurTime() * 13) % 360, 1, 1) -- 32
		   surface.SetDrawColor( rgb.r, rgb.g, rgb.b )
		   draw.NoTexture()

		   surface.DrawLine( ScrW() / 2, ScrH() / 2 - 32, ScrW() / 2, ScrH() / 2 - 23 ) -- without this, the top of the ring looks jittery and dumb.  why?  who knows

		   draw.Arc( ScrW() / 2, ScrH() / 2, 32, 10, -( ( ( 1 - math.abs( ( useable:GetEndTime() - CurTime() ) / useable.TimeToUse ) ) * 360 ) - 90 ), 90, 3, rgb )
		end

		-- if useable:GetDrawKeyPrompt() then
		--    surface.SetDrawColor( 255, 255, 255, 255 )
		--    surface.SetMaterial( EMPTY_KEY )
		--    surface.DrawTexturedRect( ScrW() / 2 - 16, ScrH() / 2 - 16, 32, 32 )

		--    surface.SetFont( "CloseCaption_Bold" )
		--    surface.SetTextColor( 0, 0, 0 )
		--    surface.SetTextPos( ScrW() / 2 - 8, ScrH() / 2 - 14 )
		--    surface.DrawText( "E" )
		-- end

		if useable.GetUseText and useable:GetUseText() ~= "" then
		   local key = input.LookupBinding( "+use", false )
		   if key then key = key:upper() end

		   local txt = "Hold " .. ( key or "USE" ) .. " to " .. useable:GetUseText()

		   surface.SetFont( "ChatFont" )
		   surface.SetTextColor( 255, 255, 255 )
		   surface.SetTextPos( ScrW() / 2 - surface.GetTextSize( txt ) / 2, ScrH() * 0.6 )
		   surface.DrawText( txt )
		end
	     end
end )
