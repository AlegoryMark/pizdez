-- ModuleScript: Particles
-- Path: ReplicatedStorage/Emotes/VFX/VfxMods/Vegetable/Misc/Part_Icles/Particles

-- Decompiled with Potassium's decompiler.

local u1 = {};

local function alive(p2) -- Line: 3
    if p2 then
        p2 = p2.Parent ~= nil;
    end;

    return p2;
end;

local function delayIfAlive(u3, p4, u5) -- Line: 7
    task.delay(p4 or 0.001, function() -- Line: 8
        -- upvalues: u3 (copy), u5 (copy)
        local v6 = u3;

        if v6 then
            v6 = v6.Parent ~= nil;
        end;

        if v6 then
            u5();
        end;
    end);
end;

local function setEnabledForDuration(p7, p8) -- Line: 15
    local v9;

    if p7 then
        v9 = p7.Parent ~= nil;
    else
        v9 = p7;
    end;

    if not v9 then
        return;
    end;

    p7.Enabled = true;
    task.wait(p8);
    local v10;

    if p7 then
        v10 = p7.Parent ~= nil;
    else
        v10 = p7;
    end;

    if v10 then
        p7.Enabled = false;
    end;
end;

function u1.Emit(p11: userdata) -- Line: 26
    local v12;

    if p11 then
        v12 = p11.Parent ~= nil;
    else
        v12 = p11;
    end;

    if not v12 then
        return;
    end;

    for _, descendant in p11:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            local Attribute = descendant:GetAttribute("EmitDelay");

            local function u13() -- Line: 32
                -- upvalues: descendant (copy)
                descendant:Emit(descendant:GetAttribute("EmitCount"));
            end;

            task.delay(Attribute or 0.001, function() -- Line: 8
                -- upvalues: descendant (copy), u13 (copy)
                local v14 = descendant;

                if v14 then
                    v14 = v14.Parent ~= nil;
                end;

                if v14 then
                    u13();
                end;
            end);
        end;
    end;
end;

function u1.EnableEmit(u15) -- Line: 39
    task.spawn(function() -- Line: 40
        -- upvalues: u15 (copy)
        local v16 = u15;

        if v16 then
            v16 = v16.Parent ~= nil;
        end;

        if not v16 then
            return;
        end;

        for _, descendant in u15:GetDescendants() do
            if descendant:IsA("ParticleEmitter") then
                if descendant:GetAttribute("EmitCount") then
                    local Attribute = descendant:GetAttribute("EmitDelay");

                    local function u17() -- Line: 47
                        -- upvalues: descendant (copy)
                        descendant:Emit(descendant:GetAttribute("EmitCount"));
                    end;

                    task.delay(Attribute or 0.001, function() -- Line: 8
                        -- upvalues: descendant (copy), u17 (copy)
                        local v18 = descendant;

                        if v18 then
                            v18 = v18.Parent ~= nil;
                        end;

                        if v18 then
                            u17();
                        end;
                    end);
                end;

                if descendant:GetAttribute("EmitDuration") then
                    local Attribute = descendant:GetAttribute("EmitDelay");

                    local function u21() -- Line: 52
                        -- upvalues: descendant (copy)
                        descendant = descendant;
                        local Attribute2 = descendant:GetAttribute("EmitDuration");
                        local v19;

                        if descendant then
                            v19 = descendant.Parent ~= nil;
                        end;

                        if not v19 then
                            return;
                        end;

                        descendant.Enabled = true;
                        task.wait(Attribute2);
                        local v20;

                        if descendant then
                            v20 = descendant.Parent ~= nil;
                        end;

                        if v20 then
                            descendant.Enabled = false;
                        end;
                    end;

                    task.delay(Attribute or 0.001, function() -- Line: 8
                        -- upvalues: descendant (copy), u21 (copy)
                        local v22 = descendant;

                        if v22 then
                            v22 = v22.Parent ~= nil;
                        end;

                        if v22 then
                            u21();
                        end;
                    end);
                end;
            elseif descendant:IsA("Trail") and descendant:GetAttribute("EmitDuration") then
                local Attribute = descendant:GetAttribute("EmitDelay");

                local function u25() -- Line: 57
                    -- upvalues: descendant (copy)
                    descendant = descendant;
                    local Attribute2 = descendant:GetAttribute("EmitDuration");
                    local v23;

                    if descendant then
                        v23 = descendant.Parent ~= nil;
                    end;

                    if not v23 then
                        return;
                    end;

                    descendant.Enabled = true;
                    task.wait(Attribute2);
                    local v24;

                    if descendant then
                        v24 = descendant.Parent ~= nil;
                    end;

                    if v24 then
                        descendant.Enabled = false;
                    end;
                end;

                task.delay(Attribute or 0.001, function() -- Line: 8
                    -- upvalues: descendant (copy), u25 (copy)
                    local v26 = descendant;

                    if v26 then
                        v26 = v26.Parent ~= nil;
                    end;

                    if v26 then
                        u25();
                    end;
                end);
            end;
        end;
    end);
end;

function u1.EmitTrail(u27: userdata) -- Line: 65
    if u27:GetAttribute("EmitDuration") then
        local Attribute = u27:GetAttribute("EmitDelay");

        local function u30() -- Line: 67
            -- upvalues: u27 (copy)
            u27 = u27;
            local Attribute2 = u27:GetAttribute("EmitDuration");
            local v28;

            if u27 then
                v28 = u27.Parent ~= nil;
            end;

            if not v28 then
                return;
            end;

            u27.Enabled = true;
            task.wait(Attribute2);
            local v29;

            if u27 then
                v29 = u27.Parent ~= nil;
            end;

            if v29 then
                u27.Enabled = false;
            end;
        end;

        task.delay(Attribute or 0.001, function() -- Line: 8
            -- upvalues: u27 (copy), u30 (copy)
            local v31 = u27;

            if v31 then
                v31 = v31.Parent ~= nil;
            end;

            if v31 then
                u30();
            end;
        end);
    end;
end;

function u1.EnableEmitSingle(u32: userdata) -- Line: 73
    task.spawn(function() -- Line: 74
        -- upvalues: u32 (copy)
        local v33 = u32;

        if v33 then
            v33 = v33.Parent ~= nil;
        end;

        if not v33 then
            return;
        end;

        if u32:IsA("Trail") then
            if u32:GetAttribute("EmitDuration") then
                local u34 = u32;
                local Attribute = u32:GetAttribute("EmitDelay");

                local function u37() -- Line: 80
                    -- upvalues: u32 (ref)
                    u32 = u32;
                    local Attribute2 = u32:GetAttribute("EmitDuration");
                    local v35;

                    if u32 then
                        v35 = u32.Parent ~= nil;
                    end;

                    if not v35 then
                        return;
                    end;

                    u32.Enabled = true;
                    task.wait(Attribute2);
                    local v36;

                    if u32 then
                        v36 = u32.Parent ~= nil;
                    end;

                    if v36 then
                        u32.Enabled = false;
                    end;
                end;

                task.delay(Attribute or 0.001, function() -- Line: 8
                    -- upvalues: u34 (copy), u37 (copy)
                    local v38 = u34;

                    if v38 then
                        v38 = v38.Parent ~= nil;
                    end;

                    if v38 then
                        u37();
                    end;
                end);
            end;
        elseif u32:IsA("ParticleEmitter") then
            if u32:GetAttribute("EmitCount") then
                local u39 = u32;
                local Attribute = u32:GetAttribute("EmitDelay");

                local function u40() -- Line: 86
                    -- upvalues: u32 (ref)
                    u32:Emit(u32:GetAttribute("EmitCount"));
                end;

                task.delay(Attribute or 0.001, function() -- Line: 8
                    -- upvalues: u39 (copy), u40 (copy)
                    local v41 = u39;

                    if v41 then
                        v41 = v41.Parent ~= nil;
                    end;

                    if v41 then
                        u40();
                    end;
                end);
            end;

            if u32:GetAttribute("EmitDuration") then
                local u42 = u32;
                local Attribute = u32:GetAttribute("EmitDelay");

                local function u45() -- Line: 91
                    -- upvalues: u32 (ref)
                    u32 = u32;
                    local Attribute2 = u32:GetAttribute("EmitDuration");
                    local v43;

                    if u32 then
                        v43 = u32.Parent ~= nil;
                    end;

                    if not v43 then
                        return;
                    end;

                    u32.Enabled = true;
                    task.wait(Attribute2);
                    local v44;

                    if u32 then
                        v44 = u32.Parent ~= nil;
                    end;

                    if v44 then
                        u32.Enabled = false;
                    end;
                end;

                task.delay(Attribute or 0.001, function() -- Line: 8
                    -- upvalues: u42 (copy), u45 (copy)
                    local v46 = u42;

                    if v46 then
                        v46 = v46.Parent ~= nil;
                    end;

                    if v46 then
                        u45();
                    end;
                end);
            end;
        end;
    end);
end;

function u1.EnableEmitChildrenAndRepeatForAttachments(u47) -- Line: 99
    -- upvalues: u1 (copy)
    task.spawn(function() -- Line: 100
        -- upvalues: u47 (copy), u1 (ref)
        local v48 = u47;

        if v48 then
            v48 = v48.Parent ~= nil;
        end;

        if not v48 then
            return;
        end;

        for _, child in u47:GetChildren() do
            u1.EnableEmitSingle(child);

            if child:IsA("Attachment") then
                u1.EnableEmitChildrenAndRepeatForAttachments(child);
            end;
        end;
    end);
end;

return u1;