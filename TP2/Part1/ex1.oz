declare 
L1 = a | nil 
L2 = a | (b | c | nil) | d | nil
L3 = proc {$} {Browse oui} end | proc {$} {Browse non} end | nil
L4 = est | une | liste | nil
L5 = (a | p | nil) | nil
L6 = ceci | L4

declare 
fun {Head List} 
    List.1
end
fun {Tail List}
    List.2
end

{Browse {Head L6}}
{Browse {Tail L6}}