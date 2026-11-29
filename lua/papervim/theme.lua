---@class papervim.theme.opts
---@field override? table<string, (fun(template: papervim.theme.template): table<string, vim.api.keyset.highlight>)?>

---@type papervim.theme.opts
local config = {
  override = {}
}

---@param color papervim.theme.color
local hex = function(color)
  if type(color) == "string" then return vim.api.nvim_get_color_by_name(color) end
  return color
end

---@param x papervim.theme.color
---@param y papervim.theme.color
---@param t papervim.theme.color
local mix = function(x, y, t)
  local x = hex(x)
  local y = hex(y)

  local r1 = bit.band(bit.rshift(x, 16), 0xFF)
  local g1 = bit.band(bit.rshift(x, 8), 0xFF)
  local b1 = bit.band(x, 0xFF)

  local r2 = bit.band(bit.rshift(y, 16), 0xFF)
  local g2 = bit.band(bit.rshift(y, 8), 0xFF)
  local b2 = bit.band(y, 0xFF)

  local r = math.floor(r1 + (r2 - r1) * t)
  local g = math.floor(g1 + (g2 - g1) * t)
  local b = math.floor(b1 + (b2 - b1) * t)

  return bit.bor(
    0,
    bit.lshift(r, 16),
    bit.lshift(g, 8),
    b
  )
end

---@param palette papervim.theme.palette
---@return papervim.theme.color[]
local function ansi(palette)
  local colors = {
    palette.black,
    palette.red,
    palette.green,
    palette.yellow,
    palette.blue,
    palette.purple,
    palette.cyan,
    palette.white,
  }

  local bright = vim.tbl_map(function(color) return mix(color, 0xf0f0f0, 0.2) end, colors)

  return vim.list_extend(colors, bright)
end

---@class papervim.theme.args
---@field name? string
---@field template papervim.theme.template
---@field ansi? integer[]
---@field override? fun(template: papervim.theme.template): table<string, vim.api.keyset.highlight>

---@param args papervim.theme.args
local function use(args)
  local t = args.template

  local user_override = config.override[args.name or vim.g.colors_name]
  local user_overrided = user_override and user_override(t) or {}
  local local_overrided = args.override and args.override(t) or {}
  local overrided = vim.tbl_extend("force", local_overrided, user_overrided)

  ---@type table<string, vim.api.keyset.highlight>
  local values = {
    Search = { bg = mix(t.third, t.bg, 0.6) },
    CurSearch = { bg = t.third, fg = t.float },
    Visual = { bg = mix(t.primary, t.bg, 0.8) },

    NonText = { fg = t.nontext },
    Directory = { fg = t.directory, bold = true },
    ErrorMsg = { fg = t.error },
    Error = { fg = t.error },
    MoreMsg = { fg = t.secondary },
    ModeMsg = { fg = t.primary },

    LineNr = { link = 'NonText' },
    CursorLineNr = { fg = t.primary },

    Question = { fg = t.secondary },
    WinSeparator = { fg = t.nontext },
    Title = { fg = t.primary, bold = true },

    WarningMsg = { fg = t.warn },
    Folded = {},
    SignColumn = { fg = t.nontext },
    Conceal = { fg = t.nontext },

    SpellBad = { undercurl = true },
    SpellCap = { undercurl = true, special = t.warn },
    SpellRare = { undercurl = true, special = t.hint },
    SpellLocal = { undercurl = true, special = t.ok },

    Pmenu = { fg = t.inactive, bg = t.float },
    PmenuSel = { bg = t.hovered },
    PmenuKind = { fg = t.nontext },
    PmenuKindSel = { fg = t.nontext, bg = t.hovered },
    PmenuExtra = { fg = t.nontext },
    PmenuExtraSel = { fg = t.nontext, bg = t.hovered },
    PmenuMatch = { fg = t.primary },
    PmenuMatchSel = { fg = t.primary, bg = t.hovered },
    PmenuThumb = { bg = t.hovered },
    PmenuBorder = { fg = t.nontext },

    Normal = { fg = t.fg, bg = t.bg },
    NormalFloat = { bg = t.float },
    FloatBorder = { fg = t.nontext },

    WinBar = { fg = t.inactive },
    WinBarNC = { link = "WinBar" },

    StatusLine = { fg = t.fg, bg = t.float },
    StatusLineNC = { link = "StatusLine" },

    TabLine = { fg = t.inactive, bg = t.float },
    TabLineSel = { fg = t.fg, bg = t.bg, bold = true },
    TabLineFill = { bg = t.float },

    CursorColumn = { bg = t.cursorline },
    CursorLine = { bg = t.cursorline },
    ColorColumn = { bg = t.highlight },
    QuickFixLine = { link = "Visual" },

    OkMsg = { fg = t.ok },

    Cursor = { bg = t.primary },
    lCursor = { link = "Cursor" },

    FloatShadow = { bg = t.nontext, blend = 80 },
    FloatShadowThrough = { bg = t.nontext, blend = 100 },

    Substitute = { fg = t.float, bg = t.removed },

    Special = { fg = t.secondary },

    LspCodeLens = { link = "LspInlayHint" },
    LspInlayHint = { fg = t.nontext, bg = t.hovered },
    LspReferenceText = { bg = t.highlight },

    DiagnosticError = { fg = t.error },
    DiagnosticWarn = { fg = t.warn },
    DiagnosticInfo = { fg = t.info },
    DiagnosticHint = { fg = t.hint },
    DiagnosticOk = { fg = t.ok },
    DiagnosticUnnecessary = { dim = true },

    DiagnosticVirtualTextError = { fg = t.error, bg = mix(t.error, t.bg, 0.9) },
    DiagnosticVirtualTextWarn = { fg = t.warn, bg = mix(t.warn, t.bg, 0.9) },
    DiagnosticVirtualTextInfo = { fg = t.info, bg = mix(t.info, t.bg, 0.9) },
    DiagnosticVirtualTextHint = { fg = t.hint, bg = mix(t.hint, t.bg, 0.9) },
    DiagnosticVirtualTextOk = { fg = t.ok, bg = mix(t.ok, t.bg, 0.9) },

    DiagnosticUnderlineError = { special = t.error, undercurl = true },
    DiagnosticUnderlineWarn = { special = t.warn, undercurl = true },
    DiagnosticUnderlineInfo = { special = t.info, undercurl = true },
    DiagnosticUnderlineHint = { special = t.hint, undercurl = true },
    DiagnosticUnderlineOk = { special = t.ok, underline = true },

    Added = { fg = t.added },
    Changed = { fg = t.changed },
    Removed = { fg = t.removed },

    DiffAdd = { bg = mix(t.added, t.bg, 0.9) },
    DiffChange = {},
    DiffDelete = { bg = mix(t.removed, t.bg, 0.9) },
    DiffText = { bg = mix(t.changed, t.bg, 0.9) },
    DiffTextAdd = { bg = mix(t.added, t.bg, 0.9) },

    ["@diff.plus"] = { link = "DiffAdd" },
    ["@diff.delta"] = { link = "DiffChange" },
    ["@diff.minus"] = { link = "DiffDelete" },

    MatchParen = { bg = t.highlight, fg = t.primary },

    Character = { fg = t.character },
    Constant = { fg = t.constant, bold = true },
    Number = { fg = t.number },
    Boolean = { link = "Constant" },
    Statement = { link = "Keyword" },
    Label = { fg = t["function"] },
    Keyword = { fg = t.keyword },
    ["@keyword.operator"] = { fg = t.operator },
    PreProc = { link = "Keyword" },
    Macro = { fg = t.macro },
    ["@constant.macro"] = { fg = t.macro, bold = true },
    Type = { fg = t.type },
    Tag = { fg = t.keyword },

    Comment = { fg = t.comment, italic = true },
    ["@comment.documentation"] = { fg = t.document },
    ["@variable"] = { italic = true },
    ["@variable.member"] = { fg = t.member, italic = true },
    ["@variable.parameter"] = { fg = t.parameter, italic = true },
    ["@lsp.type.parameter"] = { fg = t.parameter, italic = true },

    ["@variable.builtin"] = { bold = true },
    ["@variable.parameter.builtin"] = { fg = t.parameter, italic = true, bold = true },
    ["@constant"] = { link = "Constant" },
    ["@constant.builtin"] = { fg = t.constant, bold = true },
    ["@module"] = { fg = t.module },
    ["@module.builtin"] = { fg = t.module, bold = true },

    String = { fg = t.string },
    ["@string.escape"] = { fg = t.secondary },
    ["@string.regexp"] = { fg = t.regex },
    ["@string.special.path"] = { fg = t.path },

    ["@type.builtin"] = { fg = t.type, bold = true },
    ["@attribute"] = { fg = t.meta },
    ["@attribute.builtin"] = { fg = t.meta, bold = true },
    ["@tag.attribute"] = { fg = t.member },
    ["@property"] = { fg = t.member },
    Identifier = { link = "@variable" },
    Function = { fg = t["function"] },
    ["@function.builtin"] = { fg = t["function"], bold = true },
    ["@function.macro"] = { fg = t.macro },
    ["@constructor"] = { fg = t.constant },
    Operator = { fg = t.operator },
    Delimiter = { fg = t.delimiter },
    ["@tag.delimiter"] = { fg = t.delimiter },
    ["@punctuation.special"] = { fg = t.operator },
    TODO = { fg = t.primary },

    ["@tag.builtin"] = { fg = t.keyword, bold = true },

    ["@lsp.mod.documentation"] = { fg = t.document },
    ["@lsp.typemod.keyword"] = { fg = t.keyword },
    ["@lsp.type.property"] = { fg = t.member },
    ["@lsp.type.concept"] = { fg = t["function"] },
    ["@lsp.type.lifetime"] = { fg = t["function"] },
    ["@lsp.type.component"] = { fg = t.type },
    ["@lsp.type.escapeSequence"] = { link = "@string.escape" },
    ["@lsp.typemod.variable.mutable"] = { underline = true },
    ["@lsp.type.selfKeyword"] = { bold = true },
    ["@lsp.type.selfTypeKeyword"] = { bold = true },
    ["@lsp.typemod.selfKeyword"] = { bold = true },
    ["@lsp.type.builtinAttribute"] = { bold = true },
    ["@lsp.mod.defaultLibrary"] = { bold = true },
    ["@lsp.mod.attribute"] = { fg = t.meta },

    ["@markup.quote"] = { fg = t.primary },
    ["@markup.link"] = { fg = t.path },
    ["@markup.link.label"] = { fg = t.keyword },
    ["@markup.link.url"] = { underline = true },
    ["@markup.raw"] = { fg = t.primary },
    ["@markup.list"] = { fg = t.primary },
    ["@markup.list.checked"] = { fg = t.ok },
    ["@markup.list.unchecked"] = { fg = t.inactive },

    -- mini-icons
    MiniIconsAzure = { fg = t.blue },
    MiniIconsBlue = { fg = t.purple },
    MiniIconsCyan = { fg = t.cyan },
    MiniIconsGreen = { fg = t.green },
    MiniIconsGrey = { fg = t.gray },
    MiniIconsRed = { fg = t.red },
    MiniIconsOrange = { fg = t.orange },
    MiniIconsPurple = { fg = t.pink },
    MiniIconsYellow = { fg = t.yellow },

    -- blink
    BlinkCmpMenuBorder = { link = "PmenuBorder" },
    BlinkCmpLabelMatch = { link = "PmenuMatch" },
    BlinkCmpLabelDeprecated = { strikethrough = true },

    BlinkCmpKindText = { fg = t.comment },
    BlinkCmpKindMethod = { fg = t["function"] },
    BlinkCmpKindFunction = { fg = t["function"] },
    BlinkCmpKindConstructor = { fg = t.type },
    BlinkCmpKindField = { fg = t.member },
    BlinkCmpKindVariable = { fg = t.parameter },
    BlinkCmpKindClass = { fg = t.type },
    BlinkCmpKindInterface = { fg = t.type },
    BlinkCmpKindModule = { fg = t.module },
    BlinkCmpKindProperty = { fg = t.member },
    BlinkCmpKindUnit = { fg = t.operator },
    BlinkCmpKindValue = { fg = t.constant },
    BlinkCmpKindEnum = { fg = t.constant },
    BlinkCmpKindKeyword = { fg = t.keyword },
    BlinkCmpKindSnippet = { fg = t.keyword },
    BlinkCmpKindColor = { fg = t.constant },
    BlinkCmpKindFile = { fg = t.path },
    BlinkCmpKindReference = { fg = t.member },
    BlinkCmpKindFolder = { fg = t.directory },
    BlinkCmpKindEnumMember = { fg = t.member },
    BlinkCmpKindConstant = { fg = t.constant },
    BlinkCmpKindStruct = { fg = t.type },
    BlinkCmpKindEvent = { fg = t.type },
    BlinkCmpKindOperator = { fg = t.operator },
    BlinkCmpKindTypeParameter = { fg = t.type },

    RenderMarkdownH1 = { fg = t.primary },
    RenderMarkdownH2 = { fg = t.primary },
    RenderMarkdownH3 = { fg = t.primary },
    RenderMarkdownH4 = { fg = t.primary },
    RenderMarkdownH5 = { fg = t.primary },
    RenderMarkdownH6 = { fg = t.primary },
    RenderMarkdownH1Bg = { bg = t.hovered },
    RenderMarkdownH2Bg = { bg = t.hovered },
    RenderMarkdownH3Bg = { bg = t.hovered },
    RenderMarkdownH4Bg = { bg = t.hovered },
    RenderMarkdownH5Bg = { bg = t.hovered },
    RenderMarkdownH6Bg = { bg = t.hovered },
    RenderMarkdownCode = { bg = t.hovered },
    RenderMarkdownTableHead = { fg = t.nontext },
    RenderMarkdownTableRow = { fg = t.nontext },
    RenderMarkdownBullet = { link = "@markup.list" },

    DropBarIconKindDefault = { fg = t.primary },
    DropBarIconKindMarkdownH1 = { fg = t.primary },
    DropBarIconKindMarkdownH2 = { fg = t.primary },
    DropBarIconKindMarkdownH3 = { fg = t.primary },
    DropBarIconKindMarkdownH4 = { fg = t.primary },
    DropBarIconKindMarkdownH5 = { fg = t.primary },
    DropBarIconKindMarkdownH6 = { fg = t.primary },
  }

  local merged = vim.tbl_deep_extend("force", values, overrided)
  for name, val in pairs(merged) do
    vim.api.nvim_set_hl(0, name, val)
  end

  for idx, color in ipairs(args.ansi or ansi(t)) do
    vim.g["terminal_color_" .. idx - 1] = type(color) == "number" and ("#%06X"):format(color) or color
  end
end

return {
  use = use,
  mix = mix,
  ansi = ansi,
  ---@param opts? papervim.theme.opts
  setup = function(opts)
    if opts then
      config = vim.tbl_deep_extend("force", config, opts)
    end
  end,
}
