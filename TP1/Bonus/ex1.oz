declare 
fun {IsNotDiv N M} 
    if M*M > N then true
    else 
        if N mod M == 0 then false
        else {IsNotDiv N M+1}
        end
    end 
end

declare 
fun {IsPrime N} 
    {IsNotDiv N 2}
end 

{Browse {IsPrime 6}}
{Browse {IsPrime 4}}
{Browse {IsPrime 3}}