local door = script.Parent
local prompt = door:FindFirstChildWhichIsA("ProximityPrompt")
local isOpen = false

if not prompt then
    warn("أضف ProximityPrompt داخل الباب!")
    return
end

prompt.Triggered:Connect(function(player)
    isOpen = not isOpen
    if isOpen then
        door.Transparency = 0.7
        door.CanCollide = false
        prompt.ActionText = "إغلاق"
    else
        door.Transparency = 0
        door.CanCollide = true
        prompt.ActionText = "فتح"
    end
end)




local light = script.Parent:FindFirstChildWhichIsA("PointLight")
if not light then return end

local normalBrightness = light.Brightness

while true do
    task.wait(math.random(25, 65) / 10)
    for i = 1, 3 do
        light.Enabled = false
        task.wait(math.random(5, 15) / 100)
        light.Enabled = true
        light.Brightness = normalBrightness * 0.4
        task.wait(math.random(5, 15) / 100)
    end
    light.Brightness = normalBrightness
end
