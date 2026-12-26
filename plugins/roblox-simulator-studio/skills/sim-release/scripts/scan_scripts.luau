-- Looks for foreign code before a save or publish. Studio MCP execute_luau, datamodel Edit. Changes nothing.
-- "runs by itself" must list only the scripts you wrote. Every suspicious line has to be opened and understood.
local BAD = {
	"WSManager",
	"loadstring",
	"getfenv",
	"setfenv",
	"HttpGet",
	"GetAsync%(%s*[\"']http",
	"PostAsync",
	"require%s*%(%s*%d",
	"string%.reverse",
}
local all, own, bad = 0, {}, {}
for _, name in
	{
		"Workspace",
		"ReplicatedStorage",
		"ReplicatedFirst",
		"ServerScriptService",
		"ServerStorage",
		"StarterPlayer",
		"StarterGui",
		"StarterPack",
		"Lighting",
		"SoundService",
		"Teams",
		"TextChatService",
	}
do
	for _, d in game:GetService(name):GetDescendants() do
		if not d:IsA("LuaSourceContainer") then
			continue
		end
		all += 1
		if d:IsA("BaseScript") then
			table.insert(own, d:GetFullName() .. (if d.Enabled then "" else " (off)"))
		end
		for _, word in BAD do
			if d.Name:find(word) or d.Source:find(word) then
				table.insert(bad, `{d:GetFullName()}: {word}`)
			end
		end
	end
end
return `{all} scripts\nruns by itself: {table.concat(own, ", ")}\nsuspicious: {if #bad == 0
	then "none"
	else table.concat(bad, "\n")}`
