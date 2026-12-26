-- Counts how often the camera jumps, and what it did. Studio MCP execute_luau, datamodel Client, during a playtest.
-- Run once to start, do the thing you want to check, run again after SECONDS for the result. It never waits itself: a long call
-- in the client can leave a scripted camera stuck.
local SECONDS, JUMP = 20, 2 -- studs between two frames that count as a jump while nobody cuts the camera on purpose
local old = _G.CameraJumps
if old and os.clock() - old.start < SECONDS then
	return string.format("still counting, %.0f s left", SECONDS - (os.clock() - old.start))
elseif old then
	_G.CameraJumps = nil
	return string.format(
		"%d frames, %d jumps over %d studs, farthest %.1f, field of view %.0f to %.0f, types: %s",
		old.frames,
		old.jumps,
		JUMP,
		old.most,
		old.low,
		old.high,
		table.concat(old.types, " ")
	)
end
local now = { start = os.clock(), frames = 0, jumps = 0, most = 0, low = 999, high = 0, types = {} }
_G.CameraJumps = now
local run, last = game:GetService("RunService"), nil
run:BindToRenderStep("CameraJumps", Enum.RenderPriority.Last.Value, function()
	if os.clock() - now.start > SECONDS then
		run:UnbindFromRenderStep("CameraJumps")
		return
	end
	local cam = workspace.CurrentCamera
	local at, kind = cam.CFrame.Position, cam.CameraType.Name
	if not table.find(now.types, kind) then
		table.insert(now.types, kind)
	end
	if last then
		local way = (at - last).Magnitude
		now.jumps += if way > JUMP then 1 else 0
		now.most = math.max(now.most, way)
	end
	now.frames += 1
	now.low, now.high = math.min(now.low, cam.FieldOfView), math.max(now.high, cam.FieldOfView)
	last = at
end)
return `counting for {SECONDS} s`
