-- chameleon theme for Textadept by japanoise
-- base16 theme derived from Gotham by Andrea 'whatyouhide' Leopardi;
-- featuring rosy brown comments & assorted other personal preference tweaks.

-- Based on Dark theme:
-- Copyright 2007-2026 Mitchell. See LICENSE.

local view, colors, styles = view, view.colors, view.styles

-- == Manual section - Colors =========================================== --
-- Colors are numbers in "0xBBGGRR" format that range from
--   0 (black) to 0xFFFFFF (white).
--
--   The low byte (RR) is the red component,
--   the middle byte (GG) is green,
--   and the high byte (BB) is blue.
--
-- Each component ranges from 0 to 0xFF (255).
--
-- Alpha transparency values are numbers that range from
--   0 (transparent) to 0xFF (opaque),
-- and also includes view.ALPHA_NOALPHA for no transparency.
--
-- Terminal version note: if your terminal emulator does not support RGB
-- colors, or if you would like to use your terminal's palette of up to 16
-- colors, you must use the following colors:
--
--   0x000000 | Black   | 0x404040 | Light black
--   0x000080 | Red     | 0x0000FF | Light red
--   0x008000 | Green   | 0x00FF00 | Light green
--   0x800000 | Blue    | 0xFF0000 | Light blue
--   0x800080 | Magenta | 0xFF00FF | Light magenta
--   0x808000 | Cyan    | 0xFFFF00 | Light cyan
--   0xC0C0C0 | White   | 0xFFFFFF | Light white
--
-- Your terminal emulator will map these colors to its palette for display.
-- ======================================================================== --

-- base00 - #0a0f14 - Rich Black - "Default Background"
colors.base00 = 0x140f0a
-- base01 - #263037 - Gunmetal - "Lighter Background"
colors.base01 = 0x373026
-- base02 - #3f545d - Charcoal - "Selection Background"
colors.base02 = 0x5d543f
-- base03 - #5a7c84 - Slate Gray - "Comments, Invisibles, Line Highlighting"
colors.base03 = 0x847c5a
-- base04 - #77a5aa - Moonstone - "Dark Foreground"
colors.base04 = 0xaaa577
-- base05 - #98d1ce - Tiffany Blue - "Default Foreground, Caret, Delimiters, Operators"
colors.base05 = 0xced198
-- base06 - #aaeedd - Tiffany Blue - "Light Foreground"
colors.base06 = 0xddeeaa
-- base07 - #aaffee - Celeste - "Light Background"
colors.base07 = 0xeeffaa

-- base08 - #c33027 - Fire Engine Red - "Variables, XML Tags, Markup Link Text, Markup Lists, Diff Deleted"
colors.base08 = 0x2730c3
-- base09 - #d26939 - Flame - "Integers, Boolean, Constants, XML Attributes, Markup Link Url"
colors.base09 = 0x3969d2
-- base0A - #edb54b - Hunyadi yellow - "Classes, Markup Bold, Search Text Background"
colors.base0A = 0x4bb5ed
-- base0B - #26a98b - Zomp - "Strings, Inherited Class, Markup Code, Diff Inserted"
colors.base0B = 0x8ba926
-- base0C - #27bcc4 - Robin egg blue - "Support, Regular Expressions, Escape Characters, Markup Quotes"
colors.base0C = 0xc4bc27
-- base0D - #2788C4 - Blue (NCS) - "Functions, Methods, Attribute IDs, Headings"
colors.base0D = 0xC48827
-- base0E - #888ba5 - Cool Gray - "Keywords, Storage, Selector, Markup Italic, Diff Changed"
colors.base0E = 0xa58b88
-- base0F - #a79169 - Lion - "Deprecated, Opening/Closing Embedded Language Tags, e.g. `<?php ?>`"
colors.base0F = 0x6991a7

-- Extra colors:
--   |- Rosy Brown from Emacs/default X11
--   |- purple from uchū by NetOperator Wibby
--   `- magenta from snazzy
colors.rosy_brown = 0x8F8FBC
colors.purple = 0xd35a91
colors.magenta = 0xc16aff

-- Mappings used:
--   black       => base00
--   light_black => base01
--   dark_grey   => base02
--   grey        => base04
--   light_grey  => base05
--   white       => base06
--   red         => base08
--   orange      => base09
--   yellow      => base0A
--   lime        => base0B
--   green       => base0B
--   teal        => base0C
--   blue        => base0D
--   violet      => base0E

-- Default font.
if not font then font = WIN32 and 'Consolas' or OSX and 'Monaco' or 'Monospace' end
if not size then size = not OSX and 10 or 12 end

-- Predefined styles.
styles[view.STYLE_DEFAULT] = {
	font = font, size = size, fore = colors.base05, back = colors.base00
}
styles[view.STYLE_LINENUMBER] = {fore = colors.base04, back = colors.base01}
styles[view.STYLE_BRACELIGHT] = {fore = colors.base0D, bold = true}
styles[view.STYLE_BRACEBAD] = {fore = colors.base08}
-- styles[view.STYLE_CONTROLCHAR] = {}
styles[view.STYLE_INDENTGUIDE] = {fore = colors.base01}
styles[view.STYLE_CALLTIP] = {fore = colors.base05, back = colors.base01}
styles[view.STYLE_FOLDDISPLAYTEXT] = {fore = colors.base02, back = colors.base01}

-- Tag styles.
styles[lexer.ANNOTATION] = {fore = colors.magenta}
styles[lexer.ATTRIBUTE] = {fore = colors.base0E}
styles[lexer.BOLD] = {bold = true}
styles[lexer.CLASS] = {fore = colors.base0A}
styles[lexer.CODE] = {fore = colors.base02, eol_filled = true}
styles[lexer.COMMENT] = {fore = colors.rosy_brown}
-- styles[lexer.CONSTANT] = {}
styles[lexer.CONSTANT_BUILTIN] = {fore = colors.purple}
styles[lexer.EMBEDDED] = {fore = colors.purple}
styles[lexer.ERROR] = {fore = colors.base08}
-- styles[lexer.FUNCTION] = {}
styles[lexer.FUNCTION_BUILTIN] = {fore = colors.base09}
-- styles[lexer.FUNCTION_METHOD] = {}
styles[lexer.HEADING] = {fore = colors.magenta}
-- styles[lexer.IDENTIFIER] = {}
styles[lexer.ITALIC] = {italic = true}
styles[lexer.KEYWORD] = {fore = colors.base0D}
styles[lexer.LABEL] = {fore = colors.magenta}
styles[lexer.LINK] = {underline = true}
styles[lexer.LIST] = {fore = colors.base0C}
styles[lexer.NUMBER] = {fore = colors.base0C}
-- styles[lexer.OPERATOR] = {}
styles[lexer.PREPROCESSOR] = {fore = colors.magenta}
styles[lexer.REFERENCE] = {underline = true}
styles[lexer.REGEX] = {fore = colors.base0C}
styles[lexer.STRING] = {fore = colors.base0B}
styles[lexer.TAG] = {fore = colors.base0D}
styles[lexer.TYPE] = {fore = colors.base0E}
styles[lexer.UNDERLINE] = {underline = true}
-- styles[lexer.VARIABLE] = {}
styles[lexer.VARIABLE_BUILTIN] = {fore = colors.base0A}
-- styles[lexer.WHITESPACE] = {}

-- CSS.
styles.property = styles[lexer.ATTRIBUTE]
-- styles.pseudoclass = {}
-- styles.pseudoelement = {}
-- Diff.
styles.addition = {fore = colors.base0B}
styles.deletion = {fore = colors.base08}
styles.change = {fore = colors.base0A}
-- HTML.
styles.tag_unknown = styles.tag .. {italic = true}
styles.attribute_unknown = styles.attribute .. {italic = true}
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
	black = colors.base00, red = colors.base08, green = colors.base0B, yellow = colors.base0A,
	blue = colors.base0D, magenta = colors.magenta, cyan = colors.base0C, white = colors.base06
}
for k, v in pairs(csi_colors) do styles['csi_' .. k] = {fore = v} end
for k, v in pairs(csi_colors) do styles['csi_' .. k .. '_bright'] = {fore = v, bold = true} end
-- Python.
styles.keyword_soft = {}
-- XML.
-- styles.cdata = {}
-- YAML.
styles.error_indent = {back = colors.base08}

-- Element colors.
view.element_color[view.ELEMENT_SELECTION_TEXT] = colors.base05
view.element_color[view.ELEMENT_SELECTION_BACK] = colors.base02
view.element_color[view.ELEMENT_SELECTION_ADDITIONAL_TEXT] = colors.base05
view.element_color[view.ELEMENT_SELECTION_ADDITIONAL_BACK] = colors.base02
view.element_color[view.ELEMENT_SELECTION_SECONDARY_TEXT] = colors.base05
view.element_color[view.ELEMENT_SELECTION_SECONDARY_BACK] = colors.base02
view.element_color[view.ELEMENT_SELECTION_INACTIVE_TEXT] = colors.base05
view.element_color[view.ELEMENT_SELECTION_INACTIVE_BACK] = colors.base02
view.element_color[view.ELEMENT_SELECTION_INACTIVE_ADDITIONAL_TEXT] = colors.base05
view.element_color[view.ELEMENT_SELECTION_INACTIVE_ADDITIONAL_BACK] = colors.base02
view.element_color[view.ELEMENT_CARET] = colors.base08
-- view.element_color[view.ELEMENT_CARET_ADDITIONAL] =
if view ~= ui.command_entry then
	view.element_color[view.ELEMENT_CARET_LINE_BACK] = colors.base01 | 0x80000000
end
view.caret_line_layer = view.LAYER_UNDER_TEXT

-- Fold Margin.
view:set_fold_margin_color(true, colors.base00)
view:set_fold_margin_hi_color(true, colors.base00)

-- Markers.
-- view.marker_fore[textadept.bookmarks.MARK_BOOKMARK] = colors.base00
view.marker_back[textadept.bookmarks.MARK_BOOKMARK] = colors.base0D
-- view.marker_fore[textadept.run.MARK_WARNING] = colors.base00
view.marker_back[textadept.run.MARK_WARNING] = colors.base0A
-- view.marker_fore[textadept.run.MARK_ERROR] = colors.base00
view.marker_back[textadept.run.MARK_ERROR] = colors.base08
view.marker_fore[view.MARKNUM_HISTORY_MODIFIED] = colors.base0A
view.marker_back[view.MARKNUM_HISTORY_MODIFIED] = colors.base0A
view.marker_fore[view.MARKNUM_HISTORY_SAVED] = colors.base0B
view.marker_back[view.MARKNUM_HISTORY_SAVED] = colors.base0B
view.marker_fore[view.MARKNUM_HISTORY_REVERTED_TO_MODIFIED] = colors.base0A
view.marker_back[view.MARKNUM_HISTORY_REVERTED_TO_MODIFIED] = colors.base0A
view.marker_fore[view.MARKNUM_HISTORY_REVERTED_TO_ORIGIN] = colors.base0A
view.marker_back[view.MARKNUM_HISTORY_REVERTED_TO_ORIGIN] = colors.base0A
for i = view.MARKNUM_FOLDEREND, view.MARKNUM_FOLDEROPEN do -- fold margin
	view.marker_fore[i] = colors.base00
	view.marker_back[i] = colors.base02
	view.marker_back_selected[i] = colors.base05
end

-- Indicators.
view.indic_fore[ui.find.INDIC_FIND] = colors.base0A
view.indic_alpha[ui.find.INDIC_FIND] = 0x80
view.indic_fore[textadept.editing.INDIC_HIGHLIGHT] = colors.base09
view.indic_alpha[textadept.editing.INDIC_HIGHLIGHT] = 0x80
view.indic_fore[textadept.snippets.INDIC_PLACEHOLDER] = colors.base05
view.indic_fore[textadept.run.INDIC_WARNING] = colors.base0A
view.indic_fore[textadept.run.INDIC_ERROR] = colors.base08
view.indic_fore[view.INDICATOR_HISTORY_MODIFIED_INSERTION] = colors.base0B
view.indic_fore[view.INDICATOR_HISTORY_MODIFIED_DELETION] = colors.base08
view.indic_fore[view.INDICATOR_HISTORY_SAVED_INSERTION] = colors.base0B
view.indic_fore[view.INDICATOR_HISTORY_SAVED_DELETION] = colors.base08
view.indic_fore[view.INDICATOR_HISTORY_REVERTED_TO_MODIFIED_INSERTION] = colors.base0B
view.indic_fore[view.INDICATOR_HISTORY_REVERTED_TO_MODIFIED_DELETION] = colors.base08
view.indic_fore[view.INDICATOR_HISTORY_REVERTED_TO_ORIGIN_INSERTION] = colors.base0B
view.indic_fore[view.INDICATOR_HISTORY_REVERTED_TO_ORIGIN_DELETION] = colors.base08

-- Call tips.
view.call_tip_fore_hlt = colors.base0D

-- Long Lines.
view.edge_color = colors.base01

-- Find & replace pane entries.
ui.find.entry_font = font .. ' ' .. size
