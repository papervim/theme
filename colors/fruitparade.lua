vim.cmd.highlight "clear"
vim.cmd.syntax "reset"

vim.g.colors_name = "fruitparade"

local theme = require "papervim.theme"

local palette = {
  dark = {
    ---@enum papaervim.palette.fruitparade
    accents = {
      grapefruit = 0xe8959d,
      peach = 0xf7bdb0,
      papaya = 0xf5c689,
      citron = 0xf7ebb2,
      kiwi = 0xb4db9c,
      lime = 0x7be8dc,
      mulberry = 0x8883cc,
      blueberry = 0x6cb4f5,
      cherry = 0xf6abf7,
      dragon_fruit = 0xe83180,

      coconut = 0xdbd2c7,
      blackcurrant = 0x40393b,
      grape = 0x99aad0,
    },
    shades = {
      0x1d1b24,
      0x18151f,
      0x2d2b40,
      0x2e2b36,
      0x4d485c,
      0x747a86,
      0xbdc9d9,
      0xd3e1f2,
    },
  },
  light = {
    accents = {
      grapefruit = 0xbc343d,
      peach = 0xd36b3c,
      papaya = 0x9c6203,
      citron = 0xab8902,
      kiwi = 0x5d870f,
      lime = 0x08997f,
      mulberry = 0x6c5bd9,
      blueberry = 0x3284dc,
      cherry = 0xc439a8,
      dragon_fruit = 0xef1028,

      coconut = 0x857e76,
      blackcurrant = 0x342f30,
      grape = 0x8a93a8,
    },
    shades = {
      0xf0edea,
      0xeae4dc,
      0xe8ded4,
      0xe8d9cc,
      0xddd1eb,
      0xbbb3c9,
      0x6d7385,
      0x43537f,
    },
  },
}

local palette = palette[vim.o.background]
local accents, shades = palette.accents, palette.shades

---@type papervim.theme.template
local template = {
  fg = shades[8],
  inactive = shades[7],
  nontext = shades[6],

  bg = shades[1],
  float = shades[2],
  cursorline = shades[3],
  hovered = shades[4],
  highlight = shades[5],

  primary = accents.peach,
  secondary = accents.cherry,
  third = accents.papaya,

  directory = accents.blueberry,
  path = accents.citron,
  regex = accents.citron,
  number = accents.papaya,
  string = accents.papaya,
  character = accents.papaya,
  keyword = accents.mulberry,
  type = accents.peach,
  constant = accents.papaya,
  module = accents.citron,
  ["function"] = accents.cherry,
  parameter = accents.lime,
  member = accents.blueberry,
  comment = accents.grape,
  document = accents.kiwi,
  operator = accents.grape,
  delimiter = accents.grape,
  macro = accents.kiwi,
  meta = accents.grapefruit,

  error = accents.peach,
  warn = accents.papaya,
  info = accents.blueberry,
  hint = accents.mulberry,
  ok = accents.lime,

  added = accents.lime,
  changed = accents.peach,
  removed = accents.grapefruit,

  red = accents.grapefruit,
  orange = accents.peach,
  yellow = accents.citron,
  green = accents.kiwi,
  cyan = accents.lime,
  blue = accents.blueberry,
  purple = accents.mulberry,
  pink = accents.cherry,
  black = accents.blackcurrant,
  white = accents.coconut,
  gray = accents.grape,
}

theme.use {
  template = template,
  override = function(template)
    return {
      Cursor = { bg = accents.dragon_fruit },
      Visual = { bg = theme.mix(accents.dragon_fruit, template.highlight, 0.8) },
    }
  end,
}
