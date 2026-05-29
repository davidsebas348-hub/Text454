--// BEAMS REMOTE TOGGLE

_G.BeamsSpam = not _G.BeamsSpam

if not _G.BeamsSpam then
    return
end

task.spawn(function()

    while _G.BeamsSpam do

        local beams = workspace:FindFirstChild("Beams")

        if beams then

            local remoto = beams:FindFirstChild("RemoteEvent")

            if remoto then
                pcall(function()
                    remoto:FireServer(true)
                end)
            end
        end

        task.wait(0.01)
    end

end)
