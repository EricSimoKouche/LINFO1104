declare 
fun {Aux N Acc1 Acc2} 
    if N =< 1 then Acc1
    else {Aux N-1 Acc1+Acc2 Acc1}
    end
end

declare 
fun {Fib2 N}
    if N =< 1 then N
    else 
        {Aux N 1 0}
    end
end

{Browse {Fib2 6}}
