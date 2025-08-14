#Requires AutoHotkey v2.0
#SingleInstance Force
#UseHook

global NumberLayerActive := false

; Number Layer Activation
$CapsLock::
{
    global NumberLayerActive := true
    KeyWait("CapsLock")
    global NumberLayerActive := false
    if (A_PriorKey = "CapsLock" && A_TimeSinceThisHotkey < 300)
        Send("{Esc}")
    return
}

$'::
{
    global NumberLayerActive := true
    KeyWait("'")
    global NumberLayerActive := false
    if (A_PriorKey = "'" && A_TimeSinceThisHotkey < 100)
        Send("'")
    return
}

; Number Layer Remaps
#HotIf NumberLayerActive
a::Send("1")
s::Send("2")
d::Send("3")
f::Send("4")
g::Send("5")
h::Send("6")
j::Send("7")
k::Send("8")
l::Send("9")
`;::Send("0")
q::Send("{!}")
w::Send("[")
t::Send("&")
y::Send("|")
u::Send(")")
i::Send("{}}")
o::Send("]")
p::Send("*")
z::Send("-")
x::Send("_")
c::Send("%")
v::Send("\")
n::Send("{Left}")
m::Send("{Down}")
,::Send("{Up}")
.::Send("{Right}")
#HotIf

; Symbols Remaps
+2::Send("[")
+3::Send("{{}")
+4::Send("(")
+5::Send("&")
+6::Send("|")
+7::Send(")")
+8::Send("{}}")
+9::Send("]")
+0::Send("*")
=::Send("%")
+=::Send("\")
[::Send("=")
+[::Send("{+}")
]::Send("{^}")
+]::Send("$")
\::Send("@")
+\::Send("{#}")
