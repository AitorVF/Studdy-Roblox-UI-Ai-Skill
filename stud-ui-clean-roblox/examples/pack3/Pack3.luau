--!strict
-- Clone only an explicitly selected reference frame; never copy source game scripts.
local Pack3 = {}
local iconPaths = {
 ["rbxassetid://110296532466766"] = "Weather/Lightning/Lightning Outline",
 ["rbxassetid://70789926226527"] = "Main/Rebirth/Rebirth Outline",
 ["rbxassetid://121676810168148"] = "Items/Potion/Blue Potion Outline",
 ["rbxassetid://111679478226040"] = "Main/Teleporter/Teleporter Outline",
 ["rbxassetid://109502610666747"] = "UI/Checkmark/Checkmark Outline",
 ["rbxassetid://110950169719122"] = "Main/Gift/Red GIft Outline",
 ["rbxassetid://139871224869465"] = "UI/Arrow Right/Arrow Right Outline",
 ["rbxassetid://118423222567647"] = "Character/Friends/Friends Outline",
 ["rbxassetid://72890756565651"] = "Character/Trail/Trail Blue Outline",
 ["rbxassetid://75390496793196"] = "Main/Trade/Trade Outline",
 ["rbxassetid://73539946189536"] = "UI/Pencil/Pencil Outline",
 ["rbxassetid://116659136236135"] = "Main/Gift/Blue GIft Outline",
 ["rbxassetid://100352831267783"] = "Main/Calendar/Calendar Outline",
 ["rbxassetid://72407088574547"] = "Main/Lock/Lock Outline",
 ["rbxassetid://96931830837148"] = "Main/Shopping Cart 2/Shopping Cart 2 Red Outline",
 ["rbxassetid://102093559619353"] = "UI/Magnifying Glass/Magnifying Glass Outline",
 ["rbxassetid://139299905149951"] = "Character/Trail/Trail Rainbow Outline",
 ["rbxassetid://73286524164040"] = "Character/Player/Player Outline",
 ["rbxassetid://128246629198577"] = "Items/Trophy/Golden Trophy Outline",
 ["rbxassetid://85420451547101"] = "Items/Clock/Clock Outline",
 ["rbxassetid://117715293437347"] = "Main/Settings/Settings Outline",
 ["rbxassetid://84162188842826"] = "UI/Checkmark/Checkmark Outline",
 ["rbxassetid://94776043485548"] = "Character/Player/Player Outline",
 ["rbxassetid://87899367172514"] = "UI/Upgrade/Upgrade Outline",
 ["rbxassetid://121755902488154"] = "Main/Rebirth/Rebirth Outline",
 ["rbxassetid://113001743695557"] = "Main/Gift/Red GIft Outline",
 ["rbxassetid://116163217529686"] = "Main/Backpack/Backpack Outline",
 ["rbxassetid://133970468444045"] = "UI/Checkmark/Checkmark Outline",
}
local avatarPlaceholders = { ["rbxassetid://99757741796451"] = true, ["rbxassetid://94106515841921"] = true }
local decorativeTextures = {
 ["rbxassetid://70699239093270"] = true,
 ["rbxassetid://76107695230391"] = true,
 ["rbxassetid://89333738374139"] = true,
 ["rbxassetid://98508264222687"] = true,
 ["rbxassetid://113575816791250"] = true,
 ["rbxassetid://136903211291979"] = true,
}

type IconRegistry = { Get: (string) -> string, FlatMap: {[string]: string}? }

local function canonicalAsset(image: string): string?
 local uri = string.lower(image)
 local id = uri:match("^rbxassetid://(%d+)$")
 if not id then
  local host, path, query = uri:match("^https?://([^/]+)(/[^?]*)%?([^#]+)")
  local legacyAsset = (host == "www.roblox.com" or host == "roblox.com")
   and (path == "/asset/" or path == "/asset")
  local deliveryAsset = host == "assetdelivery.roblox.com"
   and (path == "/v1/asset/" or path == "/v1/asset")
  if (legacyAsset or deliveryAsset) and query then
   for parameter in query:gmatch("[^&]+") do
    id = parameter:match("^id=(%d+)$")
    if id then break end
   end
  end
 end
 return if id then "rbxassetid://" .. id else nil
end

local function isAvatarThumbnail(image: string): boolean
 local query = image:match("^rbxthumb://(.+)$")
 if not query then return false end
 local thumbnailType, userId
 for parameter in query:gmatch("[^&]+") do
  local name, value = parameter:match("^([^=]+)=(.*)$")
  if name == "type" then
   if thumbnailType then return false end
   thumbnailType = value
  elseif name == "id" then
   if userId then return false end
   userId = value
  end
 end
 return (thumbnailType == "Avatar" or thumbnailType == "AvatarBust" or thumbnailType == "AvatarHeadShot")
  and userId ~= nil and userId:match("^%d+$") ~= nil
end

local function replaceImage(image: string, Icons: IconRegistry, gvessterAssets: {[string]: boolean}): string
 if image == "" or isAvatarThumbnail(image) then return image end

 local asset = canonicalAsset(image)
 if asset and (gvessterAssets[asset] or decorativeTextures[asset]) then return asset end
 if asset and avatarPlaceholders[asset] then return "" end
 local path = asset and iconPaths[asset]
 if path then
  local replacement = Icons.Get(path)
  if replacement ~= "" then return replacement end
  warn("[Pack3] No Gvesster icon for " .. path)
 else
  warn("[Pack3] Removed unclassified template image " .. image)
 end
 return ""
end

function Pack3.Clone(source: Instance, group: string, name: string, parent: Instance?, Icons: IconRegistry): GuiObject
 assert(source.Name == "GameUI", "Pass the imported GameUI ScreenGui from Studs UI Pack 3")
 assert(Icons and Icons.Get, "Pass the Gvesster CheckUIIcons registry")
 local folder = assert(source:FindFirstChild(group), "Missing GameUI." .. group)
 local template = assert(folder:FindFirstChild(name), "Missing template " .. group .. "." .. name)
 assert(template:IsA("GuiObject"), "The selected template must be a GuiObject")
 local clone = assert(template:Clone(), "The selected template must be Archivable")

 local gvessterAssets: {[string]: boolean} = {}
 for _, image in Icons.FlatMap or {} do
  gvessterAssets[image] = true
 end
 local function sanitize(item: Instance)
  if item:IsA("LuaSourceContainer") then item:Destroy()
  elseif item:IsA("ImageLabel") or item:IsA("ImageButton") then
   if item.ImageContent.SourceType == Enum.ContentSourceType.Object then
    warn("[Pack3] Removed object-backed image at " .. item:GetFullName() .. ".ImageContent")
    item.Image = ""
   else
    item.Image = replaceImage(item.Image, Icons, gvessterAssets)
   end
   if item:IsA("ImageButton") then
    item.HoverImage = replaceImage(item.HoverImage, Icons, gvessterAssets)
    item.PressedImage = replaceImage(item.PressedImage, Icons, gvessterAssets)
   end
  end
 end
 sanitize(clone)
 for _, item in clone:GetDescendants() do sanitize(item) end
 clone.Visible = true
 clone.Parent = parent
 return clone
end
return Pack3
