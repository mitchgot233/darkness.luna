-- made by darkness (darkness's Private Script)


local v1 = loadstring(game:HttpGet("https://raw.githubusercontent.com/memejames/elerium-v2-ui-library//main/Library", true))():AddWindow("keey Private Script\239\191\189\239\191\189\239\191\189\239\191\189\239\191\189\239\191\189", {
    main_color = Color3.fromRGB(413, 1, 115),
    min_size = Vector2.new(600, 600),
    can_resize = false
})
local vu2 = game:GetService("ReplicatedStorage")
local vu3 = {
    "strengthFrame",
    "durabilityFrame",
    "agilityFrame"
}
local v4, v5, v6 = ipairs(vu3)
while true do
    local v7, v8 = v4(v5, v6)
    if v7 == nil then
        break
    end
    v6 = v7
    local v9 = vu2:FindFirstChild(v8)
    if v9 and v9:IsA("GuiObject") then
        v9.Visible = false
    end
end
vu2.ChildAdded:Connect(function(p10)
    if table.find(vu3, p10.Name) and p10:IsA("GuiObject") then
        p10.Visible = false
    end
end)
local vu11 = v1:AddTab("Main")
local v12 = vu11
vu11.Show(v12)
local v13 = vu11
vu11.AddLabel(v13, "Settings").TextSize = 20
local vu14 = game:GetService("Players")
local vu15 = game:GetService("ReplicatedStorage").rEvents.changeSpeedSizeRemote
local vu16 = 2
local vu17 = false
local v18 = vu11
vu11.AddTextBox(v18, "Size", function(p19)
    local v20 = tonumber(p19:match("%d+"))
    if v20 then
        vu16 = v20
    end
end)
local v21 = vu11
vu11.AddSwitch(v21, "Set Size", function(p22)
    vu17 = p22
end):Set(false)
task.spawn(function()
    while true do
        if vu17 then
            local v23 = vu14.LocalPlayer.Character
            if v23 and v23:FindFirstChildOfClass("Humanoid") then
                vu15:InvokeServer("changeSize", vu16)
            end
        end
        task.wait(0.5)
    end
end)
local vu24 = 120
local vu25 = false
local v26 = vu11
vu11.AddTextBox(v26, "Speed", function(p27)
    local v28 = tonumber(p27:match("%d+"))
    if v28 then
        vu24 = v28
    end
end)
local v29 = vu11
vu11.AddSwitch(v29, "Set Speed", function(p30)
    vu25 = p30
end):Set(false)
task.spawn(function()
    while true do
        if vu25 then
            local v31 = vu14.LocalPlayer.Character
            if v31 and v31:FindFirstChildOfClass("Humanoid") then
                vu15:InvokeServer("changeSpeed", vu24)
            end
        end
        task.wait(0.5)
    end
end)
local v32 = vu11
vu11.AddLabel(v32, "Misc").TextSize = 20
local v33 = vu11
vu11.AddSwitch(v33, "Show Pets", function(p34)
    local v35 = vu14.LocalPlayer
    if v35:FindFirstChild("hidePets") then
        v35.hidePets.Value = p34
    end
end):Set(false)
local vu36 = game:GetService("VirtualUser")
local vu37 = nil
local function vu38()
    if not vu37 then
        vu37 = vu14.LocalPlayer.Idled:Connect(function()... (8 KB left)
