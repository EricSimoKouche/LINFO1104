declare 
L1 = [r a]
L2 = [p h]
L3 = [b [o r]]
L4 = [i s]
L5 = [l u i s]

fun {Append List1 List2} 
    if List1 == nil then List2
    else
        List1.1 | {Append List1.2 List2}
    end
end

{Browse 'Oui'}
{Browse {Append L1 L2}}
{Browse {Append L3 L4}}
{Browse {Append nil L5}}
