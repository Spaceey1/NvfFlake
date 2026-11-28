hi clear
syntax reset
let g:colors_name = "mycolorscheme"
set background=dark
set t_Co=256
hi Normal guifg=#dadada ctermbg=NONE guibg=NONE gui=NONE

hi DiffText guifg=#75fcc8 
hi ErrorMsg guifg=#75fcc8 
hi WarningMsg guifg=#75fcc8 
hi PreProc guifg=#75fcc8 
hi Exception guifg=#75fcc8 
hi Error guifg=#75fcc8 
hi DiffDelete guifg=#75fcc8 
hi GitGutterDelete guifg=#75fcc8 
hi GitGutterChangeDelete guifg=#75fcc8 
hi cssIdentifier guifg=#75fcc8 
hi cssImportant guifg=#75fcc8 
hi Type guifg=#75fcc8 
hi Identifier guifg=#75fcc8 
hi PMenuSel guifg=#d9f86e 
hi Constant guifg=#d9f86e 
hi Repeat guifg=#d9f86e 
hi DiffAdd guifg=#d9f86e 
hi GitGutterAdd guifg=#d9f86e 
hi cssIncludeKeyword guifg=#d9f86e 
hi Keyword guifg=#d9f86e 
hi IncSearch guifg=#f0318f 
hi Title guifg=#f0318f 
hi PreCondit guifg=#f0318f 
hi Debug guifg=#f0318f 
hi SpecialChar guifg=#f0318f 
hi Conditional guifg=#f0318f 
hi Todo guifg=#f0318f 
hi Special guifg=#f0318f 
hi Label guifg=#f0318f 
hi Delimiter guifg=#f0318f 
hi Number guifg=#f0318f 
hi CursorLineNR guifg=#f0318f 
hi Define guifg=#f0318f 
hi MoreMsg guifg=#f0318f 
hi Tag guifg=#f0318f 
hi String guifg=#f0318f 
hi MatchParen guifg=#f0318f 
hi Macro guifg=#f0318f 
hi DiffChange guifg=#f0318f 
hi GitGutterChange guifg=#f0318f 
hi cssColor guifg=#f0318f 
hi Function guifg=#6aa2ff 
hi Directory guifg=#db88f1 
hi markdownLinkText guifg=#db88f1 
hi javaScriptBoolean guifg=#db88f1 
hi Include guifg=#db88f1 
hi Storage guifg=#db88f1 
hi cssClassName guifg=#db88f1 
hi cssClassNameDot guifg=#db88f1 
hi Statement guifg=#f3f18b 
hi Operator guifg=#f3f18b 
hi cssAttr guifg=#f3f18b 


hi Pmenu guifg=#dadada guibg=#454545
hi SignColumn guibg=NONE
hi Title guifg=#dadada
hi LineNr guifg=#747474 guibg=NONE
hi NonText guifg=#7d7b80 guibg=NONE
hi Comment guifg=#7d7b80 gui=italic
hi SpecialComment guifg=#7d7b80 gui=italic guibg=NONE
hi CursorLine guibg=#454545
hi TabLineFill gui=NONE guibg=#454545
hi TabLine guifg=#747474 guibg=#454545 gui=NONE
hi StatusLine gui=bold guibg=#454545 guifg=#dadada
hi StatusLineNC gui=NONE guibg=NONE guifg=#dadada
hi Search guibg=#7d7b80 guifg=#dadada
hi VertSplit gui=NONE guifg=#454545 guibg=NONE
hi Visual gui=NONE guibg=#454545

" Bufferline
hi BufferLineBackground guifg=#7d7b80 guibg=#141712
hi BufferLineBuffer guifg=#7d7b80 guibg=#141712
hi BufferLineBufferSelected guifg=#dadada guibg=#1b1f18 guisp=#d9f86e gui=underline
hi BufferLineBufferVisible guifg=#7d7b80 guibg=#181c16
hi BufferLineCloseButton guifg=#7d7b80 guibg=#141712
hi BufferLineCloseButtonSelected guifg=#dadada guibg=#1b1f18 guisp=#d9f86e gui=underline
hi BufferLineCloseButtonVisible guifg=#7d7b80 guibg=#181c16
hi BufferLineDiagnostic guifg=#5d5c60 guibg=#141712
hi BufferLineDiagnosticSelected guifg=#a3a3a3 guibg=#1b1f18 guisp=#d9f86e gui=underline
hi BufferLineDiagnosticVisible guifg=#5d5c60 guibg=#181c16
hi BufferLineDuplicate guifg=#767479 guibg=#141712
hi BufferLineDuplicateSelected guifg=#767479 guibg=#1b1f18 guisp=#d9f86e gui=underline
hi BufferLineDuplicateVisible guifg=#767479 guibg=#181c16
hi BufferLineError guifg=#7d7b80 guibg=#141712 guisp=#ffc0b9
hi BufferLineErrorDiagnostic guifg=#5d5c60 guibg=#141712 guisp=#bf908a
hi BufferLineErrorDiagnosticSelected guifg=#bf908a guibg=#1b1f18 guisp=#d9f86e gui=underline
hi BufferLineErrorDiagnosticVisible guifg=#5d5c60 guibg=#181c16
hi BufferLineErrorSelected guifg=#ffc0b9 guibg=#1b1f18 guisp=#d9f86e gui=underline
hi BufferLineErrorVisible guifg=#7d7b80 guibg=#181c16
hi BufferLineFill guifg=#7d7b80 guibg=#0e110d
hi BufferLineGroupLabel guifg=#0e110d guibg=#7d7b80
hi BufferLineGroupSeparator guifg=#7d7b80 guibg=#0e110d
hi BufferLineHint guifg=#7d7b80 guibg=#141712 guisp=#a6dbff
hi BufferLineHintDiagnostic guifg=#5d5c60 guibg=#141712 guisp=#7ca4bf
hi BufferLineHintDiagnosticSelected guifg=#7ca4bf guibg=#1b1f18 guisp=#d9f86e gui=underline
hi BufferLineHintDiagnosticVisible guifg=#5d5c60 guibg=#181c16
hi BufferLineHintSelected guifg=#a6dbff guibg=#1b1f18 guisp=#d9f86e gui=underline
hi BufferLineHintVisible guifg=#7d7b80 guibg=#181c16
hi BufferLineIndicatorSelected guifg=#d9f86e guibg=#1b1f18 guisp=#d9f86e gui=underline
hi BufferLineIndicatorVisible guifg=#181c16 guibg=#181c16
hi BufferLineInfo guifg=#7d7b80 guibg=#141712 guisp=#8cf8f7
hi BufferLineInfoDiagnostic guifg=#5d5c60 guibg=#141712 guisp=#69bab9
hi BufferLineInfoDiagnosticSelected guifg=#69bab9 guibg=#1b1f18 guisp=#d9f86e gui=underline
hi BufferLineInfoDiagnosticVisible guifg=#5d5c60 guibg=#181c16
hi BufferLineInfoSelected guifg=#8cf8f7 guibg=#1b1f18 guisp=#d9f86e gui=underline
hi BufferLineInfoVisible guifg=#7d7b80 guibg=#181c16
hi BufferLineModified guifg=#f0318f guibg=#141712
hi BufferLineModifiedSelected guifg=#f0318f guibg=#1b1f18 guisp=#d9f86e gui=underline
hi BufferLineModifiedVisible guifg=#f0318f guibg=#181c16
hi BufferLineNumbers guifg=#7d7b80 guibg=#141712
hi BufferLineNumbersSelected guifg=#dadada guibg=#1b1f18 guisp=#d9f86e gui=underline
hi BufferLineNumbersVisible guifg=#7d7b80 guibg=#181c16
hi BufferLineOffsetSeparator guifg=#dadada guibg=#0e110d
hi BufferLinePick guifg=#ffc0b9 guibg=#141712
hi BufferLinePickSelected guifg=#ffc0b9 guibg=#1b1f18 guisp=#d9f86e gui=underline
hi BufferLinePickVisible guifg=#ffc0b9 guibg=#181c16
hi BufferLineSeparator guifg=#0e110d guibg=#141712
hi BufferLineSeparatorSelected guifg=#0e110d guibg=#1b1f18 guisp=#d9f86e gui=underline
hi BufferLineSeparatorVisible guifg=#0e110d guibg=#181c16
hi BufferLineTab guifg=#7d7b80 guibg=#141712
hi BufferLineTabClose guifg=#7d7b80 guibg=#141712
hi BufferLineTabSelected guifg=#d9f86e guibg=#1b1f18 guisp=#d9f86e gui=underline
hi BufferLineTabSeparator guifg=#0e110d guibg=#141712
hi BufferLineTabSeparatorSelected guifg=#0e110d guibg=#1b1f18 guisp=#d9f86e gui=underline
hi BufferLineTruncMarker guifg=#7d7b80 guibg=#0e110d
hi BufferLineWarning guifg=#7d7b80 guibg=#141712 guisp=#fce094
hi BufferLineWarningDiagnostic guifg=#5d5c60 guibg=#141712 guisp=#bda86f
hi BufferLineWarningDiagnosticSelected guifg=#bda86f guibg=#1b1f18 guisp=#d9f86e gui=underline
hi BufferLineWarningDiagnosticVisible guifg=#5d5c60 guibg=#181c16
hi BufferLineWarningSelected guifg=#fce094 guibg=#1b1f18 guisp=#d9f86e gui=underline
hi BufferLineWarningVisible guifg=#7d7b80 guibg=#181c16
