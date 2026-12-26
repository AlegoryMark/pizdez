-- ModuleScript: Flipbook
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/OverHeaven/Part_Icles/Flipbook

-- Decompiled with Potassium's decompiler.

local ContentProvider = game:GetService("ContentProvider");
local Range = require(script.Parent.Range);
local Log = require(script.Parent.Log);
local u11 = {
    GetSortedTextures = function(p1: userdata) -- Line: 11, Name: GetSortedTextures
        -- upvalues: ContentProvider (copy)
        local v2 = {};

        for _, child in pairs(p1:GetChildren()) do
            if child:IsA("Decal") or child:IsA("Texture") then
                table.insert(v2, child);
            end;
        end;

        if #v2 == 0 then
            return {};
        end;

        table.sort(v2, function(p3, p4) -- Line: 20
            return (tonumber(p3.Name) or 0) < (tonumber(p4.Name) or 0);
        end);
        local u5 = {};

        for _, v in ipairs(v2) do
            table.insert(u5, v.Texture);
        end;

        if #u5 > 0 then
            task.spawn(function() -- Line: 31
                -- upvalues: ContentProvider (ref), u5 (copy)
                ContentProvider:PreloadAsync(u5);
            end);
        end;

        return u5;
    end,

    GetSortedBeamTextures = function(p6: userdata) -- Line: 40, Name: GetSortedBeamTextures
        -- upvalues: ContentProvider (copy)
        local v7 = {};

        for _, child in pairs(p6:GetChildren()) do
            if child:IsA("Decal") then
                table.insert(v7, child);
            end;
        end;

        if #v7 == 0 then
            return {};
        end;

        table.sort(v7, function(p8, p9) -- Line: 49
            return (tonumber(p8.Name) or 0) < (tonumber(p9.Name) or 0);
        end);
        local u10 = {};

        for _, v in ipairs(v7) do
            table.insert(u10, v.Texture);
        end;

        if #u10 > 0 then
            task.spawn(function() -- Line: 59
                -- upvalues: ContentProvider (ref), u10 (copy)
                ContentProvider:PreloadAsync(u10);
            end);
        end;

        return u10;
    end
};
local u12 = false;

local function _writeFrame(u13, u14, u15) -- Line: 69
    -- upvalues: u12 (ref), Log (copy)
    local success, result = pcall(function() -- Line: 70
        -- upvalues: u13 (copy), u14 (copy), u15 (copy)
        u13[u14] = u15;
    end);

    if not (success or (u14 ~= "ColorMap" or u12)) then
        u12 = true;
        Log.warn(("[Part-Icles] SurfaceAppearance flipbook ColorMap write failed (%s). ColorMap is PluginSecurity  -  SurfaceAppearance flipbooks only animate in plugin context. For runtime games, use Decal / Texture flipbooks instead."):format((tostring(result))));
    end;
end;

local function _texProp(p16) -- Line: 81
    return p16 and p16:IsA("SurfaceAppearance") and "ColorMap" or (p16 and p16:IsA("MeshPart") and "TextureID" or "Texture");
end;

function u11.layerState(p17, p18, p19, p20, p21, p22) -- Line: 89
    if typeof(p19) == "EnumItem" then
        p19 = p19.Name;
    end;

    local v23 = #p18;

    return {
        lastFrame = -1,
        target = p17,
        frames = p18,
        n = v23,
        mode = p19,
        frameDelay = 1 / ((not p20 or p20 < 0.1) and 0.1 or p20),
        startOffset = p21 and math.random(0, v23 - 1) or 0,
        reverse = p22 == true
    };
end;

function u11.frameIndex(p24, p25, p26) -- Line: 105
    local n = p24.n;
    local v27;

    if p24.mode == "Loop" then
        v27 = (math.floor(p25 / p24.frameDelay) + p24.startOffset) % n + 1;
    elseif p24.mode == "PingPong" and n > 1 then
        local v28 = 2 * n - 2;
        local v29 = (math.floor(p25 / p24.frameDelay) + p24.startOffset) % v28;

        if n <= v29 then
            v29 = v28 - v29;
        end;

        v27 = v29 + 1;
    else
        local v30 = p25 / math.max(p26, 0.001) * n;
        local v31 = math.floor(v30) + 1;
        v27 = (math.min(v31, n) - 1 + p24.startOffset) % n + 1;
    end;

    if p24.reverse then
        v27 = n - v27 + 1;
    end;

    return v27;
end;

function u11.finalFrame(p32) -- Line: 124
    local n = p32.n;
    local v33 = (n - 1 + p32.startOffset) % n + 1;

    if p32.reverse then
        v33 = n - v33 + 1;
    end;

    return v33;
end;

local function _isOneShot(p34) -- Line: 131
    local v35;

    if p34.mode == "Loop" then
        v35 = false;
    else
        v35 = p34.mode ~= "PingPong";
    end;

    return v35;
end;

local function _run(u36, p37, u38, u39, u40, p41) -- Line: 138
    -- upvalues: Range (copy), u11 (copy), _writeFrame (copy)
    if #u38 == 0 then
        return;
    end;

    local v42 = Range.RandomValueFromRange(p37.FlipbookFramerate);
    local u43 = u11.layerState(u39, u38, p41, v42, p37.FlipbookStartRandom, p37.FlipbookReverse);
    local os_clock_ret = os.clock();
    local u44 = u39 and u39:IsA("SurfaceAppearance") and "ColorMap" or (u39 and u39:IsA("MeshPart") and "TextureID" or "Texture");
    task.spawn(function() -- Line: 145
        -- upvalues: os_clock_ret (copy), u40 (copy), u39 (copy), u36 (copy), u11 (ref), u43 (copy), _writeFrame (ref), u44 (copy), u38 (copy)
        while os.clock() - os_clock_ret < u40 * 4 do
            if not (u39 and u39.Parent) then
                return;
            end;

            if u36 and not (u36.VisualPart and u36.VisualPart.Parent) then
                break;
            end;

            local v45 = u36 and u36._effectiveElapsed or os.clock() - os_clock_ret;
            local v46 = u11.frameIndex(u43, v45, u40);

            if v46 ~= u43.lastFrame then
                _writeFrame(u39, u44, u38[v46]);
                u43.lastFrame = v46;
            end;

            task.wait();
        end;

        local v47 = u43;
        local v48;

        if v47.mode == "Loop" then
            v48 = false;
        else
            v48 = v47.mode ~= "PingPong";
        end;

        if v48 and (u39 and u39.Parent) then
            _writeFrame(u39, u44, u38[u11.finalFrame(u43)]);
        end;
    end);
end;

local function _playable(p49) -- Line: 163
    return (p49 == Enum.ParticleFlipbookMode.Loop or p49 == Enum.ParticleFlipbookMode.OneShot) and true or p49 == Enum.ParticleFlipbookMode.PingPong;
end;

function u11.Flip(p50: any, p51: any, p52: table, p53: any, p54: any) -- Line: 171
    -- upvalues: _run (copy)
    if p51 then
        local FlipbookMode = p51.FlipbookMode;

        if (FlipbookMode == Enum.ParticleFlipbookMode.Loop or FlipbookMode == Enum.ParticleFlipbookMode.OneShot) and true or FlipbookMode == Enum.ParticleFlipbookMode.PingPong then
            _run(p50, p51, p52, p53, p54, p51.FlipbookMode.Name);
        end;
    end;
end;

function u11.GetFlipbookSets(p55: userdata) -- Line: 178
    -- upvalues: u11 (copy)
    local v56 = {};
    local SortedTextures = u11.GetSortedTextures(p55);

    if #SortedTextures > 0 then
        v56[""] = SortedTextures;
    end;

    for _, child in ipairs(p55:GetChildren()) do
        if child:IsA("Folder") then
            local SortedTextures2 = u11.GetSortedTextures(child);

            if #SortedTextures2 > 0 then
                v56[child.Name] = SortedTextures2;
            end;
        end;
    end;

    return v56;
end;

function u11.FlipLayers(u57, p58, u59) -- Line: 193
    -- upvalues: u11 (copy), _writeFrame (copy)
    local u60 = {};

    for _, v in ipairs(p58) do
        if v.flip then
            table.insert(u60, v.flip);
        end;
    end;

    if #u60 == 0 then
        return;
    end;

    local os_clock_ret = os.clock();
    task.spawn(function() -- Line: 200
        -- upvalues: os_clock_ret (copy), u59 (copy), u57 (copy), u60 (copy), u11 (ref), _writeFrame (ref)
        while os.clock() - os_clock_ret < u59 * 4 do
            if not (u57.VisualPart and u57.VisualPart.Parent) then
                return;
            end;

            local v61 = u57._effectiveElapsed or os.clock() - os_clock_ret;

            for i = 1, #u60 do
                local v62 = u60[i];
                local v63;

                if v62.target.Parent then
                    local v64 = u11.frameIndex(v62, v61, u59);

                    if v64 == v62.lastFrame then
                        v63 = i;
                    else
                        _writeFrame(v62.target, "Texture", v62.frames[v64]);
                        v62.lastFrame = v64;
                        v63 = i;
                    end;
                else
                    v63 = i;
                end;
            end;

            task.wait();
        end;

        for i = 1, #u60 do
            local v65 = u60[i];
            local v66;

            if v65.mode == "Loop" then
                v66 = false;
            else
                v66 = v65.mode ~= "PingPong";
            end;

            local v67;

            if v66 and v65.target.Parent then
                _writeFrame(v65.target, "Texture", v65.frames[u11.finalFrame(v65)]);
                v67 = i;
            else
                v67 = i;
            end;
        end;
    end);
end;

function u11.FlipBeam(p68: any, p69: any, p70: table, p71: any, p72: any) -- Line: 225
    -- upvalues: _run (copy)
    if p69 and p70 then
        local FlipbookMode = p69.FlipbookMode;

        if (FlipbookMode == Enum.ParticleFlipbookMode.Loop or FlipbookMode == Enum.ParticleFlipbookMode.OneShot) and true or FlipbookMode == Enum.ParticleFlipbookMode.PingPong then
            _run(p68, p69, p70, p71, p72, p69.FlipbookMode.Name);
        end;
    end;
end;

return u11;