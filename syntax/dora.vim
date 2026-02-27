if exists('b:current_syntax')
  finish
endif

" Comments
syn keyword doraTodo contained TODO FIXME XXX NOTE
syn match doraLineComment "//.*$" contains=doraTodo
syn region doraBlockComment start="/\*" end="\*/" contains=doraTodo

" Strings
syn region doraString start='"' skip='\\.' end='"' contains=doraEscape
syn region doraChar start="'" skip='\\.' end="'" contains=doraEscape
syn match doraEscape "\\." contained

" Keywords
syn keyword doraConditional if else match
syn keyword doraRepeat while for in
syn keyword doraControl return continue break
syn keyword doraStructure class struct trait package enum impl mod
syn keyword doraKeyword let var const self Self super use mut is as fn type where ref extern
syn keyword doraModifier pub static mutating
syn keyword doraBoolean true false
syn keyword doraBuiltin assert unreachable

" Annotations
" Annotations — the parser accepts @ followed by any name
syn match doraAnnotation "@[A-Za-z][A-Za-z0-9_]*"

" Types
syn keyword doraType Bool UInt8 Char Int Int32 Int64 Float32 Float64 String Array Vec

" Numbers (order matters: floats before integers)
syn match doraFloat "\<[0-9][0-9_]*\.[0-9][0-9_]*\([eE][+-]\?[0-9_]\+\)\?\(f32\|f64\)\?\>"
syn match doraFloat "\<[0-9][0-9_]*[eE][+-]\?[0-9_]\+[DF]\?\>"
syn match doraFloat "\<[0-9][0-9_]*[DF]\>"
syn match doraNumber "\<0b[01_]\+[LY]\?\>"
syn match doraNumber "\<0x[a-fA-F0-9_]\+[LY]\?\>"
syn match doraNumber "\<[0-9][0-9_]*[LY]\?\>"

" Function definitions and calls
syn match doraFuncDef "\<fn\s\+\zs\([A-Za-z][A-Za-z0-9_]*\|_[A-Za-z0-9_]\+\)\ze\s*("
syn match doraFuncCall "\<\([A-Za-z][A-Za-z0-9_]*\|_[A-Za-z0-9_]\+\)\ze\s*("

" Highlighting
hi def link doraLineComment Comment
hi def link doraBlockComment Comment
hi def link doraTodo Todo
hi def link doraString String
hi def link doraChar Character
hi def link doraEscape SpecialChar
hi def link doraConditional Conditional
hi def link doraRepeat Repeat
hi def link doraControl Statement
hi def link doraStructure Structure
hi def link doraKeyword Keyword
hi def link doraModifier StorageClass
hi def link doraBoolean Boolean
hi def link doraBuiltin Function
hi def link doraAnnotation PreProc
hi def link doraType Type
hi def link doraFloat Float
hi def link doraNumber Number
hi def link doraFuncDef Function
" doraFuncCall intentionally not linked — too noisy in most colorschemes

let b:current_syntax = 'dora'
