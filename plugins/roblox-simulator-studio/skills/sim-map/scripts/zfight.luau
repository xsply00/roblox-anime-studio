-- Finds flickering faces: two visible block parts with faces that look the same way, lie in the same plane and overlap.
-- Studio MCP execute_luau, datamodel Edit. Changes nothing. Meshes are not checked: only their boxes are known here.
-- Two parts that look exactly the same are left out, nobody can see them fight.
local ROOTS = {
	workspace:FindFirstChild("Map") or workspace,
	game.ReplicatedStorage:FindFirstChild("Places"),
}
local NEAR, OVERLAP, SHOW = 0.015, 0.05, 30 -- studs between the planes, studs of overlap that count, lines in the report

local groups, parts = {}, 0
for _, root in ROOTS do
	for _, p in root:GetDescendants() do
		if not p:IsA("Part") or p.Shape ~= Enum.PartType.Block or p.Transparency > 0.98 then
			continue
		end
		parts += 1
		local cf, half = p.CFrame, p.Size / 2
		local x, y, z = cf.RightVector * half.X, cf.UpVector * half.Y, cf.LookVector * half.Z
		for _, f in { { x, y, z }, { y, z, x }, { z, x, y } } do
			for _, sign in { 1, -1 } do
				local n = f[1].Unit * sign
				local key = string.format(
					"%d %d %d",
					math.round(n.X * 500),
					math.round(n.Y * 500),
					math.round(n.Z * 500)
				)
				local at = p.Position + f[1] * sign
				groups[key] = groups[key] or {}
				table.insert(groups[key], { part = p, at = at, d = n:Dot(at), a = f[2], b = f[3] })
			end
		end
	end
end

local function overlap(p, q): number -- the smallest overlap of the two rectangles, 0 = apart
	local least, way = math.huge, q.at - p.at
	for _, axis in { p.a.Unit, p.b.Unit, q.a.Unit, q.b.Unit } do
		local reach = math.abs(p.a:Dot(axis))
			+ math.abs(p.b:Dot(axis))
			+ math.abs(q.a:Dot(axis))
			+ math.abs(q.b:Dot(axis))
		least = math.min(least, reach - math.abs(way:Dot(axis)))
	end
	return math.max(least, 0)
end

local function same(p: Part, q: Part): boolean
	return p.Color == q.Color
		and p.Material == q.Material
		and p.Transparency + q.Transparency == 0
		and not p:FindFirstChildWhichIsA("Decal")
		and not q:FindFirstChildWhichIsA("Decal")
end

local found, lines, checks = 0, {}, 0
for _, list in groups do
	table.sort(list, function(p, q)
		return p.d < q.d
	end)
	for i, p in list do
		for j = i + 1, #list do
			local q = list[j]
			if q.d - p.d > NEAR then
				break
			end
			checks += 1
			if checks % 200000 == 0 then
				task.wait()
			end
			local much = if p.part == q.part or same(p.part, q.part) then 0 else overlap(p, q)
			if much > OVERLAP then
				found += 1
				if #lines < SHOW then
					table.insert(
						lines,
						string.format(
							"%.1f studs: %s ~ %s at %s",
							much,
							p.part:GetFullName(),
							q.part:GetFullName(),
							tostring(q.at)
						)
					)
				end
			end
		end
	end
end
return `{parts} block parts, {found} flickering pairs\n` .. table.concat(lines, "\n")
