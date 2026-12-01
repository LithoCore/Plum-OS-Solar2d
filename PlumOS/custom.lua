local M = {}

function M.newRoundedRect(g,x,y,ow,oh,r,style)
  local w = math.floor(ow)
  local h = math.floor(oh)
  local R={0,0,0,0}
  if type(r)=="number" then
    for i=1,4 do R[i]=r end
  elseif type(r)=="table" and #r>0 then
    for i=1,4 do R[i]=r[i] or 0 end
  else
    R[1],R[2],R[3],R[4]=r.tl or 0,r.tr or 0,r.br or 0,r.bl or 0
  end

  for i=1,4 do
    if R[i] < 0 then R[i] = 0 end
  end

  local function clampPairs(R,w,h)
    local capW = math.max(0, w - 2)
    local capH = math.max(0, h - 2)
    for _=1,4 do
      local sTop    = R[1]+R[2]
      local sBottom = R[3]+R[4]
      local sLeft   = R[1]+R[4]
      local sRight  = R[2]+R[3]

      if sTop > capW then
        local k = capW / sTop
        R[1],R[2] = R[1]*k, R[2]*k
      end
      if sBottom > capW then
        local k = capW / sBottom
        R[3],R[4] = R[3]*k, R[4]*k
      end
      if sLeft > capH then
        local k = capH / sLeft
        R[1],R[4] = R[1]*k, R[4]*k
      end
      if sRight > capH then
        local k = capH / sRight
        R[2],R[3] = R[2]*k, R[3]*k
      end
    end
    return R
  end

  R = clampPairs(R,w,h)

  local hw,hh=w/2,h/2
  local path={}

  local function arc(cx,cy,rad,a1,a2)
    if rad<=0 then return {{cx,cy}} end
    local segs = 8
    local pts={}
    for i=0,segs do
      local a=math.rad(a1 + (a2 - a1) * (i/segs))
      pts[#pts+1]={cx+math.cos(a)*rad, cy+math.sin(a)*rad}
    end
    return pts
  end

  local function add(pts)
    for i=1,#pts do
      path[#path+1]=pts[i][1]
      path[#path+1]=pts[i][2]
    end
  end

  add(arc(-hw+R[1],-hh+R[1],R[1],180,270))
  add(arc(hw-R[2], -hh+R[2],R[2],270,360))
  add(arc(hw-R[3],  hh-R[3],R[3],0,90))
  add(arc(-hw+R[4], hh-R[4],R[4],90,180))

  if #path<6 then
    path = {
      -hw, -hh,
       hw, -hh,
       hw,  hh,
      -hw,  hh
    }
  end

  local minx,maxx,miny,maxy=path[1],path[1],path[2],path[2]
  for i=1,#path,2 do
    local px,py=path[i],path[i+1]
    if px<minx then minx=px end
    if px>maxx then maxx=px end
    if py<miny then miny=py end
    if py>maxy then maxy=py end
  end
  local dx = maxx - minx
  local dy = maxy - miny
  local scalex = dx~=0 and (w/dx) or 1
  local scaley = dy~=0 and (h/dy) or 1
  for i=1,#path,2 do
    path[i]   = (path[i]-minx)*scalex - w/2
    path[i+1] = (path[i+1]-miny)*scaley - h/2
  end

  local poly=display.newPolygon(g,x,y,path)
  poly.width  = w
  poly.height = h

  if style then
    if style.fillColor then poly:setFillColor(unpack(style.fillColor)) end
    if style.strokeColor then poly:setStrokeColor(unpack(style.strokeColor)) end
    if style.strokeWidth then poly.strokeWidth=style.strokeWidth end
    if style.alpha then poly.alpha=style.alpha end
    if style.blendMode then poly.blendMode=style.blendMode end
    if style.rotation then poly.rotation=style.rotation end
  end

  local old = poly.setFillColor
  poly.color = style and style.fillColor or {1, 1, 1}
  function poly:setFillColor(...)
    self.color = {...}
    old(self, ...)
  end

  return poly
end

return M