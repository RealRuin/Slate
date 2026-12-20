local library = {}
function library:CreateWindow(options)
    local hui = gethui()
    if type(options) ~= "table" then
        error("Table expected, got " .. type(options),2)
    end
    if type(options.Name) ~= "string" then
        error("String expected, got " .. type(options.Name))
    end
    if hui and hui:FindFirstChild("SlateUI") then
        error("Window found, you can only have one window open at a time",2)
    end
    local folder = Instance.new("Folder")
    folder.Name = "SlateUI"
    folder.Parent = hui
    local s = Instance.new("ScreenGui")
    s.ResetOnSpawn = false
    s.Parent = folder
    local window = Instance.new("Frame")
    window.Name = "Main"
    window.Size = UDim2.new(0,600,0,20)
    window.Position = UDim2.new(0.5,-300,0.5,-200)
    window.BackgroundColor3 = Color3.fromRGB(60,60,60)
    window.Active = true
    window.Selectable = true
    window.Draggable = true
    window.BorderSizePixel = 0
    window.Parent = s
    local _,ver = identifyexecutor()
    local title = Instance.new("TextLabel")
    title.Name = "Title"
    title.Size = UDim2.new(0,520,0,20)
    title.Position = UDim2.new(0,40,0,0)
    title.Text = options.Name .. " " .. ver
    title.TextSize = 12
    title.TextColor3 = Color3.new(1,1,1)
    title.Font = Enum.Font.Code
    title.BackgroundTransparency = 1
    title.BorderSizePixel = 0
    title.Parent = window
    local exit = Instance.new("TextButton")
    exit.Name = "Exit"
    exit.Size = UDim2.new(0,20,0,20)
    exit.Position = UDim2.new(0,580,0,0)
    exit.BorderSizePixel = 0
    exit.BackgroundTransparency = 1
    exit.Text = "X"
    exit.Font = Enum.Font.Code
    exit.TextColor3 = Color3.new(1,1,1)
    exit.TextSize = 12
    exit.Activated:Connect(function()
        folder:Destroy()
    end)
    exit.AutoButtonColor = false
    exit.Parent = window
    local main = Instance.new("Frame")
    main.Name = "Main"
    main.Size = UDim2.new(0,600,0,270)
    main.Position = UDim2.new(0,0,0,20)
    main.BackgroundColor3 = Color3.fromRGB(50,50,50)
    main.BorderSizePixel = 0
    main.Parent = window
    local container = Instance.new("Frame")
    container.Name = "Container"
    container.Size = UDim2.new(0,470,0,250)
    container.Position = UDim2.new(0,10,0,10)
    container.BackgroundColor3 = Color3.fromRGB(30,30,30)
    container.BorderSizePixel = 0
    container.Parent = main
    local tabs = Instance.new("ScrollingFrame")
    tabs.Name = "TabButtonContainer"
    tabs.Size = UDim2.new(0,100,0,250)
    tabs.Position = UDim2.new(0,490,0,10)
    tabs.BackgroundColor3 = Color3.fromRGB(30,30,30)
    tabs.BorderSizePixel = 0
    tabs.ScrollBarThickness = 0
    tabs.CanvasSize = UDim2.new(0,0,0,0)
    tabs.Parent = main
    local windowstuff = {}
    function windowstuff:CreateTab(options)
        if type(options) ~= "table" then
            error("Table expected, got " .. type(options),2)
        end
        if type(options.Name) ~= "string" then
            error("String expected, got " .. type(options.Name),2)
        end
        local tabpos = 0
        for _, r in pairs(tabs:GetChildren()) do
            tabpos += 25
        end
        tabs.CanvasSize = tabs.CanvasSize + UDim2.new(0,0,0,25)
        local tabbutton = Instance.new("TextButton")
        tabbutton.Name = options.Name
        tabbutton.Size = UDim2.new(0,100,0,25)
        tabbutton.Position = UDim2.new(0,0,0,tabpos)
        tabbutton.BackgroundColor3 = Color3.fromRGB(30,30,30)
        tabbutton.BorderSizePixel = 0
        tabbutton.Text = options.Name
        tabbutton.TextSize = 12
        tabbutton.Font = Enum.Font.Code
        tabbutton.TextColor3 = Color3.new(1,1,1)
        tabbutton.AutoButtonColor = false
        tabbutton.Parent = tabs
        local tab = Instance.new("ScrollingFrame")
        tab.Name = options.Name
        tab.Size = UDim2.new(1,0,1,0)
        tab.BackgroundTransparency = 1
        tab.CanvasSize = UDim2.new(0,0,0,5)
        tab.ScrollBarThickness = 0
        tab.BorderSizePixel = 0
        tab.Visible = false
        tab.Parent = container
        tabbutton.Activated:Connect(function()
            for _, r in pairs(container:GetChildren()) do
                r.Visible = false
            end
            for _, r in pairs(tabs:GetChildren()) do
                r.BackgroundColor3 = Color3.fromRGB(30,30,30)
            end
            tabbutton.BackgroundColor3 = Color3.fromRGB(40,40,40)
            tab.Visible = true
        end)
        local tabstuff = {}
        function tabstuff:CreateLabel(options)
            if type(options) ~= "table" then
                error("Table expected, got " .. type(options),2)
            end
            if type(options.Text) ~= "string" then
                error("String expected, got " .. type(options.Text),2)
            end
            local label = Instance.new("TextLabel")
            label.Size = UDim2.new(0,460,0,24)
            local labelpos = 0
            for _, r in pairs(tab:GetChildren()) do
                labelpos += 29
            end
            tabpos += 5
            label.Position = UDim2.new(0,5,0,labelpos + 5)
            tab.CanvasSize = tab.CanvasSize + UDim2.new(0,0,0,29)
            label.BackgroundColor3 = Color3.fromRGB(40,40,40)
            label.BorderSizePixel = 0
            label.Text = " " .. options.Text
            label.TextXAlignment = Enum.TextXAlignment.Left
            label.Font = Enum.Font.Code
            label.TextSize = 10
            label.TextColor3 = Color3.new(1,1,1)
            label.Parent = tab
        end
        function tabstuff:CreateButton(options)
            if type(options) ~= "table" then
                error("Table expected, got " .. type(options),2)
            end
            if type(options.Name) ~= "string" then
                error("String expected, got " .. type(options.Name),2)
            end
            if type(options.Callback) ~= "function" then
                error("Function expected, got " .. type(options.Callback),2)
            end
            local btnText = Instance.new("TextLabel")
            btnText.Size = UDim2.new(0,400,0,24)
            local btnpos = 0
            for _, r in pairs(tab:GetChildren()) do
                btnpos += 29
            end
            btnText.Position = UDim2.new(0,5,0,btnpos + 5)
            tab.CanvasSize = tab.CanvasSize + UDim2.new(0,0,0,29)
            btnText.BackgroundColor3 = Color3.fromRGB(40,40,40)
            btnText.BorderSizePixel = 0
            btnText.Text = " " .. options.Name
            btnText.TextXAlignment = Enum.TextXAlignment.Left
            btnText.Font = Enum.Font.Code
            btnText.TextColor3 = Color3.new(1,1,1)
            btnText.TextSize = 10
            btnText.Parent = tab
            local codebtn = Instance.new("TextButton")
            codebtn.Size = UDim2.new(0,50,0,24)
            codebtn.Position = UDim2.new(0,405,0,btnpos + 5)
            codebtn.BackgroundColor3 = Color3.fromRGB(40,40,40)
            codebtn.BorderSizePixel = 0
            codebtn.AutoButtonColor = false
            codebtn.Text = "Run"
            codebtn.TextColor3 = Color3.new(1,1,1)
            codebtn.Font = Enum.Font.Code
            codebtn.TextSize = 10
            codebtn.Activated:Connect(function()
                options.Callback()
            end)
            codebtn.Parent = tab
        end
        return tabstuff
    end
    return windowstuff
end
return library
