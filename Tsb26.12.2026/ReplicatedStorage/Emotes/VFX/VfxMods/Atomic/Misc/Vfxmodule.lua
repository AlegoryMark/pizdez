-- ModuleScript: Vfxmodule
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Atomic/Misc/Vfxmodule

-- Decompiled with Potassium's decompiler.

game:GetService("ReplicatedStorage");
game:GetService("Debris");
game:GetService("TweenService");
local RunService = game:GetService("RunService");

return {
    worldpreload = function() -- Line: 11, Name: worldpreload
        local Folder = Instance.new("Folder");
        Folder.Name = "worldpreload";
        Folder.Parent = game.Workspace;
        local Part = Instance.new("Part", Folder);
        Part.Position = Vector3.new(0, -200, 0);
        Part.Anchored = true;

        for _, descendant in game.Workspace:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                Instance.new("Decal", Part).Texture = descendant.Texture;
            end;
        end;
    end,

    textureflipbook = function(u1: userdata, u2: table, u3: number) -- Line: 33, Name: textureflipbook
        if not (u1 and (u1:IsA("Decal") or (u1:IsA("Beam") or u1:IsA("ParticleEmitter")))) then
            warn("Flipbook only works with instances that have a \'Texture\' property");

            return;
        end;

        if type(u2) ~= "table" or #u2 == 0 then
            warn("Flipbook requires a non-empty texture table");

            return;
        end;

        if u3 <= 0 then
            warn("Flipbook requires duration > 0");

            return;
        end;

        local os_clock_ret = os.clock();
        local u4 = #u2;
        local u5 = u3 / u4;
        task.spawn(function() -- Line: 54
            -- upvalues: os_clock_ret (copy), u3 (copy), u1 (copy), u2 (copy), u4 (copy), u5 (copy)
            while true do
                local v6 = os.clock() - os_clock_ret;

                if u3 <= v6 then
                    break;
                end;

                u1.Texture = u2[math.floor(v6 / u5) + 1];
                task.wait(0.01);
            end;

            u1.Texture = u2[u4];
        end);
    end,

    textureflipbookLoop = function(u7: userdata, u8: table, p9: number) -- Line: 73, Name: textureflipbookLoop
        -- upvalues: RunService (copy)
        if not (u7 and (u7:IsA("Decal") or (u7:IsA("Beam") or u7:IsA("ParticleEmitter")))) then
            warn("Flipbook only works with instances that have a \'Texture\' property");

            return;
        end;

        if type(u8) ~= "table" or #u8 == 0 then
            warn("Flipbook requires a non-empty texture table");

            return;
        end;

        if p9 > 0 then
            local u10 = #u8;
            local u11 = u10 / p9;
            local u13 = {
                _running = true,

                Stop = function(p12) -- Line: 93, Name: Stop
                    p12._running = false;
                end
            };
            task.spawn(function() -- Line: 97
                -- upvalues: u13 (copy), RunService (ref), u11 (copy), u10 (copy), u7 (copy), u8 (copy)
                local v14 = 0;
                local v15 = 1;

                while u13._running do
                    v14 = v14 + RunService.Heartbeat:Wait();
                    local math_floor_ret = math.floor(v14 * u11);

                    if math_floor_ret > 0 then
                        v15 = v15 + math_floor_ret;
                        v14 = v14 - math_floor_ret / u11;

                        if u10 < v15 then
                            v15 = (v15 - 1) % u10 + 1;
                        end;

                        u7.Texture = u8[v15];
                    end;
                end;
            end);

            return u13;
        end;

        warn("Flipbook requires duration > 0");
    end,

    TexturePreload = function(p16) -- Line: 125, Name: TexturePreload
        local Workspace = game:GetService("Workspace");
        local Folder = Instance.new("Folder");
        Folder.Name = "TextureParts";
        Folder.Parent = Workspace;
        print("Generating " .. #p16 .. " texture parts...");

        local function createPartWithDecal(p17, p18) -- Line: 141
            -- upvalues: Folder (copy)
            local Part = Instance.new("Part");
            Part.Name = "TexturePart_" .. tostring(p17):gsub("rbxassetid://", ""):gsub("rbxasset://textures/", "");
            Part.Size = Vector3.new(4, 4, 0.2);
            Part.Position = Vector3.new(0, -300, 0);
            Part.Anchored = true;
            Part.BrickColor = BrickColor.new("Medium stone grey");
            Part.Material = Enum.Material.SmoothPlastic;
            Part.Parent = Folder;
            local Decal = Instance.new("Decal");
            Decal.Name = "TextureDecal";
            Decal.Texture = p17;
            Decal.Face = Enum.NormalId.Front;
            Decal.Parent = Part;

            return Part;
        end;

        for i, v in ipairs(p16) do
            local math_floor_ret = math.floor((i - 1) / 5);
            createPartWithDecal(v, (Vector3.new((i - 1) % 5 * 1, 5, -math_floor_ret * 1)));
        end;

        print("Finished creating all texture parts!");
        print("Parts are organized in the \'" .. Folder.Name .. "\' folder in Workspace");
    end
};