-- ModuleScript: MeshFlipbook
-- Path: ReplicatedStorage/Resources/CosmicMods/MeshFlipbook

-- Decompiled with Potassium's decompiler.

local u1 = {};
local u2 = {};

function u1.flipbook(u3, p4, p5) -- Line: 7
    -- upvalues: u1 (copy), u2 (copy)
    if not u3 then
        error("Instance cannot be nil");
    end;

    if not p4 or #p4 == 0 then
        error("Textures array cannot be empty");
    end;

    if not p5 or p5 <= 0 then
        error("Time must be greater than 0");
    end;

    local v6 = nil;

    if u3:IsA("ImageLabel") or u3:IsA("ImageButton") then
        v6 = "Image";
    elseif u3:IsA("Decal") or (u3:IsA("ParticleEmitter") or u3:IsA("Beam")) then
        v6 = "Texture";
    elseif u3:IsA("SurfaceGui") then
        local ImageLabel = u3:FindFirstChild("ImageLabel");

        if ImageLabel then
            u3 = ImageLabel;
            v6 = "Image";
        else
            error("SurfaceGui must contain an ImageLabel child");
        end;
    elseif u3:IsA("Part") or u3:IsA("MeshPart") then
        local ParticleEmitter = u3:FindFirstChild("ParticleEmitter");
        local Beam = u3:FindFirstChild("Beam");
        local Decal = u3:FindFirstChild("Decal");

        if ParticleEmitter then
            u3 = ParticleEmitter;
            v6 = "Texture";
        elseif Beam then
            u3 = Beam;
            v6 = "Texture";
        elseif Decal then
            u3 = Decal;
            v6 = "Texture";
        else
            error("Part must contain a ParticleEmitter, Beam, or Decal child");
        end;
    else
        error("Instance type not supported for texture flipbook");
    end;

    u1.stop(u3);
    local u7 = {
        currentFrame = 1,
        isPlaying = true,
        instance = u3,
        textures = p4,
        textureProperty = v6,
        timePerFrame = p5 / #p4,
        startTime = tick(),
        totalTime = p5
    };
    u2[u3] = u7;
    local u8 = nil;
    u8 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 85
        -- upvalues: u7 (copy), u8 (ref), u2 (ref), u3 (ref)
        if not u7.isPlaying then
            u8:Disconnect();

            return;
        end;

        local v9 = (tick() - u7.startTime) / u7.timePerFrame;
        local v10 = math.floor(v9) + 1;

        if #u7.textures < v10 then
            u7.isPlaying = false;
            u2[u3] = nil;
            u8:Disconnect();

            return;
        end;

        if v10 == u7.currentFrame then
            return;
        end;

        u7.currentFrame = v10;

        if u7.instance and u7.instance.Parent then
            u7.instance[u7.textureProperty] = u7.textures[v10];

            return;
        end;

        u7.isPlaying = false;
        u2[u3] = nil;
        u8:Disconnect();
    end);
    u7.connection = u8;

    return u7;
end;

function u1.stop(p11) -- Line: 128
    -- upvalues: u2 (copy)
    local v12 = u2[p11];

    if v12 then
        v12.isPlaying = false;

        if v12.connection then
            v12.connection:Disconnect();
        end;

        u2[p11] = nil;
    end;
end;

function u1.pause(p13) -- Line: 140
    -- upvalues: u2 (copy)
    local v14 = u2[p13];

    if v14 then
        v14.isPlaying = false;

        if v14.connection then
            v14.connection:Disconnect();
        end;
    end;
end;

function u1.resume(u15) -- Line: 151
    -- upvalues: u2 (copy)
    local u16 = u2[u15];

    if u16 and not u16.isPlaying then
        u16.isPlaying = true;
        u16.startTime = tick() - (u16.currentFrame - 1) * u16.timePerFrame;
        local u17 = nil;
        u17 = game:GetService("RunService").Heartbeat:Connect(function() -- Line: 159
            -- upvalues: u16 (copy), u17 (ref), u2 (ref), u15 (copy)
            if not u16.isPlaying then
                u17:Disconnect();

                return;
            end;

            local v18 = (tick() - u16.startTime) / u16.timePerFrame;
            local v19 = math.floor(v18) + 1;

            if #u16.textures < v19 then
                u16.isPlaying = false;
                u2[u15] = nil;
                u17:Disconnect();

                return;
            end;

            if v19 == u16.currentFrame then
                return;
            end;

            u16.currentFrame = v19;

            if u16.instance and u16.instance.Parent then
                u16.instance[u16.textureProperty] = u16.textures[v19];

                return;
            end;

            u16.isPlaying = false;
            u2[u15] = nil;
            u17:Disconnect();
        end);
        u16.connection = u17;
    end;
end;

function u1.isPlaying(p20) -- Line: 200
    -- upvalues: u2 (copy)
    local v21 = u2[p20];

    return v21 and v21.isPlaying or false;
end;

function u1.getCurrentFrame(p22) -- Line: 206
    -- upvalues: u2 (copy)
    local v23 = u2[p22];

    if v23 then
        return v23.currentFrame, v23.textures[v23.currentFrame];
    end;

    return nil, nil;
end;

function u1.stopAll() -- Line: 215
    -- upvalues: u2 (copy), u1 (copy)
    for i, _ in pairs(u2) do
        u1.stop(i);
    end;
end;

function u1.findCompatibleObjects(p24) -- Line: 222
    local v25 = {};

    if p24:IsA("ParticleEmitter") or (p24:IsA("Beam") or (p24:IsA("Decal") or (p24:IsA("ImageLabel") or p24:IsA("ImageButton")))) then
        table.insert(v25, p24);
    end;

    for _, child in pairs(p24:GetChildren()) do
        if child:IsA("ParticleEmitter") or (child:IsA("Beam") or (child:IsA("Decal") or (child:IsA("ImageLabel") or child:IsA("ImageButton")))) then
            table.insert(v25, child);
        end;

        if child:IsA("SurfaceGui") then
            local ImageLabel = child:FindFirstChild("ImageLabel");

            if ImageLabel then
                table.insert(v25, ImageLabel);
            end;
        end;
    end;

    return v25;
end;

function u1.flipbookMultiple(p26, u27, u28) -- Line: 251
    -- upvalues: u1 (copy)
    local v29 = {};

    for _, v in pairs(p26) do
        local success, result = pcall(function() -- Line: 255
            -- upvalues: u1 (ref), v (copy), u27 (copy), u28 (copy)
            return u1.flipbook(v, u27, u28);
        end);

        if success then
            table.insert(v29, result);
        else
            warn("Failed to create flipbook for instance: " .. tostring(v) .. " - " .. result);
        end;
    end;

    return v29;
end;

return u1;