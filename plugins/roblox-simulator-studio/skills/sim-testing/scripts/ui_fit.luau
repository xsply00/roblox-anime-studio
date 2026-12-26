-- What is wrong with the screen right now: text that does not fit, buttons that are cut off or too small for a thumb.
-- Studio MCP execute_luau, datamodel Client, during a playtest. Open the menu first, and test at phone size.
local THUMB = 24 -- pixels on the emulated phone screen: smaller buttons are hard to hit
local gui = game:GetService("Players").LocalPlayer.PlayerGui
local screen = workspace.CurrentCamera.ViewportSize
local inset = game:GetService("GuiService"):GetGuiInset()
local out, texts, buttons = {}, 0, 0

-- the part of the screen where this thing can be seen, nil when something above it is off
local function window(g: GuiObject): (Vector2?, Vector2?)
	local lo, hi = -inset, screen - inset -- positions count from below the top bar
	local x: Instance? = g
	while x and x ~= gui do
		if
			(x:IsA("GuiObject") and not x.Visible) or (x:IsA("LayerCollector") and not x.Enabled)
		then
			return nil, nil
		end
		if x ~= g and x:IsA("GuiObject") and x.ClipsDescendants then
			lo = lo:Max(x.AbsolutePosition)
			hi = hi:Min(x.AbsolutePosition + x.AbsoluteSize)
		end
		x = x.Parent
	end
	return lo, hi
end
for _, g in gui:GetDescendants() do
	if not g:IsA("GuiObject") then
		continue
	end
	local lo, hi = window(g)
	if not lo or not hi then
		continue
	end
	local a, b = g.AbsolutePosition, g.AbsolutePosition + g.AbsoluteSize
	local scrolls = g:FindFirstAncestorWhichIsA("ScrollingFrame") ~= nil
	if b.X <= lo.X or b.Y <= lo.Y or a.X >= hi.X or a.Y >= hi.Y then
		continue -- scrolled away or slid out
	end
	if (g:IsA("TextLabel") or g:IsA("TextButton")) and g.Text ~= "" and g.TextTransparency < 1 then
		texts += 1
		if not g.TextFits then
			table.insert(out, `text does not fit: "{g.Text}" {g:GetFullName()}`)
		end
	end
	if g:IsA("GuiButton") and g.Active then
		buttons += 1
		local size = g.AbsoluteSize
		if math.min(size.X, size.Y) < THUMB then
			table.insert(
				out,
				`small button {math.round(size.X)} x {math.round(size.Y)}: {g:GetFullName()}`
			)
		end
		if
			not scrolls and (a.X < lo.X - 1 or a.Y < lo.Y - 1 or b.X > hi.X + 1 or b.Y > hi.Y + 1)
		then
			table.insert(out, `button is cut off: {g:GetFullName()}`)
		end
	end
end
return `screen {screen.X} x {screen.Y}, {texts} texts, {buttons} buttons, {#out} problems\n`
	.. table.concat(out, "\n"):sub(1, 4000)
