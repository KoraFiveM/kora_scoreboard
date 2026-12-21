local APP_ID = 'qb-scoreboard:app'

local playerOptin = {}
local nearbyPlayers = {}
local lastTotalPlayers = 0
local lastPoliceCount = 0
local opening = false
local keyHeld = false
local busyActivities = {}

local scanInterval = 500 -- ms between nearby-player distance scans
local renderInterval = 0 -- ms between draws while someone is nearby

local function drawText3D(x, y, z, text)
    SetTextScale(0.35, 0.35)
    SetTextFont(4)
    SetTextProportional(1)
    SetTextColour(255, 255, 255, 215)
    BeginTextCommandDisplayText('STRING')
    SetTextCentre(true)
    AddTextComponentSubstringPlayerName(text)
    SetDrawOrigin(x, y, z, 0)
    EndTextCommandDisplayText(0.0, 0.0)
    local factor = string.len(text) / 370
    DrawRect(0.0, 0.0125, 0.017 + factor, 0.03, 0, 0, 0, 75)
    ClearDrawOrigin()
end

local function scanNearbyPlayers(coords, distance, out)
    local count = 0
    local activePlayers = GetActivePlayers()
    for i = 1, #activePlayers do
        local player = activePlayers[i]
        local ped = GetPlayerPed(player)
        if DoesEntityExist(ped) then
            local targetCoords = GetEntityCoords(ped)
            if #(targetCoords - coords) <= distance then
                count = count + 1
                out[count] = player
            end
        end
    end
    for i = #out, count + 1, -1 do
        out[i] = nil
    end
    return count
end

local function startTracking()
    CreateThread(function()
        while Kora.nui.isAppOpen(APP_ID) do
            scanNearbyPlayers(GetEntityCoords(PlayerPedId()), 10.0, nearbyPlayers)
            Wait(scanInterval)
        end
    end)

    CreateThread(function()
        while Kora.nui.isAppOpen(APP_ID) do
            local wait = scanInterval
            for i = 1, #nearbyPlayers do
                local player = nearbyPlayers[i]
                local playerPed = GetPlayerPed(player)
                if DoesEntityExist(playerPed) then
                    local playerId = GetPlayerServerId(player)
                    local optin = playerOptin[playerId]
                    if Config.ShowIDforALL or (optin and optin.optin) then
                        local playerCoords = GetEntityCoords(playerPed)
                        wait = renderInterval
                        drawText3D(playerCoords.x, playerCoords.y, playerCoords.z + 1.0, '[' .. playerId .. ']')
                    end
                end
            end
            Wait(wait)
        end
        nearbyPlayers = {}
    end)
end

local function policeStatus(id, activity)
    if busyActivities[id] then
        return { value = Kora.lang('on_cooldown'), tone = 'warning', badge = true }
    end
    if lastPoliceCount >= activity.minimumPolice then
        return { value = Kora.lang('ready'), tone = 'success', badge = true }
    end
    return { value = Kora.lang('needs_police'), tone = 'destructive', badge = true }
end

local function buildActivityRows()
    local rows = {}
    for id, activity in pairs(Config.IllegalActions) do
        rows[#rows + 1] = {
            activity = activity.label,
            required = activity.minimumPolice,
            status = policeStatus(id, activity),
        }
    end
    table.sort(rows, function(a, b)
        return a.activity < b.activity
    end)
    return rows
end

local function buildNavigation()
    return {
        {
            id = 'overview',
            label = Kora.lang('overview'),
            icon = 'Users',
            content = {
                title = Kora.lang('server_status'),
                blocks = {
                    {
                        type = 'stats',
                        items = {
                            {
                                label = Kora.lang('players_online'),
                                value = ('%d / %d'):format(lastTotalPlayers, Config.MaxPlayers),
                                icon = 'Users',
                            },
                            { label = Kora.lang('police_on_duty'), value = lastPoliceCount, icon = 'Shield' },
                        },
                    },
                    {
                        type = 'table',
                        title = Kora.lang('police_gated_activities'),
                        columns = {
                            { key = 'activity', label = Kora.lang('activity') },
                            { key = 'required', label = Kora.lang('required_police'), align = 'center' },
                            { key = 'status', label = Kora.lang('status'), align = 'center' },
                        },
                        rows = buildActivityRows(),
                        empty = Kora.lang('no_activities'),
                    },
                },
            },
        },
    }
end

Kora.nui.registerApp({
    id = APP_ID,
    title = Kora.lang('scoreboard'),
    description = Kora.lang('description'),
    icon = 'Users',
    layout = 'compact',
    width = 580,
    height = 620,
    placement = 'right',
    footer = Config.Toggle and Kora.lang('press_to_toggle', Config.OpenKey)
        or Kora.lang('hold_to_view', Config.OpenKey),
    navigation = buildNavigation(),
})

RegisterNetEvent('qb-scoreboard:client:SetActivityBusy', function(activity, busy)
    if not Config.IllegalActions[activity] then
        return
    end
    busyActivities[activity] = busy == true
    Kora.nui.updateApp(APP_ID, { navigation = buildNavigation() })
end)

local function openScoreboard(fromKey)
    if opening or Kora.nui.isAppOpen(APP_ID) then
        return
    end
    opening = true

    CreateThread(function()
        local totalPlayers, policeCount, playerList = Kora.callback.trigger('qb-scoreboard:server:GetScoreboardData')
        if fromKey and not Config.Toggle and not keyHeld then
            opening = false
            return
        end
        playerOptin = playerList
        lastTotalPlayers = totalPlayers
        lastPoliceCount = policeCount
        Kora.nui.updateApp(APP_ID, { navigation = buildNavigation() })

        local opened, err = pcall(Kora.nui.openApp, APP_ID)
        opening = false
        if opened then
            startTracking()
        else
            Kora.logging.warn('ui.open_failed', 'Scoreboard could not open', { error = tostring(err) })
        end
    end)
end

local function toggleScoreboard()
    if Kora.nui.isAppOpen(APP_ID) then
        Kora.nui.closeApp(APP_ID)
    else
        openScoreboard()
    end
end

RegisterCommand('scoreboard', toggleScoreboard, false)
RegisterCommand('+scoreboard', function()
    keyHeld = true
    if Config.Toggle then
        toggleScoreboard()
    else
        openScoreboard(true)
    end
end, false)
RegisterCommand('-scoreboard', function()
    keyHeld = false
    if not Config.Toggle then
        Kora.nui.closeApp(APP_ID)
    end
end, false)
RegisterKeyMapping('+scoreboard', Kora.lang('open_scoreboard'), 'keyboard', Config.OpenKey)

Kora.config.bind('kora_scoreboard', {}, function(values)
    Config = values
    if Kora.nui.isAppOpen(APP_ID) then
        Kora.nui.updateApp(APP_ID, { navigation = buildNavigation() })
    end
end)
