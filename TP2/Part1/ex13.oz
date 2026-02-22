declare 
fun {Applique L F}
    case L
    of nil then nil 
    [] H|T then {F H} | {Applique T F}
    end
end
fun {MakeAdder N}
    fun{$ X} X+N end
end 
fun {AddAll L N}
    {Applique L {MakeAdder N}}
end

local L1 in 
    L1 = [1 2 3 4 5]
    {Browse {Map L1 {MakeAdder 10}}}
end