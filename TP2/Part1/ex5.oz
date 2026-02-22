declare 
fun {LengthAux List Acc} 
    case List 
    of nil then Acc
    [] H | T then {LengthAux T (Acc+1)}
    else 'Not a list'
    end
end
fun {Length List}
    {LengthAux List 0} 
end
fun {TakeAux Xs N} 
    if N==0 then nil
    else Xs.1 | {Take Xs.2 N-1}
    end
end
fun {Take Xs N} 
    if N > {Length Xs} then Xs
    else {TakeAux Xs N}
    end
end
fun {DropAux Xs N}
    if N==0 then Xs
    else {Drop Xs.2 (N-1)}
    end
end
fun {Drop Xs N}
    if N > {Length Xs} then nil 
    else {DropAux Xs N}
    end 
end

{Browse {Take [r a p h] 2}}
{Browse {Take [r a p h] 7}}
{Browse {Take [r [a p] h] 2}}

{Browse {Drop [r a p h] 2}}
{Browse {Drop [r a p h] 7}}
{Browse {Drop [r [a p] h] 2}}