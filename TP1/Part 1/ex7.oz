declare 
fun {Max3 X Y Z} {Max X {Max Y Z}} end

declare 
fun {Sign X} 
    if (X == 0) then 0
    else 
        if (X > 0) then 1
        else ~1
        end
    end
end

{Browse {Sign 0}}
{Browse {Sign 1}}
{Browse {Sign ~2}}