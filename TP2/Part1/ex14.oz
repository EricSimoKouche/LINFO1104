{Browse {Label a#b#c}}
{Browse {Width un#tres#long#tuple#tres#tres#long}}
{Browse {Arity 1#4#16}}

local SameLength Xs Ys in
    fun {SameLength Xs Ys}
        case Xs#Ys
        of nil#nil then true
        [] (X|Xr)#(Y|Yr) then {SameLength Xr Yr}
        [] _ then false
        end
    end
    Xs = 1|2|3|4|5|nil
    Ys = a|b|c|d|nil
    {Browse {SameLength Xs Ys}}
end