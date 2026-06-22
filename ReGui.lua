type table__DARKLUA_TYPE_a = {[any]: any}
type table__DARKLUA_TYPE_b = {[any]: any}
type ObjectTable__DARKLUA_TYPE_c = {[GuiObject]: any}
type AnimationTween__DARKLUA_TYPE_d = {Object: Instance, NoAnimation: boolean?, Tweeninfo: TweenInfo?, StartProperties: table__DARKLUA_TYPE_b?, EndProperties: table__DARKLUA_TYPE_b, Completed: (() -> any?)?}
type Animate__DARKLUA_TYPE_e = {NoAnimation: boolean?, Objects: ObjectTable__DARKLUA_TYPE_c, Tweeninfo: TweenInfo?, Completed: () -> any}
type HeaderCollapseToggle__DARKLUA_TYPE_f = {Rotations: {Open: number?, Closed: number?}?, Toggle: GuiObject, NoAnimation: boolean?, Collapsed: boolean, Tweeninfo: TweenInfo?}
type HeaderCollapse__DARKLUA_TYPE_g = {Collapsed: boolean, ClosedSize: UDim2, OpenSize: UDim2, Toggle: Instance, Resize: Instance?, Hide: Instance?, NoAnimation: boolean?, NoAutomaticSize: boolean?, Tweeninfo: TweenInfo?, IconOnly: boolean?, Completed: (() -> any)?, IconRotations: {Open: number?, Closed: number?}?}
type SignalClass__DARKLUA_TYPE_h = {Connections: {[number]: (...any) -> nil}, Fire: (SignalClass__DARKLUA_TYPE_h, ...any) -> nil, GetConnections: (SignalClass__DARKLUA_TYPE_h) -> table__DARKLUA_TYPE_i, Connect: (SignalClass__DARKLUA_TYPE_h, (...any) -> nil) -> table__DARKLUA_TYPE_i, DisconnectConnections: (SignalClass__DARKLUA_TYPE_h) -> nil}
type table__DARKLUA_TYPE_i = {[any]: any}
type ThemeData__DARKLUA_TYPE_j = {[string]: any}
type table__DARKLUA_TYPE_k = {[any]: any}
type FlagFunc__DARKLUA_TYPE_l = {Data: {Class: {}, WindowClass: table__DARKLUA_TYPE_k?}, Object: GuiObject}

local a = {
    cache = {}::any,
}

do
    do
        local function __modImpl()
            local b = '8.0'
            local c = cloneref or function(c): Instance
                return c
            end
            local d = {
                Theme = {
                    Syntax = {
                        Text = Color3.fromRGB(204, 204, 204),
                        Background = Color3.fromRGB(20, 20, 20),
                        Selection = Color3.fromRGB(255, 255, 255),
                        SelectionBack = Color3.fromRGB(102, 161, 255),
                        Operator = Color3.fromRGB(204, 204, 204),
                        Number = Color3.fromRGB(255, 198, 0),
                        String = Color3.fromRGB(172, 240, 148),
                        Comment = Color3.fromRGB(102, 102, 102),
                        Keyword = Color3.fromRGB(248, 109, 124),
                        BuiltIn = Color3.fromRGB(132, 214, 247),
                        LocalMethod = Color3.fromRGB(253, 251, 172),
                        LocalProperty = Color3.fromRGB(97, 161, 241),
                        Nil = Color3.fromRGB(255, 198, 0),
                        Bool = Color3.fromRGB(255, 198, 0),
                        Function = Color3.fromRGB(248, 109, 124),
                        Local = Color3.fromRGB(248, 109, 124),
                        Self = Color3.fromRGB(248, 109, 124),
                        FunctionName = Color3.fromRGB(253, 251, 172),
                        Bracket = Color3.fromRGB(204, 204, 204),
                    },
                },
            }
            local e = setmetatable({}, {
                __index = function(e, f: string)
                    local g = game:GetService(f)

                    return c(g)
                end,
            })
            local f = {
                StartAndEnd = {
                    Enum.UserInputType.MouseButton1,
                    Enum.UserInputType.Touch,
                },
                Movement = {
                    Enum.UserInputType.MouseMovement,
                    Enum.UserInputType.Touch,
                },
            }
            local g: Players = e.Players
            local h: UserInputService = e.UserInputService
            local i: RunService = e.RunService
            local j: TweenService = e.TweenService
            local k = c(g.LocalPlayer)
            local l = c(k:GetMouse())

            local function Merge(m, n)
                for o, p in next, n do
                    m[o] = p
                end

                return m
            end
            local function InputTypeAllowed(m, n: string)
                local o = m.UserInputType

                return table.find(f[n], o)
            end
            local function NewInstance(...)
                return c(Instance.new(...))
            end
            local function createSimple(m, n)
                local o = NewInstance(m)

                for p, q in next, n do
                    o[p] = q
                end

                return o
            end

            local m = {}
            local n = NewInstance'Frame'

            m.CheckMouseInGui = function(o)
                if o == nil then
                    return false
                end

                local p = o.AbsolutePosition
                local q = o.AbsoluteSize

                return l.X >= p.X and l.X < p.X + q.X and l.Y >= p.Y and l.Y < p.Y + q.Y
            end
            m.Signal = (function()
                local o = {}
                local p = function(p)
                    local q = table.find(p.Signal.Connections, p)

                    if q then
                        table.remove(p.Signal.Connections, q)
                    end
                end

                o.Connect = function(q, r)
                    if type(r) ~= 'function' then
                        error'Attempt to connect a non-function'
                    end

                    local s = {
                        Signal = q,
                        Func = r,
                        Disconnect = p,
                    }

                    q.Connections[#q.Connections + 1] = s

                    return s
                end
                o.Fire = function(q, ...)
                    for r, s in next, q.Connections do
                        xpcall(coroutine.wrap(s.Func), function(t)
                            warn(t .. '\n' .. debug.traceback())
                        end, ...)
                    end
                end

                local q = {
                    __index = o,
                    __tostring = function(q)
                        return 'Signal: ' .. tostring(#q.Connections) .. ' Connections'
                    end,
                }

                local function new()
                    local r = {}

                    r.Connections = {}

                    return setmetatable(r, q)
                end

                return {new = new}
            end)()
            m.CreateArrow = function(o, p, q)
                local r = p
                local s = createSimple('Frame', {
                    BackgroundTransparency = 1,
                    Name = 'Arrow',
                    Size = UDim2.new(0, o, 0, o),
                })

                if q == 'up' then
                    for t = 1, p do
                        createSimple('Frame', {
                            BackgroundColor3 = Color3.new(0.8627450980392157, 0.8627450980392157, 0.8627450980392157),
                            BorderSizePixel = 0,
                            Position = UDim2.new(0, math.floor(o / 2) - (t - 1), 0, math.floor(o / 2) + t - math.floor(r / 2) - 1),
                            Size = UDim2.new(0, t + (t - 1), 0, 1),
                            Parent = s,
                        })
                    end

                    return s
                elseif q == 'down' then
                    for t = 1, p do
                        createSimple('Frame', {
                            BackgroundColor3 = Color3.new(0.8627450980392157, 0.8627450980392157, 0.8627450980392157),
                            BorderSizePixel = 0,
                            Position = UDim2.new(0, math.floor(o / 2) - (t - 1), 0, math.floor(o / 2) - t + math.floor(r / 2) + 1),
                            Size = UDim2.new(0, t + (t - 1), 0, 1),
                            Parent = s,
                        })
                    end

                    return s
                elseif q == 'left' then
                    for t = 1, p do
                        createSimple('Frame', {
                            BackgroundColor3 = Color3.new(0.8627450980392157, 0.8627450980392157, 0.8627450980392157),
                            BorderSizePixel = 0,
                            Position = UDim2.new(0, math.floor(o / 2) + t - math.floor(r / 2) - 1, 0, math.floor(o / 2) - (t - 1)),
                            Size = UDim2.new(0, 1, 0, t + (t - 1)),
                            Parent = s,
                        })
                    end

                    return s
                elseif q == 'right' then
                    for t = 1, p do
                        createSimple('Frame', {
                            BackgroundColor3 = Color3.new(0.8627450980392157, 0.8627450980392157, 0.8627450980392157),
                            BorderSizePixel = 0,
                            Position = UDim2.new(0, math.floor(o / 2) - t + math.floor(r / 2) + 1, 0, math.floor(o / 2) - (t - 1)),
                            Size = UDim2.new(0, 1, 0, t + (t - 1)),
                            Parent = s,
                        })
                    end

                    return s
                end

                error''
            end
            m.FastWait = (function(o)
                task.wait(o)
            end)
            m.ScrollBar = (function()
                local o = {}
                local p = m.CheckMouseInGui
                local q = m.CreateArrow

                local function drawThumb(r)
                    local s = r.TotalSpace
                    local t = r.VisibleSpace
                    local u = r.GuiElems.ScrollThumb
                    local v = r.GuiElems.ScrollThumbFrame

                    if not (r:CanScrollUp() or r:CanScrollDown()) then
                        u.Visible = false
                    else
                        u.Visible = true
                    end
                    if r.Horizontal then
                        u.Size = UDim2.new(t / s, 0, 1, 0)

                        if u.AbsoluteSize.X < 10 then
                            u.Size = UDim2.new(0, 10, 1, 0)
                        end

                        local w = v.AbsoluteSize.X
                        local x = u.AbsoluteSize.X

                        u.Position = UDim2.new(r:GetScrollPercent() * (w - x) / w, 0, 0, 0)
                    else
                        u.Size = UDim2.new(1, 0, t / s, 0)

                        if u.AbsoluteSize.Y < 10 then
                            u.Size = UDim2.new(1, 0, 0, 10)
                        end

                        local w = v.AbsoluteSize.Y
                        local x = u.AbsoluteSize.Y

                        u.Position = UDim2.new(0, 0, r:GetScrollPercent() * (w - x) / w, 0)
                    end
                end
                local function createFrame(r)
                    local s = createSimple('Frame', {
                        Style = 0,
                        Active = true,
                        AnchorPoint = Vector2.new(0, 0),
                        BackgroundColor3 = Color3.new(0.35294118523598, 0.35294118523598, 0.35294118523598),
                        BackgroundTransparency = 0,
                        BorderColor3 = Color3.new(0.10588236153126, 0.16470588743687, 0.20784315466881),
                        BorderSizePixel = 0,
                        ClipsDescendants = false,
                        Draggable = false,
                        Position = UDim2.new(1, -10, 0, 0),
                        Rotation = 0,
                        Selectable = false,
                        Size = UDim2.new(0, 10, 1, 0),
                        SizeConstraint = 0,
                        Visible = true,
                        ZIndex = 1,
                        Name = 'ScrollBar',
                    })
                    local t
                    local u

                    if r.Horizontal then
                        s.Size = UDim2.new(1, 0, 0, 10)
                        t = createSimple('ImageButton', {
                            Parent = s,
                            Name = 'Left',
                            Size = UDim2.new(0, 10, 0, 10),
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            AutoButtonColor = false,
                        })
                        q(10, 4, 'left').Parent = t
                        u = createSimple('ImageButton', {
                            Parent = s,
                            Name = 'Right',
                            Position = UDim2.new(1, -10, 0, 0),
                            Size = UDim2.new(0, 10, 0, 10),
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            AutoButtonColor = false,
                        })
                        q(10, 4, 'right').Parent = u
                    else
                        s.Size = UDim2.new(0, 10, 1, 0)
                        t = createSimple('ImageButton', {
                            Parent = s,
                            Name = 'Up',
                            Size = UDim2.new(0, 10, 0, 10),
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            AutoButtonColor = false,
                        })
                        q(10, 4, 'up').Parent = t
                        u = createSimple('ImageButton', {
                            Parent = s,
                            Name = 'Down',
                            Position = UDim2.new(0, 0, 1, -10),
                            Size = UDim2.new(0, 10, 0, 10),
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            AutoButtonColor = false,
                        })
                        q(10, 4, 'down').Parent = u
                    end

                    local v = createSimple('Frame', {
                        BackgroundTransparency = 1,
                        Parent = s,
                    })

                    if r.Horizontal then
                        v.Position = UDim2.new(0, 10, 0, 0)
                        v.Size = UDim2.new(1, -20, 1, 0)
                    else
                        v.Position = UDim2.new(0, 0, 0, 10)
                        v.Size = UDim2.new(1, 0, 1, -20)
                    end

                    local w = createSimple('Frame', {
                        BackgroundColor3 = Color3.new(0.47058823529411764, 0.47058823529411764, 0.47058823529411764),
                        BorderSizePixel = 0,
                        Parent = v,
                    })
                    local x = createSimple('Frame', {
                        BackgroundTransparency = 1,
                        Name = 'Markers',
                        Size = UDim2.new(1, 0, 1, 0),
                        Parent = v,
                    })
                    local y = false
                    local z = false
                    local A = false

                    t.InputBegan:Connect(function(B)
                        if InputTypeAllowed(B, 'Movement') and not y and r:CanScrollUp() then
                            t.BackgroundTransparency = 0.8
                        end
                        if not InputTypeAllowed(B, 'StartAndEnd') or not r:CanScrollUp() then
                            return
                        end

                        y = true
                        t.BackgroundTransparency = 0.5

                        if r:CanScrollUp() then
                            r:ScrollUp()
                            r.Scrolled:Fire()
                        end

                        local C = tick()
                        local D

                        D = h.InputEnded:Connect(function(E)
                            if not InputTypeAllowed(E, 'StartAndEnd') then
                                return
                            end

                            D:Disconnect()

                            if p(t) and r:CanScrollUp() then
                                t.BackgroundTransparency = 0.8
                            else
                                t.BackgroundTransparency = 1
                            end

                            y = false
                        end)

                        while y do
                            if tick() - C >= 0.3 and r:CanScrollUp() then
                                r:ScrollUp()
                                r.Scrolled:Fire()
                            end

                            wait()
                        end
                    end)
                    t.InputEnded:Connect(function(B)
                        if InputTypeAllowed(B, 'Movement') and not y then
                            t.BackgroundTransparency = 1
                        end
                    end)
                    u.InputBegan:Connect(function(B)
                        if InputTypeAllowed(B, 'Movement') and not y and r:CanScrollDown() then
                            u.BackgroundTransparency = 0.8
                        end
                        if not InputTypeAllowed(B, 'StartAndEnd') or not r:CanScrollDown() then
                            return
                        end

                        y = true
                        u.BackgroundTransparency = 0.5

                        if r:CanScrollDown() then
                            r:ScrollDown()
                            r.Scrolled:Fire()
                        end

                        local C = tick()
                        local D

                        D = h.InputEnded:Connect(function(E)
                            if not InputTypeAllowed(E, 'StartAndEnd') then
                                return
                            end

                            D:Disconnect()

                            if p(u) and r:CanScrollDown() then
                                u.BackgroundTransparency = 0.8
                            else
                                u.BackgroundTransparency = 1
                            end

                            y = false
                        end)

                        while y do
                            if tick() - C >= 0.3 and r:CanScrollDown() then
                                r:ScrollDown()
                                r.Scrolled:Fire()
                            end

                            wait()
                        end
                    end)
                    u.InputEnded:Connect(function(B)
                        if InputTypeAllowed(B, 'Movement') and not y then
                            u.BackgroundTransparency = 1
                        end
                    end)
                    w.InputBegan:Connect(function(B)
                        if InputTypeAllowed(B, 'Movement') and not z then
                            w.BackgroundTransparency = 0.2
                            w.BackgroundColor3 = r.ThumbSelectColor
                        end
                        if not InputTypeAllowed(B, 'StartAndEnd') then
                            return
                        end

                        local C = r.Horizontal and 'X' or 'Y'
                        local D

                        y = false
                        A = false
                        z = true
                        w.BackgroundTransparency = 0

                        local E = l[C] - w.AbsolutePosition[C]
                        local F
                        local G

                        F = h.InputEnded:Connect(function(H)
                            if not InputTypeAllowed(H, 'StartAndEnd') then
                                return
                            end

                            F:Disconnect()

                            if G then
                                G:Disconnect()
                            end
                            if p(w) then
                                w.BackgroundTransparency = 0.2
                            else
                                w.BackgroundTransparency = 0
                                w.BackgroundColor3 = r.ThumbColor
                            end

                            z = false
                        end)

                        r:Update()

                        G = h.InputChanged:Connect(function(H)
                            if InputTypeAllowed(H, 'Movement') and z and F.Connected then
                                local I = v.AbsoluteSize[C] - w.AbsoluteSize[C]
                                local J = l[C] - v.AbsolutePosition[C] - E

                                if J > I then
                                    J = I
                                elseif J < 0 then
                                    J = 0
                                end
                                if D ~= J then
                                    D = J

                                    r:ScrollTo(math.floor(0.5 + J / I * (r.TotalSpace - r.VisibleSpace)))
                                end

                                wait()
                            end
                        end)
                    end)
                    w.InputEnded:Connect(function(B)
                        if InputTypeAllowed(B, 'Movement') and not z then
                            w.BackgroundTransparency = 0
                            w.BackgroundColor3 = r.ThumbColor
                        end
                    end)
                    v.InputBegan:Connect(function(B)
                        if not InputTypeAllowed(B, 'StartAndEnd') or p(w) then
                            return
                        end

                        local C = r.Horizontal and 'X' or 'Y'
                        local D = 0

                        if l[C] >= w.AbsolutePosition[C] + w.AbsoluteSize[C] then
                            D = 1
                        end

                        local function doTick()
                            local E = r.VisibleSpace - 1

                            if D == 0 and l[C] < w.AbsolutePosition[C] then
                                r:ScrollTo(r.Index - E)
                            elseif D == 1 and l[C] >= w.AbsolutePosition[C] + w.AbsoluteSize[C] then
                                r:ScrollTo(r.Index + E)
                            end
                        end

                        z = false
                        A = true

                        doTick()

                        local E = tick()
                        local F

                        F = h.InputEnded:Connect(function(G)
                            if not InputTypeAllowed(G, 'StartAndEnd') then
                                return
                            end

                            F:Disconnect()

                            A = false
                        end)

                        while A do
                            if tick() - E >= 0.3 and p(v) then
                                doTick()
                            end

                            wait()
                        end
                    end)
                    s.MouseWheelForward:Connect(function()
                        r:ScrollTo(r.Index - r.WheelIncrement)
                    end)
                    s.MouseWheelBackward:Connect(function()
                        r:ScrollTo(r.Index + r.WheelIncrement)
                    end)

                    r.GuiElems.ScrollThumb = w
                    r.GuiElems.ScrollThumbFrame = v
                    r.GuiElems.Button1 = t
                    r.GuiElems.Button2 = u
                    r.GuiElems.MarkerFrame = x

                    return s
                end

                o.Update = function(r, s)
                    local t = r.TotalSpace
                    local u = r.VisibleSpace
                    local v = r.GuiElems.Button1
                    local w = r.GuiElems.Button2

                    r.Index = math.clamp(r.Index, 0, math.max(0, t - u))

                    if r.LastTotalSpace ~= r.TotalSpace then
                        r.LastTotalSpace = r.TotalSpace

                        r:UpdateMarkers()
                    end
                    if r:CanScrollUp() then
                        for x, y in pairs(v.Arrow:GetChildren())do
                            y.BackgroundTransparency = 0
                        end
                    else
                        v.BackgroundTransparency = 1

                        for x, y in pairs(v.Arrow:GetChildren())do
                            y.BackgroundTransparency = 0.5
                        end
                    end
                    if r:CanScrollDown() then
                        for x, y in pairs(w.Arrow:GetChildren())do
                            y.BackgroundTransparency = 0
                        end
                    else
                        w.BackgroundTransparency = 1

                        for x, y in pairs(w.Arrow:GetChildren())do
                            y.BackgroundTransparency = 0.5
                        end
                    end

                    drawThumb(r)
                end
                o.UpdateMarkers = function(r)
                    local s = r.GuiElems.MarkerFrame

                    s:ClearAllChildren()

                    for t, u in pairs(r.Markers)do
                        if t < r.TotalSpace then
                            createSimple('Frame', {
                                BackgroundTransparency = 0,
                                BackgroundColor3 = u,
                                BorderSizePixel = 0,
                                Position = r.Horizontal and UDim2.new(t / r.TotalSpace, 0, 1, 
-6) or UDim2.new(1, -6, t / r.TotalSpace, 0),
                                Size = r.Horizontal and UDim2.new(0, 1, 0, 6) or UDim2.new(0, 6, 0, 1),
                                Name = 'Marker' .. tostring(t),
                                Parent = s,
                            })
                        end
                    end
                end
                o.AddMarker = function(r, s, t)
                    r.Markers[s] = t or Color3.new(0, 0, 0)
                end
                o.ScrollTo = function(r, s, t)
                    r.Index = s

                    r:Update()

                    if not t then
                        r.Scrolled:Fire()
                    end
                end
                o.ScrollUp = function(r)
                    r.Index = r.Index - r.Increment

                    r:Update()
                end
                o.ScrollDown = function(r)
                    r.Index = r.Index + r.Increment

                    r:Update()
                end
                o.CanScrollUp = function(r)
                    return r.Index > 0
                end
                o.CanScrollDown = function(r)
                    return r.Index + r.VisibleSpace < r.TotalSpace
                end
                o.GetScrollPercent = function(r)
                    return r.Index / (r.TotalSpace - r.VisibleSpace)
                end
                o.SetScrollPercent = function(r, s)
                    r.Index = math.floor(s * (r.TotalSpace - r.VisibleSpace))

                    r:Update()
                end
                o.Texture = function(r, s)
                    r.ThumbColor = s.ThumbColor or Color3.new(0, 0, 0)
                    r.ThumbSelectColor = s.ThumbSelectColor or Color3.new(0, 0, 0)
                    r.GuiElems.ScrollThumb.BackgroundColor3 = s.ThumbColor or Color3.new(0, 0, 0)
                    r.Gui.BackgroundColor3 = s.FrameColor or Color3.new(0, 0, 0)
                    r.GuiElems.Button1.BackgroundColor3 = s.ButtonColor or Color3.new(0, 0, 0)
                    r.GuiElems.Button2.BackgroundColor3 = s.ButtonColor or Color3.new(0, 0, 0)

                    for t, u in pairs(r.GuiElems.Button1.Arrow:GetChildren())do
                        u.BackgroundColor3 = s.ArrowColor or Color3.new(0, 0, 0)
                    end
                    for t, u in pairs(r.GuiElems.Button2.Arrow:GetChildren())do
                        u.BackgroundColor3 = s.ArrowColor or Color3.new(0, 0, 0)
                    end
                end
                o.SetScrollFrame = function(r, s)
                    if r.ScrollUpEvent then
                        r.ScrollUpEvent:Disconnect()

                        r.ScrollUpEvent = nil
                    end
                    if r.ScrollDownEvent then
                        r.ScrollDownEvent:Disconnect()

                        r.ScrollDownEvent = nil
                    end

                    r.ScrollUpEvent = s.MouseWheelForward:Connect(function()
                        r:ScrollTo(r.Index - r.WheelIncrement)
                    end)
                    r.ScrollDownEvent = s.MouseWheelBackward:Connect(function()
                        r:ScrollTo(r.Index + r.WheelIncrement)
                    end)
                end

                local r = {}

                r.__index = o

                local function new(s)
                    local t = setmetatable({
                        Index = 0,
                        VisibleSpace = 0,
                        TotalSpace = 0,
                        Increment = 1,
                        WheelIncrement = 1,
                        Markers = {},
                        GuiElems = {},
                        Horizontal = s,
                        LastTotalSpace = 0,
                        Scrolled = m.Signal.new(),
                    }, r)

                    t.Gui = createFrame(t)

                    t:Texture{
                        ThumbColor = Color3.fromRGB(60, 60, 60),
                        ThumbSelectColor = Color3.fromRGB(75, 75, 75),
                        ArrowColor = Color3.new(1, 1, 1),
                        FrameColor = Color3.fromRGB(40, 40, 40),
                        ButtonColor = Color3.fromRGB(75, 75, 75),
                    }

                    return t
                end

                return {new = new}
            end)()
            m.CodeFrame = (function()
                local o = {}
                local p = {
                    [1] = 'String',
                    [2] = 'String',
                    [3] = 'String',
                    [4] = 'Comment',
                    [5] = 'Operator',
                    [6] = 'Number',
                    [7] = 'Keyword',
                    [8] = 'BuiltIn',
                    [9] = 'LocalMethod',
                    [10] = 'LocalProperty',
                    [11] = 'Nil',
                    [12] = 'Bool',
                    [13] = 'Function',
                    [14] = 'Local',
                    [15] = 'Self',
                    [16] = 'FunctionName',
                    [17] = 'Bracket',
                }
                local q = {
                    ['nil'] = 11,
                    ['true'] = 12,
                    ['false'] = 12,
                    ['function'] = 13,
                    ['local'] = 14,
                    self = 15,
                }
                local r = {
                    ['and'] = true,
                    ['break'] = true,
                    ['do'] = true,
                    ['else'] = true,
                    ['elseif'] = true,
                    ['end'] = true,
                    ['false'] = true,
                    ['for'] = true,
                    ['function'] = true,
                    ['if'] = true,
                    ['in'] = true,
                    ['local'] = true,
                    ['nil'] = true,
                    ['not'] = true,
                    ['or'] = true,
                    ['repeat'] = true,
                    ['return'] = true,
                    ['then'] = true,
                    ['true'] = true,
                    ['until'] = true,
                    ['while'] = true,
                    plugin = true,
                }
                local s = {
                    delay = true,
                    elapsedTime = true,
                    require = true,
                    spawn = true,
                    tick = true,
                    time = true,
                    typeof = true,
                    UserSettings = true,
                    wait = true,
                    warn = true,
                    game = true,
                    shared = true,
                    script = true,
                    workspace = true,
                    assert = true,
                    collectgarbage = true,
                    error = true,
                    getfenv = true,
                    getmetatable = true,
                    ipairs = true,
                    loadstring = true,
                    newproxy = true,
                    next = true,
                    pairs = true,
                    pcall = true,
                    print = true,
                    rawequal = true,
                    rawget = true,
                    rawset = true,
                    select = true,
                    setfenv = true,
                    setmetatable = true,
                    tonumber = true,
                    tostring = true,
                    type = true,
                    unpack = true,
                    xpcall = true,
                    _G = true,
                    _VERSION = true,
                    coroutine = true,
                    debug = true,
                    math = true,
                    os = true,
                    string = true,
                    table = true,
                    bit32 = true,
                    utf8 = true,
                    Axes = true,
                    BrickColor = true,
                    CFrame = true,
                    Color3 = true,
                    ColorSequence = true,
                    ColorSequenceKeypoint = true,
                    DockWidgetPluginGuiInfo = true,
                    Enum = true,
                    Faces = true,
                    Instance = true,
                    NumberRange = true,
                    NumberSequence = true,
                    NumberSequenceKeypoint = true,
                    PathWaypoint = true,
                    PhysicalProperties = true,
                    Random = true,
                    Ray = true,
                    Rect = true,
                    Region3 = true,
                    Region3int16 = true,
                    TweenInfo = true,
                    UDim = true,
                    UDim2 = true,
                    Vector2 = true,
                    Vector2int16 = true,
                    Vector3 = true,
                    Vector3int16 = true,
                    Drawing = true,
                    syn = true,
                    crypt = true,
                    cache = true,
                    bit = true,
                    readfile = true,
                    writefile = true,
                    isfile = true,
                    appendfile = true,
                    listfiles = true,
                    loadfile = true,
                    isfolder = true,
                    makefolder = true,
                    delfolder = true,
                    delfile = true,
                    setclipboard = true,
                    setfflag = true,
                    getnamecallmethod = true,
                    isluau = true,
                    setnonreplicatedproperty = true,
                    getspecialinfo = true,
                    saveinstance = true,
                    rconsoleprint = true,
                    rconsoleinfo = true,
                    rconsolewarn = true,
                    rconsoleerr = true,
                    rconsoleclear = true,
                    rconsolename = true,
                    rconsoleinput = true,
                    rconsoleinputasync = true,
                    printconsole = true,
                    checkcaller = true,
                    islclosure = true,
                    iscclosure = true,
                    dumpstring = true,
                    decompile = true,
                    hookfunction = true,
                    newcclosure = true,
                    isrbxactive = true,
                    keypress = true,
                    keyrelease = true,
                    mouse1click = true,
                    mouse1press = true,
                    mouse1release = true,
                    mouse2click = true,
                    mouse2press = true,
                    mouse2release = true,
                    mousescroll = true,
                    mousemoveabs = true,
                    mousemoverel = true,
                    getrawmetatable = true,
                    setrawmetatable = true,
                    setreadonly = true,
                    isreadonly = true,
                    getsenv = true,
                    getcallingscript = true,
                    getgenv = true,
                    getrenv = true,
                    getreg = true,
                    getgc = true,
                    getinstances = true,
                    getnilinstances = true,
                    getscripts = true,
                    getloadedmodules = true,
                    getconnections = true,
                    firesignal = true,
                    fireclickdetector = true,
                    firetouchinterest = true,
                    fireproximityprompt = true,
                }
                local t = false
                local u = {
                    ["'"] = '&apos;',
                    ['"'] = '&quot;',
                    ['<'] = '&lt;',
                    ['>'] = '&gt;',
                    ['&'] = '&amp;',
                }
                local v = '\205'
                local w = (' %s%s '):format(v, v)
                local x = {
                    [('[^%s] %s'):format(v, v)] = 0,
                    [(' %s%s'):format(v, v)] = -1,
                    [('%s%s '):format(v, v)] = 2,
                    [('%s [^%s]'):format(v, v)] = 1,
                }
                local y = {}

                local function initBuiltIn()
                    local z = getfenv()
                    local A = type
                    local B = tostring

                    for C, D in next, s do
                        local E = z[C]

                        if A(E) == 'table' then
                            local F = {}

                            for G, H in next, E do
                                F[G] = true
                            end

                            s[C] = F
                        end
                    end

                    local C = {}
                    local D = Enum:GetEnums()

                    for E = 1, #D do
                        C[B(D[E])] = true
                    end

                    s.Enum = C
                    t = true
                end
                local function setupEditBox(z)
                    local A = z.GuiElems.EditBox

                    A.Focused:Connect(function()
                        z:ConnectEditBoxEvent()

                        z.Editing = true
                    end)
                    A.FocusLost:Connect(function()
                        z:DisconnectEditBoxEvent()

                        z.Editing = false
                    end)
                    A:GetPropertyChangedSignal'Text':Connect(function()
                        local B = A.Text

                        if #B == 0 or z.EditBoxCopying then
                            return
                        end

                        B = B:gsub('\t', '    ')
                        A.Text = ''

                        z:AppendText(B)
                    end)
                end
                local function setupMouseSelection(z)
                    local A = z.GuiElems.LinesFrame
                    local B = z.Lines

                    A.InputBegan:Connect(function(C)
                        if InputTypeAllowed(C, 'StartAndEnd') then
                            local D, E = math.ceil(z.FontSize / 2), z.FontSize
                            local F = l.X - A.AbsolutePosition.X
                            local G = l.Y - A.AbsolutePosition.Y
                            local H = math.round(F / D) + z.ViewX
                            local I = math.floor(G / E) + z.ViewY
                            local J, K, L
                            local M, N = 0, 0

                            I = math.min(#B - 1, I)

                            local O = B[I + 1] or ''

                            H = math.min(#O, H + z:TabAdjust(H, I))
                            z.SelectionRange = {
                                {
                                    -1,
                                    -1,
                                },
                                {
                                    -1,
                                    -1,
                                },
                            }

                            z:MoveCursor(H, I)

                            z.FloatCursorX = H

                            local function updateSelection()
                                local P = l.X - A.AbsolutePosition.X
                                local Q = l.Y - A.AbsolutePosition.Y
                                local R = math.max(0, math.round(P / D) + z.ViewX)
                                local S = math.max(0, math.floor(Q / E) + z.ViewY)

                                S = math.min(#B - 1, S)

                                local T = B[S + 1] or ''

                                R = math.min(#T, R + z:TabAdjust(R, S))

                                if S < I or (S == I and R < H) then
                                    z.SelectionRange = {
                                        {R, S},
                                        {H, I},
                                    }
                                else
                                    z.SelectionRange = {
                                        {H, I},
                                        {R, S},
                                    }
                                end

                                z:MoveCursor(R, S)

                                z.FloatCursorX = R

                                z:Refresh()
                            end

                            J = h.InputEnded:Connect(function(P)
                                if InputTypeAllowed(P, 'StartAndEnd') then
                                    J:Disconnect()
                                    K:Disconnect()
                                    L:Disconnect()
                                    z:SetCopyableSelection()
                                end
                            end)
                            K = h.InputChanged:Connect(function(P)
                                if InputTypeAllowed(P, 'Movement') then
                                    local Q = l.Y - A.AbsolutePosition.Y
                                    local R = l.Y - A.AbsolutePosition.Y - A.AbsoluteSize.Y
                                    local S = l.X - A.AbsolutePosition.X
                                    local T = l.X - A.AbsolutePosition.X - A.AbsoluteSize.X

                                    M = 0
                                    N = 0

                                    if R > 0 then
                                        M = math.floor(R * 0.05) + 1
                                    elseif Q < 0 then
                                        M = math.ceil(Q * 0.05) - 1
                                    end
                                    if T > 0 then
                                        N = math.floor(T * 0.05) + 1
                                    elseif S < 0 then
                                        N = math.ceil(S * 0.05) - 1
                                    end

                                    updateSelection()
                                end
                            end)
                            L = i.RenderStepped:Connect(function()
                                if M ~= 0 or N ~= 0 then
                                    z:ScrollDelta(N, M)
                                    updateSelection()
                                end
                            end)

                            z:Refresh()
                        end
                    end)
                end

                function o.MakeEditorFrame(z)
                    local A = NewInstance'TextButton'

                    A.BackgroundTransparency = 1
                    A.TextTransparency = 1
                    A.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
                    A.BorderSizePixel = 0
                    A.Size = UDim2.fromOffset(100, 100)
                    A.Visible = true

                    local B = {}
                    local C = NewInstance'Frame'

                    C.Name = 'Lines'
                    C.BackgroundTransparency = 1
                    C.Size = UDim2.new(1, 0, 1, 0)
                    C.ClipsDescendants = true
                    C.Parent = A

                    local D = NewInstance'TextLabel'

                    D.Name = 'LineNumbers'
                    D.BackgroundTransparency = 1
                    D.FontFace = z.FontFace
                    D.TextXAlignment = Enum.TextXAlignment.Right
                    D.TextYAlignment = Enum.TextYAlignment.Top
                    D.ClipsDescendants = true
                    D.RichText = true
                    D.Parent = A
                    n.Name = 'Cursor'
                    n.BackgroundColor3 = Color3.fromRGB(220, 220, 220)
                    n.BorderSizePixel = 0
                    n.Parent = A

                    local E = NewInstance'TextBox'

                    E.Name = 'EditBox'
                    E.MultiLine = true
                    E.Visible = false
                    E.Parent = A
                    E.TextSize = z.FontSize
                    E.FontFace = z.FontFace
                    y.Invis = j:Create(n, TweenInfo.new(0, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {BackgroundTransparency = 1})
                    y.Vis = j:Create(n, TweenInfo.new(0, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {BackgroundTransparency = 0})

                    local F = NewInstance'Frame'

                    F.BackgroundColor3 = Color3.new(0.15686275064945, 0.15686275064945, 0.15686275064945)
                    F.BorderSizePixel = 0
                    F.Name = 'ScrollCorner'
                    F.Position = UDim2.new(1, -10, 1, -10)
                    F.Size = UDim2.new(0, 10, 0, 10)
                    F.Visible = false
                    B.ScrollCorner = F
                    B.LinesFrame = C
                    B.LineNumbersLabel = D
                    B.Cursor = n
                    B.EditBox = E
                    B.ScrollCorner.Parent = A

                    C.InputBegan:Connect(function(G)
                        if InputTypeAllowed(G, 'StartAndEnd') then
                            z:SetEditing(true, G)
                        end
                    end)

                    z.Frame = A
                    z.Gui = A
                    z.GuiElems = B

                    setupEditBox(z)
                    setupMouseSelection(z)

                    return A
                end

                o.GetSelectionText = function(z)
                    if not z:IsValidRange() then
                        return ''
                    end

                    local A = z.SelectionRange
                    local B, C = A[1][1], A[1][2]
                    local D, E = A[2][1], A[2][2]
                    local F = E - C
                    local G = z.Lines

                    if not G[C + 1] or not G[E + 1] then
                        return ''
                    end
                    if F == 0 then
                        return z:ConvertText(G[C + 1]:sub(B + 1, D), false)
                    end

                    local H = G[C + 1]:sub(B + 1)
                    local I = G[E + 1]:sub(1, D)
                    local J = H .. '\n'

                    for K = C + 1, E - 1 do
                        J = J .. G[K + 1] .. '\n'
                    end

                    J = J .. I

                    return z:ConvertText(J, false)
                end
                o.SetCopyableSelection = function(z)
                    local A = z:GetSelectionText()
                    local B = z.GuiElems.EditBox

                    z.EditBoxCopying = true
                    B.Text = A
                    B.SelectionStart = 1
                    B.CursorPosition = #B.Text + 1
                    z.EditBoxCopying = false
                end
                o.ConnectEditBoxEvent = function(z)
                    if z.EditBoxEvent then
                        z.EditBoxEvent:Disconnect()
                    end

                    z.EditBoxEvent = h.InputBegan:Connect(function(A)
                        if A.UserInputType ~= Enum.UserInputType.Keyboard then
                            return
                        end

                        local B = Enum.KeyCode
                        local C = A.KeyCode

                        local function setupMove(D, E)
                            local F, G

                            F = h.InputEnded:Connect(function(H)
                                if H.KeyCode ~= D then
                                    return
                                end

                                F:Disconnect()

                                G = true
                            end)

                            E()
                            m.FastWait(0.5)

                            while not G do
                                E()
                                m.FastWait(0.03)
                            end
                        end

                        if C == B.Down then
                            setupMove(B.Down, function()
                                z.CursorX = z.FloatCursorX
                                z.CursorY = z.CursorY + 1

                                z:UpdateCursor()
                                z:JumpToCursor()
                            end)
                        elseif C == B.Up then
                            setupMove(B.Up, function()
                                z.CursorX = z.FloatCursorX
                                z.CursorY = z.CursorY - 1

                                z:UpdateCursor()
                                z:JumpToCursor()
                            end)
                        elseif C == B.Left then
                            setupMove(B.Left, function()
                                local D = z.Lines[z.CursorY + 1] or ''

                                z.CursorX = z.CursorX - 1 - (D:sub(z.CursorX - 3, z.CursorX) == w and 3 or 0)

                                if z.CursorX < 0 then
                                    z.CursorY = z.CursorY - 1

                                    local E = z.Lines[z.CursorY + 1] or ''

                                    z.CursorX = #E
                                end

                                z.FloatCursorX = z.CursorX

                                z:UpdateCursor()
                                z:JumpToCursor()
                            end)
                        elseif C == B.Right then
                            setupMove(B.Right, function()
                                local D = z.Lines[z.CursorY + 1] or ''

                                z.CursorX = z.CursorX + 1 + (D:sub(z.CursorX + 1, z.CursorX + 4) == w and 3 or 0)

                                if z.CursorX > #D then
                                    z.CursorY = z.CursorY + 1
                                    z.CursorX = 0
                                end

                                z.FloatCursorX = z.CursorX

                                z:UpdateCursor()
                                z:JumpToCursor()
                            end)
                        elseif C == B.Backspace then
                            setupMove(B.Backspace, function()
                                local D, E

                                if z:IsValidRange() then
                                    D = z.SelectionRange[1]
                                    E = z.SelectionRange[2]
                                else
                                    E = {
                                        z.CursorX,
                                        z.CursorY,
                                    }
                                end
                                if not D then
                                    local F = z.Lines[z.CursorY + 1] or ''

                                    z.CursorX = z.CursorX - 1 - (F:sub(z.CursorX - 3, z.CursorX) == w and 3 or 0)

                                    if z.CursorX < 0 then
                                        z.CursorY = z.CursorY - 1

                                        local G = z.Lines[z.CursorY + 1] or ''

                                        z.CursorX = #G
                                    end

                                    z.FloatCursorX = z.CursorX

                                    z:UpdateCursor()

                                    D = D or {
                                        z.CursorX,
                                        z.CursorY,
                                    }
                                end

                                z:DeleteRange({D, E}, false, true)
                                z:ResetSelection(true)
                                z:JumpToCursor()
                            end)
                        elseif C == B.Delete then
                            setupMove(B.Delete, function()
                                local D, E

                                if z:IsValidRange() then
                                    D = z.SelectionRange[1]
                                    E = z.SelectionRange[2]
                                else
                                    D = {
                                        z.CursorX,
                                        z.CursorY,
                                    }
                                end
                                if not E then
                                    local F = z.Lines[z.CursorY + 1] or ''
                                    local G = z.CursorX + 1 + (F:sub(z.CursorX + 1, z.CursorX + 4) == w and 3 or 0)
                                    local H = z.CursorY

                                    if G > #F then
                                        H = H + 1
                                        G = 0
                                    end

                                    z:UpdateCursor()

                                    E = E or {G, H}
                                end

                                z:DeleteRange({D, E}, false, true)
                                z:ResetSelection(true)
                                z:JumpToCursor()
                            end)
                        elseif h:IsKeyDown(Enum.KeyCode.LeftControl) then
                            if C == B.A then
                                z.SelectionRange = {
                                    {0, 5},
                                    {
                                        #z.Lines[#z.Lines],
                                        #z.Lines - 1,
                                    },
                                }

                                z:SetCopyableSelection()
                                z:Refresh()
                            end
                        end
                    end)
                end
                o.DisconnectEditBoxEvent = function(z)
                    if z.EditBoxEvent then
                        z.EditBoxEvent:Disconnect()

                        n.BackgroundTransparency = 1

                        o.CursorAnim(z, false)
                    end
                end
                o.ResetSelection = function(z, A)
                    z.SelectionRange = {
                        {
                            -1,
                            -1,
                        },
                        {
                            -1,
                            -1,
                        },
                    }

                    if not A then
                        z:Refresh()
                    end
                end
                o.IsValidRange = function(z, A)
                    local B = A or z.SelectionRange
                    local C, D = B[1][1], B[1][2]
                    local E, F = B[2][1], B[2][2]

                    if C == -1 or (C == E and D == F) then
                        return false
                    end

                    return true
                end
                o.DeleteRange = function(z, A, B, C)
                    A = A or z.SelectionRange

                    if not z:IsValidRange(A) then
                        return
                    end

                    local D = z.Lines
                    local E, F = A[1][1], A[1][2]
                    local G, H = A[2][1], A[2][2]
                    local I = H - F

                    if not D[F + 1] or not D[H + 1] then
                        return
                    end

                    local J = D[F + 1]:sub(1, E)
                    local K = D[H + 1]:sub(G + 1)

                    D[F + 1] = J .. K

                    local L = table.remove

                    for M = 1, I do
                        L(D, F + 2)
                    end

                    if A == z.SelectionRange then
                        z.SelectionRange = {
                            {
                                -1,
                                -1,
                            },
                            {
                                -1,
                                -1,
                            },
                        }
                    end
                    if C then
                        z.CursorX = E
                        z.CursorY = F

                        z:UpdateCursor()
                    end
                    if not B then
                        z:ProcessTextChange()
                    end
                end
                o.AppendText = function(z, A)
                    z:DeleteRange(nil, true, true)

                    local B, C, D = z.Lines, z.CursorX, z.CursorY
                    local E = B[D + 1]
                    local F = E:sub(1, C)
                    local G = E:sub(C + 1)

                    A = A:gsub('\r\n', '\n')
                    A = z:ConvertText(A, true)

                    local H = A:split'\n'
                    local I = table.insert

                    for J = 1, #H do
                        local K = D + J

                        if J > 1 then
                            I(B, K, '')
                        end

                        local L = H[J]
                        local M = (J == 1 and F or '')
                        local N = (J == #H and G or '')

                        B[K] = M .. L .. N
                    end

                    if #H > 1 then
                        C = 0
                    end

                    z:ProcessTextChange()

                    z.CursorX = C + #H[#H]
                    z.CursorY = D + #H - 1

                    z:UpdateCursor()
                end
                o.ScrollDelta = function(z, A, B)
                    z.ScrollV:ScrollTo(z.ScrollV.Index + B)
                    z.ScrollH:ScrollTo(z.ScrollH.Index + A)
                end
                o.TabAdjust = function(z, A, B)
                    local C = z.Lines
                    local D = C[B + 1]

                    A = A + 1

                    if D then
                        local E = D:sub(A - 1, A - 1)
                        local F = D:sub(A, A)
                        local G = D:sub(A + 1, A + 1)
                        local H = (#E > 0 and E or ' ') .. (#F > 0 and F or ' ') .. (#G > 0 and G or ' ')

                        for I, J in pairs(x)do
                            if H:find(I) then
                                return J
                            end
                        end
                    end

                    return 0
                end
                o.SetEditing = function(z, A, B)
                    if B then
                        z:UpdateCursor(B)
                    end
                    if A then
                        if z.Editable then
                            z.GuiElems.EditBox.Text = ''

                            z.GuiElems.EditBox:CaptureFocus()
                        end
                    else
                        z.GuiElems.EditBox:ReleaseFocus()
                    end
                end
                o.CursorAnim = function(z, A)
                    local B = z.GuiElems.Cursor
                    local C = tick()

                    z.LastAnimTime = C

                    if not A then
                        return
                    end

                    y.Invis:Cancel()
                    y.Vis:Cancel()

                    B.BackgroundTransparency = 0

                    coroutine.wrap(function()
                        while z.Editable do
                            m.FastWait(0.5)

                            if z.LastAnimTime ~= C then
                                return
                            end

                            y.Invis:Play()
                            m.FastWait(0.5)

                            if z.LastAnimTime ~= C then
                                return
                            end

                            y.Vis:Play()
                        end
                    end)()
                end
                o.MoveCursor = function(z, A, B)
                    z.CursorX = A
                    z.CursorY = B

                    z:UpdateCursor()
                    z:JumpToCursor()
                end
                o.JumpToCursor = function(z)
                    z:Refresh()
                end
                o.UpdateCursor = function(z, A)
                    local B = z.GuiElems.LinesFrame
                    local C = z.GuiElems.Cursor
                    local D = math.max(0, B.AbsoluteSize.X)
                    local E = math.max(0, B.AbsoluteSize.Y)
                    local F = math.ceil(E / z.FontSize)
                    local G = math.ceil(D / math.ceil(z.FontSize / 2))
                    local H, I = z.ViewX, z.ViewY
                    local J = tostring(#z.Lines)
                    local K = math.ceil(z.FontSize / 2)
                    local L = #J * K + 4 * K

                    if A then
                        local M = z.GuiElems.LinesFrame
                        local N, O = M.AbsolutePosition.X, M.AbsolutePosition.Y
                        local P, Q = A.Position.X, A.Position.Y
                        local R, S = math.ceil(z.FontSize / 2), z.FontSize

                        z.CursorX = z.ViewX + math.round((P - N) / R)
                        z.CursorY = z.ViewY + math.floor((Q - O) / S)
                    end

                    local M, N = z.CursorX, z.CursorY
                    local O = z.Lines[N + 1] or ''

                    if M > #O then
                        M = #O
                    elseif M < 0 then
                        M = 0
                    end
                    if N >= #z.Lines then
                        N = math.max(0, #z.Lines - 1)
                    elseif N < 0 then
                        N = 0
                    end

                    M = M + z:TabAdjust(M, N)
                    z.CursorX = M
                    z.CursorY = N

                    local P = (M >= H) and (N >= I) and (M <= H + G) and (N <= I + F)

                    if P then
                        local Q = (M - H)
                        local R = (N - I)

                        C.Position = UDim2.new(0, L + Q * math.ceil(z.FontSize / 2) - 1, 0, R * z.FontSize)
                        C.Size = UDim2.new(0, 1, 0, z.FontSize + 2)
                        C.Visible = true

                        z:CursorAnim(true)
                    else
                        C.Visible = false
                    end
                end
                o.MapNewLines = function(z)
                    local A = {}
                    local B = 1
                    local C = z.Text
                    local D = string.find
                    local E = 1
                    local F = D(C, '\n', E, true)

                    while F do
                        A[B] = F
                        B = B + 1
                        E = F + 1
                        F = D(C, '\n', E, true)
                    end

                    z.NewLines = A
                end
                o.PreHighlight = function(z)
                    local A = z.Text:gsub('\\\\', '  ')
                    local B = #A
                    local C = {}
                    local D = {}
                    local E = {}
                    local F = string.find
                    local G = string.sub

                    z.ColoredLines = {}

                    local function findAll(H, I, J, K)
                        local L = #C + 1
                        local M = 1
                        local N, O, P = F(H, I, M, K)

                        while N do
                            C[L] = N
                            D[N] = J

                            if P then
                                E[N] = P
                            end

                            L = L + 1
                            M = O + 1
                            N, O, P = F(H, I, M, K)
                        end
                    end

                    findAll(A, '"', 1, true)
                    findAll(A, "'", 2, true)
                    findAll(A, '%[(=*)%[', 3)
                    findAll(A, '--', 4, true)
                    table.sort(C)

                    local H = z.NewLines
                    local I = 0
                    local J = 0
                    local K = 0
                    local L = {}

                    for M = 1, #C do
                        local N = C[M]

                        if N <= K then
                            continue
                        end

                        local O = N
                        local P = D[N]

                        if P == 1 then
                            O = F(A, '"', N + 1, true)

                            while O and G(A, O - 1, O - 1) == '\\' do
                                O = F(A, '"', O + 1, true)
                            end

                            if not O then
                                O = B
                            end
                        elseif P == 2 then
                            O = F(A, "'", N + 1, true)

                            while O and G(A, O - 1, O - 1) == '\\' do
                                O = F(A, "'", O + 1, true)
                            end

                            if not O then
                                O = B
                            end
                        elseif P == 3 then
                            _, O = F(A, ']' .. E[N] .. ']', N + 1, true)

                            if not O then
                                O = B
                            end
                        elseif P == 4 then
                            local Q = D[N + 2]

                            if Q == 3 then
                                _, O = F(A, ']' .. E[N + 2] .. ']', N + 1, true)

                                if not O then
                                    O = B
                                end
                            else
                                O = F(A, '\n', N + 1, true) or B
                            end
                        end

                        while N > J do
                            I = I + 1
                            J = H[I] or B + 1
                        end
                        while true do
                            local Q = L[I]

                            if not Q then
                                Q = {}
                                L[I] = Q
                            end

                            Q[N] = {P, O}

                            if O > J then
                                I = I + 1
                                J = H[I] or B + 1
                            else
                                break
                            end
                        end

                        K = O
                    end

                    z.PreHighlights = L
                end
                o.HighlightLine = function(z, A)
                    local B = z.ColoredLines[A]

                    if B then
                        return B
                    end

                    local C = string.sub
                    local D = string.find
                    local E = string.match
                    local F = {}
                    local G = z.PreHighlights[A] or {}
                    local H = z.Lines[A] or ''
                    local I = 0
                    local J = 0
                    local K
                    local L = false
                    local M = 0
                    local N = z.NewLines[A - 1] or 0
                    local O = {}

                    for P, Q in next, G do
                        local R = P - N

                        if R < 1 then
                            J = Q[1]
                            I = Q[2] - N
                        else
                            O[R] = {
                                Q[1],
                                Q[2] - N,
                            }
                        end
                    end

                    for P = 1, #H do
                        if P <= I then
                            F[P] = J

                            continue
                        end

                        local Q = O[P]

                        if Q then
                            J = Q[1]
                            I = Q[2]
                            F[P] = J
                            L = false
                            K = nil
                            M = 0
                        else
                            local R = C(H, P, P)

                            if D(R, '[%a_]') then
                                local S = E(H, '[%a%d_]+', P)
                                local T = (r[S] and 7) or (s[S] and 8)

                                I = P + #S - 1

                                if T ~= 7 then
                                    if L then
                                        local U = K and s[K]

                                        T = (U and type(U) == 'table' and U[S] and 8) or 10
                                    end
                                    if T ~= 8 then
                                        local U, V, W = D(H, '^%s*([%({"\'])', I + 1)

                                        if U then
                                            T = (M > 0 and W == '(' and 16) or 9
                                            M = 0
                                        end
                                    end
                                else
                                    T = q[S] or T
                                    M = (S == 'function' and 1 or 0)
                                end

                                K = S
                                L = false

                                if M > 0 then
                                    M = 1
                                end
                                if T then
                                    J = T
                                    F[P] = J
                                else
                                    J = nil
                                end
                            elseif D(R, '%p') then
                                local S = (R == '.')
                                local T = S and D(C(H, P + 1, P + 1), '%d')

                                F[P] = (T and 6 or 5)

                                if not T then
                                    local U = S and E(H, '%.%.?%.?', P)

                                    if U and #U > 1 then
                                        J = 5
                                        I = P + #U - 1
                                        L = false
                                        K = nil
                                        M = 0
                                    else
                                        if S then
                                            if L then
                                                K = nil
                                            else
                                                L = true
                                            end
                                        else
                                            L = false
                                            K = nil
                                        end

                                        M = ((S or R == ':') and M == 1 and 2) or 0
                                    end
                                end
                            elseif D(R, '%d') then
                                local S, T = D(H, '%x+', P)
                                local U = C(H, T, T + 1)

                                if (U == 'e+' or U == 'e-') and D(C(H, T + 2, T + 2), '%d') then
                                    T = T + 1
                                end

                                J = 6
                                I = T
                                F[P] = 6
                                L = false
                                K = nil
                                M = 0
                            else
                                F[P] = J

                                local S, T = D(H, '%s+', P)

                                if T then
                                    I = T
                                end
                            end
                        end
                    end

                    z.ColoredLines[A] = F

                    return F
                end
                o.Refresh = function(z)
                    local A = z.Frame.Lines
                    local B = math.max(0, A.AbsoluteSize.X)
                    local C = math.max(0, A.AbsoluteSize.Y)
                    local D = math.ceil(C / z.FontSize)
                    local E = math.ceil(B / math.ceil(z.FontSize / 2))
                    local F = string.gsub
                    local G = string.sub
                    local H, I = z.ViewX, z.ViewY
                    local J = ''

                    for K = 1, D do
                        local L = z.LineFrames[K]

                        if not L then
                            L = NewInstance'Frame'
                            L.Name = 'Line'
                            L.Position = UDim2.new(0, 0, 0, (K - 1) * z.FontSize)
                            L.Size = UDim2.new(1, 0, 0, z.FontSize)
                            L.BorderSizePixel = 0
                            L.BackgroundTransparency = 1

                            local M = NewInstance'Frame'

                            M.Name = 'SelectionHighlight'
                            M.BorderSizePixel = 0
                            M.BackgroundColor3 = d.Theme.Syntax.SelectionBack
                            M.Parent = L
                            M.BackgroundTransparency = 0.7

                            local N = NewInstance'TextLabel'

                            N.Name = 'Label'
                            N.BackgroundTransparency = 1
                            N.FontFace = z.FontFace
                            N.TextSize = z.FontSize
                            N.Size = UDim2.new(1, 0, 0, z.FontSize)
                            N.RichText = true
                            N.TextXAlignment = Enum.TextXAlignment.Left
                            N.TextColor3 = z.Colors.Text
                            N.ZIndex = 2
                            N.Parent = L
                            L.Parent = A
                            z.LineFrames[K] = L
                        end

                        local M = I + K
                        local N = z.Lines[M] or ''
                        local O = ''
                        local P = z:HighlightLine(M)
                        local Q = H + 1
                        local R = z.RichTemplates
                        local S = R.Text
                        local T = R.Selection
                        local U = P[Q]
                        local V = R[p[U] ] or S
                        local W = z.SelectionRange
                        local X = W[1]
                        local Y = W[2]
                        local Z = M - 1

                        if Z >= X[2] and Z <= Y[2] then
                            local aa = math.ceil(z.FontSize / 2)
                            local ab = (Z == X[2] and X[1] or 0) - H
                            local ac = (Z == Y[2] and Y[1] - ab - H or E + H)

                            L.SelectionHighlight.Position = UDim2.new(0, ab * aa, 0, 0)
                            L.SelectionHighlight.Size = UDim2.new(0, ac * aa, 1, 0)
                            L.SelectionHighlight.Visible = true
                        else
                            L.SelectionHighlight.Visible = false
                        end

                        for aa = 2, E do
                            local ab = H + aa
                            local ac = P[ab]

                            if ac ~= U then
                                local ad = R[p[ac] ] or S

                                if ad ~= V then
                                    local ae = F(G(N, Q, ab - 1), '[\'"<>&]', u)

                                    O = O .. (V ~= S and (V .. ae .. '</font>') or ae)
                                    Q = ab
                                    V = ad
                                end

                                U = ac
                            end
                        end

                        local aa = F(G(N, Q, H + E), '[\'"<>&]', u)

                        if #aa > 0 then
                            O = O .. (V ~= S and (V .. aa .. '</font>') or aa)
                        end
                        if z.Lines[M] then
                            J = J .. (M - 1 == z.CursorY and ('<b>' .. M .. '</b>\n') or M .. '\n')
                        end

                        L.Label.Text = O
                    end
                    for aa = D + 1, #z.LineFrames do
                        z.LineFrames[aa]:Destroy()

                        z.LineFrames[aa] = nil
                    end

                    z.Frame.LineNumbers.Text = J

                    z:UpdateCursor()
                end
                o.UpdateView = function(aa)
                    local ab = tostring(#aa.Lines)
                    local ac = math.ceil(aa.FontSize / 2)
                    local ad = #ab * ac + 4 * ac
                    local ae = aa.Frame.Lines
                    local z = ae.AbsoluteSize.X
                    local A = ae.AbsoluteSize.Y
                    local B = math.ceil(A / aa.FontSize)
                    local C = aa.MaxTextCols * ac
                    local D = aa.ScrollV
                    local E = aa.ScrollH

                    D.VisibleSpace = B
                    D.TotalSpace = #aa.Lines + 1
                    E.VisibleSpace = math.ceil(z / ac)
                    E.TotalSpace = aa.MaxTextCols + 1
                    D.Gui.Visible = #aa.Lines + 1 > B
                    E.Gui.Visible = C > z

                    local F = aa.FrameOffsets

                    aa.FrameOffsets = Vector2.new(D.Gui.Visible and -10 or 0, E.Gui.Visible and 
-10 or 0)

                    if F ~= aa.FrameOffsets then
                        aa:UpdateView()
                    else
                        D:ScrollTo(aa.ViewY, true)
                        E:ScrollTo(aa.ViewX, true)

                        if D.Gui.Visible and E.Gui.Visible then
                            D.Gui.Size = UDim2.new(0, 10, 1, -10)
                            E.Gui.Size = UDim2.new(1, -10, 0, 10)
                            aa.GuiElems.ScrollCorner.Visible = true
                        else
                            D.Gui.Size = UDim2.new(0, 10, 1, 0)
                            E.Gui.Size = UDim2.new(1, 0, 0, 10)
                            aa.GuiElems.ScrollCorner.Visible = false
                        end

                        aa.ViewY = D.Index
                        aa.ViewX = E.Index
                        aa.Frame.Lines.Position = UDim2.new(0, ad, 0, 0)
                        aa.Frame.Lines.Size = UDim2.new(1, -ad + F.X, 1, F.Y)
                        aa.Frame.LineNumbers.Position = UDim2.new(0, ac, 0, 0)
                        aa.Frame.LineNumbers.Size = UDim2.new(0, #ab * ac, 1, F.Y)
                        aa.Frame.LineNumbers.TextSize = aa.FontSize
                    end
                end
                o.ProcessTextChange = function(aa)
                    local ab = 0
                    local ac = aa.Lines

                    for ad = 1, #ac do
                        local ae = #ac[ad]

                        if ae > ab then
                            ab = ae
                        end
                    end

                    aa.MaxTextCols = ab

                    aa:UpdateView()

                    aa.Text = table.concat(aa.Lines, '\n')

                    aa:MapNewLines()
                    aa:PreHighlight()
                    aa:Refresh()
                end
                o.ConvertText = function(aa, ab, ac)
                    if ac then
                        local ad = ab:gsub('\t', '    ')

                        return ad:gsub('\t', (' %s%s '):format(v, v))
                    else
                        return ab:gsub((' %s%s '):format(v, v), '\t')
                    end
                end
                o.GetText = function(aa)
                    local ab = table.concat(aa.Lines, '\n')

                    return aa:ConvertText(ab, false)
                end
                o.SetText = function(aa, ab)
                    ab = aa:ConvertText(ab, true)

                    local ac = aa.Lines

                    table.clear(ac)

                    local ad = 1

                    for ae in ab:gmatch'([^\n\r]*)[\n\r]?'do
                        ac[ad] = ae
                        ad = ad + 1
                    end

                    aa:ProcessTextChange()
                end
                o.ClearText = function(aa)
                    local ab = aa:ConvertText('', true)
                    local ac = aa.Lines

                    table.clear(ac)

                    local ad = 1

                    for ae in ab:gmatch'([^\n\r]*)[\n\r]?'do
                        ac[ad] = ae
                        ad = ad + 1
                    end

                    aa:ProcessTextChange()
                end
                o.CompileText = function(aa)
                    local ab = pcall(function()
                        local ab = table.concat(aa.Lines, '\n')
                        local ac = aa:ConvertText(ab, false)

                        loadstring(ac)()
                    end)

                    return ab
                end
                o.ReturnErrors = function(aa)
                    local ab, ac = pcall(function()
                        local ab = table.concat(aa.Lines, '\n')
                        local ac = aa:ConvertText(ab, false)

                        loadstring(ac)()
                    end)

                    return not ab and ac or nil
                end
                o.GetVersion = function(aa)
                    return b
                end
                o.MakeRichTemplates = function(aa)
                    local ab = math.floor
                    local ac = {}

                    for ad, ae in pairs(aa.Colors)do
                        ac[ad] = ('<font color="rgb(%s,%s,%s)">'):format(ab(ae.r * 255), ab(ae.g * 255), ab(ae.b * 255))
                    end

                    aa.RichTemplates = ac
                end
                o.ApplyTheme = function(aa)
                    local ab = d.Theme.Syntax

                    aa.Colors = ab
                    aa.Frame.LineNumbers.TextColor3 = ab.Text
                    aa.Frame.BackgroundColor3 = ab.Background
                end

                local aa = {__index = o}

                local function new(ab)
                    ab = ab or {}

                    if not t then
                        initBuiltIn()
                    end

                    local ac = m.ScrollBar.new()
                    local ad = m.ScrollBar.new(true)

                    ad.Gui.Position = UDim2.new(0, 0, 1, -10)

                    local ae = {
                        FontFace = Font.fromEnum(Enum.Font.Code),
                        FontSize = 14,
                        ViewX = 0,
                        ViewY = 0,
                        Colors = d.Theme.Syntax,
                        ColoredLines = {},
                        Lines = {
                            '',
                        },
                        LineFrames = {},
                        Editable = true,
                        Editing = false,
                        CursorX = 0,
                        CursorY = 0,
                        FloatCursorX = 0,
                        Text = '',
                        PreHighlights = {},
                        SelectionRange = {
                            {
                                -1,
                                -1,
                            },
                            {
                                -1,
                                -1,
                            },
                        },
                        NewLines = {},
                        FrameOffsets = Vector2.new(0, 0),
                        MaxTextCols = 0,
                        ScrollV = ac,
                        ScrollH = ad,
                    }
                    local z = Merge(ae, ab)
                    local A = setmetatable(z, aa)

                    o.SetTextMultiplier = (function(B)
                        A.FontSize = B
                    end)
                    o.GetTextMultiplier = (function()
                        return A.FontSize
                    end)
                    ac.WheelIncrement = 3
                    ad.Increment = 2
                    ad.WheelIncrement = 7

                    ac.Scrolled:Connect(function()
                        A.ViewY = ac.Index

                        A:Refresh()
                    end)
                    ad.Scrolled:Connect(function()
                        A.ViewX = ad.Index

                        A:Refresh()
                    end)
                    A:MakeEditorFrame(A)
                    A:MakeRichTemplates()
                    A:ApplyTheme()
                    ac:SetScrollFrame(A.Frame.Lines)

                    ac.Gui.Parent = A.Frame
                    ad.Gui.Parent = A.Frame

                    A:UpdateView()
                    A:SetText(z.Text)
                    A.Frame:GetPropertyChangedSignal'AbsoluteSize':Connect(function(
                    )
                        A:UpdateView()
                        A:Refresh()
                    end)

                    return A
                end

                return {new = new}
            end)()

            return m
        end

        function a.a(): typeof(__modImpl())
            local aa = a.cache.a

            if not aa then
                aa = {
                    c = __modImpl(),
                }
                a.cache.a = aa
            end

            return aa.c
        end
    end
    do
        local function __modImpl()
            local aa = {
                Services = {},
                OnInitConnections = {},
            }
            local ab = get_hidden_gui or gethui
            local ac = cloneref or function(...): Instance
                return ...
            end
            local ad = aa.Services

            setmetatable(ad, {
                __index = function(ae, b: string)
                    local c = game:GetService(b)

                    return ac(c)
                end,
            })

            local ae = ad.CoreGui
            local b

            function aa.AddOnInit(c, d: (table__DARKLUA_TYPE_a) -> nil)
                local e = c.OnInitConnections

                table.insert(e, d)
            end
            function aa.NewReference(c, d: Instance): Instance
                return ac(d)
            end
            function aa.CallOnInitConnections(c, d, ...)
                local e = c.OnInitConnections

                b = d

                for f, g in next, e do
                    g(b, ...)
                end
            end
            function aa.SetProperties(c, d: Instance, e: table__DARKLUA_TYPE_a)
                for f: string, g in next, e do
                    pcall(function()
                        d[f] = g
                    end)
                end
            end
            function aa.NewClass(c, d: table__DARKLUA_TYPE_a, e: table__DARKLUA_TYPE_a?)
                e = e or {}
                d.__index = d

                return setmetatable(e, d)
            end
            function aa.CheckConfig(
                c,
                d: table__DARKLUA_TYPE_a,
                e: table__DARKLUA_TYPE_a,
                f: boolean?,
                g: table__DARKLUA_TYPE_a?
            )
                if not d then
                    return
                end

                for h: string?, i in next, e do
                    if d[h] ~= nil then
                        continue
                    end
                    if g then
                        if table.find(g, h) then
                            continue
                        end
                    end
                    if f then
                        i = i()
                    end

                    d[h] = i
                end

                return d
            end
            function aa.ResolveUIParent(c): GuiObject?
                local d = b.PlayerGui
                local e = b.Debug
                local f = {
                    [1] = function()
                        local f = ab()

                        if f.Parent == ae then
                            return
                        end

                        return f
                    end,
                    [2] = function()
                        return ae
                    end,
                    [3] = function()
                        return d
                    end,
                }
                local g = b:CreateInstance'ScreenGui'

                for h, i in next, f do
                    local j, k = pcall(i)

                    if not j or not k then
                        continue
                    end

                    local l = pcall(function()
                        g.Parent = k
                    end)

                    if not l then
                        continue
                    end
                    if e then
                        b:Warn(`Step: {h} was chosen as the parent!: {k}`)
                    end

                    return k
                end

                b:Warn'The ReGui container does not have a parent defined'

                return nil
            end
            function aa.GetChildOfClass(c, d: GuiObject, e: string): GuiObject
                local f = d:FindFirstChildOfClass(e)

                if not f then
                    f = b:CreateInstance(e, d)
                end

                return f
            end
            function aa.CheckAssetUrl(c, d: (string | number)): string
                if tonumber(d) then
                    return `rbxassetid://{d}`
                end

                return d
            end
            function aa.SetPadding(c, d: UIPadding, e: UDim)
                if not d then
                    return
                end

                c:SetProperties(d, {
                    PaddingBottom = e,
                    PaddingLeft = e,
                    PaddingRight = e,
                    PaddingTop = e,
                })
            end

            return aa
        end

        function a.b(): typeof(__modImpl())
            local aa = a.cache.b

            if not aa then
                aa = {
                    c = __modImpl(),
                }
                a.cache.b = aa
            end

            return aa.c
        end
    end
    do
        local function __modImpl()
            local aa = a.b()
            local ab = {
                DefaultTweenInfo = TweenInfo.new(0.08),
            }
            local ac = aa.Services
            local ad = ac.TweenService

            function ab.Tween(ae, b: AnimationTween__DARKLUA_TYPE_d): Tween?
                local c = ae.DefaultTweenInfo
                local d = b.Object
                local e = b.NoAnimation
                local f = b.Tweeninfo or c
                local g = b.EndProperties
                local h = b.StartProperties
                local i = b.Completed

                if h then
                    aa:SetProperties(d, h)
                end
                if e then
                    aa:SetProperties(d, g)

                    if i then
                        i()
                    end

                    return
                end

                local j

                for k, l in next, g do
                    local m = {[k] = l}
                    local n, o = pcall(function()
                        return ad:Create(d, f, m)
                    end)

                    if not n then
                        aa:SetProperties(d, m)

                        continue
                    end
                    if not j then
                        j = o
                    end

                    o:Play()
                end

                if i then
                    if j then
                        j.Completed:Connect(i)
                    else
                        i()
                    end
                end

                return j
            end
            function ab.Animate(ae, b: Animate__DARKLUA_TYPE_e): Tween
                local c = b.NoAnimation
                local d = b.Objects
                local e = b.Tweeninfo
                local f = b.Completed
                local g

                for h, i in next, d do
                    local j = ae:Tween{
                        NoAnimation = c,
                        Object = h,
                        Tweeninfo = e,
                        EndProperties = i,
                    }

                    if not g then
                        g = j
                    end
                end

                if f then
                    g.Completed:Connect(f)
                end

                return g
            end
            function ab.HeaderCollapseToggle(ae, b: HeaderCollapseToggle__DARKLUA_TYPE_f)
                aa:CheckConfig(b, {
                    Rotations = {
                        Open = 90,
                        Closed = 0,
                    },
                })

                local c = b.Toggle
                local d = b.NoAnimation
                local e = b.Rotations
                local f = b.Collapsed
                local g = b.Tweeninfo
                local h = f and e.Closed or e.Open

                ae:Tween{
                    Tweeninfo = g,
                    NoAnimation = d,
                    Object = c,
                    EndProperties = {Rotation = h},
                }
            end
            function ab.HeaderCollapse(ae, b: HeaderCollapse__DARKLUA_TYPE_g): Tween
                local c = b.Tweeninfo
                local d = b.Collapsed
                local e = b.ClosedSize
                local f: UDim2 = b.OpenSize
                local g = b.Toggle
                local h = b.Resize
                local i = b.Hide
                local j = b.NoAnimation
                local k = b.NoAutomaticSize
                local l = b.IconRotations
                local m = b.Completed

                if not k then
                    h.AutomaticSize = Enum.AutomaticSize.None
                end
                if not d then
                    i.Visible = true
                end

                ae:HeaderCollapseToggle{
                    Tweeninfo = c,
                    Collapsed = d,
                    NoAnimation = j,
                    Toggle = g,
                    Rotations = l,
                }

                local n = ae:Tween{
                    Tweeninfo = c,
                    NoAnimation = j,
                    Object = h,
                    StartProperties = {
                        Size = d and f or e,
                    },
                    EndProperties = {
                        Size = d and e or f,
                    },
                    Completed = function()
                        i.Visible = not d

                        if m then
                            m()
                        end
                        if d then
                            return
                        end
                        if k then
                            return
                        end

                        h.Size = UDim2.fromScale(1, 0)
                        h.AutomaticSize = Enum.AutomaticSize.Y
                    end,
                }

                return n
            end

            return ab
        end

        function a.c(): typeof(__modImpl())
            local aa = a.cache.c

            if not aa then
                aa = {
                    c = __modImpl(),
                }
                a.cache.c = aa
            end

            return aa.c
        end
    end
    do
        local function __modImpl()
            local aa = {}::SignalClass__DARKLUA_TYPE_h

            aa.__index = aa

            local ab = a.b()

            function aa.Fire(ac, ...)
                local ad = ac:GetConnections()

                if #ad <= 0 then
                    return
                end

                for ae, b in next, ad do
                    b(...)
                end
            end
            function aa.GetConnections(ac): table__DARKLUA_TYPE_i
                local ad = ac.Connections

                return ad
            end
            function aa.Connect(ac, ad: (...any) -> nil)
                local ae = ac:GetConnections()

                table.insert(ae, ad)
            end
            function aa.DisconnectConnections(ac)
                local ad = ac:GetConnections()

                table.clear(ad)
            end
            function aa.NewSignal(ac): SignalClass__DARKLUA_TYPE_h
                return ab:NewClass(aa, {Connections = {}})
            end

            return aa
        end

        function a.d(): typeof(__modImpl())
            local aa = a.cache.d

            if not aa then
                aa = {
                    c = __modImpl(),
                }
                a.cache.d = aa
            end

            return aa.c
        end
    end
    do
        local function __modImpl()
            return function(aa)
                local ab = aa:Window{
                    Title = 'Configuration saving',
                    Size = UDim2.fromOffset(300, 200),
                }
                local ac = ab:Row()
                local ad

                ac:Button{
                    Text = 'Dump Ini',
                    Callback = function()
                        print(aa:DumpIni(true))
                    end,
                }
                ac:Button{
                    Text = 'Save Ini',
                    Callback = function()
                        ad = aa:DumpIni(true)
                    end,
                }
                ac:Button{
                    Text = 'Load Ini',
                    Callback = function()
                        if not ad then
                            warn'No save data!'

                            return
                        end

                        aa:LoadIni(ad, true)
                    end,
                }
                ab:Separator()
                ab:SliderInt{
                    IniFlag = 'MySlider',
                    Value = 5,
                    Minimum = 1,
                    Maximum = 32,
                }
                ab:Checkbox{
                    IniFlag = 'MyCheckbox',
                    Value = true,
                }
                ab:InputText{
                    IniFlag = 'MyInput',
                    Value = 'Hello world!',
                }
                ab:Keybind{
                    IniFlag = 'MyKeybind',
                    Label = 'Keybind (w/ Q & Left-Click blacklist)',
                    KeyBlacklist = {
                        Enum.UserInputType.MouseButton1,
                        Enum.KeyCode.Q,
                    },
                }

                local ae = aa:TabsWindow{
                    Title = 'Tabs window!',
                    Visible = false,
                    Size = UDim2.fromOffset(300, 200),
                }

                for b, c in {
                    'Avocado',
                    'Broccoli',
                    'Cucumber',
                }do
                    local d = ae:CreateTab{Name = c}

                    d:Label{
                        Text = `This is the {c} tab!`,
                    }
                end

                local b = aa.Elements:Label{
                    Parent = aa.Container.Windows,
                    Visible = false,
                    UiPadding = UDim.new(0, 8),
                    CornerRadius = UDim.new(0, 2),
                    Position = UDim2.fromOffset(10, 10),
                    Size = UDim2.fromOffset(250, 50),
                    Border = true,
                    BorderThickness = 1,
                    BorderColor = aa.Accent.Gray,
                    BackgroundTransparency = 0.4,
                    BackgroundColor3 = aa.Accent.Black,
                }

                game:GetService'RunService'.RenderStepped:Connect(function(c)
                    local d = math.round(1 / c)
                    local e = DateTime.now():FormatLocalTime('dddd h:mm:ss A', 'en-us')
                    local f = `ReGui {aa:GetVersion()}\n`

                    f ..= `FPS: {d}\n`
                    f ..= `The time is {e}`

                    b.Text = f
                end)

                local c = aa:Window{
                    Title = 'Dear ReGui Demo',
                    Size = UDim2.new(0, 400, 0, 300),
                    NoScroll = true,
                }:Center()
                local d = c:MenuBar()
                local e = d:MenuItem{
                    Text = 'Menu',
                }

                e:Selectable{
                    Text = 'New',
                }
                e:Selectable{
                    Text = 'Open',
                }
                e:Selectable{
                    Text = 'Save',
                }
                e:Selectable{
                    Text = 'Save as',
                }
                e:Selectable{
                    Text = 'Exit',
                    Callback = function()
                        c:Close()
                    end,
                }

                local f = d:MenuItem{
                    Text = 'Examples',
                }

                f:Selectable{
                    Text = 'Print hello world',
                    Callback = function()
                        print'Hello world!'
                    end,
                }
                f:Selectable{
                    Text = 'Tabs window',
                    Callback = function()
                        ae:ToggleVisibility()
                    end,
                }
                f:Selectable{
                    Text = 'Configuration saving',
                    Callback = function()
                        ab:ToggleVisibility()
                    end,
                }
                f:Selectable{
                    Text = 'Watermark',
                    Callback = function()
                        b.Visible = not b.Visible
                    end,
                }
                c:Label{
                    Text = `Dear ReGui says hello! ({aa:GetVersion()})`,
                }

                local g = c:ScrollingCanvas{
                    Fill = true,
                    UiPadding = UDim.new(0, 0),
                }
                local h = g:CollapsingHeader{
                    Title = 'Help',
                }

                h:Separator{
                    Text = 'ABOUT THIS DEMO:',
                }
                h:BulletText{
                    Rows = {
                        
[[Sections below are demonstrating many aspects of the library.]],
                    },
                }
                h:Separator{
                    Text = 'PROGRAMMER GUIDE:',
                }
                h:BulletText{
                    Rows = {
                        
[[See example FAQ, examples, and documentation at https://depso.gitbook.io/regui]],
                    },
                }
                h:Indent():BulletText{
                    Rows = {
                        'See example applications in the /demo folder.',
                    },
                }

                local i = g:CollapsingHeader{
                    Title = 'Configuration',
                }
                local j = i:TreeNode{
                    Title = 'Backend Flags',
                }

                j:Checkbox{
                    Label = 'ReGui:IsMobileDevice',
                    Disabled = true,
                    Value = aa:IsMobileDevice(),
                }
                j:Checkbox{
                    Label = 'ReGui:IsConsoleDevice',
                    Disabled = true,
                    Value = aa:IsConsoleDevice(),
                }

                local k = i:TreeNode{
                    Title = 'Style',
                }

                k:Combo{
                    Selected = 'DarkTheme',
                    Label = 'Colors',
                    Items = aa.ThemeConfigs,
                    Callback = function(l, m)
                        c:SetTheme(m)
                    end,
                }

                local l = g:CollapsingHeader{
                    Title = 'Window options',
                }:Table{MaxColumns = 3}:NextRow()
                local m = {
                    NoResize = false,
                    NoTitleBar = false,
                    NoClose = false,
                    NoCollapse = false,
                    OpenOnDoubleClick = true,
                    NoBringToFrontOnFocus = false,
                    NoMove = false,
                    NoSelect = false,
                    NoScrollBar = false,
                    NoBackground = false,
                }

                for n, o in pairs(m)do
                    local p = l:NextColumn()

                    p:Checkbox{
                        Value = o,
                        Label = n,
                        Callback = function(q, r)
                            c:UpdateConfig{[n] = r}
                        end,
                    }
                end

                local n = g:CollapsingHeader{
                    Title = 'Widgets',
                }
                local o = {
                    'Basic',
                    'Tooltips',
                    'Tree Nodes',
                    'Collapsing Headers',
                    'Bullets',
                    'Text',
                    'Images',
                    'Videos',
                    'Combo',
                    'Tabs',
                    'Plot widgets',
                    'Multi-component Widgets',
                    'Progress Bars',
                    'Picker Widgets',
                    'Code editor',
                    'Console',
                    'List layout',
                    'Indent',
                    'Viewport',
                    'Keybinds',
                    'Input',
                    'Text Input',
                }
                local p = {
                    Basic = function(p)
                        p:Separator{
                            Text = 'General',
                        }

                        local q = p:Row()
                        local r = q:Label{
                            Text = 'Thanks for clicking me!',
                            Visible = false,
                            LayoutOrder = 2,
                        }

                        q:Button{
                            Callback = function()
                                r.Visible = not r.Visible
                            end,
                        }
                        p:Checkbox()

                        local s = p:Row()

                        s:Radiobox{
                            Label = 'radio a',
                        }
                        s:Radiobox{
                            Label = 'radio b',
                        }
                        s:Radiobox{
                            Label = 'radio c',
                        }

                        local t = p:Row()

                        for u = 1, 7 do
                            local v = u / 7

                            t:Button{
                                Text = 'Click',
                                BackgroundColor3 = Color3.fromHSV(v, 0.6, 0.6),
                            }
                        end

                        local u = p:Button{
                            Text = 'Tooltip',
                        }

                        aa:SetItemTooltip(u, function(v)
                            v:Label{
                                Text = 'I am a tooltip',
                            }
                        end)
                        p:Separator{
                            Text = 'Inputs',
                        }
                        p:InputText{
                            Value = 'Hello world!',
                        }
                        p:InputText{
                            Placeholder = 'Enter text here',
                            Label = 'Input text (w/ hint)',
                            Value = '',
                        }
                        p:InputInt{Value = 50}
                        p:InputInt{
                            Label = 'Input Int (w/ limit)',
                            Value = 5,
                            Maximum = 10,
                            Minimum = 1,
                        }
                        p:Separator{
                            Text = 'Drags',
                        }
                        p:DragInt()
                        p:DragInt{
                            Maximum = 100,
                            Minimum = 0,
                            Label = 'Drag Int 0..100',
                            Format = '%d%%',
                        }
                        p:DragFloat{
                            Maximum = 1,
                            Minimum = 0,
                            Value = 0.5,
                        }
                        p:Separator{
                            Text = 'Sliders',
                        }
                        p:SliderInt{
                            Format = '%.d/%s',
                            Value = 5,
                            Minimum = 1,
                            Maximum = 32,
                            ReadOnly = false,
                        }:SetValue(8)
                        p:SliderInt{
                            Label = 'Slider Int (w/ snap)',
                            Value = 1,
                            Minimum = 1,
                            Maximum = 8,
                            Type = 'Snap',
                        }
                        p:SliderFloat{
                            Label = 'Slider Float',
                            Minimum = 0,
                            Maximum = 1,
                            Format = 'Ratio = %.3f',
                        }
                        p:SliderFloat{
                            Label = 'Slider Angle',
                            Minimum = -360,
                            Maximum = 360,
                            Format = '%.f deg',
                        }
                        p:SliderEnum{
                            Items = {
                                'Fire',
                                'Earth',
                                'Air',
                                'Water',
                            },
                            Value = 2,
                        }
                        p:SliderEnum{
                            Items = {
                                'Fire',
                                'Earth',
                                'Air',
                                'Water',
                            },
                            Value = 2,
                            Disabled = true,
                            Label = 'Disabled Enum',
                        }
                        p:SliderProgress{
                            Label = 'Progress Slider',
                            Value = 8,
                            Minimum = 1,
                            Maximum = 32,
                        }
                        p:Separator{
                            Text = 'Selectors/Pickers',
                        }
                        p:InputColor3{
                            Value = aa.Accent.Light,
                            Label = 'Color 1',
                        }
                        p:SliderColor3{
                            Value = aa.Accent.Light,
                            Label = 'Color 2',
                        }
                        p:InputCFrame{
                            Value = CFrame.new(1, 1, 1),
                            Minimum = CFrame.new(0, 0, 0),
                            Maximum = CFrame.new(200, 100, 50),
                            Label = 'CFrame 1',
                        }
                        p:SliderCFrame{
                            Value = CFrame.new(1, 1, 1),
                            Minimum = CFrame.new(0, 0, 0),
                            Maximum = CFrame.new(200, 100, 50),
                            Label = 'CFrame 2',
                        }
                        p:Combo{
                            Selected = 1,
                            Items = {
                                'AAAA',
                                'BBBB',
                                'CCCC',
                                'DDDD',
                                'EEEE',
                                'FFFF',
                                'GGGG',
                                'HHHH',
                                'IIIIIII',
                                'JJJJ',
                                'KKKKKKK',
                            },
                        }
                    end,
                    Tooltips = function(p)
                        p:Separator{
                            Text = 'General',
                        }

                        local q = p:Button{
                            Text = 'Basic',
                            Size = UDim2.fromScale(1, 0),
                        }

                        aa:SetItemTooltip(q, function(r)
                            r:Label{
                                Text = 'I am a tooltip',
                            }
                        end)

                        local r = p:Button{
                            Text = 'Fancy',
                            Size = UDim2.fromScale(1, 0),
                        }

                        aa:SetItemTooltip(r, function(s)
                            s:Label{
                                Text = 'I am a fancy tooltip',
                            }
                            s:Image{Image = 18395893036}

                            local t = s:Label()

                            while wait() do
                                t.Text = `Sin(time) = {math.sin(tick())}`
                            end
                        end)

                        local s = p:Button{
                            Text = 'Double tooltip',
                            Size = UDim2.fromScale(1, 0),
                        }

                        for t = 1, 3 do
                            aa:SetItemTooltip(s, function(u)
                                u:Label{
                                    Text = `I am tooltip {t}`,
                                }
                            end)
                        end
                    end,
                    Videos = function(p)
                        local q = p:VideoPlayer{
                            Video = 5608327482,
                            Looped = true,
                            Ratio = 1.7777777777777777,
                            RatioAspectType = Enum.AspectType.FitWithinMaxSize,
                            RatioAxis = Enum.DominantAxis.Width,
                            Size = UDim2.fromScale(1, 1),
                        }

                        q:Play()

                        local s = p:Row{Expanded = true}

                        s:Button{
                            Text = 'Pause',
                            Callback = function()
                                q:Pause()
                            end,
                        }
                        s:Button{
                            Text = 'Play',
                            Callback = function()
                                q:Play()
                            end,
                        }

                        if not q.IsLoaded then
                            q.Loaded:Wait()
                        end

                        local t = s:SliderInt{
                            Format = '%.f',
                            Value = 0,
                            Minimum = 0,
                            Maximum = q.TimeLength,
                            Callback = function(t, u)
                                q.TimePosition = u
                            end,
                        }

                        game:GetService'RunService'.RenderStepped:Connect(function(
                            u
                        )
                            t:SetValue(q.TimePosition)
                        end)
                    end,
                    ['Tree Nodes'] = function(p)
                        for q = 1, 5 do
                            local s = p:TreeNode{
                                Title = `Child {q}`,
                                Collapsed = q ~= 1,
                            }
                            local t = s:Row()

                            t:Label{
                                Text = 'Blah blah',
                            }
                            t:SmallButton{
                                Text = 'Button',
                            }
                        end

                        p:TreeNode{
                            Title = `With icon & NoArrow`,
                            NoArrow = true,
                            Icon = aa.Icons.Image,
                        }
                    end,
                    ['Collapsing Headers'] = function(p)
                        local q

                        p:Checkbox{
                            Value = true,
                            Label = 'Show 2nd header',
                            Callback = function(s, t)
                                if q then
                                    q:SetVisible(t)
                                end
                            end,
                        }
                        p:Checkbox{
                            Value = true,
                            Label = '2nd has arrow',
                            Callback = function(s, t)
                                if q then
                                    q:SetArrowVisible(t)
                                end
                            end,
                        }

                        local s = p:CollapsingHeader{
                            Title = 'Header',
                        }

                        for t = 1, 5 do
                            s:Label{
                                Text = `Some content {t}`,
                            }
                        end

                        q = p:CollapsingHeader{
                            Title = 'Second Header',
                        }

                        for t = 1, 5 do
                            q:Label{
                                Text = `More content {t}`,
                            }
                        end
                    end,
                    Bullets = function(p)
                        p:BulletText{
                            Rows = {
                                'Bullet point 1',
                                'Bullet point 2\nOn multiple lines',
                            },
                        }
                        p:TreeNode():BulletText{
                            Rows = {
                                'Another bullet point',
                            },
                        }
                        p:Bullet():Label{
                            Text = 'Bullet point 3 (two calls)',
                        }
                        p:Bullet():SmallButton()
                    end,
                    Text = function(p)
                        local q = p:TreeNode{
                            Title = 'Colorful Text',
                        }

                        q:Label{
                            TextColor3 = Color3.fromRGB(255, 0, 255),
                            Text = 'Pink',
                            NoTheme = true,
                        }
                        q:Label{
                            TextColor3 = Color3.fromRGB(255, 255, 0),
                            Text = 'Yellow',
                            NoTheme = true,
                        }
                        q:Label{
                            TextColor3 = Color3.fromRGB(59, 59, 59),
                            Text = 'Disabled',
                            NoTheme = true,
                        }

                        local s = p:TreeNode{
                            Title = 'Word Wrapping',
                        }

                        s:Label{
                            Text = 
[[This text should automatically wrap on the edge of the window. The current implementation for text wrapping follows simple rules suitable for English and possibly other languages.]],
                            TextWrapped = true,
                        }

                        local t

                        s:SliderInt{
                            Label = 'Wrap width',
                            Value = 400,
                            Minimum = 20,
                            Maximum = 600,
                            Callback = function(u, v)
                                if not t then
                                    return
                                end

                                t.Size = UDim2.fromOffset(v, 0)
                            end,
                        }
                        s:Label{
                            Text = 'Test paragraph:',
                        }

                        t = s:Label{
                            Text = 
[[The lazy dog is a good dog. This paragraph should fit. Testing a 1 character word. The quick brown fox jumps over the lazy dog.]],
                            TextWrapped = true,
                            Border = true,
                            BorderColor = Color3.fromRGB(255, 255, 0),
                            AutomaticSize = Enum.AutomaticSize.Y,
                            Size = UDim2.fromOffset(400, 0),
                        }
                    end,
                    Images = function(p)
                        p:Label{
                            TextWrapped = true,
                            Text = 
[[Below we are displaying the icons (which are the ones builtin to ReGui in this demo). Hover the texture for a zoomed view!]],
                        }
                        p:Label{
                            TextWrapped = true,
                            Text = `There is a total of {aa:GetDictSize(aa.Icons)} icons in this demo!`,
                        }

                        local q = p:List{Border = true}
                        local s
                        local t

                        aa:SetItemTooltip(q, function(u)
                            s = u:Label()
                            t = u:Image{
                                Size = UDim2.fromOffset(50, 50),
                            }
                        end)

                        for u, v in aa.Icons do
                            local w = q:Image{
                                Image = v,
                                Size = UDim2.fromOffset(30, 30),
                            }

                            aa:DetectHover(w, {
                                MouseEnter = true,
                                OnInput = function()
                                    s.Text = u
                                    t.Image = v
                                end,
                            })
                        end
                    end,
                    Tabs = function(p)
                        local q = p:TreeNode{
                            Title = 'Basic',
                        }
                        local s = q:TabSelector()
                        local t = {
                            'Avocado',
                            'Broccoli',
                            'Cucumber',
                        }

                        for u, v in next, t do
                            s:CreateTab{Name = v}:Label{
                                Text = `This is the {v} tab!\nblah blah blah blah blah`,
                            }
                        end

                        local u = p:TreeNode{
                            Title = 'Advanced & Close Button',
                        }
                        local v = u:TabSelector()
                        local w = {
                            'Artichoke',
                            'Beetroot',
                            'Celery',
                            'Daikon',
                        }

                        for x, y in next, w do
                            local z = v:CreateTab{
                                Name = y,
                                Closeable = true,
                            }

                            z:Label{
                                Text = `This is the {y} tab!\nblah blah blah blah blah`,
                            }
                        end

                        u:Button{
                            Text = 'Add tab',
                            Callback = function()
                                v:CreateTab{Closeable = true}:Label{
                                    Text = 'I am an odd tab.',
                                }
                            end,
                        }
                    end,
                    ['Plot widgets'] = function(p)
                        local q = p:PlotHistogram{
                            Points = {
                                0.6,
                                0.1,
                                1,
                                0.5,
                                0.92,
                                0.1,
                                0.2,
                            },
                        }

                        p:Button{
                            Text = 'Generate new graph',
                            Callback = function()
                                local u = {}

                                for v = 1, math.random(5, 10)do
                                    table.insert(u, math.random(1, 10))
                                end

                                q:PlotGraph(u)
                            end,
                        }
                    end,
                    ['Multi-component Widgets'] = function(p)
                        p:Separator{
                            Text = '2-wide',
                        }
                        p:InputInt2{
                            Value = {10, 50},
                            Minimum = {0, 0},
                            Maximum = {20, 100},
                            Callback = function(q, u)
                                print('1:', u[1], '2:', u[2])
                            end,
                        }
                        p:SliderInt2()
                        p:SliderFloat2()
                        p:DragInt2()
                        p:DragFloat2()
                        p:Separator{
                            Text = '3-wide',
                        }
                        p:InputInt3()
                        p:SliderInt3()
                        p:SliderFloat3()
                        p:DragInt3()
                        p:DragFloat3()
                        p:Separator{
                            Text = '4-wide',
                        }
                        p:InputInt4()
                        p:SliderInt4()
                        p:SliderFloat4()
                        p:DragInt4()
                        p:DragFloat4()
                    end,
                    ['Progress Bars'] = function(p)
                        local q = p:ProgressBar{
                            Label = 'Loading...',
                            Value = 80,
                        }

                        spawn(function()
                            local u = 0

                            while wait(0.02) do
                                u += 1

                                q:SetPercentage(u % 100)
                            end
                        end)
                    end,
                    ['Picker Widgets'] = function(p)
                        p:Separator{
                            Text = 'Color pickers',
                        }
                        p:DragColor3{
                            Value = aa.Accent.Light,
                        }
                        p:SliderColor3{
                            Value = aa.Accent.Red,
                        }
                        p:InputColor3{
                            Value = aa.Accent.Green,
                        }
                        p:Separator{
                            Text = 'CFrame pickers',
                        }
                        p:DragCFrame{
                            Value = CFrame.new(1, 1, 1),
                            Minimum = CFrame.new(0, 0, 0),
                            Maximum = CFrame.new(200, 100, 50),
                        }
                        p:SliderCFrame()
                        p:InputCFrame()
                    end,
                    ['Code editor'] = function(p)
                        p:CodeEditor{
                            Text = 'print("Hello from ReGui\'s editor!")',
                            Editable = true,
                        }
                    end,
                    Console = function(p)
                        local q = p:TreeNode{
                            Title = 'Basic',
                        }
                        local u = q:Console{
                            ReadOnly = true,
                            AutoScroll = true,
                            MaxLines = 50,
                        }
                        local v = p:TreeNode{
                            Title = 'Advanced & RichText',
                        }
                        local w = v:Console{
                            ReadOnly = true,
                            AutoScroll = true,
                            RichText = true,
                            MaxLines = 50,
                        }
                        local x = p:TreeNode{
                            Title = 'Editor',
                        }

                        x:Console{
                            Value = "print('Hello world!')",
                            LineNumbers = true,
                        }
                        coroutine.wrap(function()
                            while wait() do
                                local y = DateTime.now():FormatLocalTime('h:mm:ss A', 'en-us')

                                w:AppendText(`<font color="rgb(240, 40, 10)">[Random]</font>`, math.random())
                                u:AppendText(`[{y}] Hello world!`)
                            end
                        end)()
                    end,
                    Combo = function(p)
                        p:Combo{
                            WidthFitPreview = true,
                            Label = 'WidthFitPreview',
                            Selected = 1,
                            Items = {
                                'AAAAAAAAAAAA',
                                'BBBBBBBB',
                                'CCCCC',
                                'DDD',
                            },
                        }
                        p:Separator{
                            Text = 'One-liner variants',
                        }
                        p:Combo{
                            Label = 'Combo 1 (array)',
                            Selected = 1,
                            Items = {
                                'AAAA',
                                'BBBB',
                                'CCCC',
                                'DDDD',
                                'EEEE',
                                'FFFF',
                                'GGGG',
                                'HHHH',
                                'IIIIIII',
                                'JJJJ',
                                'KKKKKKK',
                            },
                        }
                        p:Combo{
                            Label = 'Combo 1 (dict)',
                            Selected = 'AAA',
                            Items = {
                                AAA = 'Apple',
                                BBB = 'Banana',
                                CCC = 'Orange',
                            },
                            Callback = print,
                        }
                        p:Combo{
                            Label = 'Combo 2 (function)',
                            Selected = 1,
                            GetItems = function()
                                return {
                                    'aaa',
                                    'bbb',
                                    'ccc',
                                }
                            end,
                        }
                    end,
                    Indent = function(p)
                        p:Label{
                            Text = 'This is not indented',
                        }

                        local q = p:Indent{Offset = 30}

                        q:Label{
                            Text = 'This is indented by 30 pixels',
                        }

                        local u = q:Indent{Offset = 30}

                        u:Label{
                            Text = 'This is indented by 30 more pixels',
                        }
                    end,
                    Viewport = function(p)
                        local q = aa:InsertPrefab'R15 Rig'
                        local u = p:Viewport{
                            Size = UDim2.new(1, 0, 0, 200),
                            Clone = true,
                            Model = q,
                        }
                        local v = u.Model

                        v:PivotTo(CFrame.new(0, -2.5, -5))

                        local w = game:GetService'RunService'

                        w.RenderStepped:Connect(function(x)
                            local y = CFrame.Angles(0, math.rad(30 * x), 0)
                            local z = v:GetPivot() * y

                            v:PivotTo(z)
                        end)
                    end,
                    ['List layout'] = function(p)
                        local q = p:List()

                        for u = 1, 10 do
                            q:Button{
                                Text = `Resize the window! {u}`,
                            }
                        end
                    end,
                    Keybinds = function(p)
                        local q = p:Checkbox{Value = true}

                        p:Keybind{
                            Label = 'Toggle checkbox',
                            IgnoreGameProcessed = false,
                            OnKeybindSet = function(u, v)
                                warn('[OnKeybindSet] .Value ->', v)
                            end,
                            Callback = function(u, v)
                                print(v)
                                q:Toggle()
                            end,
                        }
                        p:Keybind{
                            Label = 'Keybind (w/ Q & Left-Click blacklist)',
                            KeyBlacklist = {
                                Enum.UserInputType.MouseButton1,
                                Enum.KeyCode.Q,
                            },
                        }
                        p:Keybind{
                            Label = 'Toggle UI visibility',
                            Value = Enum.KeyCode.E,
                            Callback = function()
                                c:ToggleVisibility()
                            end,
                        }
                    end,
                    Input = function(p)
                        p:InputText{
                            Label = 'One Line Text',
                        }
                        p:InputTextMultiline{
                            Label = 'Multiline Text',
                        }
                        p:InputInt{
                            Label = 'Input int',
                        }
                    end,
                    ['Text Input'] = function(p)
                        local q = p:TreeNode{
                            Title = 'Multiline',
                        }

                        q:InputTextMultiline{
                            Size = UDim2.new(1, 0, 0, 117),
                            Value = 
[[/*The Pentium FOOF bug, shorthand for FO OF C7 C8,
    the hexadecimal encoding of one offending instruction,
    more formally, the invalid operand with locked CMPXCHG8B
    instruction bug, is a design flaw in the majority of
    Intel Pentium, Pentium MMX, and Pentium OverDrive
    processors (all in the P5 microarchitecture).#
    */]],
                        }
                    end,
                }

                for q, u in o do
                    local v = n:TreeNode{Title = u}
                    local w = p[u]

                    if w then
                        task.spawn(w, v)
                    end
                end

                local q = g:CollapsingHeader{
                    Title = 'Popups & child windows',
                }
                local u = q:TreeNode{
                    Title = 'Popups',
                }
                local v = u:Row()
                local w = v:Label{
                    Text = '<None>',
                    LayoutOrder = 2,
                }

                v:Button{
                    Text = 'Select..',
                    Callback = function(x)
                        local y = {
                            'Bream',
                            'Haddock',
                            'Mackerel',
                            'Pollock',
                            'Tilefish',
                        }
                        local z = u:PopupCanvas{
                            RelativeTo = x,
                            MaxSizeX = 200,
                        }

                        z:Separator{
                            Text = 'Aquarium',
                        }

                        for A, B in y do
                            z:Selectable{
                                Text = B,
                                Callback = function(C)
                                    w.Text = B

                                    z:ClosePopup()
                                end,
                            }
                        end
                    end,
                }

                local x = q:TreeNode{
                    Title = 'Child windows',
                }
                local y = x:Window{
                    Size = UDim2.fromOffset(300, 200),
                    NoMove = true,
                    NoClose = true,
                    NoCollapse = true,
                    NoResize = true,
                }

                y:Label{
                    Text = 'Hello, world!',
                }
                y:Button{
                    Text = 'Save',
                }
                y:InputText{
                    Label = 'string',
                }
                y:SliderFloat{
                    Label = 'float',
                    Minimum = 0,
                    Maximum = 1,
                }

                local z = q:TreeNode{
                    Title = 'Modals',
                }

                z:Label{
                    Text = 
[[Modal windows are like popups but the user cannot close them by clicking outside.]],
                    TextWrapped = true,
                }
                z:Button{
                    Text = 'Delete..',
                    Callback = function()
                        local A = z:PopupModal{
                            Title = 'Delete?',
                        }

                        A:Label{
                            Text = 
[[All those beautiful files will be deleted.
This operation cannot be undone!]],
                            TextWrapped = true,
                        }
                        A:Separator()
                        A:Checkbox{
                            Value = false,
                            Label = "Don't ask me next time",
                        }

                        local B = A:Row{Expanded = true}

                        B:Button{
                            Text = 'Okay',
                            Callback = function()
                                A:ClosePopup()
                            end,
                        }
                        B:Button{
                            Text = 'Cancel',
                            Callback = function()
                                A:ClosePopup()
                            end,
                        }
                    end,
                }
                z:Button{
                    Text = 'Stacked modals..',
                    Callback = function()
                        local A = z:PopupModal{
                            Title = 'Stacked 1',
                        }

                        A:Label{
                            Text = `Hello from Stacked The First\nUsing Theme["ModalWindowDimBg"] behind it.`,
                            TextWrapped = true,
                        }
                        A:Combo{
                            Items = {
                                'aaaa',
                                'bbbb',
                                'cccc',
                                'dddd',
                                'eeee',
                            },
                        }
                        A:DragColor3{
                            Value = Color3.fromRGB(102, 178, 0),
                        }
                        A:Button{
                            Text = 'Add another modal..',
                            Callback = function()
                                local B = z:PopupModal{
                                    Title = 'Stacked 2',
                                }

                                B:Label{
                                    Text = 'Hello from Stacked The Second!',
                                    TextWrapped = true,
                                }
                                B:DragColor3{
                                    Value = Color3.fromRGB(102, 178, 0),
                                }
                                B:Button{
                                    Text = 'Close',
                                    Callback = function()
                                        B:ClosePopup()
                                    end,
                                }
                            end,
                        }
                        A:Button{
                            Text = 'Close',
                            Callback = function()
                                A:ClosePopup()
                            end,
                        }
                    end,
                }

                local A = g:CollapsingHeader{
                    Title = 'Tables & Columns',
                }
                local B = A:TreeNode{
                    Title = 'Basic',
                }
                local C = B:Table()

                for D = 1, 3 do
                    local E = C:Row()

                    for F = 1, 3 do
                        local G = E:Column()

                        for H = 1, 4 do
                            G:Label{
                                Text = `Row {H} Column {F}`,
                            }
                        end
                    end
                end

                local D = A:TreeNode{
                    Title = 'Borders, background',
                }
                local E = D:Table{
                    RowBackground = true,
                    Border = true,
                    MaxColumns = 3,
                }

                for F = 1, 5 do
                    local G = E:NextRow()

                    for H = 1, 3 do
                        local I = G:NextColumn()

                        I:Label{
                            Text = `Hello {H},{F}`,
                        }
                    end
                end

                local F = A:TreeNode{
                    Title = 'With headers',
                }
                local G = F:Table{
                    Border = true,
                    RowBackground = true,
                    MaxColumns = 3,
                }
                local H = {
                    'One',
                    'Two',
                    'Three',
                }

                for I = 1, 7 do
                    if I == 1 then
                        v = G:HeaderRow()
                    else
                        v = G:Row()
                    end

                    for J, K in H do
                        if I == 1 then
                            local L = v:Column()

                            L:Label{Text = K}

                            continue
                        end

                        local L = v:NextColumn()

                        L:Label{
                            Text = `Hello {J},{I}`,
                        }
                    end
                end
            end
        end

        function a.e(): typeof(__modImpl())
            local aa = a.cache.e

            if not aa then
                aa = {
                    c = __modImpl(),
                }
                a.cache.e = aa
            end

            return aa.c
        end
    end
    do
        local function __modImpl()
            return {
                Dot = 'rbxasset://textures/whiteCircle.png',
                Arrow = 'rbxasset://textures/ui/AvatarContextMenu_Arrow.png',
                Close = 'rbxasset://textures/loading/cancelButton.png',
                Checkmark = 'rbxasset://textures/ui/Lobby/Buttons/nine_slice_button.png',
                Cat = 'rbxassetid://16211812161',
                Script = 'rbxassetid://11570895459',
                Settings = 'rbxassetid://9743465390',
                Info = 'rbxassetid://18754976792',
                Move = 'rbxassetid://6710235139',
                Roblox = 'rbxassetid://7414445494',
                Warning = 'rbxassetid://11745872910',
                Audio = 'rbxassetid://302250236',
                Shop = 'rbxassetid://6473525198',
                CharacterDance = 'rbxassetid://11932783331',
                Pants = 'rbxassetid://10098755331',
                Home = 'rbxassetid://4034483344',
                Robux = 'rbxassetid://5986143282',
                Badge = 'rbxassetid://16170504068',
                SpawnLocation = 'rbxassetid://6400507398',
                Sword = 'rbxassetid://7485051715',
                Clover = 'rbxassetid://11999300014',
                Star = 'rbxassetid://3057073083',
                Code = 'rbxassetid://11348555035',
                Paw = 'rbxassetid://13001190533',
                Shield = 'rbxassetid://7461510428',
                Shield2 = 'rbxassetid://7169354142',
                File = 'rbxassetid://7276823330',
                Book = 'rbxassetid://16061686835',
                Location = 'rbxassetid://13549782519',
                Puzzle = 'rbxassetid://8898417863',
                Discord = 'rbxassetid://84828491431270',
                Premium = 'rbxassetid://6487178625',
                Friend = 'rbxassetid://10885655986',
                User = 'rbxassetid://18854794412',
                Duplicate = 'rbxassetid://11833749507',
                ChatBox = 'rbxassetid://15839118471',
                ChatBox2 = 'rbxassetid://15839116089',
                Devices = 'rbxassetid://4458812712',
                Weight = 'rbxassetid://9855685269',
                Image = 'rbxassetid://123311808092347',
                Profile = 'rbxassetid://13585614795',
                Admin = 'rbxassetid://11656483170',
                PaintBrush = 'rbxassetid://12111879608',
                Speed = 'rbxassetid://12641434961',
                NoConnection = 'rbxassetid://9795340967',
                Connection = 'rbxassetid://119759670842477',
                Globe = 'rbxassetid://18870359747',
                Box = 'rbxassetid://140217940575618',
                Crown = 'rbxassetid://18826490498',
                Control = 'rbxassetid://18979524646',
                Send = 'rbxassetid://18940312887',
                FastForward = 'rbxassetid://112963221295680',
                Pause = 'rbxassetid://109949100737970',
                Reload = 'rbxassetid://11570018242',
                Joystick = 'rbxassetid://18749336354',
                Controller = 'rbxassetid://11894535915',
                Lock = 'rbxassetid://17783082088',
                Calculator = 'rbxassetid://85861816563977',
                Sun = 'rbxassetid://13492317832',
                Moon = 'rbxassetid://8498174594',
                Prohibited = 'rbxassetid://5248916036',
                Flag = 'rbxassetid://251346532',
                Website = 'rbxassetid://98455290625865',
                Telegram = 'rbxassetid://115860270107061',
                MusicNote = 'rbxassetid://18187351229',
                Music = 'rbxassetid://253830398',
                Headphones = 'rbxassetid://1311321471',
                Phone = 'rbxassetid://8411963035',
                Smartphone = 'rbxassetid://14040313879',
                Desktop = 'rbxassetid://3120635703',
                Desktop2 = 'rbxassetid://4728059490',
                Laptop = 'rbxassetid://4728059725',
                Server = 'rbxassetid://9692125126',
                Wedge = 'rbxassetid://9086583059',
                Drill = 'rbxassetid://11959189471',
                Character = 'rbxassetid://13285102351',
            }
        end

        function a.f(): typeof(__modImpl())
            local aa = a.cache.f

            if not aa then
                aa = {
                    c = __modImpl(),
                }
                a.cache.f = aa
            end

            return aa.c
        end
    end
    do
        local function __modImpl()
            return {
                Light = Color3.fromRGB(50, 150, 250),
                Dark = Color3.fromRGB(30, 66, 115),
                ExtraDark = Color3.fromRGB(28, 39, 53),
                White = Color3.fromRGB(240, 240, 240),
                Gray = Color3.fromRGB(172, 171, 175),
                Black = Color3.fromRGB(15, 19, 24),
                Yellow = Color3.fromRGB(230, 180, 0),
                Orange = Color3.fromRGB(230, 150, 0),
                Green = Color3.fromRGB(130, 188, 91),
                Red = Color3.fromRGB(255, 69, 69),
                ImGui = {
                    Light = Color3.fromRGB(66, 150, 250),
                    Dark = Color3.fromRGB(41, 74, 122),
                    Black = Color3.fromRGB(15, 15, 15),
                    Gray = Color3.fromRGB(36, 36, 36),
                },
            }
        end

        function a.g(): typeof(__modImpl())
            local aa = a.cache.g

            if not aa then
                aa = {
                    c = __modImpl(),
                }
                a.cache.g = aa
            end

            return aa.c
        end
    end
    do
        local function __modImpl()
            local aa = a.g()
            local ab = {}

            ab.DarkTheme = {
                Values = {
                    AnimationTweenInfo = TweenInfo.new(0.08),
                    TextFont = Font.fromEnum(Enum.Font.RobotoMono),
                    TextSize = 14,
                    Text = aa.White,
                    TextDisabled = aa.Gray,
                    ErrorText = aa.Red,
                    FrameBg = aa.Dark,
                    FrameBgTransparency = 0.4,
                    FrameBgActive = aa.Light,
                    FrameBgTransparencyActive = 0.4,
                    FrameRounding = UDim.new(0, 0),
                    SliderGrab = aa.Light,
                    ButtonsBg = aa.Light,
                    CollapsingHeaderBg = aa.Light,
                    CollapsingHeaderText = aa.White,
                    CheckMark = aa.Light,
                    ResizeGrab = aa.Light,
                    HeaderBg = aa.Gray,
                    HeaderBgTransparency = 0.7,
                    HistogramBar = aa.Yellow,
                    ProgressBar = aa.Yellow,
                    RegionBg = aa.Dark,
                    RegionBgTransparency = 0.1,
                    Separator = aa.Gray,
                    SeparatorTransparency = 0.5,
                    ConsoleLineNumbers = aa.White,
                    LabelPaddingTop = UDim.new(0, 0),
                    LabelPaddingBottom = UDim.new(0, 0),
                    MenuBar = aa.ExtraDark,
                    MenuBarTransparency = 0.1,
                    PopupCanvas = aa.Black,
                    TabTextPaddingTop = UDim.new(0, 3),
                    TabTextPaddingBottom = UDim.new(0, 8),
                    TabText = aa.Gray,
                    TabBg = aa.Dark,
                    TabTextActive = aa.White,
                    TabBgActive = aa.Light,
                    TabsBarBg = Color3.fromRGB(36, 36, 36),
                    TabsBarBgTransparency = 1,
                    TabPagePadding = UDim.new(0, 8),
                    ModalWindowDimBg = Color3.fromRGB(230, 230, 230),
                    ModalWindowDimTweenInfo = TweenInfo.new(0.2),
                    WindowBg = aa.Black,
                    WindowBgTransparency = 0.05,
                    Border = aa.Gray,
                    BorderTransparency = 0.8,
                    BorderTransparencyActive = 0.5,
                    Title = aa.White,
                    TitleAlign = Enum.TextXAlignment.Left,
                    TitleBarBg = aa.Black,
                    TitleBarTransparency = 0,
                    TitleActive = aa.White,
                    TitleBarBgActive = aa.Dark,
                    TitleBarTransparencyActive = 0.05,
                    TitleBarBgCollapsed = Color3.fromRGB(0, 0, 0),
                    TitleBarTransparencyCollapsed = 0.6,
                },
            }
            ab.LightTheme = {
                BaseTheme = ab.DarkTheme,
                Values = {
                    Text = aa.Black,
                    TextFont = Font.fromEnum(Enum.Font.Ubuntu),
                    TextSize = 14,
                    FrameBg = aa.Gray,
                    FrameBgTransparency = 0.4,
                    FrameBgActive = aa.Light,
                    FrameBgTransparencyActive = 0.6,
                    SliderGrab = aa.Light,
                    ButtonsBg = aa.Light,
                    CollapsingHeaderText = aa.Black,
                    Separator = aa.Black,
                    ConsoleLineNumbers = aa.Yellow,
                    MenuBar = Color3.fromRGB(219, 219, 219),
                    PopupCanvas = aa.White,
                    TabText = aa.Black,
                    TabTextActive = aa.Black,
                    WindowBg = aa.White,
                    Border = aa.Gray,
                    ResizeGrab = aa.Gray,
                    Title = aa.Black,
                    TitleAlign = Enum.TextXAlignment.Center,
                    TitleBarBg = aa.Gray,
                    TitleActive = aa.Black,
                    TitleBarBgActive = Color3.fromRGB(186, 186, 186),
                    TitleBarBgCollapsed = aa.Gray,
                },
            }
            ab.ImGui = {
                BaseTheme = ab.DarkTheme,
                Values = {
                    AnimationTweenInfo = TweenInfo.new(0),
                    Text = Color3.fromRGB(255, 255, 255),
                    FrameBg = aa.ImGui.Dark,
                    FrameBgTransparency = 0.4,
                    FrameBgActive = aa.ImGui.Light,
                    FrameBgTransparencyActive = 0.5,
                    FrameRounding = UDim.new(0, 0),
                    ButtonsBg = aa.ImGui.Light,
                    CollapsingHeaderBg = aa.ImGui.Light,
                    CollapsingHeaderText = aa.White,
                    CheckMark = aa.ImGui.Light,
                    ResizeGrab = aa.ImGui.Light,
                    MenuBar = aa.ImGui.Gray,
                    MenuBarTransparency = 0,
                    PopupCanvas = aa.ImGui.Black,
                    TabText = aa.Gray,
                    TabBg = aa.ImGui.Dark,
                    TabTextActive = aa.White,
                    TabBgActive = aa.ImGui.Light,
                    WindowBg = aa.ImGui.Black,
                    WindowBgTransparency = 0.05,
                    Border = aa.Gray,
                    BorderTransparency = 0.7,
                    BorderTransparencyActive = 0.4,
                    Title = aa.White,
                    TitleBarBg = aa.ImGui.Black,
                    TitleBarTransparency = 0,
                    TitleBarBgActive = aa.ImGui.Dark,
                    TitleBarTransparencyActive = 0,
                },
            }

            return ab
        end

        function a.h(): typeof(__modImpl())
            local aa = a.cache.h

            if not aa then
                aa = {
                    c = __modImpl(),
                }
                a.cache.h = aa
            end

            return aa.c
        end
    end
    do
        local function __modImpl()
            local aa = a.b()
            local ab

            aa:AddOnInit(function(ad)
                ab = ad
            end)

            return {
                {
                    Properties = {
                        'Center',
                    },
                    Callback = function<FlagFunc>(ad, ae, b)
                        local c = ae.Position

                        aa:SetProperties(ae, {
                            Position = UDim2.new(b:find'X' and 0.5 or c.X.Scale, c.X.Offset, b:find'Y' and 0.5 or c.Y.Scale, c.Y.Offset),
                            AnchorPoint = Vector2.new(b:find'X' and 0.5 or 0, b:find'Y' and 0.5 or 0),
                        })
                    end,
                },
                {
                    Properties = {
                        'ElementStyle',
                    },
                    Callback = function<StyleFunc>(ad, ae, b)
                        ab:ApplyStyle(ae, b)
                    end,
                },
                {
                    Properties = {
                        'ColorTag',
                    },
                    Callback = function<StyleFunc>(ad, ae, b)
                        local c = ad.Class
                        local d = ad.WindowClass
                        local f = c.NoAutoTheme

                        if not d then
                            return
                        end
                        if f then
                            return
                        end

                        ab:UpdateColors{
                            Object = ae,
                            Tag = b,
                            NoAnimation = true,
                            Theme = d.Theme,
                        }
                    end,
                },
                {
                    Properties = {
                        'Animation',
                    },
                    Callback = function<StyleFunc>(ad, ae, b)
                        local c = ad.Class.NoAnimation

                        if c then
                            return
                        end

                        ab:SetAnimation(ae, b)
                    end,
                },
                {
                    Properties = {
                        'Image',
                    },
                    Callback = function<StyleFunc>(ad, ae, b)
                        local c = ad.WindowClass

                        ae.Image = aa:CheckAssetUrl(b)

                        ab:DynamicImageTag(ae, b, c)
                    end,
                },
                {
                    Properties = {
                        'Icon',
                        'IconSize',
                        'IconRotation',
                        'IconPadding',
                    },
                    Callback = function<StyleFunc>(ad, ae, b)
                        local c = ae:FindFirstChild('Icon', true)

                        if not c then
                            ab:Warn('No icon for', ae)

                            return
                        end

                        local d = ad.Class

                        aa:CheckConfig(d, {
                            Icon = '',
                            IconSize = UDim2.fromScale(1, 1),
                            IconRotation = 0,
                            IconPadding = UDim2.new(0, 2),
                        })

                        local f = c.Parent:FindFirstChild'UIPadding'

                        aa:SetPadding(f, d.IconPadding)

                        local g = d.Icon

                        g = aa:CheckAssetUrl(g)

                        local h = ad.WindowClass

                        ab:DynamicImageTag(c, g, h)
                        aa:SetProperties(c, {
                            Visible = c ~= '',
                            Image = aa:CheckAssetUrl(g),
                            Size = d.IconSize,
                            Rotation = d.IconRotation,
                        })
                    end,
                },
                {
                    Properties = {
                        'BorderThickness',
                        'Border',
                        'BorderColor',
                    },
                    Callback = function<StyleFunc>(ad, ae, b)
                        local c = ad.Class
                        local d = c.Border == true

                        aa:CheckConfig(c, {
                            BorderTransparency = ad:GetThemeKey'BorderTransparencyActive',
                            BorderColor = ad:GetThemeKey'Border',
                            BorderThickness = 1,
                            BorderStrokeMode = Enum.ApplyStrokeMode.Border,
                        })

                        local f = aa:GetChildOfClass(ae, 'UIStroke')

                        aa:SetProperties(f, {
                            Transparency = c.BorderTransparency,
                            Thickness = c.BorderThickness,
                            Color = c.BorderColor,
                            ApplyStrokeMode = c.BorderStrokeMode,
                            Enabled = d,
                        })
                    end,
                },
                {
                    Properties = {
                        'Ratio',
                    },
                    Callback = function<StyleFunc>(ad, ae, b)
                        local c = ad.Class

                        aa:CheckConfig(c, {
                            Ratio = 1.3333333333333333,
                            RatioAxis = Enum.DominantAxis.Height,
                            RatioAspectType = Enum.AspectType.ScaleWithParentSize,
                        })

                        local d = c.Ratio
                        local f = c.RatioAxis
                        local g = c.RatioAspectType
                        local h = aa:GetChildOfClass(ae, 'UIAspectRatioConstraint')

                        aa:SetProperties(h, {
                            DominantAxis = f,
                            AspectType = g,
                            AspectRatio = d,
                        })
                    end,
                },
                {
                    Properties = {
                        'FlexMode',
                    },
                    Callback = function<StyleFunc>(ad, ae, b)
                        local c = aa:GetChildOfClass(ae, 'UIFlexItem')

                        c.FlexMode = b
                    end,
                },
                {
                    Properties = {
                        'CornerRadius',
                    },
                    Callback = function<StyleFunc>(ad, ae, b)
                        local c = aa:GetChildOfClass(ae, 'UICorner')

                        c.CornerRadius = b
                    end,
                },
                {
                    Properties = {
                        'Fill',
                    },
                    Callback = function<StyleFunc>(ad, ae, b)
                        if b ~= true then
                            return
                        end

                        local c = ad.Class

                        aa:CheckConfig(c, {
                            Size = UDim2.fromScale(1, 1),
                            UIFlexMode = Enum.UIFlexMode.Fill,
                            AutomaticSize = Enum.AutomaticSize.None,
                        })

                        local d = aa:GetChildOfClass(ae, 'UIFlexItem')

                        d.FlexMode = c.UIFlexMode
                        ae.Size = c.Size
                        ae.AutomaticSize = c.AutomaticSize
                    end,
                },
                {
                    Properties = {
                        'Label',
                    },
                    Callback = function<StyleFunc>(ad, ae, b)
                        local c = ad.Class
                        local d = ae:FindFirstChild'Label'

                        if not d then
                            return
                        end

                        d.Text = tostring(b)

                        function c.SetLabel(f, g)
                            d.Text = g

                            return f
                        end
                    end,
                },
                {
                    Properties = {
                        'NoGradient',
                    },
                    WindowProperties = {
                        'NoGradients',
                    },
                    Callback = function<StyleFunc>(ad, ae, b)
                        local c = ae:FindFirstChildOfClass'UIGradient'

                        if not c then
                            return
                        end

                        c.Enabled = b
                    end,
                },
                {
                    Properties = {
                        'UiPadding',
                        'PaddingBottom',
                        'PaddingTop',
                        'PaddingRight',
                        'PaddingTop',
                    },
                    Callback = function<StyleFunc>(ad, ae, b)
                        b = b or 0

                        if typeof(b) == 'number' then
                            b = UDim.new(0, b)
                        end

                        local c = ad.Class
                        local d = c.UiPadding

                        if d then
                            aa:CheckConfig(c, {
                                PaddingBottom = b,
                                PaddingLeft = b,
                                PaddingRight = b,
                                PaddingTop = b,
                            })
                        end

                        local f = aa:GetChildOfClass(ae, 'UIPadding')

                        aa:SetProperties(f, {
                            PaddingBottom = c.PaddingBottom,
                            PaddingLeft = c.PaddingLeft,
                            PaddingRight = c.PaddingRight,
                            PaddingTop = c.PaddingTop,
                        })
                    end,
                },
                {
                    Properties = {
                        'Callback',
                    },
                    Callback = function<StyleFunc>(ad, ae)
                        local b = ad.Class

                        function b.SetCallback(c, d)
                            c.Callback = d

                            return c
                        end
                        function b.FireCallback(c, d)
                            c.Callback(ae)

                            return c
                        end
                    end,
                },
                {
                    Properties = {
                        'Value',
                    },
                    Callback = function<StyleFunc>(ad, ae)
                        local b = ad.Class

                        aa:CheckConfig(b, {
                            GetValue = function(c)
                                return b.Value
                            end,
                        })
                    end,
                },
            }
        end

        function a.i(): typeof(__modImpl())
            local aa = a.cache.i

            if not aa then
                aa = {
                    c = __modImpl(),
                }
                a.cache.i = aa
            end

            return aa.c
        end
    end
    do
        local function __modImpl()
            local aa = {}

            aa.Coloring = {
                MenuBar = {
                    BackgroundColor3 = 'MenuBar',
                    BackgroundTransparency = 'MenuBarTransparency',
                },
                FrameRounding = {
                    CornerRadius = 'FrameRounding',
                },
                PopupCanvas = {
                    BackgroundColor3 = 'PopupCanvas',
                },
                ModalWindowDim = {
                    BackgroundColor3 = 'ModalWindowDimBg',
                },
                Selectable = 'Button',
                MenuButton = 'Button',
                Separator = {
                    BackgroundColor3 = 'Separator',
                    BackgroundTransparency = 'SeparatorTransparency',
                },
                Region = {
                    BackgroundColor3 = 'RegionBg',
                    BackgroundTransparency = 'RegionBgTransparency',
                },
                Label = {
                    TextColor3 = 'Text',
                    FontFace = 'TextFont',
                    TextSize = 'TextSize',
                },
                ImageFollowsText = {
                    ImageColor3 = 'Text',
                },
                ConsoleLineNumbers = {
                    TextColor3 = 'ConsoleLineNumbers',
                    FontFace = 'TextFont',
                    TextSize = 'TextSize',
                },
                ConsoleText = 'Label',
                LabelDisabled = {
                    TextColor3 = 'TextDisabled',
                    FontFace = 'TextFont',
                    TextSize = 'TextSize',
                },
                Plot = {
                    BackgroundColor3 = 'HistogramBar',
                },
                Header = {
                    BackgroundColor3 = 'HeaderBg',
                    BackgroundTransparency = 'HeaderBgTransparency',
                },
                WindowTitle = {
                    TextXAlignment = 'TitleAlign',
                    FontFace = 'TextFont',
                    TextSize = 'TextSize',
                },
                TitleBar = {
                    BackgroundColor3 = 'TitleBarBgActive',
                },
                Window = {
                    BackgroundColor3 = 'WindowBg',
                    BackgroundTransparency = 'WindowBgTransparency',
                },
                TitleBarBgCollapsed = {
                    BackgroundColor3 = 'TitleBarBgCollapsed',
                    BackgroundTransparency = 'TitleBarTransparencyCollapsed',
                },
                TitleBarBgActive = {
                    BackgroundColor3 = 'TitleBarBgActive',
                    BackgroundTransparency = 'TitleBarTransparencyActive',
                },
                TitleBarBg = {
                    BackgroundColor3 = 'TitleBarBg',
                    BackgroundTransparency = 'TitleBarTransparency',
                },
                TabsBar = {
                    BackgroundColor3 = 'TabsBarBg',
                    BackgroundTransparency = 'TabsBarBgTransparency',
                },
                Border = {
                    Color = 'Border',
                    Transparency = 'BorderTransparency',
                },
                ResizeGrab = {
                    TextColor3 = 'ResizeGrab',
                },
                BorderActive = {
                    Transparency = 'BorderTransparencyActive',
                },
                Frame = {
                    BackgroundColor3 = 'FrameBg',
                    BackgroundTransparency = 'FrameBgTransparency',
                    TextColor3 = 'Text',
                    FontFace = 'TextFont',
                    TextSize = 'TextSize',
                },
                FrameActive = {
                    BackgroundColor3 = 'FrameBgActive',
                    BackgroundTransparency = 'FrameBgTransparencyActive',
                },
                SliderGrab = {
                    BackgroundColor3 = 'SliderGrab',
                },
                Button = {
                    BackgroundColor3 = 'ButtonsBg',
                    TextColor3 = 'Text',
                    FontFace = 'TextFont',
                    TextSize = 'TextSize',
                },
                CollapsingHeader = {
                    FontFace = 'TextFont',
                    TextSize = 'TextSize',
                    TextColor3 = 'CollapsingHeaderText',
                    BackgroundColor3 = 'CollapsingHeaderBg',
                },
                Checkbox = {
                    BackgroundColor3 = 'FrameBg',
                },
                CheckMark = {
                    ImageColor3 = 'CheckMark',
                    BackgroundColor3 = 'CheckMark',
                },
                RadioButton = {
                    BackgroundColor3 = 'ButtonsBg',
                    TextColor3 = 'Text',
                    FontFace = 'TextFont',
                    TextSize = 'TextSize',
                },
            }
            aa.Styles = {
                RadioButton = {
                    Animation = 'RadioButtons',
                    CornerRadius = UDim.new(1, 0),
                },
                Button = {
                    Animation = 'Buttons',
                },
                CollapsingHeader = {
                    Animation = 'Buttons',
                },
                TreeNode = {
                    Animation = 'TransparentButtons',
                },
                TransparentButton = {
                    Animation = 'TransparentButtons',
                },
            }
            aa.Animations = {
                Invisible = {
                    Connections = {
                        MouseEnter = {Visible = true},
                        MouseLeave = {Visible = false},
                    },
                    Init = 'MouseLeave',
                },
                Buttons = {
                    Connections = {
                        MouseEnter = {BackgroundTransparency = 0.3},
                        MouseLeave = {BackgroundTransparency = 0.7},
                    },
                    Init = 'MouseLeave',
                },
                TextButtons = {
                    Connections = {
                        MouseEnter = {TextTransparency = 0.3},
                        MouseLeave = {TextTransparency = 0.7},
                    },
                    Init = 'MouseLeave',
                },
                TransparentButtons = {
                    Connections = {
                        MouseEnter = {BackgroundTransparency = 0.3},
                        MouseLeave = {BackgroundTransparency = 1},
                    },
                    Init = 'MouseLeave',
                },
                RadioButtons = {
                    Connections = {
                        MouseEnter = {BackgroundTransparency = 0.5},
                        MouseLeave = {BackgroundTransparency = 1},
                    },
                    Init = 'MouseLeave',
                },
                Inputs = {
                    Connections = {
                        MouseEnter = {BackgroundTransparency = 0},
                        MouseLeave = {BackgroundTransparency = 0.5},
                    },
                    Init = 'MouseLeave',
                },
                Plots = {
                    Connections = {
                        MouseEnter = {BackgroundTransparency = 0.3},
                        MouseLeave = {BackgroundTransparency = 0},
                    },
                    Init = 'MouseLeave',
                },
                Border = {
                    Connections = {
                        Selected = {
                            Transparency = 0,
                            Thickness = 1,
                        },
                        Deselected = {
                            Transparency = 0.7,
                            Thickness = 1,
                        },
                    },
                    Init = 'Selected',
                },
            }

            return aa
        end

        function a.j(): typeof(__modImpl())
            local aa = a.cache.j

            if not aa then
                aa = {
                    c = __modImpl(),
                }
                a.cache.j = aa
            end

            return aa.c
        end
    end
end

local aa = {
    Version = '1.4.7',
    Author = 'Depso',
    License = 'MIT',
    Repository = 'https://github.com/Jibbefr/Dear-ReGui-Edited/',
    Debug = false,
    PrefabsId = 118102203292835,
    DefaultTitle = 'ReGui',
    ContainerName = 'ReGui',
    DoubleClickThreshold = 0.3,
    TooltipOffset = 15,
    IniToSave = {
        'Value',
    },
    ClassIgnored = {
        'Visible',
        'Text',
    },
    Container = nil,
    Prefabs = nil,
    FocusedWindow = nil,
    HasTouchScreen = false,
    Services = nil,
    Elements = {},
    _FlagCache = {},
    _ErrorCache = {},
    Windows = {},
    ActiveTooltips = {},
    IniSettings = {},
    AnimationConnections = {},
}
local ab = a.a()
local ad = a.b()
local ae = a.c()
local b = a.d()

aa.DemoWindow = a.e()
aa.Services = ad.Services
aa.Animation = ae
aa.Icons = a.f()
aa.Accent = a.g()
aa.ThemeConfigs = a.h()
aa.ElementFlags = a.i()

local c = a.j()

aa.ElementColors = c.Coloring
aa.Animations = c.Animations
aa.Styles = c.Styles

ad:CallOnInitConnections(aa)

aa.DynamicImages = {
    [aa.Icons.Arrow] = 'ImageFollowsText',
    [aa.Icons.Close] = 'ImageFollowsText',
    [aa.Icons.Dot] = 'ImageFollowsText',
}

type table = {[any]: any}
type TagsList = {[GuiObject]: string}

local d = aa.Services
local f = d.HttpService
local g = d.Players
local h = d.UserInputService
local i = d.RunService
local j = d.InsertService
local k = ad:NewReference(g.LocalPlayer)

aa.PlayerGui = ad:NewReference(k.PlayerGui)
aa.Mouse = ad:NewReference(k:GetMouse())

local l = function() end

function GetAndRemove(m: string, n: table)
    local o = n[m]

    if o then
        n[m] = nil
    end

    return o
end
function MoveTableItem(m: table, n, o: number)
    local p = table.find(m, n)

    if not p then
        return
    end

    local q = table.remove(m, p)

    table.insert(m, o, q)
end
function Merge(m, n)
    for o, p in next, n do
        m[o] = p
    end
end
function Copy(m: table, n: table?)
    local o = table.clone(m)

    if n then
        Merge(o, n)
    end

    return o
end
function aa.Warn(m, ...: string?)
    warn('[ReGui]::', ...)
end
function aa.Error(m, ...: string?)
    local n = aa:Concat({...}, ' ')
    local o = `\n[ReGui]:: {n}`

    coroutine.wrap(error)(o)
end
function aa.IsDoubleClick(m, n: number): boolean
    local o = m.DoubleClickThreshold

    return n < o
end
function aa.StyleContainers(m)
    local n = m.Container
    local o = n.Overlays
    local p = n.Windows

    m:SetProperties(p, {OnTopOfCoreBlur = true})
    m:SetProperties(o, {OnTopOfCoreBlur = true})
end
function aa.Init(m, n: table?)
    n = n or {}

    if m.Initialised then
        return
    end

    Merge(m, n)
    Merge(m, {
        Initialised = true,
        HasGamepad = m:IsConsoleDevice(),
        HasTouchScreen = m:IsMobileDevice(),
    })
    m:CheckConfig(m, {
        ContainerParent = function()
            return ad:ResolveUIParent()
        end,
        Prefabs = function()
            return m:LoadPrefabs()
        end,
    }, true)
    m:CheckConfig(m, {
        Container = function()
            return m:InsertPrefab('Container', {
                Parent = m.ContainerParent,
                Name = m.ContainerName,
            })
        end,
    }, true)

    local o = m.Container
    local p = m.TooltipOffset
    local q = m.ActiveTooltips
    local u = o.Overlays
    local v = 0

    m:StyleContainers()

    m.TooltipsContainer = m.Elements:Overlay{Parent = u}

    h.InputBegan:Connect(function(w: InputObject)
        if not m:IsMouseEvent(w, true) then
            return
        end

        local x = tick()
        local y = x - v
        local z = m:IsDoubleClick(y)

        v = z and 0 or x

        m:UpdateWindowFocuses()
    end)

    local function InputUpdate()
        local w = m.TooltipsContainer
        local x = #q > 0

        w.Visible = x

        if not x then
            return
        end

        local y, z = aa:GetMouseLocation()
        local A = u.AbsolutePosition

        w.Position = UDim2.fromOffset(y - A.X + p, z - A.Y + p)
    end

    i.RenderStepped:Connect(InputUpdate)
end
function aa.CheckImportState(m)
    if m.Initialised then
        return
    end

    local n = m.PrefabsId
    local o = ad:CheckAssetUrl(n)
    local p, q = pcall(function()
        return ad:NewReference(j:LoadLocalAsset(o))
    end)

    m:Init{
        Prefabs = p and q or nil,
    }
end
function aa.GetVersion(m): string
    return m.Version
end
function aa.IsMobileDevice(m): boolean
    return h.TouchEnabled
end
function aa.IsConsoleDevice(m): boolean
    return h.GamepadEnabled
end
function aa.GetScreenSize(m): Vector2
    return workspace.CurrentCamera.ViewportSize
end
function aa.LoadPrefabs(m): Folder?
    local n = m.PlayerGui
    local o = 'ReGui-Prefabs'
    local p = script:WaitForChild(o, 2)

    if p then
        return p
    end

    local q = n:WaitForChild(o, 2)

    if q then
        return q
    end

    return nil
end
function aa.CheckConfig(m, n: table, o: table, p: boolean?, q: table?)
    return ad:CheckConfig(n, o, p, q)
end
function aa.CreateInstance(m, n, o, p): Instance
    local q = Instance.new(n, o)

    if p then
        local u = p.UsePropertiesList

        if not u then
            m:SetProperties(q, p)
        else
            m:ApplyFlags{
                Object = q,
                Class = p,
            }
        end
    end

    return q
end
function aa.ConnectMouseEvent(m, n: GuiButton, o)
    local p = o.Callback
    local q = o.DoubleClick
    local u = o.OnlyMouseHovering
    local v = 0
    local w

    if u then
        w = m:DetectHover(u)
    end

    n.Activated:Connect(function(...)
        local x = tick()
        local y = x - v

        if w and not w.Hovering then
            return
        end
        if q then
            if not aa:IsDoubleClick(y) then
                v = x

                return
            end

            v = 0
        end

        p(...)
    end)
end
function aa.GetAnimation(m, n: boolean?)
    return n and m.Animation or TweenInfo.new(0)
end
function aa.DynamicImageTag(m, n: Instance, o: string, p: table)
    local q = m.DynamicImages
    local u = q[o]

    if not u then
        return
    end
    if not p then
        return
    end

    p:TagElements{[n] = u}
end
function aa.GetDictSize(m, n: table): number
    local o = 0

    for p, q in n do
        o += 1
    end

    return o
end
function aa.RemoveAnimations(m, n: GuiObject)
    local o = m:GetAnimationData(n)
    local p = o.Connections

    for q, u in next, p do
        u:Disconnect()
    end
end
function aa.GetAnimationData(m, n: GuiObject): table
    local o = m.AnimationConnections
    local p = o[n]

    if p then
        return p
    end

    local q = {Connections = {}}

    o[n] = q

    return q
end
function aa.AddAnimationSignal(m, n: GuiObject, o: RBXScriptSignal)
    local p = m:GetAnimationData(n)
    local q = p.Connections

    table.insert(q, o)
end
function aa.SetAnimationsEnabled(m, n: boolean)
    m.NoAnimations = not n
end
function aa.SetAnimation(m, n: GuiObject, o: (string | table), p: GuiObject?)
    p = p or n

    local q = m.Animations
    local u = m.HasTouchScreen
    local v = o

    if typeof(o) ~= 'table' then
        v = q[o]
    end

    assert(v, `No animation data for Class {o}!`)
    m:RemoveAnimations(p)

    local w = v.Init
    local x = v.Connections
    local y = v.Tweeninfo
    local z = v.NoAnimation
    local A = m:GetAnimationData(n)
    local B = A.State
    local D
    local E = true
    local F
    local G = {}
    local H = {}

    function H.Reset(I, J: boolean?)
        if not D then
            return
        end

        D(J)
    end
    function H.FireSignal(I, J: string, K: boolean?)
        G[J](K)
    end
    function H.Refresh(I, J: boolean?)
        if not F then
            return
        end

        G[F](J)
    end
    function H.SetEnabled(I, J: boolean)
        E = J
    end

    for I: string, J in next, x do
        local function OnSignal(K: boolean?)
            K = K == true
            F = I

            local L = m.NoAnimations

            if L then
                return
            end
            if not E then
                return
            end

            A.State = I

            ae:Tween{
                NoAnimation = K or z,
                Object = n,
                Tweeninfo = y,
                EndProperties = J,
            }
        end

        local K = p[I]

        if not u then
            local L = K:Connect(OnSignal)

            m:AddAnimationSignal(p, L)
        end

        G[I] = OnSignal

        if I == w then
            D = OnSignal
        end
    end

    if B then
        H:FireSignal(B)
    else
        H:Reset(true)
    end

    return H
end

export type ConnectDrag = {DragStart: () -> nil, DragEnd: () -> nil, DragMovement: () -> nil}

function aa.ConnectDrag(m, n: GuiObject, o)
    m:CheckConfig(o, {
        DragStart = l,
        DragEnd = l,
        DragMovement = l,
        OnDragStateChange = l,
    })

    local p = o.DragStart
    local q = o.DragEnd
    local u = o.DragMovement
    local v = o.OnDragStateChange
    local w = {
        StartAndEnd = {
            Enum.UserInputType.MouseButton1,
            Enum.UserInputType.Touch,
        },
        Movement = {
            Enum.UserInputType.MouseMovement,
            Enum.UserInputType.Touch,
        },
    }
    local x = false

    local function InputTypeAllowed(y, z: string)
        local A = y.UserInputType

        return table.find(w[z], A)
    end
    local function KeyToVector(y): Vector2
        local z = y.Position

        return Vector2.new(z.X, z.Y)
    end
    local function SetIsDragging(y: boolean)
        m._DraggingDisabled = y
        x = y

        v(y)
    end
    local function MakeSignal(y)
        local z = y.IsDragging
        local A = y.InputType
        local B = y.Callback

        return function(D)
            if y.DraggingRequired ~= x then
                return
            end
            if y.CheckDraggingDisabled and m._DraggingDisabled then
                return
            end
            if not InputTypeAllowed(D, A) then
                return
            end
            if y.UpdateState then
                SetIsDragging(z)
            end

            local E = KeyToVector(D)

            B(E)
        end
    end

    n.InputBegan:Connect(MakeSignal{
        CheckDraggingDisabled = true,
        DraggingRequired = false,
        UpdateState = true,
        IsDragging = true,
        InputType = 'StartAndEnd',
        Callback = p,
    })
    h.InputEnded:Connect(MakeSignal{
        DraggingRequired = true,
        UpdateState = true,
        IsDragging = false,
        InputType = 'StartAndEnd',
        Callback = q,
    })
    h.InputChanged:Connect(MakeSignal{
        DraggingRequired = true,
        InputType = 'Movement',
        Callback = u,
    })
end

type MakeDraggableFlags = {Move: Instance, Grab: Instance, Enabled: boolean?, SetPosition: (MakeDraggableFlags, Position:UDim2) -> nil, OnUpdate: ((Vector2) -> ...any)?, DragBegin: ((InputObject) -> ...any)?, StateChanged: ((MakeDraggableFlags) -> any)?, OnDragStateChange: ((IsDragging:boolean) -> any)?}

function aa.MakeDraggable(m, n: MakeDraggableFlags)
    local o = n.Move
    local p = n.Grab
    local q = n.OnDragStateChange
    local u
    local v
    local w = {}

    function w.SetEnabled(x, y: boolean)
        local z = n.StateChanged

        x.Enabled = y

        if z then
            z(x)
        end
    end
    function w.CanDrag(x, y): boolean
        return x.Enabled
    end

    local function DragStart(x)
        if not w:CanDrag() then
            return
        end

        local y = n.DragBegin

        v = x

        y(v)
    end
    local function DragMovement(x)
        if not w:CanDrag() then
            return
        end

        local y = x - v
        local z = n.OnUpdate

        z(y)
    end
    local function PositionBegan(x)
        u = o.Position
    end
    local function UpdatePosition(x: Vector2)
        local y = UDim2.new(u.X.Scale, u.X.Offset + x.X, u.Y.Scale, u.Y.Offset + x.Y)

        n:SetPosition(y)
    end
    local function SetPosition(x, y: UDim2)
        ae:Tween{
            Object = o,
            EndProperties = {Position = y},
        }
    end

    m:CheckConfig(n, {
        Enabled = true,
        OnUpdate = UpdatePosition,
        SetPosition = SetPosition,
        DragBegin = PositionBegan,
    })
    m:ConnectDrag(p, {
        DragStart = DragStart,
        DragMovement = DragMovement,
        OnDragStateChange = q,
    })

    local x = n.Enabled

    w:SetEnabled(x)

    return w
end

export type MakeResizableFlags = {MinimumSize: Vector2, MaximumSize: Vector2?, Resize: Instance, OnUpdate: (UDim2) -> ...any}

function aa.MakeResizable(m, n: MakeResizableFlags)
    aa:CheckConfig(n, {
        MinimumSize = Vector2.new(160, 90),
        MaximumSize = Vector2.new(math.huge, math.huge),
    })

    local o = n.MaximumSize
    local p = n.MinimumSize
    local q = n.Resize
    local u = n.OnUpdate
    local v
    local w = aa:InsertPrefab('ResizeGrab', {Parent = q})

    local function StateChanged(x)
        w.Visible = x.Enabled
    end
    local function UpdateSize(x)
        local y = v + x
        local z = UDim2.fromOffset(math.clamp(y.X, p.X, o.X), math.clamp(y.Y, p.Y, o.Y))

        if u then
            u(z)

            return
        end

        ae:Tween{
            Object = q,
            EndProperties = {Size = z},
        }
    end
    local function ResizeBegin(x)
        v = q.AbsoluteSize
    end

    local x = m:MakeDraggable{
        Grab = w,
        OnUpdate = UpdateSize,
        DragBegin = ResizeBegin,
        StateChanged = StateChanged,
    }

    x.Grab = w

    return x
end
function aa.IsMouseEvent(m, n: InputObject, o: boolean)
    local p = n.UserInputType.Name

    if o and p:find'Movement' then
        return
    end

    return p:find'Touch' or p:find'Mouse'
end

export type DetectHover = {OnInput: ((boolean, InputObject?) -> ...any?)?, Anykey: boolean?, MouseMove: boolean?, MouseOnly: boolean?, MouseEnter: boolean?, Hovering: boolean?}

function aa.DetectHover(m, n: GuiObject, o: DetectHover?)
    local p = o or {}

    p.Hovering = false

    local q = p.OnInput
    local u = p.OnHoverChange
    local v = p.Anykey
    local w = p.MouseMove
    local x = p.MouseEnter
    local y = p.MouseOnly

    local function Update(z, A: boolean?, B: boolean?)
        if z and y then
            if not aa:IsMouseEvent(z, true) then
                return
            end
        end
        if A ~= nil then
            local D = p.Hovering

            p.Hovering = A

            if A ~= D and u then
                u(A)
            end
        end
        if not x and B then
            return
        end
        if q then
            local D = p.Hovering

            q(D, z)

            return
        end
    end

    local z = {
        n.MouseEnter:Connect(function()
            Update(nil, true, true)
        end),
        n.MouseLeave:Connect(function()
            Update(nil, false, true)
        end),
    }

    if v or y then
        table.insert(z, h.InputBegan:Connect(function(A)
            Update(A)
        end))
    end
    if w then
        local A = n.MouseMoved:Connect(function()
            Update()
        end)

        table.insert(z, A)
    end

    function p.Disconnect(A)
        for B, D in next, z do
            D:Disconnect()
        end
    end

    return p
end
function aa.StackWindows(m)
    local n = m.Windows
    local o = 20

    for p, q in next, n do
        local u = q.WindowFrame
        local v = UDim2.fromOffset(o * p, o * p)

        q:Center()

        u.Position += v
    end
end
function aa.GetElementFlags(m, n: GuiObject): table?
    local o = m._FlagCache

    return o[n]
end

type UpdateColors = {Object: GuiObject, Tag: (string | table), NoAnimation: boolean?, Theme: string?, TagsList: TagsList?, Tweeninfo: TweenInfo?}

function aa.UpdateColors(m, n: UpdateColors)
    local o = n.Object
    local p = n.Tag
    local q = n.NoAnimation
    local u = n.TagsList
    local v = n.Theme
    local w = n.Tweeninfo
    local x = m.ElementColors
    local y = m:GetElementFlags(o)
    local z = m.Debug
    local A = x[p]

    if typeof(A) == 'string' then
        A = x[A]
    end
    if typeof(p) == 'table' then
        A = p
    elseif u then
        u[o] = p
    end
    if not A then
        return
    end

    local B = {}

    for D: string, E: string in next, A do
        local F = m:GetThemeKey(v, E)

        if y and y[D] then
            continue
        end
        if not F then
            if z then
                m:Warn(`Color: '{E}' does not exist!`)
            end

            continue
        end

        B[D] = F
    end

    ae:Tween{
        Tweeninfo = w,
        Object = o,
        NoAnimation = q,
        EndProperties = B,
    }
end

export type MultiUpdateColorsConfig = {Objects: ObjectsTable, TagsList: TagsList?, Theme: string?, Animate: boolean?, Tweeninfo: TweenInfo?}

function aa.MultiUpdateColors(m, n: MultiUpdateColorsConfig)
    local o = n.Objects

    for p: GuiObject, q: string? in next, o do
        m:UpdateColors{
            TagsList = n.TagsList,
            Theme = n.Theme,
            NoAnimation = not n.Animate,
            Tweeninfo = n.Tweeninfo,
            Object = p,
            Tag = q,
        }
    end
end
function aa.ApplyStyle(m, n: GuiObject, o: string)
    local p = m.Styles
    local q = p[o]

    if not q then
        return
    end

    m:ApplyFlags{
        Object = n,
        Class = q,
    }
end
function aa.ClassIgnores(m, n: string): boolean
    local o = m.ClassIgnored
    local p = table.find(o, n)

    return p and true or false
end
function aa.MergeMetatables(m, n, o: GuiObject)
    local p = m.Debug
    local q = {}

    q.__index = function(u, v: string)
        local w = m:ClassIgnores(v)
        local x = n[v]

        if x ~= nil and not w then
            return x
        end

        local y, z = pcall(function()
            local y = o[v]

            return m:PatchSelf(o, y)
        end)

        return y and z or nil
    end
    q.__newindex = function(u, v: string, w)
        local x = m:ClassIgnores(v)
        local y = typeof(w) == 'function'
        local z = n[v] ~= nil or y

        if z and not x then
            n[v] = w

            return
        end

        xpcall(function()
            o[v] = w
        end, function(A)
            if p then
                m:Warn(`Newindex Error: {o}.{v} = {w}\n{A}`)
            end

            n[v] = w
        end)
    end

    return setmetatable({}, q)
end
function aa.Concat(m, n, o: ' ')
    local p = ''

    for q, u in next, n do
        p ..= tostring(u) .. (q ~= #n and o or '')
    end

    return p
end
function aa.GetValueFromAliases(m, n, o)
    for p, q: string in n do
        local u = o[q]

        if u ~= nil then
            return u
        end
    end

    return nil
end
function aa.RecursiveCall(m, n: GuiObject, o: (GuiObject) -> ...any)
    for p, q in next, n:GetDescendants()do
        o(q)
    end
end

export type ApplyFlags = {Object: Instance, Class: table, WindowClass: table?, GetThemeKey: (ApplyFlags, Tag:string) -> any}

function aa.ApplyFlags(m, n: ApplyFlags)
    local o = m.ElementFlags
    local p = n.Object
    local q = n.Class
    local u = n.WindowClass

    function n.GetThemeKey(v, w: string)
        if u then
            return u:GetThemeKey(w)
        else
            return aa:GetThemeKey(nil, w)
        end
    end

    m:SetProperties(p, q)

    for v, w in next, o do
        local x = w.Properties
        local y = w.Callback
        local z = w.Recursive
        local A = w.WindowProperties
        local B = m:GetValueFromAliases(x, q)

        if u and A and B == nil then
            B = m:GetValueFromAliases(A, u)
        end
        if B == nil then
            continue
        end

        y(n, p, B)

        if z then
            m:RecursiveCall(p, function(D)
                y(n, D, B)
            end)
        end
    end
end
function aa.SetProperties(m, n: Instance, o: table)
    return ad:SetProperties(n, o)
end
function aa.InsertPrefab(m, n: string, o): GuiObject
    local p = m.Prefabs
    local q = p.Prefabs
    local u = ad:NewReference(q:WaitForChild(n):Clone())

    if o then
        local v = o.UsePropertiesList

        if not v then
            m:SetProperties(u, o)
        else
            m:ApplyFlags{
                Object = u,
                Class = o,
            }
        end
    end

    return u
end
function aa.GetContentSize(m, n: GuiObject, o: boolean?): Vector2
    local p = n:FindFirstChildOfClass'UIListLayout'
    local q = n:FindFirstChildOfClass'UIPadding'
    local u = n:FindFirstChildOfClass'UIStroke'
    local v: Vector2

    if p and not o then
        v = p.AbsoluteContentSize
    else
        v = n.AbsoluteSize
    end
    if q then
        local w = q.PaddingTop.Offset
        local x = q.PaddingBottom.Offset
        local y = q.PaddingLeft.Offset
        local z = q.PaddingRight.Offset

        v += Vector2.new(y + z, w + x)
    end
    if u then
        local w = u.Thickness

        v += Vector2.new(w / 2, w / 2)
    end

    return v
end
function aa.PatchSelf(m, n, o, ...)
    if typeof(o) ~= 'function' then
        return o, ...
    end

    return function(p, ...)
        return o(n, ...)
    end
end

type MakeCanvas = {Element: Instance, WindowClass: WindowFlags?, Class: {}?}

function aa.MakeCanvas(m, n: MakeCanvas)
    local o = m.Elements
    local p = m.Debug
    local q = n.Element
    local u = n.WindowClass
    local v = n.Class
    local w = n.OnChildChange
    local x = b:NewSignal()

    if w then
        x:Connect(w)
    end
    if not u and p then
        m:Warn(`No WindowClass for {q}`)
        m:Warn(n)
    end

    local y = ad:NewClass(o, {
        Class = v,
        RawObject = q,
        WindowClass = u or false,
        OnChildChange = x,
        Elements = {},
    })
    local z = {
        __index = function(z, A: string)
            local B = y[A]

            if B ~= nil then
                return m:PatchSelf(y, B)
            end

            local D = v[A]

            if D ~= nil then
                return m:PatchSelf(v, D)
            end

            local E = q[A]

            return m:PatchSelf(q, E)
        end,
        __newindex = function(z, A: string, B)
            local D = v[A] ~= nil

            if D then
                v[A] = B
            else
                q[A] = B
            end
        end,
    }

    return setmetatable({}, z)
end
function aa.GetIniData(m, n): table
    local o = m.IniToSave
    local p = {}

    for q, u in next, o do
        p[u] = n[u]
    end

    return p
end
function aa.DumpIni(m, n: boolean?): table
    local o = m.IniSettings
    local p = {}

    for q, u in next, o do
        p[q] = m:GetIniData(u)
    end

    if n then
        return f:JSONEncode(p)
    end

    return p
end
function aa.LoadIniIntoElement(m, n, o: table)
    local p = {
        Value = function(p)
            n:SetValue(p)
        end,
    }

    for q, u in next, o do
        local v = p[q]

        if v then
            v(u)

            continue
        end

        n[q] = u
    end
end
function aa.LoadIni(m, n: (table | string), o: boolean?)
    local p = m.IniSettings

    assert(n, 'No Ini configuration was passed')

    if o then
        n = f:JSONDecode(n)
    end

    for q, u in next, n do
        local v = p[q]

        m:LoadIniIntoElement(v, u)
    end
end
function aa.AddIniFlag(m, n: string, o: table)
    local p = m.IniSettings

    p[n] = o
end

type OnElementCreateData = {Flags: table, Object: GuiObject, Canvas: table, Class: table?}

function aa.OnElementCreate(m, n: OnElementCreateData)
    local o = m._FlagCache
    local p = n.Flags
    local q = n.Object
    local u = n.Canvas
    local v = n.Class
    local w = u.WindowClass
    local x = p.NoAutoTag
    local y = p.NoAutoFlags
    local z = p.ColorTag
    local A = p.NoStyle
    local B = p.IniFlag

    o[q] = p

    if B then
        m:AddIniFlag(B, v)
    end
    if A then
        return
    end
    if not x and w then
        w:TagElements{[q] = z}
    end
    if w then
        w:LoadStylesIntoElement(n)
    end
    if not y then
        m:ApplyFlags{
            Object = q,
            Class = p,
            WindowClass = w,
        }
    end
end
function aa.VisualError(m, n, o, p: string)
    local q = m.Initialised and n.Error

    if not q then
        m:Error('Class:', p)

        return
    end

    n:Error{
        Parent = o,
        Text = p,
    }
end
function aa.WrapGeneration(m, n, o: table)
    local p = m._ErrorCache
    local q = o.Base
    local u = o.IgnoreDefaults

    return function(v, w, ...)
        w = w or {}

        m:CheckConfig(w, q)

        local x = w.CloneTable

        if x then
            w = table.clone(w)
        end

        local y = v.RawObject
        local z = v.Elements
        local A = v.OnChildChange

        m:CheckConfig(w, {
            Parent = y,
            Name = w.ColorTag,
        }, nil, u)

        if v == m then
            v = m.Elements
        end

        local B, D, E = pcall(n, v, w, ...)

        if B == false then
            if y then
                if p[y] then
                    return
                end

                p[y] = D
            end

            m:VisualError(v, y, D)
            m:Error('Class:', D)
            m:Error(debug.traceback())
        end
        if E == nil then
            E = D
        end
        if A then
            A:Fire(D)
        end
        if E then
            if z then
                table.insert(z, E)
            end

            m:OnElementCreate{
                Object = E,
                Flags = w,
                Class = D,
                Canvas = v,
            }
        end

        return D, E
    end
end
function aa.DefineElement(m, n: string, o)
    local p = m.Elements
    local q = m.ThemeConfigs
    local u = m.ElementColors
    local v = q.DarkTheme
    local w = o.Base
    local x = o.Create
    local y = o.Export
    local z = o.ThemeTags
    local A = o.ColorData

    m:CheckConfig(w, {
        ColorTag = n,
        ElementStyle = n,
    })

    if z then
        Merge(v, z)
    end
    if A then
        Merge(u, A)
    end

    local B = m:WrapGeneration(x, o)

    if y then
        m[n] = B
    end

    p[n] = B

    return B
end
function aa.DefineGlobalFlag(m, n)
    local o = m.ElementFlags

    table.insert(o, n)
end
function aa.DefineTheme(m, n: string, o: ThemeData)
    local p = m.ThemeConfigs

    m:CheckConfig(o, {
        BaseTheme = p.DarkTheme,
    })

    local q = GetAndRemove('BaseTheme', o)
    local u = {
        BaseTheme = q,
        Values = o,
    }

    p[n] = u

    return u
end
function aa.GetMouseLocation(m): (number,number)
    local n = m.Mouse

    return n.X, n.Y
end
function aa.SetWindowFocusesEnabled(m, n: boolean)
    m.WindowFocusesEnabled = n
end
function aa.UpdateWindowFocuses(m)
    local n = m.Windows
    local o = m.WindowFocusesEnabled

    if not o then
        return
    end

    for p, q in n do
        local u = q.HoverConnection

        if not u then
            continue
        end

        local v = u.Hovering

        if v then
            m:SetFocusedWindow(q)

            return
        end
    end

    m:SetFocusedWindow(nil)
end
function aa.WindowCanFocus(m, n: table): boolean
    if n.NoSelect then
        return false
    end
    if n.Collapsed then
        return false
    end
    if n._SelectDisabled then
        return false
    end

    return true
end
function aa.GetFocusedWindow(m): table?
    return m.FocusedWindow
end
function aa.BringWindowToFront(m, n: table)
    local o = m.Windows
    local p = n.NoBringToFrontOnFocus

    if p then
        return
    end

    MoveTableItem(o, n, 1)
end
function aa.SetFocusedWindow(m, n: table?)
    local o = m:GetFocusedWindow()
    local p = m.Windows

    if o == n then
        return
    end

    m.FocusedWindow = n

    if n then
        local q = m:WindowCanFocus(n)

        if not q then
            return
        end

        m:BringWindowToFront(n)
    end

    local q = #p

    for u, v in p do
        local w = m:WindowCanFocus(v)
        local x = v.WindowFrame

        if not w then
            continue
        end

        q -= 1

        if q then
            x.ZIndex = q
        end

        local y = v == n

        v:SetFocused(y, q)
    end
end
function aa.SetItemTooltip(m, n: GuiObject, o: (Elements) -> ...any)
    local p = m.Elements
    local q = m.TooltipsContainer
    local u = m.ActiveTooltips
    local v, w = q:Canvas{
        Visible = false,
        UiPadding = UDim.new(),
    }

    task.spawn(o, v)
    aa:DetectHover(n, {
        MouseMove = true,
        MouseEnter = true,
        OnHoverChange = function(x: boolean)
            if x then
                table.insert(u, v)

                return
            end

            local y = table.find(u, v)

            table.remove(u, y)
        end,
        OnInput = function(x: boolean, y)
            w.Visible = x
        end,
    })
end
function aa.CheckFlags(m, n, o)
    for p: string, q in next, n do
        local u = o[p]

        if not u then
            continue
        end

        q(u)
    end
end
function aa.GetThemeKey(m, n: (string | table)?, o: string)
    local p = m.ThemeConfigs

    if typeof(n) == 'string' then
        n = p[n]
    end

    local q = p.DarkTheme

    n = n or q

    local u = n.BaseTheme
    local v = n.Values
    local w = v[o]

    if w then
        return w
    end
    if u then
        return m:GetThemeKey(u, o)
    end

    return
end
function aa.SelectionGroup(m, n)
    local o
    local p = false

    local function ForEach(q, u)
        for v, w in next, n do
            if typeof(w) == 'Instance' then
                continue
            end
            if w == u then
                continue
            end

            q(w)
        end
    end
    local function Callback(q)
        if p then
            return
        end

        p = true

        local u = o

        o = q:GetValue()

        if not u then
            u = o
        end

        ForEach(function(v)
            v:SetValue(u)
        end, q)

        p = false
    end

    ForEach(function(q)
        q.Callback = Callback
    end)
end

local m = aa.Elements

m.__index = m

function m.GetObject(n)
    return n.RawObject
end
function m.ApplyFlags(n, o, p)
    local q = n.WindowClass

    aa:ApplyFlags{
        WindowClass = q,
        Object = o,
        Class = p,
    }
end
function m.Remove(n)
    local o = n.OnChildChange
    local p = n:GetObject()
    local q = n.Class
    local u = q.Remove

    if u then
        return u(q)
    end
    if o then
        o:Fire(q or n)
    end
    if q then
        table.clear(q)
    end

    p:Destroy()
    table.clear(n)
end
function m.GetChildElements(n): table
    local o = n.Elements

    return o
end
function m.ClearChildElements(n)
    local o = n:GetChildElements()

    for p, q in next, o do
        q:Destroy()
    end
end
function m.TagElements(n, o: table)
    local p = n.WindowClass
    local q = aa.Debug

    if not p then
        if q then
            aa:Warn('No WindowClass for TagElements:', o)
        end

        return
    end

    p:TagElements(o)
end
function m.GetThemeKey(n, o: string)
    local p = n.WindowClass

    if p then
        return p:GetThemeKey(o)
    end

    return aa:GetThemeKey(nil, o)
end
function m.SetColorTags(n, o: tables, p: boolean?)
    local q = n.WindowClass

    if not q then
        return
    end

    local u = q.TagsList
    local v = q.Theme

    aa:MultiUpdateColors{
        Animate = p,
        Theme = v,
        TagsList = u,
        Objects = o,
    }
end
function m.SetElementFocused(n, o: GuiObject, p)
    local q = n.WindowClass
    local u = aa.HasTouchScreen
    local v = p.Focused
    local w = p.Animation

    aa:SetAnimationsEnabled(not v)

    if not v and w then
        w:Refresh()
    end
    if not q then
        return
    end
    if not u then
        return
    end

    local x = q.ContentCanvas

    x.Interactable = not v
end

aa:DefineElement('Dropdown', {
    Base = {
        ColorTag = 'PopupCanvas',
        Disabled = false,
        AutoClose = true,
        OnSelected = l,
    },
    Create = function(n, o)
        o.Parent = aa.Container.Overlays

        local p = o.Selected
        local q = o.Items
        local u = o.OnSelected
        local v, w = n:PopupCanvas(o)
        local x = aa:MergeMetatables(o, v)
        local y = {}

        local function SetValue(z)
            u(z)
        end

        function o.ClearEntries(z)
            for A, B in y do
                B:Remove()
            end
        end
        function o.SetItems(z, A: table, B)
            local D = A[1]

            z:ClearEntries()

            for E, F in A do
                local G = D and F or E
                local H = E == B or F == B
                local I = v:Selectable{
                    Text = tostring(G),
                    Selected = H,
                    ZIndex = 6,
                    Callback = function()
                        return SetValue(G)
                    end,
                }

                table.insert(y, I)
            end
        end

        if q then
            o:SetItems(q, p)
        end

        return x, w
    end,
})
aa:DefineElement('OverlayScroll', {
    Base = {
        ElementClass = 'OverlayScroll',
        Spacing = UDim.new(0, 4),
    },
    Create = function(n, o)
        local p = n.WindowClass
        local q = o.ElementClass
        local u = o.Spacing
        local v = aa:InsertPrefab(q, o)
        local w = v:FindFirstChild'ContentFrame' or v
        local x = v:FindFirstChild('UIListLayout', true)

        x.Padding = u

        local y = aa:MergeMetatables(n, o)
        local z = aa:MakeCanvas{
            Element = w,
            WindowClass = p,
            Class = y,
        }

        function o.GetCanvasSize(A)
            return w.AbsoluteCanvasSize
        end

        return z, v
    end,
})
aa:DefineElement('Overlay', {
    Base = {
        ElementClass = 'Overlay',
    },
    Create = m.OverlayScroll,
})

export type Image = {Image: (string | number), Callback: ((...any) -> unknown)?}

aa:DefineElement('Image', {
    Base = {
        Image = '',
        Callback = l,
    },
    Create = function(n, o: Image): ImageButton
        local p = aa:InsertPrefab('Image', o)

        p.Activated:Connect(function(...)
            local q = o.Callback

            return q(p, ...)
        end)

        return p
    end,
})

export type VideoPlayer = {Video: (string | number), Callback: ((...any) -> unknown)?}

aa:DefineElement('VideoPlayer', {
    Base = {
        Video = '',
        Callback = l,
    },
    Create = function(n, o: VideoPlayer): VideoFrame
        local p = o.Video

        o.Video = ad:CheckAssetUrl(p)

        local q = aa:InsertPrefab('VideoPlayer', o)

        return q
    end,
})

export type Button = {Text: string?, DoubleClick: boolean?, Callback: ((...any) -> unknown)?, Disabled: boolean?, SetDisabled: (Button, Disabled:boolean) -> Button}

aa:DefineElement('Button', {
    Base = {
        Text = 'Button',
        DoubleClick = false,
        Callback = l,
    },
    Create = function(n, o: Button): TextButton
        local p = aa:InsertPrefab('Button', o)
        local q = aa:MergeMetatables(o, p)
        local u = o.DoubleClick

        function o.SetDisabled(v, w: boolean)
            v.Disabled = w
        end

        aa:ConnectMouseEvent(p, {
            DoubleClick = u,
            Callback = function(...)
                if o.Disabled then
                    return
                end

                local v = o.Callback

                return v(q, ...)
            end,
        })

        return q, p
    end,
})

export type Selectable = {Text: string?, Selected: boolean?, Disabled: boolean?, Callback: ((...any) -> unknown)?, SetSelected: (Selectable, Selected:boolean?) -> Selectable, SetDisabled: (Selectable, Disabled:boolean?) -> Selectable}

aa:DefineElement('Selectable', {
    Base = {
        Text = 'Selectable',
        Callback = l,
        Selected = false,
        Disabled = false,
        Size = UDim2.fromScale(1, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        TextXAlignment = Enum.TextXAlignment.Left,
        AnimationTags = {
            Selected = 'Buttons',
            Unselected = 'TransparentButtons',
        },
    },
    Create = function(n, o: Selectable): (table,TextButton)
        local p = n.Class.AfterClick
        local q = o.Selected
        local u = o.Disabled
        local v = aa:InsertPrefab('Button', o)
        local w = aa:MergeMetatables(o, v)

        v.Activated:Connect(function(...)
            local x = o.Callback

            x(v, ...)

            if p then
                p(v, ...)
            end
        end)

        function o.SetSelected(x, y: boolean?)
            local z = x.AnimationTags
            local A = y and z.Selected or z.Unselected

            x.Selected = y

            aa:SetAnimation(v, A)

            return x
        end
        function o.SetDisabled(x, y: boolean?)
            x.Disabled = y
            v.Interactable = not y

            return x
        end

        o:SetSelected(q)
        o:SetDisabled(u)

        return w, v
    end,
})

export type ImageButton = {Image: (string | number), Callback: ((...any) -> unknown)?}

aa:DefineElement('ImageButton', {
    Base = {
        ElementStyle = 'Button',
        Callback = l,
    },
    Create = m.Image,
})
aa:DefineElement('SmallButton', {
    Base = {
        Text = 'Button',
        PaddingTop = UDim.new(),
        PaddingBottom = UDim.new(),
        PaddingLeft = UDim.new(0, 2),
        PaddingRight = UDim.new(0, 2),
        ColorTag = 'Button',
        ElementStyle = 'Button',
        Callback = l,
    },
    Create = m.Button,
})

type KeyId = (Enum.UserInputType | Enum.KeyCode)?
export type Keybind = {Value: Enum.KeyCode?, DeleteKey: Enum.KeyCode?, Enabled: boolean?, IgnoreGameProcessed: boolean?, Callback: ((KeyId) -> any)?, OnKeybindSet: ((KeyId) -> any)?, OnBlacklistedKeybindSet: ((KeyId) -> any)?, KeyBlacklist: {[number]: KeyId}, Label: string?, Disabled: boolean?, _WaitingForNewKey: boolean?, SetValue: (Keybind, New:Enum.KeyCode) -> Keybind, SetDisabled: (Keybind, Disabled:boolean) -> Keybind, WaitForNewKey: (Keybind) -> any, Connection: RBXScriptConnection}

aa:DefineElement('Keybind', {
    Base = {
        Label = 'Keybind',
        ColorTag = 'Frame',
        Value = nil,
        DeleteKey = Enum.KeyCode.Backspace,
        IgnoreGameProcessed = true,
        Enabled = true,
        Disabled = false,
        Callback = l,
        OnKeybindSet = l,
        OnBlacklistedKeybindSet = l,
        KeyBlacklist = {},
        UiPadding = UDim.new(),
        AutomaticSize = Enum.AutomaticSize.None,
        Size = UDim2.new(0.3, 0, 0, 19),
    },
    Create = function(n, o: Keybind)
        local p = o.Value
        local q = o.Label
        local u = o.Disabled
        local v = o.KeyBlacklist
        local w = aa:InsertPrefab('Button', o)
        local x = aa:MergeMetatables(o, w)
        local y = n:Label{
            Parent = w,
            Text = q,
            Position = UDim2.new(1, 4, 0.5),
            AnchorPoint = Vector2.new(0, 0.5),
        }

        local function Callback(z, ...)
            return z(w, ...)
        end
        local function KeyIsBlacklisted(z: KeyId)
            return table.find(v, z)
        end

        function o.SetDisabled(z, A: boolean)
            z.Disabled = A
            w.Interactable = not A

            n:SetColorTags({
                [y] = A and 'LabelDisabled' or 'Label',
            }, true)

            return z
        end
        function o.SetValue(z, A: KeyId)
            local B = z.OnKeybindSet
            local D = z.DeleteKey

            if A == D then
                A = nil
            end

            z.Value = A
            w.Text = A and A.Name or 'Not set'

            Callback(B, A)

            return z
        end
        function o.WaitForNewKey(z)
            z._WaitingForNewKey = true
            w.Text = '...'
            w.Interactable = false
        end

        local function GetKeyId(z: InputObject)
            local A = z.KeyCode
            local B = z.UserInputType

            if B ~= Enum.UserInputType.Keyboard then
                return B
            end

            return A
        end
        local function CheckNewKey(z: InputObject)
            local A = o.OnBlacklistedKeybindSet
            local B = o.Value
            local D = GetKeyId(z)

            if not h.WindowFocused then
                return
            end
            if KeyIsBlacklisted(D) then
                Callback(A, D)

                return
            end

            w.Interactable = true
            o._WaitingForNewKey = false

            if D.Name == 'Unknown' then
                return o:SetValue(B)
            end

            o:SetValue(D)

            return
        end
        local function InputBegan(z: InputObject, A: boolean)
            local B = o.IgnoreGameProcessed
            local D = o.DeleteKey
            local E = o.Enabled
            local F = o.Value
            local G = o.Callback
            local H = GetKeyId(z)

            if o._WaitingForNewKey then
                CheckNewKey(z)

                return
            end
            if not E and w.Interactable then
                return
            end
            if not B and A then
                return
            end
            if not F then
                return
            end
            if H == D then
                return
            end
            if H.Name ~= F.Name then
                return
            end

            Callback(G, H)
        end

        o:SetValue(p)
        o:SetDisabled(u)

        o.Connection = h.InputBegan:Connect(InputBegan)

        w.Activated:Connect(function()
            o:WaitForNewKey()
        end)
        aa:SetAnimation(w, 'Inputs')

        return x, w
    end,
})
aa:DefineElement('ArrowButton', {
    Base = {
        Direction = 'Left',
        ColorTag = 'Button',
        Icon = aa.Icons.Arrow,
        Size = UDim2.fromOffset(21, 21),
        IconSize = UDim2.fromScale(1, 1),
        IconPadding = UDim.new(0, 4),
        Rotations = {
            Left = 180,
            Right = 0,
        },
    },
    Create = function(n, o): ScrollingFrame
        local p = o.Direction
        local q = o.Rotations
        local u = q[p]

        o.IconRotation = u

        local v = aa:InsertPrefab('ArrowButton', o)

        v.Activated:Connect(function(...)
            local w = o.Callback

            return w(v, ...)
        end)

        return v
    end,
})

export type Label = {Text: string, Bold: boolean?, Italic: boolean?, Font: string?, FontFace: Font?}

aa:DefineElement('Label', {
    Base = {
        Font = 'Inconsolata',
    },
    ColorData = {
        LabelPadding = {
            PaddingTop = 'LabelPaddingTop',
            PaddingBottom = 'LabelPaddingBottom',
        },
    },
    Create = function(n, o: Label): TextLabel
        local p = o.Bold
        local q = o.Italic
        local u = o.Font
        local v = o.FontFace
        local w = Enum.FontWeight.Medium
        local x = Enum.FontWeight.Bold
        local y = Enum.FontStyle.Normal
        local z = Enum.FontStyle.Italic
        local A = p and x or w
        local B = q and z or y
        local D = p or q

        if not v and D then
            o.FontFace = Font.fromName(u, A, B)
        end

        local E = aa:InsertPrefab('Label', o)
        local F = E:FindFirstChildOfClass'UIPadding'

        n:TagElements{
            [F] = 'LabelPadding',
        }

        return E
    end,
})
aa:DefineElement('Error', {
    Base = {
        RichText = true,
        TextWrapped = true,
    },
    ColorData = {
        Error = {
            TextColor3 = 'ErrorText',
            FontFace = 'TextFont',
        },
    },
    Create = function(n, o: Label)
        local p = o.Text

        o.Text = `<b>\226\155\148 Error:</b> {p}`

        return n:Label(o)
    end,
})

export type CodeEditor = {Editable: boolean?, FontSize: number?, FontFace: Font?, Text: string?, ApplyTheme: (CodeEditor) -> nil, GetVersion: (CodeEditor) -> string, ClearText: (CodeEditor) -> nil, SetText: (CodeEditor, Text:string) -> nil, GetText: (CodeEditor) -> string, SetEditing: (CodeEditor, Editing:boolean) -> nil, AppendText: (CodeEditor, Text:string) -> nil, ResetSelection: (CodeEditor, NoRefresh:boolean?) -> nil, GetSelectionText: (CodeEditor) -> string, Gui: Frame, Editing: boolean}

aa:DefineElement('CodeEditor', {
    Base = {
        Editable = true,
        Fill = true,
        Text = '',
    },
    Create = function(n, o: CodeEditor)
        local p = n.WindowClass
        local q = ab.CodeFrame.new(o)
        local u = q.Gui

        o.Parent = n:GetObject()

        aa:ApplyFlags{
            Object = u,
            WindowClass = p,
            Class = o,
        }

        return q, u
    end,
})

local n = {Engaged = false}

n.__index = n

function n.SetEngaged(o, p: boolean)
    local q = o.WindowClass

    o.Engaged = p

    if q then
        q:SetCanvasInteractable(not p)
    end
end
function n.IsHovering(o): boolean
    local p = false

    o:Foreach(function(q)
        p = q.Popup:IsMouseHovering()

        return p
    end)

    return p
end
function n.Foreach(o, p)
    local q = o.Menus

    for u, v in next, q do
        local w = p(v)

        if w then
            break
        end
    end
end
function n.SetFocusedMenu(o, p)
    o:Foreach(function(q)
        local u = q == p

        q:SetActiveState(u)
    end)
end
function n.Close(o)
    o:SetEngaged(false)
    o:SetFocusedMenu(nil)
end
function n.MenuItem(o, p)
    local q = o.Canvas
    local u = o.Menus
    local v = q:MenuButton(p)
    local w = q:PopupCanvas{
        RelativeTo = v,
        MaxSizeX = 210,
        Visible = false,
        AutoClose = false,
        AfterClick = function()
            o:Close()
        end,
    }
    local x = {
        Popup = w,
        Button = v,
    }

    aa:DetectHover(v, {
        MouseEnter = true,
        OnInput = function()
            if not o.Engaged then
                return
            end

            o:SetFocusedMenu(x)
        end,
    })

    function x.SetActiveState(y, z: boolean)
        w:SetPopupVisible(z)
        v:SetSelected(z)
    end

    v.Activated:Connect(function()
        o:SetFocusedMenu(x)
        o:SetEngaged(true)
    end)
    table.insert(u, x)

    return w, x
end

aa:DefineElement('MenuBar', {
    Base = {},
    Create = function(o, p): Elements
        local q = o.WindowClass
        local u = aa:InsertPrefab('MenuBar', p)
        local v = aa:MakeCanvas{
            Element = u,
            WindowClass = q,
            Class = p,
        }
        local w = ad:NewClass(n, {
            WindowClass = q,
            Canvas = v,
            Object = u,
            Menus = {},
        })

        Merge(w, p)
        aa:DetectHover(u, {
            MouseOnly = true,
            OnInput = function()
                if not w.Engaged then
                    return
                end
                if w:IsHovering() then
                    return
                end

                w:Close()
            end,
        })

        local x = aa:MergeMetatables(w, v)

        return x, u
    end,
})
aa:DefineElement('MenuButton', {
    Base = {
        Text = 'MenuButton',
        PaddingLeft = UDim.new(0, 8),
        PaddingRight = UDim.new(0, 8),
        Size = UDim2.fromOffset(0, 19),
        AutomaticSize = Enum.AutomaticSize.XY,
    },
    Create = m.Selectable,
})

local o = {
    ColorTags = {
        BGSelected = {
            [true] = 'SelectedTab',
            [false] = 'DeselectedTab',
        },
        LabelSelected = {
            [true] = 'SelectedTabLabel',
            [false] = 'DeselectedTabLabel',
        },
    },
}

function o.SetButtonSelected(p, q: table, u: boolean)
    if q.IsSelected == u then
        return
    end

    q.IsSelected = u

    local v = p.NoAnimation
    local w = p.WindowClass
    local x = p.ColorTags
    local y = w.Theme
    local z = w.TagsList
    local A = x.BGSelected
    local B = x.LabelSelected
    local D = q.TabButton
    local E = D.Button
    local F = E.Label

    aa:MultiUpdateColors{
        Animate = not v,
        Theme = y,
        TagsList = z,
        Objects = {
            [E] = A[u],
            [F] = B[u],
        },
    }
end
function o.CompareTabs(p, q, u)
    if not q then
        return false
    end

    return q.MatchBy == u or q == u
end
function o.ForEachTab(p, q: (Tab | string), u: (Tab, IsMatch:boolean, Index:number) -> nil)
    local v = typeof(q) == 'string'
    local w = p.Tabs

    for x, y in w do
        local z = y.Name
        local A = false

        if v then
            A = z == q
        else
            A = p:CompareTabs(y, q)
        end

        u(y, A, x)
    end
end
function o.RemoveTab(p, q: (Tab | string))
    local u = p.OnTabRemove
    local v = p.Tabs

    p:ForEachTab(q, function(w, x, y)
        if not x then
            return
        end

        local z = w.TabButton
        local A = w.OnClosure

        table.remove(v, y)
        z:Destroy()
        u(p, w)
        A(w)
    end)

    return p
end

export type Tab = {Name: string, Focused: boolean?, TabButton: boolean?, Closeable: boolean?, OnClosure: (Tab) -> nil, Icon: (string | number)?}

function o.CreateTab(p, q: Tab): Elements
    q = q or {}

    aa:CheckConfig(q, {
        Name = 'Tab',
        AutoSize = 'Y',
        Focused = false,
        OnClosure = l,
    })

    local u = p.AutoSelectNewTabs
    local v = p.WindowClass
    local w = p.ParentCanvas
    local x = p.Tabs
    local y = p.TabsFrame
    local z = p.OnTabCreate
    local A = q.Focused
    local B = q.Name
    local D = q.Icon
    local E = A or #x <= 0 and u
    local F = aa:InsertPrefab('TabButton', q)

    F.Parent = y

    local G = F.Button
    local H = G:FindFirstChildOfClass'UIPadding'
    local I = G.Label

    I.Text = tostring(B)

    Merge(q, {TabButton = F})

    local function SetActive()
        p:SetActiveTab(q)
    end

    local J = {
        Closeable = function()
            local J = w:RadioButton{
                Parent = G,
                Visible = not p.NoClose,
                Icon = aa.Icons.Close,
                IconSize = UDim2.fromOffset(11, 11),
                LayoutOrder = 3,
                ZIndex = 2,
                UsePropertiesList = true,
                Callback = function()
                    p:RemoveTab(q)
                end,
            }
            local K = J.Icon

            aa:SetAnimation(K, {
                Connections = {
                    MouseEnter = {ImageTransparency = 0},
                    MouseLeave = {ImageTransparency = 1},
                },
                Init = 'MouseLeave',
            }, F)
        end,
    }

    G.Activated:Connect(SetActive)
    aa:CheckFlags(J, q)
    table.insert(x, q)

    if v then
        v:TagElements{
            [H] = 'TabPadding',
        }
    end

    aa:SetAnimation(G, 'Buttons')
    p:SetButtonSelected(q, E)
    w:ApplyFlags(F, q)

    local K = z(p, q)

    if E then
        p:SetActiveTab(q)
    end

    return K or q
end
function o.SetActiveTab(p, q: (table | string))
    local u = p.Tabs
    local v = p.NoAnimation
    local w = p.ActiveTab
    local x = p.OnActiveTabChange
    local y = typeof(q) == 'string'
    local z

    p:ForEachTab(q, function(A, B, D)
        if B then
            z = A
        end

        p:SetButtonSelected(A, B)
    end)

    if not z then
        return p
    end
    if p:CompareTabs(z, w) then
        return p
    end

    p.ActiveTab = z

    x(p, z, w)

    return p
end

export type TabBar = {AutoSelectNewTabs: boolean, OnActiveTabChange: ((TabBar, Tab:Tab, Previous:Tab) -> nil)?, OnTabCreate: ((TabBar, Tab:Tab) -> nil)?, OnTabRemove: ((TabBar, Tab:Tab) -> nil)?}

aa:DefineElement('TabBar', {
    Base = {
        AutoSelectNewTabs = true,
        OnActiveTabChange = l,
        OnTabCreate = l,
        OnTabRemove = l,
    },
    ColorData = {
        DeselectedTab = {
            BackgroundColor3 = 'TabBg',
        },
        SelectedTab = {
            BackgroundColor3 = 'TabBgActive',
        },
        DeselectedTabLabel = {
            FontFace = 'TextFont',
            TextColor3 = 'TabText',
        },
        SelectedTabLabel = {
            FontFace = 'TextFont',
            TextColor3 = 'TabTextActive',
        },
        TabsBarSeparator = {
            BackgroundColor3 = 'TabBgActive',
        },
        TabPadding = {
            PaddingTop = 'TabTextPaddingTop',
            PaddingBottom = 'TabTextPaddingBottom',
        },
        TabPagePadding = {
            PaddingBottom = 'TabPagePadding',
            PaddingLeft = 'TabPagePadding',
            PaddingRight = 'TabPagePadding',
            PaddingTop = 'TabPagePadding',
        },
    },
    Create = function(p, q: TabBar)
        local w = p.WindowClass
        local x = aa:InsertPrefab('TabsBar', q)
        local y = ad:NewClass(o)
        local z = x.Separator
        local A = x.TabsFrame
        local B = aa:MakeCanvas{
            Element = A,
            WindowClass = w,
            Class = y,
        }

        Merge(y, q)
        Merge(y, {
            ParentCanvas = p,
            Object = x,
            TabsFrame = A,
            WindowClass = w,
            Tabs = {},
        })
        p:TagElements{
            [x] = 'TabsBar',
            [z] = 'TabsBarSeparator',
        }

        local D = aa:MergeMetatables(B, x)

        return D, x
    end,
})

export type TabSelector = {NoTabsBar: boolean?, NoAnimation: boolean?}&TabBar

aa:DefineElement('TabSelector', {
    Base = {
        NoTabsBar = false,
        OnActiveTabChange = l,
        OnTabCreate = l,
        OnTabRemove = l,
    },
    Create = function(p, q: TabSelector): (TabSelector,GuiObject)
        local w = p.WindowClass
        local x = q.NoTabsBar
        local y = q.NoAnimation
        local z = aa:InsertPrefab('TabSelector', q)
        local A = z.Body
        local B = A.PageTemplate

        B.Visible = false

        local function OnTabCreate(D, E, ...)
            local F = E.AutoSize
            local G = E.Name
            local H = B:Clone()
            local I = ad:GetChildOfClass(H, 'UIPadding')

            aa:SetProperties(H, {
                Parent = A,
                Name = G,
                AutomaticSize = Enum.AutomaticSize[F],
                Size = UDim2.fromScale(F == 'Y' and 1 or 0, F == 'X' and 1 or 0),
            })
            p:TagElements{
                [I] = 'TabPagePadding',
            }

            local J = aa:MakeCanvas{
                Element = H,
                WindowClass = w,
                Class = E,
            }

            q.OnTabCreate(D, E, ...)
            Merge(E, {
                Page = H,
                MatchBy = J,
            })

            return J
        end
        local function OnActiveTabChange(D, E, ...)
            D:ForEachTab(E, function(F, G, H)
                local I = F.Page

                I.Visible = G

                if not G then
                    return
                end

                local J = p:GetThemeKey'AnimationTweenInfo'

                ae:Tween{
                    Object = I,
                    Tweeninfo = J,
                    NoAnimation = y,
                    StartProperties = {
                        Position = UDim2.fromOffset(0, 4),
                    },
                    EndProperties = {
                        Position = UDim2.fromOffset(0, 0),
                    },
                }
            end)
            q.OnActiveTabChange(D, E, ...)
        end

        local D = p:TabBar{
            Parent = z,
            Visible = not x,
            OnTabCreate = OnTabCreate,
            OnActiveTabChange = OnActiveTabChange,
            OnTabRemove = function(D, E, ...)
                E.Page:Remove()
                q.OnTabRemove(...)
            end,
        }
        local E = aa:MergeMetatables(D, z)

        return E, z
    end,
})

export type RadioButton = {Icon: string?, IconRotation: number?, Callback: ((...any) -> unknown)?}

aa:DefineElement('RadioButton', {
    Base = {Callback = l},
    Create = function(p, q: RadioButton): GuiButton
        local w = aa:InsertPrefab('RadioButton', q)

        w.Activated:Connect(function(...)
            local x = q.Callback

            return x(w, ...)
        end)

        return w
    end,
})

export type Checkbox = {Label: string?, IsRadio: boolean?, Value: boolean, Disabled: boolean?, NoAnimation: boolean?, Callback: ((...any) -> unknown)?, SetValue: (self:Checkbox, Value:boolean, NoAnimation:boolean) -> ...any, Toggle: (self:Checkbox) -> ...any, TickedImageSize: UDim2, UntickedImageSize: UDim2, SetTicked: (Checkbox, Value:boolean) -> any, SetDisabled: (Checkbox, Disabled:boolean) -> Checkbox}

aa:DefineElement('Checkbox', {
    Base = {
        Label = 'Checkbox',
        IsRadio = false,
        Value = false,
        NoAutoTag = true,
        TickedImageSize = UDim2.fromScale(1, 1),
        UntickedImageSize = UDim2.fromScale(0, 0),
        Callback = l,
        Disabled = false,
    },
    Create = function(p, q: Checkbox): Checkbox
        local w = q.IsRadio
        local x = q.Value
        local y = q.Label
        local z = q.TickedImageSize
        local A = q.UntickedImageSize
        local B = q.Disabled
        local D = aa:InsertPrefab('CheckBox', q)
        local E = aa:MergeMetatables(q, D)
        local F = D.Tickbox
        local G = F.Tick

        G.Image = aa.Icons.Checkmark

        local H = F:FindFirstChildOfClass'UIPadding'
        local I = ad:GetChildOfClass(F, 'UICorner')
        local J = p:Label{
            Text = y,
            Parent = D,
            LayoutOrder = 2,
        }
        local K = UDim.new(0, 3)

        if w then
            G.ImageTransparency = 1
            G.BackgroundTransparency = 0
            I.CornerRadius = UDim.new(1, 0)
        else
            K = UDim.new(0, 2)
        end

        aa:SetProperties(H, {
            PaddingBottom = K,
            PaddingLeft = K,
            PaddingRight = K,
            PaddingTop = K,
        })

        local function Callback(...)
            local L = q.Callback

            return L(E, ...)
        end
        local function SetStyle(L: boolean, M: boolean)
            local N = p:GetThemeKey'AnimationTweenInfo'
            local O = L and z or A

            ae:Tween{
                Object = G,
                Tweeninfo = N,
                NoAnimation = M,
                EndProperties = {Size = O},
            }
        end

        function q.SetDisabled(L, M: boolean)
            L.Disabled = M
            D.Interactable = not M

            p:SetColorTags({
                [J] = M and 'LabelDisabled' or 'Label',
            }, true)

            return L
        end
        function q.SetValue(L, M: boolean, N: boolean)
            L.Value = M

            SetStyle(M, N)
            Callback(M)

            return L
        end
        function q.SetTicked(L, ...)
            aa:Warn'Checkbox:SetTicked is deprecated, please use :SetValue'

            return L:SetValue(...)
        end
        function q.Toggle(L)
            local M = not L.Value

            L.Value = M

            L:SetValue(M)

            return L
        end

        local function Clicked()
            q:Toggle()
        end

        D.Activated:Connect(Clicked)
        F.Activated:Connect(Clicked)
        q:SetValue(x, true)
        q:SetDisabled(B)
        aa:SetAnimation(F, 'Buttons', D)
        p:TagElements{
            [G] = 'CheckMark',
            [F] = 'Checkbox',
        }

        return E, D
    end,
})
aa:DefineElement('Radiobox', {
    Base = {
        IsRadio = true,
        CornerRadius = UDim.new(1, 0),
    },
    Create = m.Checkbox,
})

export type PlotHistogram = {Label: string?, Points: {[number]: number}, Minimum: number?, Maximum: number?, GetBaseValues: (PlotHistogram) -> (number,number), UpdateGraph: (PlotHistogram) -> PlotHistogram, PlotGraph: (PlotHistogram, Points:{[number]: number}) -> PlotHistogram, Plot: (PlotHistogram, Value:number) -> {SetValue: (PlotHistogram, Value:number) -> nil, GetPointIndex: (PlotHistogram) -> number, Remove: (PlotHistogram, Value:number) -> nil}}

aa:DefineElement('PlotHistogram', {
    Base = {
        ColorTag = 'Frame',
        Label = 'Histogram',
    },
    Create = function(p, q: PlotHistogram)
        local w = q.Label
        local x = q.Points
        local y = aa:InsertPrefab('Histogram', q)
        local z = aa:MergeMetatables(q, y)
        local A = y.Canvas
        local B = A.PointTemplate

        B.Visible = false

        p:Label{
            Text = w,
            Parent = y,
            Position = UDim2.new(1, 4),
        }

        local D

        aa:SetItemTooltip(y, function(E)
            D = E:Label()
        end)
        Merge(q, {
            _Plots = {},
            _Cache = {},
        })

        function q.GetBaseValues(E): (number,number)
            local F = E.Minimum
            local G = E.Maximum

            if F and G then
                return F, G
            end

            local H = E._Plots

            for I, J in H do
                local K = J.Value

                if not F or K < F then
                    F = K
                end
                if not G or K > G then
                    G = K
                end
            end

            return F, G
        end
        function q.UpdateGraph(E)
            local F = E._Plots
            local G, H = E:GetBaseValues()

            if not G or not H then
                return
            end

            local I = H - G

            for J, K in F do
                local L = K.Point
                local M = K.Value
                local N = (M - G) / I

                N = math.clamp(N, 0.05, 1)
                L.Size = UDim2.fromScale(1, N)
            end

            return E
        end
        function q.Plot(E, F)
            local G = E._Plots
            local H = {}
            local I = B:Clone()
            local J = I.Bar

            aa:SetProperties(I, {
                Parent = A,
                Visible = true,
            })

            local K = aa:DetectHover(I, {
                MouseEnter = true,
                OnInput = function()
                    H:UpdateTooltip()
                end,
            })
            local L = {
                Object = I,
                Point = J,
                Value = F,
            }

            function H.UpdateTooltip(M)
                local N = H:GetPointIndex()

                D.Text = `{N}:\t{L.Value}`
            end
            function H.SetValue(M, N)
                L.Value = N

                q:UpdateGraph()

                if K.Hovering then
                    M:UpdateTooltip()
                end
            end
            function H.GetPointIndex(M): number
                return table.find(G, L)
            end
            function H.Remove(M, N)
                table.remove(G, M:GetPointIndex())
                I:Remove()
                q:UpdateGraph()
            end

            table.insert(G, L)
            E:UpdateGraph()
            aa:SetAnimation(J, 'Plots', I)
            p:TagElements{
                [J] = 'Plot',
            }

            return H
        end
        function q.PlotGraph(E, F)
            local G = E._Cache
            local H = #G - #F

            if H >= 1 then
                for I = 1, H do
                    local J = table.remove(G, I)

                    if J then
                        J:Remove()
                    end
                end
            end

            for I, J in F do
                local K = G[I]

                if K then
                    K:SetValue(J)

                    continue
                end

                G[I] = E:Plot(J)
            end

            return E
        end

        if x then
            q:PlotGraph(x)
        end

        return z, y
    end,
})

export type Viewport = {Model: Instance, WorldModel: WorldModel?, Viewport: ViewportFrame?, Camera: Camera?, Clone: boolean?, SetCamera: (self:Viewport, Camera:Camera) -> Viewport, SetModel: (self:Viewport, Model:Model, PivotTo:CFrame?) -> Model}

aa:DefineElement('Viewport', {
    Base = {IsRadio = true},
    Create = function(p, q: Viewport): Viewport
        local w = q.Model
        local x = q.Camera
        local y = aa:InsertPrefab('Viewport', q)
        local z = aa:MergeMetatables(q, y)
        local A = y.Viewport
        local B = A.WorldModel

        if not x then
            x = aa:CreateInstance('Camera', A)
            x.CFrame = CFrame.new(0, 0, 0)
        end

        Merge(q, {
            Camera = x,
            WorldModel = B,
            Viewport = A,
        })

        function q.SetCamera(D, E)
            D.Camera = E
            A.CurrentCamera = E

            return D
        end
        function q.SetModel(D, E: Model, F: CFrame?)
            local G = D.Clone

            B:ClearAllChildren()

            if G then
                E = E:Clone()
            end
            if F then
                E:PivotTo(F)
            end

            E.Parent = B
            D.Model = E

            return E
        end

        if w then
            q:SetModel(w)
        end

        q:SetCamera(x)

        return z, y
    end,
})

export type InputText = {Value: string, Placeholder: string?, MultiLine: boolean?, Label: string?, Disabled: boolean?, Callback: ((string, ...any) -> unknown)?, Clear: (InputText) -> InputText, SetValue: (InputText, Value:string) -> InputText, SetDisabled: (InputText, Disabled:boolean) -> InputText}

aa:DefineElement('InputText', {
    Base = {
        Value = '',
        Placeholder = '',
        Label = 'Input text',
        Callback = l,
        MultiLine = false,
        NoAutoTag = true,
        Disabled = false,
    },
    Create = function(p, q: InputText): InputText
        local w = q.MultiLine
        local x = q.Placeholder
        local y = q.Label
        local z = q.Disabled
        local A = q.Value
        local B = aa:InsertPrefab('InputBox', q)
        local D = B.Frame
        local E = D.Input
        local F = aa:MergeMetatables(q, B)

        p:Label{
            Parent = B,
            Text = y,
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.fromOffset(0, 19),
            Position = UDim2.new(1, 4),
            LayoutOrder = 2,
        }
        aa:SetProperties(E, {
            PlaceholderText = x,
            MultiLine = w,
        })

        local function Callback(...)
            local G = q.Callback

            G(F, ...)
        end

        function q.SetValue(G, H: string?)
            E.Text = tostring(H)
            G.Value = H

            return G
        end
        function q.SetDisabled(G, H: boolean)
            G.Disabled = H
            B.Interactable = not H

            p:SetColorTags({
                [y] = H and 'LabelDisabled' or 'Label',
            }, true)

            return G
        end
        function q.Clear(G)
            E.Text = ''

            return G
        end

        local function TextChanged()
            local G = E.Text

            q.Value = G

            Callback(G)
        end

        E:GetPropertyChangedSignal'Text':Connect(TextChanged)
        q:SetDisabled(z)
        q:SetValue(A)
        p:TagElements{
            [E] = 'Frame',
        }

        return F, B
    end,
})

export type InputInt = {Value: number, Maximum: number?, Minimum: number?, Placeholder: string?, MultiLine: boolean?, NoButtons: boolean?, Disabled: boolean?, Label: string?, Increment: number?, Callback: ((string, ...any) -> unknown)?, SetValue: (InputInt, Value:number, NoTextUpdate:boolean?) -> InputInt, Decrease: (InputInt) -> nil, Increase: (InputInt) -> nil, SetDisabled: (InputInt, Disabled:boolean) -> InputInt}

aa:DefineElement('InputInt', {
    Base = {
        Value = 0,
        Increment = 1,
        Placeholder = '',
        Label = 'Input Int',
        Callback = l,
    },
    Create = function(p, q: InputInt): InputInt
        local w = q.Value
        local x = q.Placeholder
        local y = q.Label
        local z = q.Disabled
        local A = q.NoButtons
        local B = aa:InsertPrefab('InputBox', q)
        local D = aa:MergeMetatables(q, B)
        local E = B.Frame
        local F = E.Input

        F.PlaceholderText = x

        local G = p:Button{
            Text = '-',
            Parent = E,
            LayoutOrder = 2,
            Ratio = 1,
            AutomaticSize = Enum.AutomaticSize.None,
            FlexMode = Enum.UIFlexMode.None,
            Size = UDim2.fromScale(1, 1),
            Visible = not A,
            Callback = function()
                q:Decrease()
            end,
        }
        local H = p:Button{
            Text = '+',
            Parent = E,
            LayoutOrder = 3,
            Ratio = 1,
            AutomaticSize = Enum.AutomaticSize.None,
            FlexMode = Enum.UIFlexMode.None,
            Size = UDim2.fromScale(1, 1),
            Visible = not A,
            Callback = function()
                q:Increase()
            end,
        }
        local I = p:Label{
            Parent = B,
            Text = y,
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.fromOffset(0, 19),
            Position = UDim2.new(1, 4),
            LayoutOrder = 4,
        }

        local function Callback(...)
            local J = q.Callback

            J(D, ...)
        end

        function q.Increase(J)
            local K = J.Value
            local L = J.Increment

            q:SetValue(K + L)
        end
        function q.Decrease(J)
            local K = J.Value
            local L = J.Increment

            q:SetValue(K - L)
        end
        function q.SetDisabled(J, K: boolean)
            J.Disabled = K
            B.Interactable = not K

            p:SetColorTags({
                [I] = K and 'LabelDisabled' or 'Label',
            }, true)

            return J
        end
        function q.SetValue(J, K: number | string)
            local L = J.Value
            local M = J.Minimum
            local N = J.Maximum

            K = tonumber(K)

            if not K then
                K = L
            end
            if M and N then
                K = math.clamp(K, M, N)
            end

            F.Text = K
            q.Value = K

            Callback(K)

            return J
        end

        local function TextChanged()
            local J = F.Text

            q:SetValue(J)
        end

        q:SetValue(w)
        q:SetDisabled(z)
        F.FocusLost:Connect(TextChanged)
        p:TagElements{
            [H] = 'Button',
            [G] = 'Button',
            [F] = 'Frame',
        }

        return D, B
    end,
})
aa:DefineElement('InputTextMultiline', {
    Base = {
        Label = '',
        Size = UDim2.new(1, 0, 0, 39),
        Border = false,
        ColorTag = 'Frame',
    },
    Create = function(p, q)
        return p:Console(q)
    end,
})

export type Console = {Enabled: boolean?, ReadOnly: boolean?, Value: string?, RichText: boolean?, TextWrapped: boolean?, LineNumbers: boolean?, AutoScroll: boolean, LinesFormat: string, MaxLines: number, Callback: (Console, Value:string) -> nil, Placeholder: string?, Update: (Console) -> nil, CountLines: (Console) -> number, UpdateLineNumbers: (Console) -> Console, UpdateScroll: (Console) -> Console, SetValue: (Console, Value:string) -> Console, GetValue: (Console) -> string, Clear: (Console) -> Console, AppendText: (Console, ...string) -> Console, CheckLineCount: (Console) -> Console}

aa:DefineElement('Console', {
    Base = {
        Enabled = true,
        Value = '',
        TextWrapped = false,
        Border = true,
        MaxLines = 300,
        LinesFormat = '%s',
        Callback = l,
    },
    Create = function(p, q: Console): Console
        local w = q.ReadOnly
        local x = q.LineNumbers
        local y = q.Value
        local z = q.Placeholder
        local A = aa:InsertPrefab('Console', q)
        local B = aa:MergeMetatables(q, A)
        local D: TextBox = A.Source
        local E = A.Lines

        E.Visible = x

        function q.CountLines(F, G: boolean?): number
            local H = D.Text:split'\n'
            local I = #H

            if I == 1 and H[1] == '' then
                return 0
            end

            return I
        end
        function q.UpdateLineNumbers(F)
            local G = F.LineNumbers
            local H = F.LinesFormat

            if not G then
                return
            end

            local I = F:CountLines()

            E.Text = ''

            for J = 1, I do
                local K = H:format(J)
                local L = J ~= I and '\n' or ''

                E.Text ..= `{K}{L}`
            end

            local J = E.AbsoluteSize.X

            D.Size = UDim2.new(1, -J, 0, 0)

            return F
        end
        function q.CheckLineCount(F)
            local G = q.MaxLines

            if not G then
                return
            end

            local H = D.Text
            local I = H:split'\n'

            if #I > G then
                local J = `{I[1]}\\n`
                local K = H:sub(#J)

                F:SetValue(K)
            end

            return F
        end
        function q.UpdateScroll(F)
            local G = A.AbsoluteCanvasSize

            A.CanvasPosition = Vector2.new(0, G.Y)

            return F
        end
        function q.SetValue(F, G: string?)
            if not F.Enabled then
                return
            end

            D.Text = tostring(G)

            F:Update()

            return F
        end
        function q.GetValue(F)
            return D.Text
        end
        function q.Clear(F)
            D.Text = ''

            F:Update()

            return F
        end
        function q.AppendText(F, ...)
            local G = F:CountLines(true)
            local H = aa:Concat({...}, ' ')

            if G == 0 then
                return F:SetValue(H)
            end

            local I = F:GetValue()
            local J = `{I}\n{H}`

            F:SetValue(J)

            return F
        end
        function q.Update(F)
            local G = F.AutoScroll

            F:CheckLineCount()
            F:UpdateLineNumbers()

            if G then
                F:UpdateScroll()
            end
        end

        local function Changed()
            local F = q:GetValue()

            q:Update()
            q:Callback(F)
        end

        q:SetValue(y)
        aa:SetProperties(D, q)
        aa:SetProperties(D, {
            TextEditable = not w,
            Parent = A,
            PlaceholderText = z,
        })
        p:TagElements{
            [D] = 'ConsoleText',
            [E] = 'ConsoleLineNumbers',
        }
        D:GetPropertyChangedSignal'Text':Connect(Changed)

        return B, A
    end,
})

export type Table = {Align: string?, Border: boolean?, RowBackground: boolean?, RowBgTransparency: number?, MaxColumns: number?, NextRow: (Table) -> Row, HeaderRow: (Table) -> Row, Row: (Table) -> {Column: (Row) -> Elements}, ClearRows: (Table) -> unknown}

aa:DefineElement('Table', {
    Base = {
        VerticalAlignment = Enum.VerticalAlignment.Top,
        RowBackground = false,
        RowBgTransparency = 0.87,
        Border = false,
        Spacing = UDim.new(0, 4),
    },
    Create = function(p, q: Table): Table
        local w = p.WindowClass
        local x = q.RowBgTransparency
        local y = q.RowBackground
        local z = q.Border
        local A = q.VerticalAlignment
        local B = q.MaxColumns
        local D = q.Spacing
        local E = aa:InsertPrefab('Table', q)
        local F = aa:MergeMetatables(q, E)
        local G = E.RowTemp
        local H = 0
        local I = {}
        local J = z and y

        function q.Row(K, L)
            L = L or {}

            local M = L.IsHeader
            local N = 0
            local O = {}
            local P = G:Clone()

            aa:SetProperties(P, {
                Name = 'Row',
                Visible = true,
                Parent = E,
            })

            local Q = P:FindFirstChildOfClass'UIListLayout'

            aa:SetProperties(Q, {
                VerticalAlignment = A,
                Padding = not J and D or UDim.new(0, 1),
            })

            if M then
                p:TagElements{
                    [P] = 'Header',
                }
            else
                H += 1
            end
            if y and not M then
                local R = H % 2 ~= 1 and x or 1

                P.BackgroundTransparency = R
            end

            local R = {}
            local S = aa:MergeMetatables(R, P)

            function R.Column(T, U)
                U = U or {}

                aa:CheckConfig(U, {
                    HorizontalAlign = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Top,
                })

                local V = P.ColumnTemp:Clone()
                local W = V:FindFirstChildOfClass'UIListLayout'

                aa:SetProperties(W, U)

                local X = V:FindFirstChildOfClass'UIStroke'

                X.Enabled = z

                local Y = V:FindFirstChildOfClass'UIPadding'

                if not J then
                    Y:Destroy()
                end

                aa:SetProperties(V, {
                    Parent = P,
                    Visible = true,
                    Name = 'Column',
                })

                return aa:MakeCanvas{
                    Element = V,
                    WindowClass = w,
                    Class = S,
                }
            end
            function R.NextColumn(T)
                N += 1

                local U = N % B + 1
                local V = O[U]

                if not V then
                    V = T:Column()
                    O[U] = V
                end

                return V
            end

            table.insert(I, R)

            return S
        end
        function q.NextRow(K)
            return K:Row()
        end
        function q.HeaderRow(K)
            return K:Row{IsHeader = true}
        end
        function q.ClearRows(K)
            H = 0

            for L, M: Frame in next, E:GetChildren()do
                if not M:IsA'Frame' then
                    continue
                end
                if M == G then
                    continue
                end

                M:Destroy()
            end

            return q
        end

        return F, E
    end,
})

export type List = {Spacing: number?}

aa:DefineElement('List', {
    Base = {
        Spacing = 4,
        HorizontalFlex = Enum.UIFlexAlignment.None,
        VerticalFlex = Enum.UIFlexAlignment.None,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        VerticalAlignment = Enum.VerticalAlignment.Top,
        FillDirection = Enum.FillDirection.Horizontal,
    },
    Create = function(p, q)
        local w = p.WindowClass
        local x = q.Spacing
        local y = q.HorizontalFlex
        local z = q.VerticalFlex
        local A = q.HorizontalAlignment
        local B = q.VerticalAlignment
        local D = q.FillDirection
        local E = aa:InsertPrefab('List', q)
        local F = aa:MergeMetatables(q, E)
        local G: UIListLayout = E.UIListLayout

        aa:SetProperties(G, {
            Padding = UDim.new(0, x),
            HorizontalFlex = y,
            VerticalFlex = z,
            HorizontalAlignment = A,
            VerticalAlignment = B,
            FillDirection = D,
        })

        local H = aa:MakeCanvas{
            Element = E,
            WindowClass = w,
            Class = F,
        }

        return H, E
    end,
})

export type CollapsingHeader = {Title: string, CollapseIcon: string?, Icon: string?, NoAnimation: boolean?, Collapsed: boolean?, Offset: number?, NoArrow: boolean?, OpenOnDoubleClick: boolean?, OpenOnArrow: boolean?, Activated: (CollapsingHeader) -> nil, TitleBarProperties: table?, IconPadding: UDim?, Remove: (CollapsingHeader) -> nil, SetArrowVisible: (CollapsingHeader, Visible:boolean) -> nil, SetTitle: (CollapsingHeader, Title:string) -> nil, SetIcon: (CollapsingHeader, Icon:string) -> nil, SetVisible: (CollapsingHeader, Visible:boolean) -> nil, SetCollapsed: (CollapsingHeader, Open:boolean) -> CollapsingHeader}

aa:DefineElement('CollapsingHeader', {
    Base = {
        Title = 'Collapsing Header',
        CollapseIcon = aa.Icons.Arrow,
        Collapsed = true,
        Offset = 0,
        NoAutoTag = true,
        NoAutoFlags = true,
        IconPadding = UDim.new(0, 4),
        Activated = l,
    },
    Create = function(p, q: CollapsingHeader): CollapsingHeader
        local w = q.Title
        local x = q.Collapsed
        local y = q.ElementStyle
        local z = q.Offset
        local A = q.TitleBarProperties
        local B = q.OpenOnDoubleClick
        local D = q.OpenOnArrow
        local E = q.CollapseIcon
        local F = q.IconPadding
        local G = q.Icon
        local H = q.NoArrow
        local I = aa:InsertPrefab('CollapsingHeader', q)
        local J = I.TitleBar
        local K = J.Collapse
        local L = J.Icon

        p:ApplyFlags(L, {Image = G})

        local M = K.CollapseIcon
        local N = K.UIPadding

        ad:SetPadding(N, F)
        p:ApplyFlags(M, {Image = E})

        local O = p:Label{
            ColorTag = 'CollapsingHeader',
            Parent = J,
            LayoutOrder = 2,
        }
        local P, Q = p:Indent{
            Class = q,
            Parent = I,
            Offset = z,
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.None,
            PaddingTop = UDim.new(0, 4),
            PaddingBottom = UDim.new(0, 1),
        }

        local function Activated()
            local R = q.Activated

            R(P)
        end

        function q.Remove(R)
            I:Destroy()
            table.clear(R)
        end
        function q.SetArrowVisible(R, S: boolean)
            M.Visible = S
        end
        function q.SetTitle(R, S: string)
            O.Text = S
        end
        function q.SetVisible(R, S: boolean)
            I.Visible = S
        end
        function q.SetIcon(R, S: string | number)
            local T = S and S ~= ''

            L.Visible = T

            if T then
                L.Image = ad:CheckAssetUrl(S)
            end
        end
        function q.SetCollapsed(R, S)
            R.Collapsed = S

            local T = aa:GetContentSize(Q)
            local U = P:GetThemeKey'AnimationTweenInfo'
            local V = UDim2.fromScale(1, 0)
            local W = V + UDim2.fromOffset(0, T.Y)

            ae:HeaderCollapse{
                Tweeninfo = U,
                Collapsed = S,
                Toggle = M,
                Resize = Q,
                Hide = Q,
                ClosedSize = V,
                OpenSize = W,
            }

            return R
        end

        local function Toggle()
            q:SetCollapsed(not q.Collapsed)
        end

        if A then
            P:ApplyFlags(J, A)
        end
        if not D then
            aa:ConnectMouseEvent(J, {
                DoubleClick = B,
                Callback = Toggle,
            })
        end

        M.Activated:Connect(Toggle)
        J.Activated:Connect(Activated)
        q:SetCollapsed(x)
        q:SetTitle(w)
        q:SetArrowVisible(not H)
        aa:ApplyStyle(J, y)
        P:TagElements{
            [J] = 'CollapsingHeader',
        }

        return P, I
    end,
})
aa:DefineElement('TreeNode', {
    Base = {
        Offset = 21,
        IconPadding = UDim.new(0, 2),
        TitleBarProperties = {
            Size = UDim2.new(1, 0, 0, 13),
        },
    },
    Create = m.CollapsingHeader,
})

export type Separator = {Text: string?}

aa:DefineElement('Separator', {
    Base = {
        NoAutoTag = true,
        NoAutoTheme = true,
    },
    Create = function(p, q)
        local w = q.Text
        local x = aa:InsertPrefab('SeparatorText', q)

        p:Label{
            Text = tostring(w),
            Visible = w ~= nil,
            Parent = x,
            LayoutOrder = 2,
            Size = UDim2.new(),
            PaddingLeft = UDim.new(0, 4),
            PaddingRight = UDim.new(0, 4),
        }
        p:TagElements{
            [x.Left] = 'Separator',
            [x.Right] = 'Separator',
        }

        return x
    end,
})

export type Canvas = {Scroll: boolean?, Class: table?}

aa:DefineElement('Canvas', {
    Base = {},
    Create = function(p, q: Canvas)
        local w = p.WindowClass
        local x = q.Scroll
        local y = q.Class or q
        local z = x and 'ScrollingCanvas' or 'Canvas'
        local A = aa:InsertPrefab(z, q)
        local B = aa:MakeCanvas{
            Element = A,
            WindowClass = w,
            Class = y,
        }

        return B, A
    end,
})
aa:DefineElement('ScrollingCanvas', {
    Base = {Scroll = true},
    Create = m.Canvas,
})

export type Region = {Scroll: boolean?}

aa:DefineElement('Region', {
    Base = {
        Scroll = false,
        AutomaticSize = Enum.AutomaticSize.Y,
    },
    Create = function(p, q: Region)
        local w = p.WindowClass
        local x = q.Scroll
        local y = x and 'ScrollingCanvas' or 'Canvas'
        local z = aa:InsertPrefab(y, q)
        local A = aa:MakeCanvas{
            Element = z,
            WindowClass = w,
            Class = q,
        }

        return A, z
    end,
})
aa:DefineElement('Group', {
    Base = {
        Scroll = false,
        AutomaticSize = Enum.AutomaticSize.Y,
    },
    Create = function(p, q)
        local w = p.WindowClass
        local x = aa:InsertPrefab('Group', q)
        local y = aa:MakeCanvas{
            Element = x,
            WindowClass = w,
            Class = q,
        }

        return y, x
    end,
})

export type Indent = {Offset: number?, PaddingTop: UDim?, PaddingBottom: UDim?, PaddingRight: UDim?, PaddingLeft: UDim?}

aa:DefineElement('Indent', {
    Base = {
        Offset = 15,
        PaddingTop = UDim.new(),
        PaddingBottom = UDim.new(),
        PaddingRight = UDim.new(),
    },
    Create = function(p, q: Indent)
        local w = q.Offset

        q.PaddingLeft = UDim.new(0, w)

        return p:Canvas(q)
    end,
})

export type BulletText = {Padding: number, Icon: (string | number)?, Rows: {[number]: string?}}

aa:DefineElement('BulletText', {
    Base = {},
    Create = function(p, q: BulletText)
        local w = q.Rows

        for x, y in next, w do
            local z = p:Bullet(q)

            z:Label{
                Text = tostring(y),
                LayoutOrder = 2,
                Size = UDim2.fromOffset(0, 14),
            }
        end
    end,
})

export type Bullet = {Padding: number?}

aa:DefineElement('Bullet', {
    Base = {
        Padding = 3,
        Icon = aa.Icons.Dot,
        IconSize = UDim2.fromOffset(5, 5),
    },
    Create = function(p, q: Bullet)
        local w = p.WindowClass
        local x = q.Padding
        local y = aa:InsertPrefab('Bullet', q)
        local z = aa:MakeCanvas{
            Element = y,
            WindowClass = w,
            Class = p,
        }
        local A = y.UIListLayout

        A.Padding = UDim.new(0, x)

        return z, y
    end,
})

export type Row = {Spacing: number?, Expanded: boolean?, HorizontalFlex: Enum.UIFlexAlignment?, VerticalFlex: Enum.UIFlexAlignment?, Expand: (Row) -> Row}

aa:DefineElement('Row', {
    Base = {
        Spacing = 4,
        Expanded = false,
        HorizontalFlex = Enum.UIFlexAlignment.None,
        VerticalFlex = Enum.UIFlexAlignment.None,
    },
    Create = function(p, q: Row)
        local w = p.WindowClass
        local x = q.Spacing
        local y = q.Expanded
        local z = q.HorizontalFlex
        local A = q.VerticalFlex
        local B = aa:InsertPrefab('Row', q)
        local D = aa:MergeMetatables(q, B)
        local E = B:FindFirstChildOfClass'UIListLayout'

        E.Padding = UDim.new(0, x)
        E.HorizontalFlex = z
        E.VerticalFlex = A

        local F = aa:MakeCanvas{
            Element = B,
            WindowClass = w,
            Class = D,
        }

        function q.Expand(G)
            E.HorizontalFlex = Enum.UIFlexAlignment.Fill

            return G
        end

        if y then
            q:Expand()
        end

        return F, B
    end,
})

export type SliderIntFlags = {Value: number?, Format: string?, Label: string?, Progress: boolean?, NoGrab: boolean?, Minimum: number, Maximum: number, NoAnimation: boolean?, Callback: (number) -> any?, ReadOnly: boolean?, SetValue: (SliderIntFlags, Value:number, IsSlider:boolean?) -> SliderIntFlags?, SetDisabled: (SliderIntFlags, Disabled:boolean) -> SliderIntFlags, MakeProgress: (SliderIntFlags) -> nil?}

aa:DefineElement('SliderBase', {
    Base = {
        Format = '%.f',
        Label = '',
        Type = 'Slider',
        Callback = l,
        NoGrab = false,
        NoClick = false,
        Minimum = 0,
        Maximum = 100,
        ColorTag = 'Frame',
        Disabled = false,
    },
    Create = function(p, q)
        local w = q.Value or q.Minimum
        local x = q.Format
        local y = q.Label
        local z = q.NoAnimation
        local A = q.NoGrab
        local B = q.NoClick
        local D = q.Type
        local E = q.Disabled
        local F = aa:InsertPrefab'Slider'
        local G = F.Track
        local H = G.Grab
        local I = G.ValueText
        local J = aa:MergeMetatables(q, F)
        local K = H.AbsoluteSize
        local L = aa:SetAnimation(F, 'Inputs')
        local M = p:Label{
            Parent = F,
            Text = y,
            Position = UDim2.new(1, 4),
            Size = UDim2.fromScale(0, 1),
        }

        Merge(q, {
            Grab = H,
            Name = y,
        })

        if D == 'Slider' then
            G.Position = UDim2.fromOffset(K.X / 2, 0)
            G.Size = UDim2.new(1, -K.X, 1, 0)
        end

        local N = {
            Slider = function(N)
                return {
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(N, 0.5),
                }
            end,
            Progress = function(N)
                return {
                    Size = UDim2.fromScale(N, 1),
                }
            end,
            Snap = function(N, O, P, Q)
                local R = (math.round(O) - P) / Q

                return {
                    Size = UDim2.fromScale(1 / Q, 1),
                    Position = UDim2.fromScale(R, 0.5),
                }
            end,
        }

        local function Callback(...)
            local O = q.Callback

            return O(J, ...)
        end

        function q.SetDisabled(O, P: boolean)
            O.Disabled = P
            F.Interactable = not P

            p:SetColorTags({
                [M] = P and 'LabelDisabled' or 'Label',
            }, true)

            return O
        end
        function q.SetValueText(O, P: string)
            I.Text = tostring(P)
        end
        function q.SetValue(O, P, Q: boolean)
            local R = p:GetThemeKey'AnimationTweenInfo'
            local S = q.Minimum
            local T = q.Maximum
            local U = P
            local V = T - S

            if not Q then
                U = (P - S) / V
            else
                P = S + (V * U)
            end

            U = math.clamp(U, 0, 1)

            local W = N[D](U, P, S, T)

            ae:Tween{
                Object = H,
                Tweeninfo = R,
                NoAnimation = z,
                EndProperties = W,
            }

            O.Value = P

            O:SetValueText(x:format(P, T))
            Callback(P)

            return O
        end

        local function SetFocused(O: boolean)
            p:SetColorTags({
                [F] = O and 'FrameActive' or 'Frame',
            }, true)
            p:SetElementFocused(F, {
                Focused = O,
                Animation = L,
            })
        end
        local function CanDrag()
            if q.Disabled then
                return
            end
            if q.ReadOnly then
                return
            end

            return true
        end
        local function DragMovement(O)
            if not CanDrag() then
                return
            end

            local P = G.AbsolutePosition.X
            local Q = G.AbsoluteSize.X
            local R = O.X
            local S = R - P
            local T = math.clamp(S / Q, 0, 1)

            q:SetValue(T, true)
        end
        local function DragBegan(...)
            if not CanDrag() then
                return
            end

            SetFocused(true)

            if not B then
                DragMovement(...)
            end
        end
        local function DragEnded()
            SetFocused(false)
        end

        H.Visible = not A

        q:SetValue(w)
        q:SetDisabled(E)
        p:TagElements{
            [I] = 'Label',
            [H] = 'SliderGrab',
        }
        aa:ConnectDrag(G, {
            DragStart = DragBegan,
            DragMovement = DragMovement,
            DragEnd = DragEnded,
        })

        return J, F
    end,
})

export type SliderEnumFlags = {Items: {[number]: any}, Label: string, Value: number}&SliderIntFlags

aa:DefineElement('SliderEnum', {
    Base = {
        Items = {},
        Label = 'Slider Enum',
        Type = 'Snap',
        Minimum = 1,
        Maximum = 10,
        Value = 1,
        Callback = l,
        ColorTag = 'Frame',
    },
    Create = function(p, q: SliderEnumFlags)
        local w = q.Callback
        local x = q.Value

        local function Calculate(y, z: number)
            z = math.round(z)

            local A = y.Items

            y.Maximum = #A

            return A[z]
        end

        q.Callback = function(y, z)
            local A = Calculate(y, z)

            y:SetValueText(A)

            q.Value = A

            return w(y, A)
        end

        Calculate(q, x)

        return p:SliderBase(q)
    end,
})
aa:DefineElement('SliderInt', {
    Base = {
        Label = 'Slider Int',
        ColorTag = 'Frame',
    },
    Create = m.SliderBase,
})
aa:DefineElement('SliderFloat', {
    Base = {
        Label = 'Slider Float',
        Format = '%.3f',
        ColorTag = 'Frame',
    },
    Create = m.SliderBase,
})

export type DragIntFlags = {Format: string?, Label: string?, Callback: (DragIntFlags, number) -> any, Minimum: number?, Maximum: number?, Value: number?, ReadOnly: boolean?, Disabled: boolean?, SetDisabled: (DragIntFlags, Disabled:boolean) -> DragIntFlags, SetValue: (DragIntFlags, Value:number, IsPercentage:boolean?) -> DragIntFlags}

aa:DefineElement('DragInt', {
    Base = {
        Format = '%.f',
        Label = 'Drag Int',
        Callback = l,
        Minimum = 0,
        Maximum = 100,
        ColorTag = 'Frame',
        Disabled = false,
    },
    Create = function(p, q: DragIntFlags)
        local w = q.Value or q.Minimum
        local x = q.Format
        local y = q.Label
        local z = q.Disabled
        local A = aa:InsertPrefab'Slider'
        local B = aa:MergeMetatables(q, A)
        local D = A.Track
        local E = D.ValueText
        local F = D.Grab

        F.Visible = false

        local G = p:Label{
            Parent = A,
            Text = y,
            Position = UDim2.new(1, 7),
            Size = UDim2.fromScale(0, 1),
        }
        local H
        local I = 0
        local J = 0
        local K = aa:SetAnimation(A, 'Inputs')

        local function Callback(...)
            local L = q.Callback

            return L(B, ...)
        end

        function q.SetValue(L, M, N)
            local O = L.Minimum
            local P = L.Maximum
            local Q = P - O

            if not N then
                I = ((M - O) / Q) * 100
            else
                M = O + (Q * (I / 100))
            end

            M = math.clamp(M, O, P)
            L.Value = M
            E.Text = x:format(M, P)

            Callback(M)

            return L
        end
        function q.SetDisabled(L, M)
            L.Disabled = M

            p:SetColorTags({
                [G] = M and 'LabelDisabled' or 'Label',
            }, true)

            return L
        end

        local function SetFocused(L)
            p:SetColorTags({
                [A] = L and 'FrameActive' or 'Frame',
            }, true)
            p:SetElementFocused(A, {
                Focused = L,
                Animation = K,
            })
        end
        local function CanDrag(): boolean?
            if q.Disabled then
                return
            end
            if q.ReadOnly then
                return
            end

            return true
        end
        local function DragStart(L)
            if not CanDrag() then
                return
            end

            SetFocused(true)

            H = L
            J = I
        end
        local function DragMovement(L)
            if not CanDrag() then
                return
            end

            local M = L.X - H.X
            local N = J + (M / 2)

            I = math.clamp(N, 0, 100)

            q:SetValue(I, true)
        end
        local function DragEnded()
            SetFocused(false)
        end

        q:SetValue(w)
        q:SetDisabled(z)
        aa:ConnectDrag(D, {
            DragStart = DragStart,
            DragEnd = DragEnded,
            DragMovement = DragMovement,
        })
        p:TagElements{
            [E] = 'Label',
        }

        return B, A
    end,
})
aa:DefineElement('DragFloat', {
    Base = {
        Format = '%.3f',
        Label = 'Drag Float',
        ColorTag = 'Frame',
    },
    Create = m.DragInt,
})
aa:DefineElement('MultiElement', {
    Base = {
        Callback = l,
        Label = '',
        Disabled = false,
        BaseInputConfig = {},
        InputConfigs = {},
        Value = {},
        Minimum = {},
        Maximum = {},
        MultiCallback = l,
    },
    Create = function(p, q)
        local w = q.Label
        local x = q.BaseInputConfig
        local y = q.InputConfigs
        local z = q.InputType
        local A = q.Disabled
        local B = q.Value
        local D = q.Minimum
        local E = q.Maximum

        assert(z, 'No input type provided for MultiElement')

        local F, G = p:Row{Spacing = 4}
        local H = F:Row{
            Size = UDim2.fromScale(0.65, 0),
            Expanded = true,
        }
        local I = F:Label{
            Size = UDim2.fromScale(0.35, 0),
            LayoutOrder = 2,
            Text = w,
        }
        local J = aa:MergeMetatables(q, F)
        local K = {}
        local L = false

        local function GetValue()
            local M = {}

            for N, O in K do
                M[N] = O:GetValue()
            end

            q.Value = M

            return M
        end
        local function Callback(...)
            local M = q.MultiCallback

            M(J, ...)
        end
        local function InputChanged()
            if #K ~= #y then
                return
            end
            if not L then
                return
            end

            local M = GetValue()

            Callback(M)
        end

        function q.SetDisabled(M, N: boolean)
            M.Disabled = N

            p:SetColorTags({
                [I] = N and 'LabelDisabled' or 'Label',
            }, true)

            for O, P in K do
                P:SetDisabled(N)
            end
        end
        function q.SetValue(M, N)
            L = false

            for O, P in N do
                local Q = K[O]

                assert(Q, `No input object for index: {O}`)
                Q:SetValue(P)
            end

            L = true

            Callback(N)
        end

        x = Copy(x, {
            Size = UDim2.new(1, 0, 0, 19),
            Label = '',
            Callback = InputChanged,
        })

        for M, N in y do
            local O = Copy(x, N)

            aa:CheckConfig(O, {
                Minimum = D[M],
                Maximum = E[M],
            })

            local P = H[z](H, O)

            table.insert(K, P)
        end

        Merge(q, {
            Row = H,
            Inputs = K,
        })

        L = true

        q:SetDisabled(A)
        q:SetValue(B)

        return J, G
    end,
})

local function GenerateMultiInput(p: string, q: string, w: number, x)
    aa:DefineElement(p, {
        Base = {
            Label = p,
            Callback = l,
            InputType = q,
            InputConfigs = table.create(w, {}),
            BaseInputConfig = {},
        },
        Create = function(y, z)
            local A = z.BaseInputConfig

            if x then
                Merge(A, x)
            end

            aa:CheckConfig(A, {
                ReadOnly = z.ReadOnly,
                Format = z.Format,
            })

            z.MultiCallback = function(...)
                local B = z.Callback

                B(...)
            end

            return y:MultiElement(z)
        end,
    })
end

export type InputColor3Flags = {Label: string?, Value: Color3?, Callback: (InputColor3Flags, Value:Color3) -> any, InputConfigs: table, ValueChanged: (InputColor3Flags) -> nil, SetValue: (InputColor3Flags, Value:Color3) -> InputColor3Flags}

local function GenerateColor3Input(p: string, q: string)
    aa:DefineElement(p, {
        Base = {
            Label = p,
            Callback = l,
            Value = aa.Accent.Light,
            Disabled = false,
            Minimum = {0, 0, 0},
            Maximum = {
                255,
                255,
                255,
                100,
            },
            BaseInputConfig = {},
            InputConfigs = {
                [1] = {
                    Format = 'R: %.f',
                },
                [2] = {
                    Format = 'G: %.f',
                },
                [3] = {
                    Format = 'B: %.f',
                },
            },
        },
        Create = function(w, x: InputColor3Flags)
            local y = x.Value
            local z = Copy(x, {
                Value = {1, 1, 1},
                Callback = function(z, ...)
                    if x.ValueChanged then
                        x:ValueChanged(...)
                    end
                end,
            })
            local A, B = w[q](w, z)
            local D = aa:MergeMetatables(x, A)
            local E = A.Row
            local F = E:Button{
                BackgroundTransparency = 0,
                Size = UDim2.fromOffset(19, 19),
                UiPadding = 0,
                Text = '',
                Ratio = 1,
                ColorTag = '',
                ElementStyle = '',
            }

            local function Callback(...)
                local G = x.Callback

                return G(D, ...)
            end
            local function SetPreview(G: Color3)
                F.BackgroundColor3 = G

                Callback(G)
            end

            function x.ValueChanged(G, H)
                local I, J, K = H[1], H[2], H[3]
                local L = Color3.fromRGB(I, J, K)

                G.Value = L

                SetPreview(L)
            end
            function x.SetValue(G, H: Color3)
                G.Value = H

                SetPreview(H)
                A:SetValue{
                    math.round(H.R * 255),
                    math.round(H.G * 255),
                    math.round(H.B * 255),
                }
            end

            x:SetValue(y)

            return D, B
        end,
    })
end

export type InputCFrameFlags = {Label: string?, Value: CFrame?, Maximum: CFrame, Minimum: CFrame, Callback: (InputCFrameFlags, Value:CFrame) -> any, ValueChanged: (InputCFrameFlags) -> nil, SetValue: (InputCFrameFlags, Value:CFrame) -> InputCFrameFlags}

local function GenerateCFrameInput(p: string, q: string)
    aa:DefineElement(p, {
        Base = {
            Label = p,
            Callback = l,
            Disabled = false,
            Value = CFrame.new(10, 10, 10),
            Minimum = CFrame.new(0, 0, 0),
            Maximum = CFrame.new(100, 100, 100),
            BaseInputConfig = {},
            InputConfigs = {
                [1] = {
                    Format = 'X: %.f',
                },
                [2] = {
                    Format = 'Y: %.f',
                },
                [3] = {
                    Format = 'Z: %.f',
                },
            },
        },
        Create = function(w, x: InputCFrameFlags)
            local y = x.Value
            local z = x.Maximum
            local A = x.Minimum
            local B = Copy(x, {
                Maximum = {
                    z.X,
                    z.Y,
                    z.Z,
                },
                Minimum = {
                    A.X,
                    A.Y,
                    A.Z,
                },
                Value = {
                    y.X,
                    y.Y,
                    y.Z,
                },
                Callback = function(B, ...)
                    if x.ValueChanged then
                        x:ValueChanged(...)
                    end
                end,
            })
            local D, E = w[q](w, B)
            local F = aa:MergeMetatables(x, D)

            local function Callback(...)
                local G = x.Callback

                return G(F, ...)
            end

            function x.ValueChanged(G, H)
                local I, J, K = H[1], H[2], H[3]
                local L = CFrame.new(I, J, K)

                G.Value = L

                Callback(L)
            end
            function x.SetValue(G, H: CFrame)
                G.Value = H

                D:SetValue{
                    math.round(H.X),
                    math.round(H.Y),
                    math.round(H.Z),
                }
            end

            x:SetValue(y)

            return F, E
        end,
    })
end

aa:DefineElement('SliderProgress', {
    Base = {
        Label = 'Slider Progress',
        Type = 'Progress',
        ColorTag = 'Frame',
    },
    Create = m.SliderBase,
})

export type ProgressBar = {SetPercentage: (ProgressBar, Value:number) -> nil}

aa:DefineElement('ProgressBar', {
    Base = {
        Label = 'Progress Bar',
        Type = 'Progress',
        ReadOnly = true,
        MinValue = 0,
        MaxValue = 100,
        Format = '% i%%',
        Interactable = false,
        ColorTag = 'Frame',
    },
    Create = function(p, q)
        function q.SetPercentage(w, x: number)
            q:SetValue(x)
        end

        local w, x = p:SliderBase(q)
        local y = w.Grab

        p:TagElements{
            [y] = {
                BackgroundColor3 = 'ProgressBar',
            },
        }

        return w, x
    end,
})

export type Combo = {Label: string?, Placeholder: string?, Callback: (Combo, Value:any) -> any, Items: {[(number?)]: any}?, GetItems: (() -> table)?, NoAnimation: boolean?, Selected: any, WidthFitPreview: boolean?, Disabled: boolean?, Open: boolean?, ClosePopup: (Combo) -> nil, SetValueText: (Combo, Value:string) -> nil, SetDisabled: (Combo, Disabled:boolean) -> Combo, SetValue: (Combo, Value:any) -> Combo, SetOpen: (Combo, Open:boolean) -> Combo}

aa:DefineElement('Combo', {
    Base = {
        Value = '',
        Placeholder = '',
        Callback = l,
        Items = {},
        Disabled = false,
        WidthFitPreview = false,
        Label = 'Combo',
    },
    Create = function(p, q: Combo)
        local w = q.Placeholder
        local x = q.NoAnimation
        local y = q.Selected
        local z = q.Label
        local A = q.Disabled
        local B = q.WidthFitPreview
        local D = aa:InsertPrefab('Combo', q)
        local E = aa:MergeMetatables(q, D)
        local F = D.Combo
        local G
        local H = p:Label{
            Text = tostring(w),
            Parent = F,
            Name = 'ValueText',
        }
        local I = p:ArrowButton{
            Parent = F,
            Interactable = false,
            Size = UDim2.fromOffset(19, 19),
            LayoutOrder = 2,
        }
        local J = p:Label{
            Text = z,
            Parent = D,
            LayoutOrder = 2,
        }

        if B then
            aa:SetProperties(D, {
                AutomaticSize = Enum.AutomaticSize.XY,
                Size = UDim2.new(0, 0, 0, 0),
            })
            aa:SetProperties(F, {
                AutomaticSize = Enum.AutomaticSize.XY,
                Size = UDim2.fromScale(0, 1),
            })
        end

        local function Callback(K, ...)
            q:SetOpen(false)

            return q.Callback(E, K, ...)
        end
        local function SetAnimationState(K: boolean, L: boolean?)
            local M = p:GetThemeKey'AnimationTweenInfo'

            D.Interactable = not K

            ae:HeaderCollapseToggle{
                Tweeninfo = M,
                NoAnimation = L,
                Collapsed = not K,
                Toggle = I.Icon,
            }
        end
        local function GetItems()
            local K = q.GetItems
            local L = q.Items

            if K then
                return K()
            end

            return L
        end

        function q.SetValueText(K, L: string?)
            H.Text = tostring(L)
        end
        function q.ClosePopup(K)
            if not G then
                return
            end

            G:ClosePopup(true)
        end
        function q.SetDisabled(K, L: boolean)
            K.Disabled = L
            D.Interactable = not L

            p:SetColorTags({
                [J] = L and 'LabelDisabled' or 'Label',
            }, true)

            return K
        end
        function q.SetValue(K, L)
            local M = GetItems()
            local N = M[L]
            local O = N or L

            K.Selected = L
            K.Value = O

            K:ClosePopup()

            if typeof(L) == 'number' then
                K:SetValueText(O)
            else
                K:SetValueText(L)
            end

            Callback(L, O)

            return K
        end
        function q.SetOpen(K, L: boolean)
            local M = K.Selected

            K.Open = L

            SetAnimationState(L, x)

            if not L then
                K:ClosePopup()

                return
            end

            G = p:Dropdown{
                RelativeTo = F,
                Items = GetItems(),
                Selected = M,
                OnSelected = function(...)
                    q:SetValue(...)
                end,
                OnClosed = function()
                    K:SetOpen(false)
                end,
            }

            return K
        end

        local function ToggleOpen()
            local K = q.Open

            q:SetOpen(not K)
        end

        F.Activated:Connect(ToggleOpen)
        SetAnimationState(false, true)
        q:SetDisabled(A)

        if y then
            q:SetValue(y)
        end

        aa:SetAnimation(F, 'Inputs')
        p:TagElements{
            [F] = 'Frame',
        }

        return E, D
    end,
})

local p = {
    TileBarConfig = {
        Close = {
            Image = aa.Icons.Close,
            IconPadding = UDim.new(0, 3),
        },
        Collapse = {
            Image = aa.Icons.Arrow,
            IconPadding = UDim.new(0, 3),
        },
    },
    CloseCallback = l,
    Collapsible = true,
    Open = true,
    Focused = false,
}

function p.Tween(q, w)
    aa:CheckConfig(w, {
        Tweeninfo = q:GetThemeKey'AnimationTweenInfo',
    })

    return ae:Tween(w)
end
function p.TagElements(q, w: table)
    local x = q.TagsList
    local y = q.Theme

    aa:MultiUpdateColors{
        Theme = y,
        TagsList = x,
        Objects = w,
    }
end

export type TitleBarCanvas = {Right: table, Left: table}

function p.MakeTitleBarCanvas(q): TitleBarCanvas
    local w = q.TitleBar
    local x = aa:MakeCanvas{
        WindowClass = q,
        Element = w,
    }

    q.TitleBarCanvas = x

    return x
end
function p.AddDefaultTitleButtons(q)
    local w = q.TileBarConfig
    local x = w.Collapse
    local y = w.Close
    local z = q.TitleBarCanvas

    if not z then
        z = q:MakeTitleBarCanvas()
    end

    aa:CheckConfig(q, {
        Toggle = z:RadioButton{
            Icon = x.Image,
            IconPadding = x.IconPadding,
            LayoutOrder = 1,
            Ratio = 1,
            Size = UDim2.new(0, 0),
            Callback = function()
                q:ToggleCollapsed()
            end,
        },
        CloseButton = z:RadioButton{
            Icon = y.Image,
            IconPadding = y.IconPadding,
            LayoutOrder = 3,
            Ratio = 1,
            Size = UDim2.new(0, 0),
            Callback = function()
                q:SetVisible(false)
            end,
        },
        TitleLabel = z:Label{
            ColorTag = 'Title',
            LayoutOrder = 2,
            Size = UDim2.new(1, 0),
            Active = false,
            Fill = true,
            ClipsDescendants = true,
            AutomaticSize = Enum.AutomaticSize.XY,
        },
    })
    q:TagElements{
        [q.TitleLabel] = 'WindowTitle',
    }
end
function p.Close(q)
    local w = q.CloseCallback

    if w then
        local x = w(q)

        if x == false then
            return
        end
    end

    q:Remove()

    q.IsClosed = true
end
function p.SetVisible(q, w: boolean): WindowFlags
    local x = q.WindowFrame
    local y = q.NoFocusOnAppearing

    q.Visible = w
    x.Visible = w

    if w and not y then
        aa:SetFocusedWindow(q)
    end

    return q
end
function p.ToggleVisibility(q, w: boolean)
    local x = q.Visible

    q:SetVisible(not x)
end
function p.GetWindowSize(q): Vector2
    return q.WindowFrame.AbsoluteSize
end
function p.GetTitleBarSizeY(q): number
    local w = q.TitleBar

    return w.Visible and w.AbsoluteSize.Y or 0
end
function p.SetTitle(q, w: string?): WindowFlags
    q.TitleLabel.Text = tostring(w)

    return q
end
function p.SetPosition(q, w): WindowFlags
    q.WindowFrame.Position = w

    return q
end
function p.SetSize(q, w: (Vector2 | UDim2), x: boolean): WindowFlags
    local y = q.WindowFrame

    if typeof(w) == 'Vector2' then
        w = UDim2.fromOffset(w.X, w.Y)
    end

    y.Size = w
    q.Size = w

    return q
end
function p.SetCanvasInteractable(q, w: boolean)
    local x = q.Body

    x.Interactable = w
end
function p.Center(q): WindowFlags
    local w = q:GetWindowSize() / 2
    local x = UDim2.new(0.5, -w.X, 0.5, -w.Y)

    q:SetPosition(x)

    return q
end
function p.LoadStylesIntoElement(q, w)
    local x = w.Flags
    local y = w.Object
    local z = w.Canvas
    local A = {
        FrameRounding = function()
            if x.CornerRadius then
                return
            end
            if not z then
                return
            end

            local A = y:FindFirstChild('FrameRounding', true)

            if not A then
                return
            end

            z:TagElements{
                [A] = 'FrameRounding',
            }
        end,
    }

    for B, D in A do
        local E = q:GetThemeKey(B)

        if E == nil then
            continue
        end

        task.spawn(D, E)
    end
end
function p.SetTheme(q, w: string): WindowFlags
    local x = aa.ThemeConfigs
    local y = q.TagsList
    local z = q.WindowState

    w = w or q.Theme

    assert(x[w], `{w} is not a valid theme!`)

    q.Theme = w

    aa:MultiUpdateColors{
        Animate = false,
        Theme = w,
        Objects = y,
    }
    q:SetFocusedColors(z)

    return q
end
function p.SetFocusedColors(q, w: string)
    local x = q.WindowFrame
    local y = q.TitleBar
    local z = q.Theme
    local A = q.TitleLabel
    local B = q:GetThemeKey'AnimationTweenInfo'
    local D = x:FindFirstChildOfClass'UIStroke'
    local E = {
        Focused = {
            [D] = 'BorderActive',
            [y] = 'TitleBarBgActive',
            [A] = {
                TextColor3 = 'TitleActive',
            },
        },
        UnFocused = {
            [D] = 'Border',
            [y] = 'TitleBarBg',
            [A] = {
                TextColor3 = 'Title',
            },
        },
        Collapsed = {
            [D] = 'Border',
            [y] = 'TitleBarBgCollapsed',
            [A] = {
                TextColor3 = 'Title',
            },
        },
    }

    aa:MultiUpdateColors{
        Tweeninfo = B,
        Animate = true,
        Objects = E[w],
        Theme = z,
    }
end
function p.SetFocused(q, w: boolean?)
    w = w == nil and true or w

    local x = q.Collapsed
    local y = q.WindowState

    if w then
        aa:SetFocusedWindow(q)
    end

    local z = x and 'Collapsed' or w and 'Focused' or 'UnFocused'

    if z == y then
        return
    end

    q.Focused = w
    q.WindowState = z

    q:SetFocusedColors(z)
end
function p.GetThemeKey(q, w: string)
    return aa:GetThemeKey(q.Theme, w)
end
function p.SetCollapsible(q, w: boolean): WindowFlags
    q.Collapsible = w

    return q
end
function p.ToggleCollapsed(q, w: boolean?): WindowFlags
    local x = q.Collapsed
    local y = q.Collapsible

    if not w and not y then
        return q
    end

    q:SetCollapsed(not x)

    return q
end
function p.SetCollapsed(q, w: boolean, x: false): WindowFlags
    local y = q.WindowFrame
    local z = q.Body
    local A = q.Toggle
    local B = q.ResizeGrab
    local D = q.Size
    local E = q.AutoSize
    local F = q:GetThemeKey'AnimationTweenInfo'
    local G = q:GetWindowSize()
    local H = q:GetTitleBarSizeY()
    local I = A.Icon
    local J = UDim2.fromOffset(G.X, H)

    q.Collapsed = w

    q:SetCollapsible(false)
    q:SetFocused(not w)
    ae:HeaderCollapse{
        Tweeninfo = F,
        NoAnimation = x,
        Collapsed = w,
        Toggle = I,
        Resize = y,
        NoAutomaticSize = not E,
        Hide = z,
        ClosedSize = J,
        OpenSize = D,
        Completed = function()
            q:SetCollapsible(true)
        end,
    }
    q:Tween{
        Object = B,
        NoAnimation = x,
        EndProperties = {
            TextTransparency = w and 1 or 0.6,
            Interactable = not w,
        },
    }

    return q
end
function p.UpdateConfig(q, w)
    local x = {
        NoTitleBar = function(x)
            local y = q.TitleBar

            y.Visible = not x
        end,
        NoClose = function(x)
            local y = q.CloseButton

            y.Visible = not x
        end,
        NoCollapse = function(x)
            local y = q.Toggle

            y.Visible = not x
        end,
        NoTabsBar = function(x)
            local y = q.WindowTabSelector

            if not y then
                return
            end

            local z = y.TabsBar

            z.Visible = not x
        end,
        NoScrollBar = function(x)
            local y = x and 0 or 9
            local z = q.NoScroll
            local A = q.WindowTabSelector
            local B = q.ContentCanvas

            if A then
                A.Body.ScrollBarThickness = y
            end
            if not z then
                B.ScrollBarThickness = y
            end
        end,
        NoScrolling = function(x)
            local y = q.NoScroll
            local z = q.WindowTabSelector
            local A = q.ContentCanvas

            if z then
                z.Body.ScrollingEnabled = not x
            end
            if not y then
                A.ScrollingEnabled = not x
            end
        end,
        NoMove = function(x)
            local y = q.DragConnection

            y:SetEnabled(not x)
        end,
        NoResize = function(x)
            local y = q.ResizeConnection

            y:SetEnabled(not x)
        end,
        NoBackground = function(x)
            local y = q:GetThemeKey'WindowBgTransparency'
            local z = q.CanvasFrame

            z.BackgroundTransparency = x and 1 or y
        end,
    }

    Merge(q, w)

    for y, z in w do
        local A = x[y]

        if A then
            A(z)
        end
    end

    return q
end
function p.Remove(q)
    local w = q.WindowFrame
    local x = q.WindowClass
    local y = aa.Windows
    local z = table.find(y, x)

    if z then
        table.remove(y, z)
    end

    w:Destroy()
end
function p.MenuBar(q, w, ...)
    local x = q.ContentCanvas
    local y = q.ContentFrame

    w = w or {}

    Merge(w, {
        Parent = y,
        Layout = -1,
    })

    return x:MenuBar(w, ...)
end

export type WindowFlags = {AutoSize: string?, CloseCallback: (WindowFlags) -> boolean?, IsClosed: boolean?, Collapsed: boolean?, IsDragging: boolean?, MinSize: Vector2?, Theme: any?, Title: string?, NoTabs: boolean?, NoMove: boolean?, NoResize: boolean?, NoTitleBar: boolean?, NoClose: boolean?, NoCollapse: boolean?, NoScrollBar: boolean?, NoSelectEffect: boolean?, NoFocusOnAppearing: boolean?, NoDefaultTitleBarButtons: boolean?, NoWindowRegistor: boolean?, OpenOnDoubleClick: boolean?, NoScroll: boolean?, AutoSelectNewTabs: boolean?, MinimumSize: Vector2?, SetTheme: (WindowFlags, ThemeName:string) -> WindowFlags, SetTitle: (WindowFlags, Title:string) -> WindowFlags, UpdateConfig: (WindowFlags, Config:table) -> WindowFlags, SetCollapsed: (WindowFlags, Collapsed:boolean, NoAnimation:boolean?) -> WindowFlags, SetCollapsible: (WindowFlags, Collapsible:boolean) -> WindowFlags, SetFocused: (WindowFlags, Focused:boolean) -> WindowFlags, Center: (WindowFlags) -> WindowFlags, SetVisible: (WindowFlags, Visible:boolean) -> WindowFlags, TagElements: (WindowFlags, Objects:{[GuiObject]: string}) -> nil, Close: (WindowFlags) -> nil, Parent: Instance, AutomaticSize: string?}

aa:DefineElement('Window', {
    Export = true,
    Base = {
        Theme = 'DarkTheme',
        NoSelect = false,
        NoTabs = true,
        NoScroll = false,
        Collapsed = false,
        Visible = true,
        AutoSize = false,
        MinimumSize = Vector2.new(160, 90),
        OpenOnDoubleClick = true,
        NoAutoTheme = true,
        NoWindowRegistor = false,
        NoBringToFrontOnFocus = false,
        IsDragging = false,
    },
    Create = function(q, w: WindowFlags)
        aa:CheckImportState()

        local x = aa.Windows
        local y = aa.Container.Windows

        aa:CheckConfig(w, {
            Parent = y,
            Title = aa.DefaultTitle,
        })

        local z = w.NoDefaultTitleBarButtons
        local A = w.Collapsed
        local B = w.MinimumSize
        local D = w.Title
        local E = w.NoTabs
        local F = w.NoScroll
        local G = w.Theme
        local H = w.AutomaticSize
        local I = w.NoWindowRegistor
        local J = w.AutoSelectNewTabs
        local K = w.Parent ~= y
        local L = {
            Scroll = not F,
            Fill = not H and true or nil,
            UiPadding = UDim.new(0, E and 8 or 0),
            AutoSelectNewTabs = J,
        }

        if H then
            Merge(L, {
                AutomaticSize = H,
                Size = UDim2.new(1, 0),
            })
        end

        local M = aa:InsertPrefab('Window', w)
        local N = M.Content
        local O = N.TitleBar
        local P = ad:NewClass(p)
        local Q = aa:MakeCanvas{
            Element = N,
            WindowClass = P,
            Class = P,
        }
        local R, S, T
        local U, V = Q:Canvas(Copy(L, {
            Parent = N,
            CornerRadius = UDim.new(0, 0),
        }))
        local W = aa:MakeResizable{
            MinimumSize = B,
            Resize = M,
            OnUpdate = function(W)
                P:SetSize(W, true)
            end,
        }

        Merge(P, w)
        Merge(P, {
            WindowFrame = M,
            ContentFrame = N,
            CanvasFrame = V,
            ResizeGrab = W.Grab,
            TitleBar = O,
            Elements = m,
            TagsList = {},
            _SelectDisabled = K,
            ResizeConnection = W,
            HoverConnection = aa:DetectHover(N),
            DragConnection = aa:MakeDraggable{
                Grab = N,
                Move = M,
                SetPosition = function(X, Y: UDim2)
                    local Z = R:GetThemeKey'AnimationTweenInfo'

                    ae:Tween{
                        Tweeninfo = Z,
                        Object = X.Move,
                        EndProperties = {Position = Y},
                    }
                end,
                OnDragStateChange = function(X: boolean)
                    P.IsDragging = X
                    V.Interactable = not X

                    if X then
                        aa:SetFocusedWindow(T)
                    end

                    aa:SetWindowFocusesEnabled(not X)
                end,
            },
        })

        if E then
            R, S = U, V
        else
            R, S = U:TabSelector(L)
            P.WindowTabSelector = R
        end

        T = aa:MergeMetatables(P, R)

        Merge(P, {
            ContentCanvas = R,
            WindowClass = T,
            Body = S,
        })
        aa:ConnectMouseEvent(N, {
            DoubleClick = true,
            OnlyMouseHovering = O,
            Callback = function(...)
                if not P.OpenOnDoubleClick then
                    return
                end
                if P.NoCollapse then
                    return
                end

                P:ToggleCollapsed()
            end,
        })

        if not z then
            P:AddDefaultTitleButtons()
        end

        P:SetTitle(D)
        P:SetCollapsed(A, true)
        P:SetTheme(G)
        P:UpdateConfig(w)
        P:SetFocused()

        if not I then
            table.insert(x, T)
        end

        local X = W.Grab

        aa:SetAnimation(X, 'TextButtons')
        aa:SetFocusedWindow(T)
        T:TagElements{
            [X] = 'ResizeGrab',
            [O] = 'TitleBar',
            [V] = 'Window',
        }

        return T, M
    end,
})

export type TabsWindowFlags = {AutoSelectNewTabs: boolean?}&WindowFlags

aa:DefineElement('TabsWindow', {
    Export = true,
    Base = {
        NoTabs = false,
        AutoSelectNewTabs = true,
    },
    Create = function(q, w: TabsWindowFlags)
        return q:Window(w)
    end,
})

export type PopupCanvas = {Scroll: boolean?, AutoClose: boolean?, RelativeTo: GuiObject, MaxSizeY: number?, MinSizeX: number?, MaxSizeX: number?, Visible: boolean?, NoAnimation: boolean?, Parent: Instance, UpdateScale: (PopupCanvas) -> nil, UpdatePosition: (PopupCanvas) -> nil, ClosePopup: (PopupCanvas) -> nil, FetchScales: (PopupCanvas) -> nil, IsMouseHovering: (PopupCanvas) -> boolean, OnFocusLost: (PopupCanvas) -> nil, UpdateScales: (PopupCanvas, Visible:boolean, NoAnimation:boolean, Wait:boolean?) -> nil, GetScale: (PopupCanvas, Visible:boolean) -> UDim2, SetPopupVisible: (PopupCanvas, Visible:boolean) -> nil}

aa:DefineElement('PopupCanvas', {
    Base = {
        AutoClose = false,
        Scroll = false,
        Visible = true,
        Spacing = UDim.new(0, 1),
        AutomaticSize = Enum.AutomaticSize.XY,
        MaxSizeY = 150,
        MinSizeX = 100,
        MaxSizeX = math.huge,
        OnClosed = l,
    },
    Create = function(q, w: PopupCanvas)
        local x = w.RelativeTo
        local y = w.MaxSizeY
        local z = w.MinSizeX
        local A = w.MaxSizeX
        local B = w.Visible
        local D = w.AutoClose
        local E = w.NoAnimation

        w.Parent = aa.Container.Overlays

        local F, G = q:OverlayScroll(w)
        local H = G.UIStroke
        local I = H.Thickness
        local J = G.Parent.AbsolutePosition
        local K, L, M, N
        local O = aa:DetectHover(G, {
            MouseOnly = true,
            OnInput = function(O, P)
                if O then
                    return
                end
                if not G.Visible then
                    return
                end

                w:OnFocusLost()
            end,
        })

        function w.FetchScales(P)
            local Q = F:GetCanvasSize()

            K = x.AbsolutePosition
            L = x.AbsoluteSize
            M = math.clamp(Q.Y, L.Y, y)
            N = math.clamp(L.X, z, A)
        end
        function w.UpdatePosition(P)
            G.Position = UDim2.fromOffset(K.X - J.X + I, K.Y - J.Y + L.Y)
        end
        function w.GetScale(P, Q: boolean): UDim2
            local R = UDim2.fromOffset(N, M)
            local S = UDim2.fromOffset(N, 0)

            return Q and R or S
        end
        function w.IsMouseHovering(P): boolean
            return O.Hovering
        end
        function w.OnFocusLost(P)
            local Q = P.OnClosed

            P:SetPopupVisible(false)
            Q(P)

            if D then
                P:ClosePopup()
            end
        end
        function w.ClosePopup(P, Q: boolean?)
            P:SetPopupVisible(false, E, Q)
            O:Disconnect()
            G:Remove()
        end
        function w.SetPopupVisible(P, Q: boolean, R: boolean?)
            if G.Visible == Q then
                return
            end

            x.Interactable = not Q

            P:UpdateScales(Q, E, R)

            P.Visible = Q
        end
        function w.UpdateScales(P, Q: boolean, R: boolean, S: boolean?)
            local T = F:GetThemeKey'AnimationTweenInfo'

            Q = Q == nil and G.Visible or Q

            w:FetchScales()
            w:UpdatePosition()

            local U = ae:Tween{
                Tweeninfo = T,
                Object = G,
                NoAnimation = R,
                EndProperties = {
                    Size = w:GetScale(Q),
                    Visible = Q,
                },
            }

            if U and S then
                U.Completed:Wait()
            end
        end

        w:UpdateScales(false, true)
        w:SetPopupVisible(B)
        F.OnChildChange:Connect(w.UpdateScales)

        return F, G
    end,
})

export type PopupModal = {ClosePopup: (PopupModal) -> nil, NoAnimation: boolean?, Parent: Instance}&WindowFlags

aa:DefineElement('PopupModal', {
    Export = true,
    Base = {
        NoAnimation = false,
        NoCollapse = true,
        NoClose = true,
        NoResize = true,
        NoSelect = true,
        NoAutoFlags = true,
        NoWindowRegistor = true,
        NoScroll = true,
    },
    Create = function(q, w: PopupModal)
        local x = q.WindowClass
        local y = w.NoAnimation
        local z

        w.Parent = aa.Container.Overlays

        if x then
            z = x:GetThemeKey'ModalWindowDimTweenInfo'
            w.Theme = x.Theme
        end

        local A = aa:InsertPrefab('ModalEffect', w)
        local B = q:Window(Copy(w, {
            NoAutoFlags = false,
            Parent = A,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(372, 38),
            AutomaticSize = Enum.AutomaticSize.Y,
        }))

        function w.ClosePopup(D)
            ae:Tween{
                Object = A,
                Tweeninfo = z,
                NoAnimation = y,
                EndProperties = {BackgroundTransparency = 1},
                Completed = function()
                    A:Destroy()
                end,
            }
            B:Close()
        end

        ae:Tween{
            Object = A,
            Tweeninfo = z,
            NoAnimation = y,
            StartProperties = {BackgroundTransparency = 1},
            EndProperties = {BackgroundTransparency = 0.8},
        }
        q:TagElements{
            [A] = 'ModalWindowDim',
        }

        local D = aa:MergeMetatables(w, B)

        return D, A
    end,
})
GenerateMultiInput('InputInt2', 'InputInt', 2, {NoButtons = true})
GenerateMultiInput('InputInt3', 'InputInt', 3, {NoButtons = true})
GenerateMultiInput('InputInt4', 'InputInt', 4, {NoButtons = true})
GenerateMultiInput('SliderInt2', 'SliderInt', 2)
GenerateMultiInput('SliderInt3', 'SliderInt', 3)
GenerateMultiInput('SliderInt4', 'SliderInt', 4)
GenerateMultiInput('SliderFloat2', 'SliderFloat', 2)
GenerateMultiInput('SliderFloat3', 'SliderFloat', 3)
GenerateMultiInput('SliderFloat4', 'SliderFloat', 4)
GenerateMultiInput('DragInt2', 'DragInt', 2)
GenerateMultiInput('DragInt3', 'DragInt', 3)
GenerateMultiInput('DragInt4', 'DragInt', 4)
GenerateMultiInput('DragFloat2', 'DragFloat', 2)
GenerateMultiInput('DragFloat3', 'DragFloat', 3)
GenerateMultiInput('DragFloat4', 'DragFloat', 4)
GenerateColor3Input('InputColor3', 'InputInt3')
GenerateColor3Input('SliderColor3', 'SliderInt3')
GenerateColor3Input('DragColor3', 'DragInt3')
GenerateCFrameInput('InputCFrame', 'InputInt3')
GenerateCFrameInput('SliderCFrame', 'SliderInt3')
GenerateCFrameInput('DragCFrame', 'DragInt3')

return aa
