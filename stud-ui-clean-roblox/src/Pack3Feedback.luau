--!strict
local GuiService = game:GetService("GuiService")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local hoverInfo = TweenInfo.new(0.125, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local pressInfo = TweenInfo.new(0.10, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local leaveInfo = TweenInfo.new(0.10, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local openInfo = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local closeInfo = TweenInfo.new(0.30, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

-- The source's unscaled cue volumes are multiplied by its SFX group's volume.
local cues = {
	Hover = { id = "rbxassetid://10066942189", volume = 0.25 },
	Click = { id = "rbxassetid://5852470908", volume = 0.50 },
	Success = { id = "rbxassetid://3450794184", volume = 0.30 },
	Error = { id = "rbxassetid://550209561", volume = 0.50 },
}

type PanelState = {
	home: UDim2,
	initialVisible: boolean,
	open: boolean,
	tween: Tween?,
	connection: RBXScriptConnection?,
	destroying: RBXScriptConnection?,
	callback: (() -> ())?,
}

type State = {
	disposed: boolean,
	screenConnection: RBXScriptConnection?,
	folder: Folder,
	sounds: { [string]: Sound },
	buttons: { [GuiButton]: (() -> ()) },
	panels: { [GuiObject]: PanelState },
}

local feedback = {}
feedback.__index = feedback
type Feedback = typeof(setmetatable({} :: State, feedback))

local function cancelSlide(state: PanelState)
	if state.connection then
		state.connection:Disconnect()
		state.connection = nil
	end
	if state.tween then
		state.tween:Cancel()
		state.tween = nil
	end
end

local function forgetPanel(self: Feedback, panel: GuiObject, state: PanelState)
	if self.panels[panel] ~= state then
		return
	end
	self.panels[panel] = nil
	if state.destroying then
		state.destroying:Disconnect()
		state.destroying = nil
	end
	state.callback = nil
	cancelSlide(state)
end

local function viewportBottom(panel: GuiObject): number?
	if panel:FindFirstAncestorWhichIsA("ScreenGui") then
		local bottom = GuiService:GetInsetArea(Enum.ScreenInsets.None).Max.Y
		if bottom > 0 then return bottom end
	end
	return nil
end

local function offscreenPosition(panel: GuiObject, home: UDim2): UDim2
	local parent = panel:FindFirstAncestorWhichIsA("GuiBase2d") :: GuiBase2d?
	local bottom = viewportBottom(panel)
	if parent and bottom then
		local height = if parent:IsA("ScrollingFrame") then parent.AbsoluteCanvasSize.Y else parent.AbsoluteSize.Y
		if height > 0 then
			-- Preserve the current offset so scaled ancestors need no pixel conversion.
			-- AbsolutePosition is the panel's top edge, including its anchor.
			local current = panel.Position.Y
			local scale = math.max(1.5, current.Scale + (bottom + 1 - panel.AbsolutePosition.Y) / height)
			return UDim2.new(home.X.Scale, home.X.Offset, scale, current.Offset)
		end
	end
	return UDim2.new(home.X.Scale, home.X.Offset, 1.5, 0)
end

function feedback.Play(self: Feedback, cue: string)
	local sound = self.sounds[cue]
	if not self.disposed and sound then
		sound:Play()
	end
end

function feedback.BindButton(self: Feedback, button: GuiButton, visualTarget: GuiObject?): () -> ()
	assert(not self.disposed, "Pack3Feedback was destroyed")
	local previous = self.buttons[button]
	if previous then
		previous()
	end

	local target = visualTarget or button
	local existing = target:FindFirstChildOfClass("UIScale")
	local scale = existing or Instance.new("UIScale")
	if not existing then
		scale.Name = "Pack3FeedbackScale"
		scale.Parent = target
	end
	local base = scale.Scale
	local hovered = false
	local pressed: InputObject? = nil
	local tween: Tween? = nil
	local connections: { RBXScriptConnection } = {}

	local function move(multiplier: number, info: TweenInfo)
		if tween then
			tween:Cancel()
		end
		local nextTween = TweenService:Create(scale, info, { Scale = base * multiplier })
		tween = nextTween
		nextTween:Play()
	end

	local function cleanup()
		if self.buttons[button] ~= cleanup then
			return
		end
		self.buttons[button] = nil
		for _, connection in connections do
			connection:Disconnect()
		end
		if tween then
			tween:Cancel()
		end
		if existing then
			scale.Scale = base
		else
			scale:Destroy()
		end
	end

	local function release(touch: boolean?)
		pressed = nil
		local isOver = not touch and hovered and button.Interactable
		move(if isOver then 1.05 else 1, leaveInfo)
	end

	self.buttons[button] = cleanup
	table.insert(connections, button.MouseEnter:Connect(function()
		hovered = true
		if button.Interactable and not pressed then
			self:Play("Hover")
			move(1.05, hoverInfo)
		end
	end))
	table.insert(connections, button.MouseLeave:Connect(function()
		hovered = false
		if not pressed then
			move(1, leaveInfo)
		end
	end))
	table.insert(connections, button.InputBegan:Connect(function(input)
		local kind = input.UserInputType
		if button.Interactable and not pressed
			and (kind == Enum.UserInputType.MouseButton1 or kind == Enum.UserInputType.Touch)
		then
			pressed = input
			self:Play("Click")
			move(0.95, pressInfo)
		end
	end))
	table.insert(connections, UserInputService.InputEnded:Connect(function(input)
		if pressed == input or (pressed and pressed.UserInputType == Enum.UserInputType.MouseButton1
			and input.UserInputType == Enum.UserInputType.MouseButton1)
		then
			release(input.UserInputType == Enum.UserInputType.Touch)
		end
	end))
	table.insert(connections, button:GetPropertyChangedSignal("Interactable"):Connect(function()
		if not button.Interactable then
			release()
		end
	end))
	table.insert(connections, button.Destroying:Connect(cleanup))
	if target ~= button then
		table.insert(connections, target.Destroying:Connect(cleanup))
	end
	return cleanup
end

function feedback.SetOpen(self: Feedback, panel: GuiObject, shouldOpen: boolean, onComplete: (() -> ())?, animate: boolean?)
	assert(not self.disposed, "Pack3Feedback was destroyed")
	local state = self.panels[panel]
	if not state then
		local newState: PanelState = { home = panel.Position, initialVisible = panel.Visible, open = panel.Visible }
		newState.destroying = panel.Destroying:Connect(function()
			forgetPanel(self, panel, newState)
		end)
		self.panels[panel] = newState
		state = newState
	elseif not state.tween then
		-- A settled panel may have been repositioned by the project's layout.
		state.home = panel.Position
	end

	if state.open == shouldOpen and state.tween and animate ~= false then
		state.callback = onComplete or state.callback
		return
	end

	local function finish()
		panel.Visible = shouldOpen
		panel.Position = state.home
		local callback = state.callback
		state.callback = nil
		if callback then
			callback()
		end
	end

	cancelSlide(state)
	state.open = shouldOpen
	state.callback = onComplete
	if animate == false or panel.Visible == shouldOpen and (not shouldOpen or panel.Position == state.home) then
		finish()
		return
	end

	local offscreen = offscreenPosition(panel, state.home)
	if shouldOpen and not panel.Visible then
		panel.Position = offscreen
		panel.Visible = true
	end

	local targetPosition = if shouldOpen then state.home else offscreen
	local info = if shouldOpen then openInfo else closeInfo
	local function slide(target: UDim2)
		local startingTop = panel.AbsolutePosition.Y
		local tween = TweenService:Create(panel, info, { Position = target })
		state.tween = tween
		state.connection = tween.Completed:Connect(function(playback)
			if state.tween ~= tween then return end
			local connection = state.connection
			if connection then connection:Disconnect() end
			state.connection = nil
			state.tween = nil
			if playback ~= Enum.PlaybackState.Completed then return end

			-- A resize can make the original close destination visible again.
			-- Continue only when the panel actually moved. A layout may own Position.
			local bottom = if shouldOpen then nil else viewportBottom(panel)
			local top = panel.AbsolutePosition.Y
			if bottom and top < bottom and top > startingTop + 1 then
				slide(offscreenPosition(panel, state.home))
			else
				finish()
			end
		end)
		tween:Play()
	end
	slide(targetPosition)
end

function feedback.Destroy(self: Feedback)
	if self.disposed then
		return
	end
	self.disposed = true
	if self.screenConnection then
		self.screenConnection:Disconnect()
	end
	for _, cleanup in self.buttons do
		cleanup()
	end
	for panel, state in self.panels do
		if not state.tween then
			state.home = panel.Position
		end
		forgetPanel(self, panel, state)
		panel.Visible = state.initialVisible
		panel.Position = state.home
	end
	self.folder:Destroy()
end

local Pack3Feedback = {}

function Pack3Feedback.new(screen: ScreenGui, soundGroup: SoundGroup?): Feedback
	if not soundGroup then
		local existingGroup = SoundService:FindFirstChild("SFX")
		if existingGroup and existingGroup:IsA("SoundGroup") then
			soundGroup = existingGroup
		end
	end

	local folder = Instance.new("Folder")
	folder.Name = "Pack3FeedbackSounds"
	folder.Parent = screen
	local sounds = {}
	for name, definition in cues do
		local sound = Instance.new("Sound")
		sound.Name = name
		sound.SoundId = definition.id
		sound.SoundGroup = soundGroup
		sound.Volume = if soundGroup then definition.volume else definition.volume * 0.5
		sound.Parent = folder
		sounds[name] = sound
	end

	local state: State = { disposed = false, folder = folder, sounds = sounds, buttons = {}, panels = {} }
	local self = setmetatable(state, feedback)
	self.screenConnection = screen.Destroying:Connect(function()
		self:Destroy()
	end)
	return self
end

return Pack3Feedback
