declare
L1 = [r a p h]
L2 = [[b o r] i s]
L3 = [[l u i s]]

declare 
fun {LengthAux List L}
    if List == nil then L
    else {LengthAux List.2 (L+1)}
    end
end
fun {Length List}
    {LengthAux List 0}
end

{Browse {Length L1}}
{Browse {Length L2}}
{Browse {Length L3}}
