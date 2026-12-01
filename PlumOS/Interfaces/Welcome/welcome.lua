local M = {}
local lang = require("lang")
M.create = function()
  M.group = display.newGroup()
  M.group.x = CX + _W/2
  local Background = display.newRect(M.group, CX, CY, _W, _H)
  Background.fill = Material.Background

  local oval = display.newCircle(M.group, CX, CY + 200, 700)
  oval.rotation = 45
  oval.yScale = 0.7
  oval:setFillColor(0,0,0,0)
  oval.strokeWidth = 3
  oval:setStrokeColor(unpack(Material.Outline))

  local function createWavy(group, x, y, r, amp, count)
    local v = {}
    for i = 1, 120 do
      local a = (i / 120) * (2 * math.pi)
      local cr = r + math.sin(a * count) * amp
      table.insert(v, math.cos(a) * cr)
      table.insert(v, math.sin(a) * cr)
    end
    local w = display.newPolygon(group, x, y, v)
    w:setFillColor(0, 0, 0, 0)
    w.strokeWidth = 4
    return w
  end

  local myWave = createWavy(M.group, CX + 100, -100, 300, 8, 16)
  myWave:setStrokeColor(unpack(Material.Outline))
  
  local go = display.newRoundedRect(M.group, CX + _W/2 - 150, CY + _H/2 - 100, 230, 80, 50)
  go.fill = Material.Primary
  local goText = display.newText(M.group, lang.get("next_btn"), go.x, go.y, Font2, 30)
  go.width = goText.width + 40
  go.x = CX + _W/2 - go.width/2 - 30
  goText.x = go.x
  local function continueT(event)
    if event.phase == "began" then
      transition.cancel(go)
      transition.cancel(goText)
      go.alpha = 0.7
      goText.alpha = 0.7
    elseif event.phase == "ended" then
      go:removeEventListener("touch", continueT)
      transition.cancel(oval)
      transition.cancel(myWave)
      transition.to(go, {
        time = 300,
        alpha = 1
      })
      transition.to(goText, {
        time = 300,
        alpha = 1
      })
      PRIVACY.create()
      transition.to(M.group, {
        time = 300,
        x = CX - _W - _W/2,
        transition = easing.outCubic,
        onComplete = function()
          isAnimating = false
          M.group = display.remove(M.group)
        end
      })
      transition.to(PRIVACY.group, {
        time = 300,
        x = 0,
        transition = easing.outCubic
      })
    end
    return true
  end
  go:addEventListener("touch", continueT)
  
  local leftX = CX - (_W - 100) * 0.5
  
  local line1 = display.newText({
    text = "Welcome to",
    x = leftX,
    y = CY + 65,
    font = Font2,
    fontSize = 60
  })
  line1.anchorX = 0
  line1.fill = Material.Text
  M.group:insert(line1)

  local line2Y = CY + 135

  local part1 = display.newText({
    text = "your ",
    x = leftX,
    y = line2Y,
    font = Font2,
    fontSize = 60
  })
  part1.anchorX = 0
  part1.fill = Material.Text
  M.group:insert(part1)

  local part2 = display.newText({
    text = "PlumOS",
    x = part1.x + part1.width,
    y = line2Y,
    font = Font2,
    fontSize = 60
  })
  part2.anchorX = 0
  part2:setFillColor(unpack(Material.TextAccent))
  M.group:insert(part2)

  local part3 = display.newText({
    text = " " .. VERSION,
    x = part2.x + part2.width,
    y = line2Y,
    font = Font3,
    fontSize = 60
  })
  part3.anchorX = 0
  part3.fill = Material.Text
  M.group:insert(part3)

  local desc = display.newText({
    text = string.format(lang.get("welcome_desc"), VERSION),
    x = CX,
    y = CY + 350,
    width = _W - 100,
    font = Font2,
    fontSize = 30,
    align = "left"
  })
  desc.alpha = 0.7
  desc.fill = Material.Text
  M.group:insert(desc)
  local Language = display.newText(M.group, "English▼", leftX, CY + _H/2 - 100, Font2, 30)
  Language.fill = Material.TextAccent
  Language.anchorX = 0
  
  local function changeLaunguage(event)
    if event.phase == "began" then
      transition.cancel(Language)
      Language.alpha = 0.7
    elseif event.phase == "ended" then
      if Language.text == "Русский▼" then
        Language.text = "English▼"
        lang.current = "en"
        desc.text = string.format(lang.get("welcome_desc"), VERSION)
        goText.text = lang.get("next_btn")
        go.width = goText.width + 40
        go.x = CX + _W/2 - go.width/2 - 30
        goText.x = go.x
      else
        Language.text = "Русский▼"
        lang.current = "ru"
        desc.text = string.format(lang.get("welcome_desc"), VERSION)
        goText.text = lang.get("next_btn")
        go.width = goText.width + 40
        go.x = CX + _W/2 - go.width/2 - 30
        goText.x = go.x
      end
      transition.to(Language, {
          time = 300,
          alpha = 1
      })
    end
    return true
  end
  Language:addEventListener("touch", changeLaunguage)
  
  transition.to(myWave, {
    time = 60000,
    rotation = 360,
    iterations = 0
  })
  transition.to(oval, {
    time = 10000,
    rotation = 30,
    transition = easing.continuousLoop,
    iterations = 0
  })
  transition.to(M.group, {
    time = 300,
    x = 0,
    transition = easing.outCubic
  })
end
return M