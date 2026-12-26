-- ModuleScript: TweenFlipbook
-- Path: ReplicatedStorage/Emotes/VFX/Lib2/TweenFlipbook

-- Decompiled with Potassium's decompiler.

return function(u1: userdata, u2: any, p3: any, u4: any) -- Line: 1
    local v5 = p3 or TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.Out);
    u1:IsA("ImageLabel");

    local function updateTexture(p6) -- Line: 7
        -- upvalues: u2 (copy), u1 (copy)
        local u7 = u2[p6];

        if u7 then
            pcall(function() -- Line: 10
                -- upvalues: u1 (ref), u7 (copy)
                if u1:IsA("ImageLabel") then
                    u1.Image = u7;

                    return;
                end;

                if u1:IsA("ParticleEmitter") or (u1:IsA("Beam") or (u1:IsA("Decal") or u1:IsA("Trail"))) then
                    u1.Texture = u7;
                end;
            end);
        end;
    end;

    local NumberValue = Instance.new("NumberValue");
    NumberValue.Value = 1;
    local v8 = game.TweenService:Create(NumberValue, v5, {
        Value = #u2
    });
    v8:Play();
    local u11 = NumberValue.Changed:Connect(function(p9) -- Line: 26
        -- upvalues: u2 (copy), u1 (copy)
        local u10 = u2[math.floor(p9)];

        if u10 then
            pcall(function() -- Line: 10
                -- upvalues: u1 (ref), u10 (copy)
                if u1:IsA("ImageLabel") then
                    u1.Image = u10;

                    return;
                end;

                if u1:IsA("ParticleEmitter") or (u1:IsA("Beam") or (u1:IsA("Decal") or u1:IsA("Trail"))) then
                    u1.Texture = u10;
                end;
            end);
        end;
    end);
    local u12 = nil;
    u12 = v8.Completed:Connect(function() -- Line: 29
        -- upvalues: NumberValue (copy), u4 (copy), u11 (copy), u12 (ref)
        NumberValue:Destroy();

        if u4 then
            task.spawn(u4);
        end;

        u11:Disconnect();
        u12:Disconnect();
    end);

    return v8;
end;