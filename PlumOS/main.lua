CX = display.contentCenterX
CY = display.contentCenterY
_W = display.actualContentWidth
_H = display.actualContentHeight
VERSION = "2.1"
Themes = {
  RedPlum = {
    Background = {0.09, 0.09, 0.10},
    Surface = {0.14, 0.13, 0.15},
    Primary = {0.58, 0.28, 0.48},
    Secondary = {0.26, 0.18, 0.24},
    Outline = {0.40, 0.20, 0.33},
    TextAccent = {0.85, 0.45, 0.72},
    Text = {1, 1, 1},
  },
  BluePlum = {
    Background = {0.08, 0.09, 0.11},
    Surface = {0.13, 0.14, 0.18},
    Primary = {0.32, 0.38, 0.68},
    Secondary = {0.18, 0.21, 0.32},
    Outline = {0.24, 0.28, 0.48},
    TextAccent = {0.55, 0.65, 0.95},
    Text = {1, 1, 1},
  },
    YellowPlum = {
    Background = {0.10, 0.09, 0.08},
    Surface = {0.16, 0.14, 0.12},
    Primary = {0.58, 0.42, 0.18},
    Secondary = {0.28, 0.22, 0.14},
    Outline = {0.42, 0.30, 0.14},
    TextAccent = {0.92, 0.72, 0.35},
    Text = {1, 1, 1},
  },
  GreenPlum = {
    Background = {0.08, 0.10, 0.09},
    Surface = {0.12, 0.15, 0.14},
    Primary = {0.24, 0.48, 0.38},
    Secondary = {0.15, 0.25, 0.21},
    Outline = {0.20, 0.36, 0.29},
    TextAccent = {0.48, 0.82, 0.66},
    Text = {1, 1, 1},
  },
  LightPlum = {
    Background = {0.97, 0.95, 0.96},
    Surface = {0.92, 0.88, 0.90},
    Primary = {0.58, 0.28, 0.48},
    Secondary = {0.85, 0.78, 0.82},
    Outline = {0.75, 0.62, 0.70},
    TextAccent = {0.55, 0.22, 0.44},
    Text = {0.12, 0.10, 0.11},
  }
}

Material = Themes.GreenPlum
Font1 = "Fonts/ProductSans-Bold"
Font2 = "Fonts/ProductSans-Regular"
display.setStatusBar(display.HiddenStatusBar)
WELCOME = require "Interfaces.Welcome.welcome"
DESKTOP = require "Interfaces.Desktop.desktop"
PRIVACY = require "Interfaces.Welcome.privacy"
WELCOME.create()