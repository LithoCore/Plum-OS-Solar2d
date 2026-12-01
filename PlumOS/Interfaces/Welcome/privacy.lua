local M = {}
local lang = require("lang")
M.create = function()
  M.group = display.newGroup()
  local Background = display.newRect(M.group, CX, CY, _W, _H)
  Background.fill = Material.Background
  local oval = display.newCircle(M.group, CX, CY + 200, 700)
  oval.rotation = -45
  oval.yScale = 0.7
  oval:setFillColor(0,0,0,0)
  oval.strokeWidth = 3
  oval:setStrokeColor(unpack(Material.Outline))
  M.group.x = CX + _W/2
  local go = display.newRoundedRect(M.group, CX + _W/2 - 150, CY + _H/2 - 100, 230, 80, 50)
  go.fill = Material.Primary
  local goText = display.newText(M.group, lang.get("accept_btn"), go.x, go.y, Font2, 30)
  go.width = goText.width + 40
  go.x = CX + _W/2 - go.width/2 - 30
  goText.x = go.x

  local card = display.newRoundedRect(M.group, CX, CY, _W - 100, _H * 0.48, 44)
  card.fill = Material.Surface
  --card.strokeWidth = 2
  --card:setStrokeColor(unpack(Material.Outline))

  local desc = display.newText({
    text = lang.get("privacy_desc"),
    x = CX,
    y = card.y,
    width = card.width - 60,
    font = Font2,
    fontSize = 26,
    align = "left"
  })
  desc:setFillColor(unpack(Material.Text))
  desc.alpha = 0.7
  M.group:insert(desc)
  card.height = desc.height + 40
  
  local title1 = display.newText({
    text = lang.get("privacy_title_1"),
    x = CX - (_W - 100) * 0.5,
    y = 0,
    font = Font1,
    fontSize = 54
  })
  title1.anchorX = 0
  title1:setFillColor(unpack(Material.Text))
  M.group:insert(title1)

  local title2 = display.newText({
    text = lang.get("privacy_title_2"),
    x = CX - (_W - 100) * 0.5,
    y = (card.y - card.height * 0.5) - 50,
    font = Font1,
    fontSize = 54
  })
  title2.anchorX = 0
  title2:setFillColor(unpack(Material.TextAccent))
  M.group:insert(title2)
  title1.y = title2.y - 65
  
  local function onAccept(event)
    if event.phase == "began" then
      transition.cancel(go)
      transition.cancel(goText)
      go.alpha = 0.7
      goText.alpha = 0.7
    elseif event.phase == "ended" then
      go:removeEventListener("touch", onAccept)
      DESKTOP.create()
      M.group:toFront()
      transition.cancel(oval)
      transition.to(go, {
          time = 300,
          alpha = 1
      })
      transition.to(goText, {
          time = 300,
          alpha = 1
      })
      transition.to(M.group, {
          time = 300,
          alpha = 0
      })
    end
    return true
  end
  go:addEventListener("touch", onAccept)

  transition.to(oval, {
    time = 10000,
    rotation = -30,
    transition = easing.continuousLoop,
    iterations = 0
  })
end
return M