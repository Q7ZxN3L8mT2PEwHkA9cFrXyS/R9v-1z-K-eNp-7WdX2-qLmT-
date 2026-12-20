local DictionaryURLs5 = {
    [129866685202296] = "https://raw.githubusercontent.com/NullLuaUndefinedUser/dict/refs/heads/main/dictionary.txt",
    [107232715689665] = "https://raw.githubusercontent.com/NullLuaUndefinedUser/dict/refs/heads/main/dictionary2.txt",
    [95898962477575] = "https://raw.githubusercontent.com/NullLuaUndefinedUser/dict/refs/heads/main/dictionary2.txt"
}

local Words5 = {}
local WordSet5 = {}
local WordDictionary5 = {}
local WordLastLetterDictionary5 = {}
local Loaded5 = false
local EnteredWords5 = {}

local Orange5 = Color3.fromRGB(220, 45, 55)
local Purple5 = Color3.fromRGB(20, 85, 55)
local Dark5 = Color3.fromRGB(12, 35, 27)
local LightPurple5 = Color3.fromRGB(190, 155, 65)
local White5 = Color3.fromRGB(255, 245, 220)

local ChristmasRed5 = Color3.fromRGB(220, 45, 55)
local ChristmasGreen5 = Color3.fromRGB(20, 85, 55)
local ChristmasGold5 = Color3.fromRGB(230, 190, 75)
local ChristmasCream5 = Color3.fromRGB(255, 245, 220)

local LoadError5 = nil
local LoadSuccessStart5 = nil

local function LoadWords5()
    if Loaded5 then return end

    local url5 = DictionaryURLs5[game.PlaceId]

    if not url5 then
        LoadError5 = "Unsupported Place ID: " .. tostring(game.PlaceId)
        return
    end

    local success, err = pcall(function()
        local response = request({
            Url = url5,
            Method = "GET"
        })

        if not response or not response.Success or not response.Body then
            error("Unable to download word list")
        end

        for word in response.Body:gmatch("[^\r\n]+") do
            local w = word:lower():match("^%s*(.-)%s*$")

            if w ~= "" and not WordSet5[w] then
                WordSet5[w] = true
                table.insert(Words5, w)

                local first = w:sub(1, 1)
                local last = w:sub(-1)

                if not WordDictionary5[first] then
                    WordDictionary5[first] = {}
                end

                if not WordLastLetterDictionary5[last] then
                    WordLastLetterDictionary5[last] = {}
                end

                table.insert(WordDictionary5[first], w)
                table.insert(WordLastLetterDictionary5[last], w)
            end
        end

        table.sort(Words5)

        for _, words in pairs(WordDictionary5) do
            table.sort(words)
        end

        Loaded5 = true
    end)

    if not success then
        LoadError5 = tostring(err)
    end
end

task.spawn(LoadWords5)

local function Shuffle5(t)
    for i = #t, 2, -1 do
        local j = math.random(i)
        t[i], t[j] = t[j], t[i]
    end
end

local Players5 = game:GetService("Players")
local UIS5 = game:GetService("UserInputService")
local Player5 = Players5.LocalPlayer
local PlayerGui5 = Player5:WaitForChild("PlayerGui")

local TweenService5 = game:GetService("TweenService")

local function notify(message)
    pcall(function()
        local old = PlayerGui5:FindFirstChild("WordFinderNotification5")
        if old then
            old:Destroy()
        end

        local camera = workspace.CurrentCamera
        local viewportSize = camera and camera.ViewportSize or Vector2.new(400, 600)
        local frameWidth = math.max(0, math.min(300, viewportSize.X - 32))
        local bottomOffset = 110

        local Screen = Instance.new("ScreenGui")
        Screen.Name = "WordFinderNotification5"
        Screen.ResetOnSpawn = false
        Screen.IgnoreGuiInset = true
        Screen.DisplayOrder = 100
        Screen.Parent = PlayerGui5

        local Frame = Instance.new("Frame")
        Frame.AnchorPoint = Vector2.new(0.5, 1)
        Frame.Size = UDim2.new(0, frameWidth, 0, 95)
        Frame.Position = UDim2.new(0.5, 0, 1, 20)
        Frame.BackgroundColor3 = Dark5
        Frame.BackgroundTransparency = 0.15
        Frame.BorderSizePixel = 0
        Frame.Parent = Screen

        Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 8)

        local Stroke = Instance.new("UIStroke")
        Stroke.Color = ChristmasGold5
        Stroke.Thickness = 2
        Stroke.Transparency = 1
        Stroke.Parent = Frame

        local Scale = Instance.new("UIScale")
        Scale.Scale = 0.8
        Scale.Parent = Frame

        local Title = Instance.new("TextLabel")
        Title.Size = UDim2.new(1, -20, 0, 27)
        Title.Position = UDim2.new(0, 10, 0, 5)
        Title.BackgroundTransparency = 1
        Title.Text = "Word Finder V3"
        Title.TextColor3 = ChristmasRed5
        Title.Font = Enum.Font.GothamBold
        Title.TextSize = 17
        Title.TextTransparency = 1
        Title.TextXAlignment = Enum.TextXAlignment.Left
        Title.Parent = Frame

        local Message = Instance.new("TextLabel")
        Message.Size = UDim2.new(1, -20, 0, 22)
        Message.Position = UDim2.new(0, 10, 0, 34)
        Message.BackgroundTransparency = 1
        Message.Text = message
        Message.TextColor3 = ChristmasCream5
        Message.Font = Enum.Font.GothamBold
        Message.TextSize = 14
        Message.TextTransparency = 1
        Message.TextXAlignment = Enum.TextXAlignment.Left
        Message.Parent = Frame

        local Credits = Instance.new("TextLabel")
        Credits.Size = UDim2.new(0, 65, 0, 22)
        Credits.Position = UDim2.new(0, 10, 0, 59)
        Credits.BackgroundTransparency = 1
        Credits.Text = "Credits:"
        Credits.TextColor3 = ChristmasGold5
        Credits.Font = Enum.Font.GothamBold
        Credits.TextSize = 12
        Credits.TextTransparency = 1
        Credits.TextXAlignment = Enum.TextXAlignment.Left
        Credits.Parent = Frame

        local Glitched = Instance.new("TextLabel")
        Glitched.Size = UDim2.new(1, -85, 0, 22)
        Glitched.Position = UDim2.new(0, 70, 0, 59)
        Glitched.BackgroundTransparency = 1
        Glitched.Text = "????????"
        Glitched.TextColor3 = ChristmasGreen5
        Glitched.Font = Enum.Font.GothamBold
        Glitched.TextSize = 12
        Glitched.TextTransparency = 1
        Glitched.TextXAlignment = Enum.TextXAlignment.Left
        Glitched.Parent = Frame

        local glitchCharacters = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789!@#$%^&*"
        local originalCredits = "????????"

        local function glitchText()
            local result = ""

            for i = 1, #originalCredits do
                local randomIndex = math.random(1, #glitchCharacters)
                result = result .. glitchCharacters:sub(randomIndex, randomIndex)
            end

            return result
        end

        local targetPosition = UDim2.new(0.5, 0, 1, -bottomOffset)

        local ShowTween = TweenService5:Create(
            Frame,
            TweenInfo.new(0.55, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
            {Position = targetPosition}
        )

        local ScaleTween = TweenService5:Create(
            Scale,
            TweenInfo.new(0.55, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
            {Scale = 1}
        )

        local StrokeTween = TweenService5:Create(
            Stroke,
            TweenInfo.new(0.35),
            {Transparency = 0}
        )

        ShowTween:Play()
        ScaleTween:Play()
        StrokeTween:Play()

        ShowTween.Completed:Wait()

        if not Screen.Parent then return end

        task.wait(0.12)

        local TextTweenInfo = TweenInfo.new(0.35, Enum.EasingStyle.Quad)

        TweenService5:Create(Title, TextTweenInfo, {
            TextTransparency = 0
        }):Play()

        TweenService5:Create(Message, TextTweenInfo, {
            TextTransparency = 0
        }):Play()

        TweenService5:Create(Credits, TextTweenInfo, {
            TextTransparency = 0
        }):Play()

        TweenService5:Create(Glitched, TextTweenInfo, {
            TextTransparency = 0
        }):Play()

        task.spawn(function()
            while Screen.Parent do
                Glitched.Text = glitchText()
                task.wait(0.06)
            end
        end)

        task.wait(10)

        if Screen.Parent then
            local HideTween = TweenService5:Create(
                Frame,
                TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.In),
                {
                    Position = UDim2.new(0.5, 0, 1, 20),
                    BackgroundTransparency = 1
                }
            )

            local HideScale = TweenService5:Create(
                Scale,
                TweenInfo.new(0.4),
                {Scale = 0.85}
            )

            HideTween:Play()
            HideScale:Play()
            HideTween.Completed:Wait()

            Screen:Destroy()
        end
    end)
end

task.spawn(function()
    while not Loaded5 and not LoadError5 do
        task.wait(0.1)
    end

    if Loaded5 then
        notify("Dictionary Updated (V16)")
    end
end)

local function GetMatchFrame5()
    local inGame = PlayerGui5:FindFirstChild("InGame")

    if not inGame or not inGame:IsA("ScreenGui") or not inGame.Enabled then
        return nil
    end

    local frame = inGame:FindFirstChild("Frame")

    if not frame or not frame.Visible then
        return nil
    end

    return frame
end

local function GetCurrentTurnPlayer5()
    local frame = GetMatchFrame5()
    local typeLabel = frame and frame:FindFirstChild("Type")

    if not typeLabel or not typeLabel:IsA("TextLabel") then
        return nil
    end

    local text = typeLabel.Text:gsub("<[^>]->", ""):lower()

    for _, candidate in ipairs(Players5:GetPlayers()) do
        local name = candidate.Name:lower()

        if text:find(name, 1, true) then
            return candidate.Name
        end
    end

    for _, candidate in ipairs(Players5:GetPlayers()) do
        local name = candidate.DisplayName:lower()

        if name ~= "" and text:find(name, 1, true) then
            return candidate.Name
        end
    end

    if text:match("your%s+turn") or text:match("you%s+are%s+typing") then
        return Player5.Name
    end

    return nil
end

local Gui5 = Instance.new("ScreenGui")
Gui5.Name = "WordSuggestorV3"
Gui5.ResetOnSpawn = false
Gui5.Parent = PlayerGui5

local Main5 = Instance.new("Frame")
Main5.Size = UDim2.new(0, 250, 0, 393)
Main5.Position = UDim2.new(0.5, -125, 0, 100)
Main5.BackgroundColor3 = Dark5
Main5.BorderSizePixel = 0
Main5.Active = true
Main5.Parent = Gui5

Instance.new("UICorner", Main5).CornerRadius = UDim.new(0, 10)

local MainStroke5 = Instance.new("UIStroke")
MainStroke5.Thickness = 2
MainStroke5.Color = Orange5
MainStroke5.Parent = Main5

local Content5 = Instance.new("Frame")
Content5.Size = UDim2.new(1, 0, 1, 0)
Content5.BackgroundTransparency = 1
Content5.Parent = Main5

local Title5 = Instance.new("TextLabel")
Title5.Size = UDim2.new(1, -100, 0, 25)
Title5.Position = UDim2.new(0, 10, 0, 5)
Title5.BackgroundTransparency = 1
Title5.Text = "🎄 Word Finder V3"
Title5.TextColor3 = Orange5
Title5.Font = Enum.Font.GothamBold
Title5.TextSize = 14
Title5.TextXAlignment = Enum.TextXAlignment.Left
Title5.Parent = Main5

local function MakeButton5(parent, text, size, pos)
    local button = Instance.new("TextButton")
    button.Size = size
    button.Position = pos
    button.BackgroundColor3 = Purple5
    button.TextColor3 = Orange5
    button.Text = text
    button.Font = Enum.Font.GothamBold
    button.TextSize = 12
    button.Parent = parent

    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 5)

    local stroke = Instance.new("UIStroke")
    stroke.Thickness = 1
    stroke.Color = Orange5
    stroke.Parent = button

    return button
end

local Min5 = MakeButton5(
    Main5,
    "-",
    UDim2.new(0, 25, 0, 25),
    UDim2.new(1, -90, 0, 5)
)

local Deleted5 = MakeButton5(
    Main5,
    "R",
    UDim2.new(0, 25, 0, 25),
    UDim2.new(1, -60, 0, 5)
)

local Close5 = MakeButton5(
    Main5,
    "X",
    UDim2.new(0, 25, 0, 25),
    UDim2.new(1, -30, 0, 5)
)

local Feedback5 = Instance.new("TextLabel")
Feedback5.Size = UDim2.new(1, -20, 0, 22)
Feedback5.Position = UDim2.new(0, 10, 0, 350)
Feedback5.BackgroundTransparency = 1
Feedback5.Text = ""
Feedback5.TextColor3 = White5
Feedback5.Font = Enum.Font.GothamBold
Feedback5.TextSize = 10
Feedback5.TextXAlignment = Enum.TextXAlignment.Center
Feedback5.TextTruncate = Enum.TextTruncate.AtEnd
Feedback5.Parent = Content5

local feedbackTimer5 = 0

local function ShowFeedback5(message, color)
    if message:find("#", 1, true) then
        message = "Error: Tags Detected"
        color = Color3.fromRGB(255, 80, 80)
    else
        local invalidWord = message:match("^%((.-)%) doesn't exist$")
            or message:match("^%((.-)%) doesn't work$")

        if invalidWord and (#invalidWord < 2 or #invalidWord > 4) then
            feedbackTimer5 += 1
            Feedback5.Text = ""
            Feedback5.Visible = false
            return
        end
    end

    feedbackTimer5 += 1
    local currentTimer = feedbackTimer5

    Feedback5.Text = message
    Feedback5.TextColor3 = color
    Feedback5.Visible = true

    task.delay(3, function()
        if currentTimer == feedbackTimer5 then
            Feedback5.Visible = false
        end
    end)
end

local dragging5 = false
local dragStart5
local startPos5
local dragInput5

Title5.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then

        dragging5 = true
        dragStart5 = input.Position
        startPos5 = Main5.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging5 = false
            end
        end)
    end
end)

Title5.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then

        dragInput5 = input
    end
end)

UIS5.InputChanged:Connect(function(input)
    if input == dragInput5 and dragging5 then
        local delta = input.Position - dragStart5

        Main5.Position = UDim2.new(
            startPos5.X.Scale,
            startPos5.X.Offset + delta.X,
            startPos5.Y.Scale,
            startPos5.Y.Offset + delta.Y
        )
    end
end)

local minimized5 = false
local fullSize5 = Main5.Size

Min5.MouseButton1Click:Connect(function()
    minimized5 = not minimized5
    Content5.Visible = not minimized5
    Main5.Size = minimized5 and UDim2.new(0, 250, 0, 35) or fullSize5
end)

Close5.MouseButton1Click:Connect(function()
    Gui5:Destroy()
end)

local Sort5 = MakeButton5(
    Content5,
    "Sort Mode: Force",
    UDim2.new(1, -55, 0, 30),
    UDim2.new(0, 10, 0, 65)
)

local ForceArrow5 = MakeButton5(
    Content5,
    "▼",
    UDim2.new(0, 35, 0, 30),
    UDim2.new(1, -45, 0, 65)
)

ForceArrow5.Visible = false

local ForceExpanded5 = false

local SortModes5 = {"Shortest", "Longest", "Random", "Force"}
local SortIndex5 = 4
local SortMode5 = "Force"

local Input5 = Instance.new("TextBox")
Input5.Size = UDim2.new(1, -20, 0, 30)
Input5.Position = UDim2.new(0, 10, 0, 105)
Input5.BackgroundColor3 = Purple5
Input5.TextColor3 = White5
Input5.PlaceholderColor3 = Color3.fromRGB(180, 150, 190)
Input5.PlaceholderText = "Type letters..."
Input5.Text = ""
Input5.ClearTextOnFocus = false
Input5.Font = Enum.Font.Gotham
Input5.TextSize = 14
Input5.Parent = Content5

local ForcePanel5 = Instance.new("Frame")
ForcePanel5.Size = UDim2.new(1, -20, 0, 85)
ForcePanel5.Position = UDim2.new(0, 10, 0, 140)
ForcePanel5.BackgroundColor3 = Dark5
ForcePanel5.BorderSizePixel = 0
ForcePanel5.Visible = false
ForcePanel5.Parent = Content5

Instance.new("UICorner", ForcePanel5).CornerRadius = UDim.new(0, 6)

local ForceInput5 = Instance.new("TextBox")
ForceInput5.Size = UDim2.new(1, -65, 0, 27)
ForceInput5.Position = UDim2.new(0, 0, 0, 0)
ForceInput5.BackgroundColor3 = Purple5
ForceInput5.TextColor3 = White5
ForceInput5.PlaceholderColor3 = Color3.fromRGB(180, 150, 190)
ForceInput5.PlaceholderText = "Enter ending (max 4)..."
ForceInput5.Text = ""
ForceInput5.ClearTextOnFocus = false
ForceInput5.Font = Enum.Font.Gotham
ForceInput5.TextSize = 12
ForceInput5.Parent = ForcePanel5

Instance.new("UICorner", ForceInput5).CornerRadius = UDim.new(0, 5)

local ForceAdd5 = MakeButton5(
    ForcePanel5,
    "Enter",
    UDim2.new(0, 60, 0, 27),
    UDim2.new(1, -60, 0, 0)
)

local ForceSort5 = MakeButton5(
    ForcePanel5,
    "Sub Sort: Shortest",
    UDim2.new(1, 0, 0, 25),
    UDim2.new(0, 0, 0, 30)
)

local ForceLabel5 = Instance.new("TextLabel")
ForceLabel5.Size = UDim2.new(1, -55, 0, 20)
ForceLabel5.Position = UDim2.new(0, 0, 0, 60)
ForceLabel5.BackgroundTransparency = 1
ForceLabel5.Text = "Endings: None"
ForceLabel5.TextColor3 = White5
ForceLabel5.Font = Enum.Font.GothamBold
ForceLabel5.TextSize = 10
ForceLabel5.TextXAlignment = Enum.TextXAlignment.Left
ForceLabel5.Parent = ForcePanel5

local ForceCancel5 = MakeButton5(
    ForcePanel5,
    "Cancel",
    UDim2.new(0, 50, 0, 20),
    UDim2.new(1, -50, 0, 60)
)

local ForceEndings5 = {}
local ForceSortModes5 = {"Shortest", "Longest", "Random"}
local ForceSortIndex5 = 1
local ForceSortMode5 = "Shortest"

local function UpdateForceLabel5()
    ForceLabel5.Text = "Endings (" .. #ForceEndings5 .. "): " ..
        (#ForceEndings5 > 0 and table.concat(ForceEndings5, " / ") or "None")

    ForceLabel5.TextTruncate = Enum.TextTruncate.AtEnd
end

Instance.new("UICorner", Input5).CornerRadius = UDim.new(0, 6)

local InputStroke5 = Instance.new("UIStroke")
InputStroke5.Color = Orange5
InputStroke5.Thickness = 1
InputStroke5.Parent = Input5

local List5 = Instance.new("ScrollingFrame")
List5.Size = UDim2.new(1, -20, 0, 200)
List5.Position = UDim2.new(0, 10, 0, 145)
List5.BackgroundColor3 = Color3.fromRGB(16, 55, 39)
List5.BackgroundTransparency = 0
List5.BorderSizePixel = 0
List5.ScrollBarThickness = 6
List5.ScrollBarImageColor3 = Orange5
List5.AutomaticCanvasSize = Enum.AutomaticSize.None
List5.CanvasSize = UDim2.new(0, 0, 0, 0)
List5.Parent = Content5

Instance.new("UICorner", List5).CornerRadius = UDim.new(0, 6)

local ListStroke5 = Instance.new("UIStroke")
ListStroke5.Color = LightPurple5
ListStroke5.Thickness = 1
ListStroke5.Parent = List5

local VirtualButtons5 = {}

for i = 1, 24 do
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -4, 0, 22)
    button.Position = UDim2.new(0, 2, 0, 0)
    button.BackgroundColor3 = Purple5
    button.TextColor3 = White5
    button.Font = Enum.Font.GothamBold
    button.TextSize = 12
    button.RichText = true
    button.Visible = false
    button.Parent = List5

    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 4)

    button.MouseButton1Click:Connect(function()
        local word = button:GetAttribute("Word5")

        if word then
            Input5.Text = word
        end
    end)

    table.insert(VirtualButtons5, button)
end

local function UpdateForceVisibility5()
    local isForce = SortMode5 == "Force"

    ForceArrow5.Visible = isForce

    if not isForce then
        ForceExpanded5 = false
    end

    ForcePanel5.Visible = isForce and ForceExpanded5
    ForceArrow5.Text = ForceExpanded5 and "▲" or "▼"

    if isForce and ForceExpanded5 then
        List5.Position = UDim2.new(0, 10, 0, 235)
        List5.Size = UDim2.new(1, -20, 0, 110)
    else
        List5.Position = UDim2.new(0, 10, 0, 145)
        List5.Size = UDim2.new(1, -20, 0, 200)
    end
end

UpdateForceVisibility5()

ForceArrow5.MouseButton1Click:Connect(function()
    ForceExpanded5 = not ForceExpanded5
    UpdateForceVisibility5()
end)

local Status5 = Instance.new("TextLabel")
Status5.Size = UDim2.new(1, -20, 0, 15)
Status5.Position = UDim2.new(0, 10, 0, 373)
Status5.BackgroundTransparency = 1
Status5.Text = "Loading Words..."
Status5.TextColor3 = Orange5
Status5.Font = Enum.Font.GothamBold
Status5.TextSize = 10
Status5.Parent = Content5

local Prefix5 = Instance.new("TextLabel")
Prefix5.Size = UDim2.new(1, -20, 0, 25)
Prefix5.Position = UDim2.new(0, 10, 0, 35)
Prefix5.BackgroundTransparency = 1
Prefix5.Text = "Prefix: -"
Prefix5.TextColor3 = Orange5
Prefix5.Font = Enum.Font.GothamBold
Prefix5.TextSize = 13
Prefix5.TextScaled = false
Prefix5.TextWrapped = false
Prefix5.TextXAlignment = Enum.TextXAlignment.Center
Prefix5.Parent = Content5

local function AdjustPrefixSize5()
    local availableWidth = Prefix5.AbsoluteSize.X - 4

    if availableWidth <= 0 then return end

    Prefix5.TextSize = 13

    local textWidth = Prefix5.TextBounds.X

    if textWidth > availableWidth then
        Prefix5.TextSize = math.max(1, 13 * availableWidth / textWidth)
    end
end

local Results5 = {}
local PrefixUpdateToken5 = 0
local MaxDisplay5 = 50

local DisplayRows5 = {}
local VirtualRowHeight5 = 24
local VirtualRender5 = nil
local CurrentDisplayPrefix5 = ""

local function Clear5()
    table.clear(DisplayRows5)

    for _, button in ipairs(VirtualButtons5) do
        button.Visible = false
    end

    List5.CanvasPosition = Vector2.new(0, 0)
    List5.CanvasSize = UDim2.new(0, 0, 0, 0)
end

local function GetSuggestions5(prefix, count)
    if not Loaded5 or prefix == "" then
        return {}
    end

    local source = WordDictionary5[prefix:sub(1, 1)] or Words5
    local low = 1
    local high = #source + 1
    local results = {}
    local seen = 0

    local activeSort = SortMode5 == "Force"
        and ForceSortMode5
        or SortMode5

    while low < high do
        local mid = math.floor((low + high) / 2)

        if source[mid] < prefix then
            low = mid + 1
        else
            high = mid
        end
    end

    local function IsBetter(a, b)
        if #a == #b then
            return a < b
        end

        if activeSort == "Shortest" then
            return #a < #b
        end

        return #a > #b
    end

    for i = low, #source do
        local word = source[i]

        if word:sub(1, #prefix) ~= prefix then
            break
        end

        if not EnteredWords5[word] then
            if activeSort == "Random" then
                seen += 1

                if #results < count then
                    table.insert(results, word)
                else
                    local position = math.random(seen)

                    if position <= count then
                        results[position] = word
                    end
                end
            else
                local left = 1
                local right = #results

                while left <= right do
                    local mid = math.floor((left + right) / 2)

                    if IsBetter(word, results[mid]) then
                        right = mid - 1
                    else
                        left = mid + 1
                    end
                end

                if left <= count then
                    table.insert(results, left, word)

                    if #results > count then
                        table.remove(results)
                    end
                end
            end
        end
    end

    if activeSort == "Random" then
        Shuffle5(results)
    end

    return results
end

local ForceCache5 = nil

local function GetForceSuggestions5(prefix)
    prefix = (prefix or ""):lower()

    ForceCache5 = ForceCache5 or {}

    if ForceSortMode5 ~= "Random" and ForceCache5[prefix] then
        return ForceCache5[prefix]
    end

    local results = {}
    local seen = {}

    if #ForceEndings5 == 0 then
        return results
    end

    local lastLetters = {}

    for _, ending in ipairs(ForceEndings5) do
        lastLetters[ending:sub(-1)] = true
    end

    for lastLetter in pairs(lastLetters) do
        local source = WordLastLetterDictionary5[lastLetter] or {}

        for _, word in ipairs(source) do
            if not seen[word]
                and (prefix == "" or word:sub(1, #prefix) == prefix)
                and not EnteredWords5[word] then

                for _, ending in ipairs(ForceEndings5) do
                    if word:sub(-#ending) == ending then
                        seen[word] = true
                        table.insert(results, word)
                        break
                    end
                end
            end
        end
    end

    if ForceSortMode5 == "Shortest" then
        table.sort(results, function(a, b)
            if #a == #b then
                return a < b
            end
            return #a < #b
        end)

    elseif ForceSortMode5 == "Longest" then
        table.sort(results, function(a, b)
            if #a == #b then
                return a < b
            end
            return #a > #b
        end)

    else
        Shuffle5(results)
    end

    if ForceSortMode5 ~= "Random" then
        ForceCache5[prefix] = results
    end

    return results
end

local UpdateSuggestions5
local function AddForceEnding5()
    local ending = ForceInput5.Text:lower():match("^%s*(.-)%s*$")

    if ending == "" then return end

    if #ending > 4 then
        ShowFeedback5("Maximum 4 characters allowed", Color3.fromRGB(255, 220, 0))
        return
    end

    if not ending:match("^[a-z]+$") then
        ShowFeedback5("Letters only", Color3.fromRGB(255, 80, 80))
        return
    end

    for _, saved in ipairs(ForceEndings5) do
        if saved == ending then
            ShowFeedback5("Ending already added", Color3.fromRGB(255, 220, 0))
            return
        end
    end

    table.insert(ForceEndings5, ending)
    ForceCache5 = nil
    ForceInput5.Text = ""

    UpdateForceLabel5()
    UpdateSuggestions5()
end

ForceAdd5.MouseButton1Click:Connect(AddForceEnding5)

ForceCancel5.MouseButton1Click:Connect(function()
    if #ForceEndings5 == 0 then
        ShowFeedback5(
            "No ending to cancel",
            Color3.fromRGB(255, 220, 0)
        )
        return
    end

    local removed = table.remove(ForceEndings5)

    ForceCache5 = nil

    UpdateForceLabel5()
    UpdateSuggestions5()

    ShowFeedback5(
        "(" .. removed .. ") removed",
        Color3.fromRGB(100, 170, 255)
    )
end)

ForceInput5.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        AddForceEnding5()
    end
end)

ForceSort5.MouseButton1Click:Connect(function()
    ForceSortIndex5 = ForceSortIndex5 % #ForceSortModes5 + 1
    ForceSortMode5 = ForceSortModes5[ForceSortIndex5]
    ForceCache5 = nil

    ForceSort5.Text = "Sub Sort: " .. ForceSortMode5
    UpdateSuggestions5()
end)

local function DisplayWords5(words, prefix)
    prefix = (prefix or ""):lower()
    CurrentDisplayPrefix5 = prefix
    table.clear(DisplayRows5)

    local function AddHeader5(text)
        table.insert(DisplayRows5, {header = text})
    end

    local function AddWord5(word, highlight)
        table.insert(DisplayRows5, {word = word, highlight = highlight})
    end

    if SortMode5 == "Force" then
        local allForced = {}

        if prefix ~= "" then
            allForced = GetForceSuggestions5(prefix)
        end

        local forceLimit = 100
        local forceCount = math.min(#allForced, forceLimit)

        if forceCount > 0 then
            AddHeader5("FORCE RESULTS")

            for i = 1, forceCount do
                local word = allForced[i]
                local ending

                for _, saved in ipairs(ForceEndings5) do
                    if word:sub(-#saved) == saved then
                        ending = saved
                        break
                    end
                end

                AddWord5(word, ending)
            end
        end

        if #words > 0 then
            AddHeader5("NORMAL PREFIX RESULTS")

            for i = 1, math.min(#words, MaxDisplay5) do
                AddWord5(words[i], nil)
            end
        end
    else
        for i = 1, math.min(#words, MaxDisplay5) do
            AddWord5(words[i], nil)
        end
    end

    List5.CanvasSize = UDim2.new(0, 0, 0, #DisplayRows5 * VirtualRowHeight5)
    List5.CanvasPosition = Vector2.new(0, 0)

    if VirtualRender5 then
        VirtualRender5()
    end
end

VirtualRender5 = function()
    local first = math.floor(
        List5.CanvasPosition.Y / VirtualRowHeight5
    ) + 1

    for i, button in ipairs(VirtualButtons5) do
        local rowIndex = first + i - 1
        local row = DisplayRows5[rowIndex]

        if not row then
            button.Visible = false
        else
            button.Visible = true
            button.Position = UDim2.new(
                0,
                2,
                0,
                (rowIndex - 1) * VirtualRowHeight5
            )

            if row.header then
                button.Text = row.header
                button.TextColor3 = Orange5
                button.BackgroundTransparency = 1
                button:SetAttribute("Word5", nil)
            else
                local word = row.word
                local highlight = row.highlight

                local prefix = CurrentDisplayPrefix5 or ""

                if Input5.Text ~= "" then
                    prefix = Input5.Text:lower():gsub("^%s+", ""):gsub("%s+$", "")
                end

                button.BackgroundTransparency = 0
                button.BackgroundColor3 = Purple5
                button.TextColor3 = White5
                button:SetAttribute("Word5", word)

                if highlight and highlight ~= "" then
                    local endingPosition = #word - #highlight + 1

                    local matching = ""

                    if prefix ~= "" and word:sub(1, #prefix) == prefix then
                        matching = prefix:sub(1, endingPosition - 1)
                    end

                    local middle = word:sub(
                        #matching + 1,
                        endingPosition - 1
                    )

                    local ending = word:sub(endingPosition)

                    button.Text =
                        '<font color="#DC2D37">' .. matching .. '</font>' ..
                        middle ..
                        '<font color="#E6BE4B">' .. ending .. '</font>'
                else
                    local matching = ""

                    if prefix ~= "" and word:sub(1, #prefix) == prefix then
                        matching = prefix
                    end

                    local remaining = word:sub(#matching + 1)

                    button.Text =
                        '<font color="#DC2D37">' ..
                        matching .. '</font>' ..
                        remaining
                end
            end
        end
    end
end

List5:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
    if VirtualRender5 then
        VirtualRender5()
    end
end)

UpdateSuggestions5 = function()
    PrefixUpdateToken5 += 1

    if not Loaded5 then return end

    local prefix = Input5.Text:lower():gsub("^%s+", ""):gsub("%s+$", "")

    if prefix == "-" or prefix == "..." or prefix:find("#", 1, true) then
        Results5 = {}
        Clear5()
        return
    end

    if SortMode5 == "Force" then
        Results5 = {}

        if prefix ~= "" then
            Results5 = GetSuggestions5(prefix, MaxDisplay5)
        end

        DisplayWords5(Results5, prefix)
        return
    end

    if prefix == "" then
        Results5 = {}
        Clear5()
        return
    end

    Results5 = GetSuggestions5(prefix, MaxDisplay5)
    DisplayWords5(Results5, prefix)
end

Input5:GetPropertyChangedSignal("Text"):Connect(UpdateSuggestions5)

Sort5.MouseButton1Click:Connect(function()
    SortIndex5 = SortIndex5 % #SortModes5 + 1
    SortMode5 = SortModes5[SortIndex5]

    Sort5.Text = "Sort Mode: " .. SortMode5

    UpdateForceVisibility5()
    UpdateSuggestions5()
end)

task.spawn(function()
    while not Loaded5 and not LoadError5 do
        task.wait(0.1)
    end

    if Loaded5 and Gui5.Parent then
        UpdateSuggestions5()
    end
end)

local CurrentWord5 = nil
local PreviousWord5 = ""
local CapturedWord5 = ""
local LastPrefix5 = ""

local PrefixFull5 = ""
local PrefixDisplay5 = ""
local PrefixHistory5 = ""

local AntiIntimidator5 = false

local function ReverseWord5(word)
    return word:reverse()
end

local function DetectIntimidator5()
    for _, obj in ipairs(PlayerGui5:GetDescendants()) do
        if obj:IsA("TextLabel") or obj:IsA("TextButton") then
            if obj.Text:lower():find("reversed the word be careful!", 1, true) then
                return true
            end
        end
    end

    return false
end

local function RebuildPrefix5(raw)
    local marker = raw:find("%.%.%.", 1)

    if not marker then
        if raw == "" then
            PrefixFull5 = ""
            PrefixDisplay5 = ""
            PrefixHistory5 = ""
            return ""
        end

        PrefixFull5 = raw
        PrefixDisplay5 = raw
        PrefixHistory5 = raw

        return PrefixFull5
    end

    local suffix = raw:sub(marker + 3)

    if suffix == "" then
        PrefixDisplay5 = PrefixFull5
        return PrefixFull5
    end

    local position = PrefixHistory5:find(suffix, 1, true)

    if position then
        PrefixFull5 = PrefixHistory5:sub(1, position + #suffix - 1)
    else
        local overlap = 0

        for i = 1, math.min(#PrefixFull5, #suffix) do
            if PrefixFull5:sub(-i) == suffix:sub(1, i) then
                overlap = i
            end
        end

        if overlap > 0 then
            PrefixFull5 = PrefixFull5 .. suffix:sub(overlap + 1)
            PrefixHistory5 = PrefixFull5
        end
    end

    PrefixDisplay5 = PrefixFull5

    return PrefixFull5
end

local function DetectPrefix5()
    if not CurrentWord5 or not CurrentWord5.Parent then
        CurrentWord5 = PlayerGui5:FindFirstChild("CurrentWord", true)
    end

    if not CurrentWord5 then return "" end

    local letters = {}

    for _, child in ipairs(CurrentWord5:GetChildren()) do
        if child:IsA("GuiObject") and child.Visible then
            local label = child:FindFirstChild("Letter")

            if label and label:IsA("TextLabel") then
                local value = label.Text:lower()

                if value ~= "" then
                    table.insert(letters, {
                        text = value,
                        x = child.AbsolutePosition.X
                    })
                end
            end
        end
    end

    table.sort(letters, function(a, b)
        return a.x < b.x
    end)

    local prefix = ""

    for _, letter in ipairs(letters) do
        prefix = prefix .. letter.text
    end

    return prefix
end

local function SchedulePrefixSuggestions5(prefix)
    PrefixUpdateToken5 += 1
    local token = PrefixUpdateToken5

    task.delay(0.08, function()
        if token ~= PrefixUpdateToken5 then
            return
        end

        if not Gui5.Parent or Input5.Text ~= "" then
            return
        end

        Results5 = GetSuggestions5(prefix, MaxDisplay5)

        DisplayWords5(Results5, prefix)
    end)
end

local function UpdatePrefix5(prefix)
    if prefix == "" then
        PrefixUpdateToken5 += 1
        Prefix5.Text = "Prefix: -"
        Prefix5.TextColor3 = Orange5

        if Input5.Text == "" then
            Results5 = {}
            Clear5()
        end

        return
    end

    Prefix5.Text = "Prefix: " .. PrefixDisplay5

    task.defer(function()
        if Prefix5.Parent then
            AdjustPrefixSize5()
        end
    end)

    if prefix:find("%.%.%.") or prefix:find("#") then
        PrefixUpdateToken5 += 1
        Prefix5.TextColor3 = Orange5

        if Input5.Text == "" then
            Results5 = {}
            Clear5()
        end

        return
    end

    Prefix5.TextColor3 = Orange5

    if Input5.Text ~= "" then return end

    SchedulePrefixSuggestions5(prefix)
end

Deleted5.MouseButton1Click:Connect(function()
    EnteredWords5 = {}
    ForceCache5 = nil

    ShowFeedback5(
        "All Deleted Words Are Restored...",
        Color3.fromRGB(100, 170, 255)
    )

    if Input5.Text ~= "" then
        UpdateSuggestions5()
    elseif LastPrefix5 ~= "" then
        UpdatePrefix5(LastPrefix5)
    end
end)

local PrefixConnections5 = {}

local function RefreshPrefix5()
    local rawPrefix = DetectPrefix5()

    if rawPrefix == "" then
        if LastPrefix5 == "" then
            PrefixFull5 = ""
            PrefixDisplay5 = ""
            PrefixHistory5 = ""
        end

        return
    end

    local prefix = RebuildPrefix5(rawPrefix)

    if AntiIntimidator5 then
        prefix = ReverseWord5(PrefixFull5)
        PrefixDisplay5 = prefix
    end

    if prefix ~= LastPrefix5 then
        LastPrefix5 = prefix
        UpdatePrefix5(prefix)
    end
end

local WatchedCurrentWord5 = nil

local function WatchCurrentWord5()
    if not CurrentWord5 or not CurrentWord5.Parent then
        CurrentWord5 = PlayerGui5:FindFirstChild("CurrentWord", true)
    end

    if not CurrentWord5 then return end
    if WatchedCurrentWord5 == CurrentWord5 then return end

    for _, connection in ipairs(PrefixConnections5) do
        connection:Disconnect()
    end

    table.clear(PrefixConnections5)

    WatchedCurrentWord5 = CurrentWord5

    local function WatchLetter5(obj)
        if not obj:IsA("GuiObject") then return end

        table.insert(PrefixConnections5,
            obj:GetPropertyChangedSignal("Visible"):Connect(RefreshPrefix5)
        )

        local function WatchLabel5(child)
            if child.Name == "Letter" and child:IsA("TextLabel") then
                table.insert(PrefixConnections5,
                    child:GetPropertyChangedSignal("Text"):Connect(RefreshPrefix5)
                )
                RefreshPrefix5()
            end
        end

        local label = obj:FindFirstChild("Letter")

        if label then
            WatchLabel5(label)
        end

        table.insert(PrefixConnections5,
            obj.ChildAdded:Connect(WatchLabel5)
        )

        table.insert(PrefixConnections5,
            obj.ChildRemoved:Connect(RefreshPrefix5)
        )
    end

    for _, child in ipairs(CurrentWord5:GetChildren()) do
        WatchLetter5(child)
    end

    table.insert(PrefixConnections5,
        CurrentWord5.ChildAdded:Connect(function(child)
            WatchLetter5(child)
            RefreshPrefix5()
        end)
    )

    table.insert(PrefixConnections5,
        CurrentWord5.ChildRemoved:Connect(RefreshPrefix5)
    )

    RefreshPrefix5()
end

task.spawn(function()
    while Gui5.Parent do
        WatchCurrentWord5()
        task.wait(0.5)
    end
end)

local Visible5 = true

UIS5.InputBegan:Connect(function(input, processed)
    if processed then return end

    if input.KeyCode == Enum.KeyCode.RightControl then
        Visible5 = not Visible5
        Main5.Visible = Visible5
    end
end)

local function UpdateCaptured5()
    if not CurrentWord5 or not CurrentWord5.Parent then
        CurrentWord5 = PlayerGui5:FindFirstChild("CurrentWord", true)
    end

    if not CurrentWord5 then return end

    local letters = {}

    for _, child in ipairs(CurrentWord5:GetChildren()) do
        if child:IsA("GuiObject") and child.Visible then
            local label = child:FindFirstChild("Letter")

            if label and label:IsA("TextLabel")
                and label.TextTransparency < 1 then

                local value = label.Text:lower()

                if value ~= "" then
                    table.insert(letters, {
                        text = value,
                        x = child.AbsolutePosition.X
                    })
                end
            end
        end
    end

    table.sort(letters, function(a, b)
        return a.x < b.x
    end)

    if #letters == 0 then
        PreviousWord5 = ""
        return
    end

    local visible = ""

    for _, data in ipairs(letters) do
        visible = visible .. data.text
    end

    if PreviousWord5 == "" then
        CapturedWord5 = visible
        PreviousWord5 = visible
        return
    end

    if visible == PreviousWord5 then return end

    if #visible > #PreviousWord5
        and visible:sub(1, #PreviousWord5) == PreviousWord5 then

        CapturedWord5 = visible
        PreviousWord5 = visible
        return
    end

    if #visible < #PreviousWord5 then
        if CapturedWord5:sub(-#visible) == visible then
            PreviousWord5 = visible
            return
        end
    end

    local overlap = 0

    for i = 1, math.min(#CapturedWord5, #visible) do
        if CapturedWord5:sub(-i) == visible:sub(1, i) then
            overlap = i
        end
    end

    if overlap > 0 then
        CapturedWord5 = CapturedWord5 .. visible:sub(overlap + 1)
    else
        CapturedWord5 = visible
    end

    PreviousWord5 = visible
end

local DoneButton5
local DoneConnection5

local function FindDone5()
    for _, obj in ipairs(PlayerGui5:GetDescendants()) do
        if obj:IsA("TextButton") then
            if obj.Text:lower() == "done"
                or obj.Name:lower() == "done" then

                return obj
            end

        elseif obj:IsA("ImageButton")
            and obj.Name:lower() == "done" then

            return obj
        end
    end
end

local function SubmitWord5()
    UpdateCaptured5()

    local word = LastPrefix5:lower()

    if word == "" then
        return
    end

    if word:find("#", 1, true) then
        ShowFeedback5(
            "Error: Tags Detected",
            Color3.fromRGB(255, 80, 80)
        )

    elseif word:find("...", 1, true) then
        ShowFeedback5(
            "Error: ... detected",
            Color3.fromRGB(255, 0, 0)
        )

    elseif #word < 2 then
        return

    elseif not Loaded5 then
        ShowFeedback5(
            "Dictionary is still loading",
            Color3.fromRGB(255, 220, 0)
        )

    elseif WordSet5[word] then
        EnteredWords5[word] = true
        ForceCache5 = nil

        ShowFeedback5(
            "(" .. word .. ") has been deleted",
            Color3.fromRGB(0, 255, 100)
        )

        if Input5.Text ~= "" then
            UpdateSuggestions5()
        end

        task.delay(0.15, function()
            CapturedWord5 = ""
            PreviousWord5 = ""
            PrefixFull5 = ""
            PrefixDisplay5 = ""
            PrefixHistory5 = ""
            LastPrefix5 = ""
            RefreshPrefix5()
        end)

    else
        ShowFeedback5(
            "(" .. word .. ") doesn't exist",
            Color3.fromRGB(255, 220, 0)
        )

        if #word <= 11 then
            return
        end

        PrefixFull5 = word
        PrefixDisplay5 = word
        PrefixHistory5 = word
        LastPrefix5 = word
        UpdatePrefix5(word)

        CapturedWord5 = word
        PreviousWord5 = word
    end
end

local function ConnectDone5()
    local button = FindDone5()

    if not button or button == DoneButton5 then
        return
    end

    if DoneConnection5 then
        DoneConnection5:Disconnect()
    end

    DoneButton5 = button
    DoneConnection5 = button.Activated:Connect(SubmitWord5)
end

task.spawn(function()
    while Gui5.Parent do
        UpdateCaptured5()

        if not DoneButton5 or not DoneButton5.Parent then
            DoneButton5 = nil
            ConnectDone5()
        end

        task.wait(0.1)
    end
end)

UIS5.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.Return
        or input.KeyCode == Enum.KeyCode.KeypadEnter then

        SubmitWord5()
    end
end)

task.spawn(function()
    while Gui5.Parent do
        local detected = DetectIntimidator5()
        local myTurn = GetCurrentTurnPlayer5() == Player5.Name
        local newState = detected and myTurn

        if newState ~= AntiIntimidator5 then
            AntiIntimidator5 = newState

            PrefixFull5 = ""
            PrefixDisplay5 = ""
            PrefixHistory5 = ""
            LastPrefix5 = ""

            RefreshPrefix5()
        end

        if Loaded5 and not LoadSuccessStart5 then
            LoadSuccessStart5 = os.clock()
        end

        if AntiIntimidator5 then
            Status5.Text = "Intimidator Detect!"
            Status5.TextColor3 = Color3.fromRGB(255, 0, 0)

        elseif LoadError5 then
            Status5.Text = "Loading failed"
            Status5.TextColor3 = Color3.fromRGB(255, 0, 0)

        elseif Loaded5 then
            if os.clock() - LoadSuccessStart5 < 5 then
                Status5.Text = "Words Loaded Successfully!"
                Status5.TextColor3 = Orange5
            else
                Status5.Text = "Made By Null"
                Status5.TextColor3 = ChristmasGold5
            end
        else
            Status5.Text = "Loading Words..."
            Status5.TextColor3 = Orange5
        end

        task.wait(0.5)
    end
end)