declare 
fun {IsEmpty Object}
    case Object 
    of nil then 'empty'
    [] H | T then 'nonEmpty'
    else 'other'
    end
end

% Rewrite the functions Head, Tail, Length and Append with the pattern matching

declare
fun {Head L}
    case L 
    of H | T then H 
    else 'Not a list'
    end
end
fun {Tail L}
    case L 
    of H | T then T
    else 'Not a list'
    end
end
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
 
fun {Append List1 List2} 
    case List1 
    of nil then List2
    [] H | T then H | {Append T List2}
    else 'Invalid input'
    end
end
