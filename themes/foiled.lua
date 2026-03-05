-- Curses, foiled again! Textadept theme by japanoise

-- Assumes the usage of a dark 16-color terminal.  Note that despite the name,
-- base16 will make your dark and light colors the same and may mess up this
-- theme.

-- Based on Terminal theme:
-- Copyright 2007-2026 Mitchell. See LICENSE.

local view, colors, styles = view, view.colors, view.styles

-- First define the _terminal_ colors, i.e. the base palette

-- Normal colors.
colors.t_black = 0x000000
colors.t_red = 0x000080
colors.t_green = 0x008000
colors.t_yellow = 0x008080
colors.t_blue = 0x800000
colors.t_magenta = 0x800080
colors.t_cyan = 0x808000
colors.t_white = 0xC0C0C0

-- Light colors.
colors.t_light_black = 0x404040
colors.t_light_red = 0x0000FF
colors.t_light_green = 0x00FF00
colors.t_light_yellow = 0x00FFFF
colors.t_light_blue = 0xFF0000
colors.t_light_magenta = 0xFF00FF
colors.t_light_cyan = 0xFFFF00
colors.t_light_white = 0xFFFFFF

-- Now the _semantic_ colors. This makes it easy enough to hack the theme.
colors.bg = colors.t_black
colors.fg = colors.t_white
colors.linum = colors.t_cyan

colors.red = colors.t_light_red
colors.green = colors.t_light_green
colors.yellow = colors.t_light_yellow
colors.blue = colors.t_light_blue
colors.magenta = colors.t_light_magenta
colors.cyan = colors.t_light_cyan
colors.grey = colors.t_light_black

-- Predefined styles.
styles[view.STYLE_DEFAULT] = {fore = colors.fg, back = colors.bg}
styles[view.STYLE_LINENUMBER] = {fore = colors.linum}
styles[view.STYLE_BRACELIGHT] = {fore = colors.cyan, bold = true}
styles[view.STYLE_BRACEBAD] = {fore = colors.red}
-- styles[view.STYLE_CONTROLCHAR] ={}
-- styles[view.STYLE_INDENTGUIDE] ={}
styles[view.STYLE_CALLTIP] = {fore = colors.fg, back = colors.bg}
styles[view.STYLE_FOLDDISPLAYTEXT] = {fore = colors.grey}

-- Tag styles.
styles[lexer.ANNOTATION] = {fore = colors.magenta}
styles[lexer.ATTRIBUTE] = {fore = colors.blue}
-- styles[lexer.BOLD] = {}
styles[lexer.CLASS] = {fore = colors.yellow}
-- styles[lexer.CODE] = {}
styles[lexer.COMMENT] = {fore = colors.grey}
-- styles[lexer.CONSTANT] = {}
styles[lexer.CONSTANT_BUILTIN] = {fore = colors.magenta}
-- styles[lexer.EMBEDDED] = {}
styles[lexer.ERROR] = {fore = colors.red}
-- styles[lexer.FUNCTION] = {}
styles[lexer.FUNCTION_BUILTIN] = {fore = colors.yellow}
-- styles[lexer.FUNCTION_METHOD] = {}
styles[lexer.HEADING] = {fore = colors.magenta}
styles[lexer.IDENTIFIER] = {}
-- styles[lexer.ITALIC] = {}
styles[lexer.KEYWORD] = {fore = colors.blue}
styles[lexer.LABEL] = {fore = colors.magenta}
-- styles[lexer.LINK] = {}
styles[lexer.LIST] = {fore = colors.cyan}
styles[lexer.NUMBER] = {fore = colors.cyan}
-- styles[lexer.OPERATOR] = {}
styles[lexer.PREPROCESSOR] = {fore = colors.magenta}
-- styles[lexer.REFERENCE] = {}
styles[lexer.REGEX] = {fore = colors.green}
styles[lexer.STRING] = {fore = colors.green}
styles[lexer.TAG] = {fore = colors.blue}
styles[lexer.TYPE] = {fore = colors.blue}
-- styles[lexer.UNDERLINE] = {}
-- styles[lexer.VARIABLE] = {}
styles[lexer.VARIABLE_BUILTIN] = {fore = colors.yellow}
-- styles[lexer.WHITESPACE] = {}

-- CSS.
styles.property = styles[lexer.ATTRIBUTE]
-- styles.pseudoclass = {}
-- styles.pseudoelement = {}
-- Diff.
styles.addition = {fore = colors.green}
styles.deletion = {fore = colors.red}
styles.change = {fore = colors.yellow}
-- HTML.
styles.tag_unknown = styles.tag .. {fore = colors.red}
styles.attribute_unknown = styles.attribute .. {fore = colors.red}
-- Latex, TeX, and Texinfo.
styles.command = styles[lexer.KEYWORD]
styles.command_section = styles[lexer.HEADING]
styles.environment = styles[lexer.TYPE]
styles.environment_math = styles[lexer.NUMBER]
-- Makefile.
-- styles.target = {}
-- Markdown.
-- styles.hr = {}
-- Output.
styles.csi = {visible = false}
local csi_colors = {
	black = colors.t_black, red = colors.t_red,
	green = colors.t_green, yellow = colors.t_yellow,
	blue = colors.t_blue, magenta = colors.t_magenta,
	cyan = colors.t_cyan, white = colors.t_white,
	black_bright = colors.t_light_black, red_bright = colors.t_light_red,
	green_bright = colors.t_light_green, yellow_bright = colors.t_light_yellow,
	blue_bright = colors.t_light_blue, magenta_bright = colors.t_light_magenta,
	cyan_bright = colors.t_light_cyan, white_bright = colors.t_light_white
}
for k, v in pairs(csi_colors) do styles['csi_' .. k] = {fore = v} end
-- Python.
styles.keyword_soft = {}
-- XML.
-- styles.cdata = {}
-- YAML.
styles.error_indent = {back = colors.red}

-- Element colors.
-- view.element_color[view.ELEMENT_SELECTION_TEXT] = colors.fg
-- view.element_color[view.ELEMENT_SELECTION_BACK] = colors.bg
-- view.element_color[view.ELEMENT_SELECTION_ADDITIONAL_TEXT] = colors.fg
-- view.element_color[view.ELEMENT_SELECTION_ADDITIONAL_BACK] = colors.bg
-- view.element_color[view.ELEMENT_CARET] = colors.bg
-- view.element_color[view.ELEMENT_CARET_ADDITIONAL] =
-- view.element_color[view.ELEMENT_CARET_LINE_BACK] =
view.element_color[view.ELEMENT_WHITE_SPACE] = colors.bg

-- Fold Margin.
-- view:set_fold_margin_color(true, colors.fg)
-- view:set_fold_margin_hi_color(true, colors.fg)

-- Markers.
view.marker_back[textadept.bookmarks.MARK_BOOKMARK] = colors.blue
view.marker_back[textadept.run.MARK_WARNING] = colors.yellow
view.marker_back[textadept.run.MARK_ERROR] = colors.red
view.marker_fore[view.MARKNUM_HISTORY_MODIFIED] = colors.yellow
view.marker_fore[view.MARKNUM_HISTORY_SAVED] = colors.green
view.marker_fore[view.MARKNUM_HISTORY_REVERTED_TO_MODIFIED] = colors.yellow
view.marker_fore[view.MARKNUM_HISTORY_REVERTED_TO_ORIGIN] = colors.yellow

-- Indicators.
view.indic_fore[ui.find.INDIC_FIND] = colors.yellow
view.indic_fore[textadept.editing.INDIC_HIGHLIGHT] = colors.yellow
view.indic_fore[textadept.snippets.INDIC_PLACEHOLDER] = colors.magenta

-- Call tips.
view.call_tip_fore_hlt = colors.blue

-- Long Lines.
view.edge_color = colors.red
