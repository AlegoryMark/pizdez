-- ModuleScript: KartSfx
-- Path: ReplicatedStorage/RaceGame/KartShared/KartSfx

-- Decompiled with Potassium's decompiler.

local RaceGame = game:GetService("ReplicatedStorage"):WaitForChild("RaceGame");
local SoundService = game:GetService("SoundService");
local TweenService = game:GetService("TweenService");
local ContentProvider = game:GetService("ContentProvider");
local RunService = game:GetService("RunService");
local KartSounds = RaceGame:WaitForChild("KartSounds");
local Sine = Enum.EasingStyle.Sine;
local v1 = {};

if RunService:IsClient() then
    task.spawn(function() -- Line: 15
        -- upvalues: ContentProvider (copy), KartSounds (copy)
        ContentProvider:PreloadAsync(KartSounds:GetChildren());
    end);
end;

local u2 = {};

local function template(p3) -- Line: 21
    -- upvalues: KartSounds (copy), u2 (copy)
    local v4 = KartSounds:FindFirstChild(p3);

    if v4 and v4:IsA("Sound") then
        return v4;
    end;

    if not u2[p3] then
        u2[p3] = true;
        warn("[KartSfx] there\'s no sound called " .. tostring(p3) .. " in ReplicatedStorage.KartSounds");
    end;

    return nil;
end;

local function place(p5, p6) -- Line: 33
    -- upvalues: SoundService (copy)
    if typeof(p6) ~= "Vector3" then
        if typeof(p6) ~= "Instance" then
            p5.Parent = SoundService;

            return p5;
        end;

        if not ((p6:IsA("BasePart") or p6:IsA("Attachment")) and p6:IsDescendantOf(workspace)) then
            return nil;
        end;

        p5.Parent = p6;

        return p5;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Name = "Sfx_" .. p5.Name;
    Attachment.Position = p6;
    p5.Parent = Attachment;
    Attachment.Parent = workspace.Terrain;

    return Attachment;
end;

function v1.play(p7, p8, p9) -- Line: 52
    -- upvalues: KartSounds (copy), u2 (copy), place (copy)
    local v10 = KartSounds:FindFirstChild(p7);

    if not (v10 and v10:IsA("Sound")) then
        if u2[p7] then
            v10 = nil;
        else
            u2[p7] = true;
            warn("[KartSfx] there\'s no sound called " .. tostring(p7) .. " in ReplicatedStorage.KartSounds");
            v10 = nil;
        end;
    end;

    if not v10 then
        return nil;
    end;

    local v11 = v10.TimeLength <= 0 and 6 or v10.TimeLength;
    local v12 = p9 and (p9.skip or 0) or 0;

    if v11 <= v12 then
        return nil;
    end;

    local v13 = v10:Clone();

    if p9 and p9.volume then
        v13.Volume = v13.Volume * p9.volume;
    end;

    if p9 and p9.speed then
        v13.PlaybackSpeed = p9.speed;
    end;

    if p9 and p9.pitch then
        v13.PlaybackSpeed = v13.PlaybackSpeed * p9.pitch;
    end;

    local u14 = place(v13, p8);

    if not u14 then
        v13:Destroy();

        return nil;
    end;

    if v12 > 0 then
        v13.TimePosition = v12;
    end;

    v13:Play();
    v13.Ended:Once(function() -- Line: 81
        -- upvalues: u14 (copy)
        u14:Destroy();
    end);
    task.delay((v11 - v12) / math.max(v13.PlaybackSpeed, 0.1) + 1, function() -- Line: 85
        -- upvalues: u14 (copy)
        u14:Destroy();
    end);

    return v13;
end;

function v1.loop(p15, p16, p17, u18) -- Line: 91
    -- upvalues: KartSounds (copy), u2 (copy), place (copy), Sine (copy), TweenService (copy)
    local v19 = KartSounds:FindFirstChild(p15);

    if not (v19 and v19:IsA("Sound")) then
        if u2[p15] then
            v19 = nil;
        else
            u2[p15] = true;
            warn("[KartSfx] there\'s no sound called " .. tostring(p15) .. " in ReplicatedStorage.KartSounds");
            v19 = nil;
        end;
    end;

    if not v19 then
        return nil;
    end;

    local TimeLength = v19.TimeLength;
    local v20 = tonumber(v19:GetAttribute("Layers")) or 1;
    local math_floor_ret = math.floor(v20);
    local math_max_ret = math.max(1, math_floor_ret);
    local v21 = TimeLength <= 0 and 1 or math_max_ret;
    local u22 = v19.Volume * (u18 and (u18.volume or 1) or 1) / math.sqrt(v21);
    local u23 = {};
    local u24 = {};

    for i = 1, v21 do
        local v25 = v19:Clone();
        v25.Looped = true;
        local v26 = place(v25, p16);

        if not v26 then
            v25:Destroy();

            for _, v in u24 do
                v:Destroy();
            end;

            return nil;
        end;

        table.insert(u23, v25);
        table.insert(u24, v26);
        local _ = i;
    end;

    local function destroyAll() -- Line: 118
        -- upvalues: u24 (copy)
        for _, v in u24 do
            v:Destroy();
        end;
    end;

    local u27 = {
        sound = u23[1]
    };
    local u28 = {};
    local u29 = nil;
    local u30 = false;

    function u27.setLevel(p31, p32) -- Line: 128
        -- upvalues: u30 (ref), u28 (copy), u23 (copy), Sine (ref), TweenService (ref), u22 (copy)
        if u30 then
            return;
        end;

        for _, v in u28 do
            v:Cancel();
        end;

        table.clear(u28);

        for _, v in u23 do
            if p32 and p32 > 0 then
                local v33 = TweenService:Create(v, TweenInfo.new(p32, Sine, Enum.EasingDirection.InOut), {
                    Volume = u22 * p31
                });
                v33:Play();
                table.insert(u28, v33);
            else
                v.Volume = u22 * p31;
            end;
        end;
    end;

    function u27.stop(p34) -- Line: 147
        -- upvalues: u30 (ref), u29 (ref), u28 (copy), u23 (copy), u24 (copy), Sine (ref), TweenService (ref), destroyAll (copy)
        if u30 then
            return;
        end;

        u30 = true;

        if u29 then
            u29:Disconnect();
        end;

        for _, v in u28 do
            v:Cancel();
        end;

        if not (p34 and (p34 > 0 and u23[1].Parent)) then
            for _, v in u24 do
                v:Destroy();
            end;

            return;
        end;

        local TweenInfo_new_ret = TweenInfo.new(p34, Sine, Enum.EasingDirection.InOut);

        for _, v in u23 do
            TweenService:Create(v, TweenInfo_new_ret, {
                Volume = 0
            }):Play();
        end;

        task.delay(p34 + 0.05, destroyAll);
    end;

    local v35;

    if u18 then
        v35 = u18.start == "random";
    else
        v35 = u18;
    end;

    local v36 = (not v35 or TimeLength <= 0) and 0 or math.random() * TimeLength;

    for i, v in u23 do
        if p17 and p17 > 0 then
            v.Volume = 0;
            local v37 = TweenService:Create(v, TweenInfo.new(p17, Sine, Enum.EasingDirection.InOut), {
                Volume = u22
            });
            v37:Play();
            table.insert(u28, v37);
        else
            v.Volume = u22;
        end;

        if TimeLength > 0 and (i > 1 or v36 > 0) then
            v.TimePosition = (v36 + TimeLength * (i - 1) / v21) % TimeLength;
        elseif v35 and TimeLength <= 0 then
            v.Loaded:Once(function() -- Line: 183
                -- upvalues: v (copy)
                if v.Parent and v.TimeLength > 0 then
                    v.TimePosition = math.random() * v.TimeLength;
                end;
            end);
        end;

        v:Play();
    end;

    if u18 then
        u18 = u18.life;
    end;

    if u18 then
        if not u18:IsDescendantOf(game) then
            u27.stop();

            return u27;
        end;

        u29 = u18.AncestryChanged:Connect(function() -- Line: 198
            -- upvalues: u18 (copy), u27 (copy)
            if not u18:IsDescendantOf(game) then
                u27.stop(0.3);
            end;
        end);
    end;

    return u27;
end;

return v1;