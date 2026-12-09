repeat task.wait() until game:IsLoaded()

if getgenv().__KuuraxLoading and (os.clock() - (getgenv().__KuuraxLoadingTime or 0)) < 6 then
    return
end
getgenv().__KuuraxLoading = true
getgenv().__KuuraxLoadingTime = os.clock()

local games = {
    [10766212164] = "+1 Money Per Click",
    [10768372920] = "+1 Upgrade Per Kill",
    [10769464063] = "+1 Venom Evolution",
    [10526463655] = "8 Ball Duels",
    [7326934954]  = "99 Nights in the Forest",
    [10708913337] = "Anime Dice",
    [10774764208] = "Anime Pixel Legends",
    [4658598196]  = "Attack on Titan: Revolution",
    [2619619496]  = "BedWars",
    [7633926880]  = "Blox Strike",
    [1686885941]  = "Brookhaven RP",
    [210851291]   = "Build A Boat For Treasure",
    [9141743926]  = "Catch a Monster",
    [10778230069] = "ChessBlox",
    [5166944221]  = "Death Ball",
    [10526853622] = "Deep Fishing",
    [10771421858] = "Don't Splash, It Knows",
    [9051406594]  = "Dueling Grounds",
    [10769384180] = "Fake An Egg",
    [5750914919]  = "Fisch",
    [6701277882]  = "Fish It!",
    [6331902150]  = "Forsaken",
    [2668101271]  = "FTAP Hub",
    [2404080894]  = "Funky Friday",
    [10773205357] = "Homeless Simulator",
    [10648640958] = "Hood Rivals",
    [10764627709] = "Huss Valley",
    [5995470825]  = "Hypershot",
    [7008097940]  = "Ink Game",
    [3508322461]  = "Jujutsu Shenanigans",
    [10777546554] = "Killstreak FFA",
    [10684750879] = "Loot To Forge",
    [7219654364]  = "Murderers VS Sheriffs",
    [65241]       = "Natural Disaster Survival",
    [9294074907]  = "One Tap",
    [5595353122]  = "Ouwland",
    [6035872082]  = "RIVALS",
    [10776176370] = "RO-CAM",
    [10768845402] = "RoChess",
    [10566677406] = "Shogun's Reign",
    [10776692342] = "Snipe For Animals",
    [9534705677]  = "Sniper Arena",
    [9974314982]  = "Spin Anime Cards",
    [10765618402] = "Steel Fighters",
    [10765298801] = "Stone Skipping",
    [10673920146] = "Survive a Million Monkeys",
    [10629695169] = "Tap Simulator Reborn",
    [3808081382]  = "The Strongest Battlegrounds",
    [10766972131] = "Throw Food For Animals",
    [10768498581] = "Tribes 3v3",
    [10090256806] = "TTK Testing",
    [4730278139]  = "Untitled Boxing Game",
    [6739698191]  = "Violence District",
    [10773416193] = "Voxel Wars"
}

local current = games[game.GameId] or games[game.PlaceId]
if not current then
    getgenv().__KuuraxLoading = nil
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "Kuurax Hub",
            Text = "Game not supported yet.",
            Duration = 5
        })
    end)
    return
end

pcall(function()
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "Kuurax Hub",
        Text = "Detected " .. current .. ". Loading suite...",
        Duration = 3
    })
end)

local url = "https://scripts.majra.live/kuurax.lua"
local ok, src = pcall(function()
    return game:HttpGet(url .. "?_t=" .. os.time())
end)

if not ok or not src or #src == 0 or src:sub(1, 1) == "<" then
    ok, src = pcall(function()
        return game:HttpGet(url)
    end)
end

getgenv().__KuuraxLoading = nil

if ok and src and #src > 0 and src:sub(1, 1) ~= "<" then
    local fn, err = loadstring(src)
    if fn then
        task.spawn(fn)
    else
        warn("Failed to compile loader:", err)
    end
else
    warn("Failed to load Kuurax Hub")
end
