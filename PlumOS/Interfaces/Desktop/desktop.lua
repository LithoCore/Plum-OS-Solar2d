local M = {}
local posX = 117
local posY = 0
local currentColumn = 1
local widget = require("widget")
M.create = function()
  M.group = display.newGroup()
  local function formatAppName(s)
    local p = s:match("^" .. ("[\1-\127\194-\244][\128-\191]*"):rep(9) .. "()")
    return p and s:sub(1, p - 1) .. "..." or s
  end
  local Background = display.newImageRect(M.group, "Resources/Wallpapers/wall1.jpg", _W, _H)
  Background.x = CX
  Background.y = CY
  Background.fill.effect = "filter.blurGaussian"
  Background.fill.effect.horizontal.blurSize = 50
  Background.fill.effect.vertical.blurSize = 50
  local scrollView = widget.newScrollView({
    x = CX,
    y = CY,
    width = _W,
    height = _H,
    horizontalScrollDisabled = true,
    hideBackground = true,
    topPadding = 150,
    bottomPadding = 200
  })
  M.group:insert(scrollView)
  for i = 1, 50 do
    local appGroup = display.newGroup()
    scrollView:insert(appGroup)
    local iconRect = display.newRoundedRect(appGroup, 0, 0, 100, 100, 50)
    iconRect.fill = Material.Secondary
    local appText = display.newText(appGroup, formatAppName("Jump"), 0, 70, Font1, 20)
    local iconPolygon = display.newPolygon(appGroup, 0, 0, {-36,-30,36,-30,36,-35,35,-40,32,-46,29,-51,24,-56,21,-59,29,-68,30,-70,28,-72,25,-72,16,-63,10,-65,3,-66,-3,-66,-10,-65,-16,-63,-25,-72,-28,-72,-30,-70,-29,-68,-21,-59,-24,-56,-29,-51,-32,-46,-35,-40,-36,-35,-36,-31})
    iconPolygon.fill = Material.TextAccent
    appText.fill = Material.Text
    appText.alpha = 0.9
    appGroup.x = posX
    appGroup.y = posY
    if currentColumn < 4 then
      posX = posX + 162
      currentColumn = currentColumn + 1
    else
      posX = 117
      posY = posY + 175
      currentColumn = 1
    end
  end
end
return M