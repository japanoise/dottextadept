local font_size = 12
if OSX then font_size = 14 end

if CURSES then
        view:set_theme('foiled')
else
        view:set_theme('chameleon', {font = 'Go Mono', size = font_size})
end

-- Use /**/ rather than // for C buffers
textadept.editing.comment_string.c = '/*|*/'

-- Cleanup whitespace
textadept.editing.strip_trailing_spaces = true
