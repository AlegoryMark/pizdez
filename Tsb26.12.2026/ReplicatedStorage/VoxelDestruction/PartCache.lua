-- ModuleScript: PartCache
-- Path: ReplicatedStorage/VoxelDestruction/PartCache

-- Decompiled with Potassium's decompiler.

local CFrame_new_ret = CFrame.new(0, 10000, 0);

local function move_to_new_state(p1: any, p2: table, p3: string) -- Line: 43
    local state = p2.state;

    if p2.prev ~= nil then
        p2.prev.next = p2.next;
    end;

    if p2.next then
        p2.next.prev = p2.prev;
    end;

    if p1[state] == p2 then
        p1[state] = p2.next;
    end;

    p2.next = p1[p3];
    p2.prev = nil;

    if p1[p3] then
        p1[p3].prev = p2;
    end;

    p2.state = p3;
    p1[p3] = p2;
end;

local u4 = {};
u4.__index = u4;

function u4.new(p5, p6) -- Line: 67
    -- upvalues: u4 (copy)
    local v7 = setmetatable({
        destroyed = false,
        amount = 0,
        template = p5,
        parent = p6,
        elements = {}
    }, u4);
    local v8;

    if p5.Archivable == false then
        p5.Archivable = true;
        v8 = p5:Clone();
        p5.Archivable = false;
    else
        v8 = p5;
    end;

    if v8:IsA("Model") then
        if v8.PrimaryPart ~= nil then
            v8.PrimaryPart.Anchored = true;
        end;
    elseif v8:IsA("BasePart") then
        v8.Anchored = true;
    end;

    v8.Parent = nil;
    v7:ExpandCache();

    return v7;
end;

function u4.ExpandCache(p9, p10) -- Line: 102
    -- upvalues: CFrame_new_ret (copy)
    if p9.destroyed == true then
        error("Cannot Expand() a destroyed PartCache");
    end;

    local v11 = p10 or 20;
    local _ = p9.amount == 0;
    p9.amount = p9.amount + v11;
    local v12 = p9.template:IsA("Model");
    local v13 = {};
    local v14 = {};

    for i = 1, v11 do
        local v15 = p9.template:Clone();

        if v12 then
            v15:PivotTo(CFrame_new_ret);
        else
            table.insert(v13, v15);
            table.insert(v14, CFrame_new_ret);
        end;

        v15.Parent = p9.parent;
        local v16 = {
            element = v15
        };
        p9.elements[v15] = v16;
        local state = v16.state;

        if v16.prev ~= nil then
            v16.prev.next = v16.next;
        end;

        if v16.next then
            v16.next.prev = v16.prev;
        end;

        if p9[state] == v16 then
            p9[state] = v16.next;
        end;

        v16.next = p9.available;
        v16.prev = nil;

        if p9.available then
            p9.available.prev = v16;
        end;

        v16.state = "available";
        p9.available = v16;
        local _ = i;
    end;

    if v12 == false then
        workspace:BulkMoveTo(v13, v14);
    end;
end;

function u4.Get(p17) -- Line: 140
    if p17.destroyed == true then
        error("Cannot Get() to a destroyed PartCache");
    end;

    local v18;

    if p17.cleaning == nil then
        if p17.available == nil then
            p17:ExpandCache();
            v18 = p17.available;
        else
            v18 = p17.available;
        end;
    else
        v18 = p17.cleaning;
    end;

    local state = v18.state;

    if v18.prev ~= nil then
        v18.prev.next = v18.next;
    end;

    if v18.next then
        v18.next.prev = v18.prev;
    end;

    if p17[state] == v18 then
        p17[state] = v18.next;
    end;

    v18.next = p17.unavailable;
    v18.prev = nil;

    if p17.unavailable then
        p17.unavailable.prev = v18;
    end;

    v18.state = "unavailable";
    p17.unavailable = v18;

    return v18.element;
end;

function u4.Return(u19, p20) -- Line: 160
    -- upvalues: CFrame_new_ret (copy)
    if u19.destroyed == true then
        error("Cannot Return() to a destroyed PartCache");
    end;

    if u19.cleaning_thread == nil then
        u19.cleaning_thread = task.defer(function() -- Line: 164
            -- upvalues: u19 (copy), CFrame_new_ret (ref)
            u19.cleaning_thread = nil;
            local v21 = u19.template:IsA("Model");
            local v22 = {};
            local v23 = {};

            while u19.cleaning ~= nil do
                if v21 == true then
                    u19.cleaning.element:PivotTo(CFrame_new_ret);
                else
                    local element = u19.cleaning.element;
                    element.Anchored = true;
                    table.insert(v22, element);
                    table.insert(v23, CFrame_new_ret);
                end;

                local v24 = u19;
                local cleaning = u19.cleaning;
                local state = cleaning.state;

                if cleaning.prev ~= nil then
                    cleaning.prev.next = cleaning.next;
                end;

                if cleaning.next then
                    cleaning.next.prev = cleaning.prev;
                end;

                if v24[state] == cleaning then
                    v24[state] = cleaning.next;
                end;

                cleaning.next = v24.available;
                cleaning.prev = nil;

                if v24.available then
                    v24.available.prev = cleaning;
                end;

                cleaning.state = "available";
                v24.available = cleaning;
            end;

            if v21 == false then
                workspace:BulkMoveTo(v22, v23);
            end;
        end);
    end;

    local v25 = u19.elements[p20];

    if v25 == nil then
        error((`Cannot return a part that does not exist in PartCache: {p20:GetFullName()}`));
    end;

    local state = v25.state;

    if v25.prev ~= nil then
        v25.prev.next = v25.next;
    end;

    if v25.next then
        v25.next.prev = v25.prev;
    end;

    if u19[state] == v25 then
        u19[state] = v25.next;
    end;

    v25.next = u19.cleaning;
    v25.prev = nil;

    if u19.cleaning then
        u19.cleaning.prev = v25;
    end;

    v25.state = "cleaning";
    u19.cleaning = v25;
end;

function u4.Destroy(p26) -- Line: 202
    if p26.destroyed == true then
        return;
    end;

    p26.destroyed = true;

    if p26.cleaning_thread ~= nil then
        task.cancel(p26.cleaning_thread);
    end;

    for _, v in p26.elements do
        v.element:Destroy();
        v.next = nil;
        v.prev = nil;
    end;

    table.clear(p26.elements);
    p26.template:Destroy();
    p26.cleaning = nil;
    p26.available = nil;
    p26.unavailable = nil;
end;

return u4;