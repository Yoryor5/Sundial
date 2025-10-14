-- Roblox Lua Example: 1 Minute Day/Night Cycle

local DayLength = 60    -- 60 seconds = 1 minute for day
local NightLength = 60  -- 60 seconds = 1 minute for night

local isDay = true
local currentTime = 0

function StartDay()
    isDay = true
    currentTime = 0
    print("Day started!")
    -- Insert your code here to update lighting, notify players, etc.
end

function StartNight()
    isDay = false
    currentTime = 0
    print("Night started!")
    -- Insert your code here to update lighting, notify players, etc.
end

game:GetService("RunService").Heartbeat:Connect(function(dt)
    currentTime = currentTime + dt
    if isDay then
        if currentTime >= DayLength then
            StartNight()
        end
    else
        if currentTime >= NightLength then
            StartDay()
        end
    end
end)

-- Initialize the cycle
StartDay()
