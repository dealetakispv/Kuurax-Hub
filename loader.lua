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
    [10769941703] = "13 Days to Escape",
    [10526463655] = "8 Ball Duels",
    [7326934954]  = "99 Nights in the Forest",
    [10769419495] = "Ability Craft",
    [10708913337] = "Anime Dice",
    [10774764208] = "Anime Pixel Legends",
    [4658598196]  = "Attack on Titan: Revolution",
    [10775003394] = "Bed Brawl",
    [2619619496]  = "BedWars",
    [601130232]   = "Bee Swarm Simulator",
    [7633926880]  = "Blox Strike",
    [10775060764] = "BODYWORN",
    [1686885941]  = "Brookhaven RP",
    [210851291]   = "Build A Boat For Treasure",
    [10776505075] = "Build an AI",
    [9141743926]  = "Catch a Monster",
    [10778230069] = "ChessBlox",
    [10774649708] = "Chop a Tree and Grow an Egg",
    [5569032992]  = "Dandy's World",
    [5166944221]  = "Death Ball",
    [10526853622] = "Deep Fishing",
    [10778768941] = "Destroy Planets for Powers!",
    [10771421858] = "Don't Splash, It Knows",
    [10773898062] = "Dont Trust Your Friends",
    [9051406594]  = "Dueling Grounds",
    [10769384180] = "Fake An Egg",
    [3347009580]  = "Fight in Town",
    [6701277882]  = "Fish It!",
    [10778051662] = "Flip for Profit",
    [6331902150]  = "Forsaken",
    [2668101271]  = "FTAP Hub",
    [2404080894]  = "Funky Friday",
    [10779440287] = "GOOF [HORROR]",
    [10771123244] = "Grow a Fruit to Fight!",
    [10773205357] = "Homeless Simulator",
    [10648640958] = "Hood Rivals",
    [10764627709] = "Huss Valley",
    [5995470825]  = "Hypershot",
    [7008097940]  = "Ink Game",
    [3508322461]  = "Jujutsu Shenanigans",
    [10777546554] = "Killstreak FFA",
    [1451439645]  = "King Legacy",
    [10684750879] = "Loot To Forge",
    [10776925441] = "Mallard Creek",
    [7219654364]  = "Murderers VS Sheriffs",
    [10435409529] = "My Cookie Factory",
    [65241]       = "Natural Disaster Survival",
    [9294074907]  = "One Tap",
    [5595353122]  = "Ouwland",
    [1516533665]  = "Piggy",
    [10769024512] = "Pixel Arena",
    [73885730]    = "Prison Life",
    [10780320827] = "Ragdoll Prison",
    [6035872082]  = "RIVALS",
    [10776816185] = "Road to Area 51",
    [10776176370] = "RO-CAM",
    [10773907070] = "RoChess",
    [10773435967] = "Shinobi Origins",
    [10566677406] = "Shogun's Reign",
    [10776692342] = "Snipe For Animals",
    [9534705677]  = "Sniper Arena",
    [9974314982]  = "Spin Anime Cards",
    [10765618402] = "Steel Fighters",
    [10765298801] = "Stone Skipping",
    [10673920146] = "Survive a Million Monkeys",
    [10629695169] = "Tap Simulator Reborn",
    [7671049560]  = "The Forge",
    [3808081382]  = "The Strongest Battlegrounds",
    [10779859122] = "Thrift Off!",
    [10766972131] = "Throw Food For Animals",
    [10768498581] = "Tribes 3v3",
    [10090256806] = "TTK Testing",
    [4730278139]  = "Untitled Boxing Game",
    [10311371843] = "VERSUS",
    [6739698191]  = "Violence District",
    [8498377151]  = "Voxel Gun",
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
