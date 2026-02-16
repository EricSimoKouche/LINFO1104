/*
    Initially the value of acc is 0
    sum(n, acc) = sum(n-1, acc+n)
*/

declare
fun {SumAux N Acc} 
    if (N == 0) then Acc
    else {SumAux N-1 Acc+N*N} end
end

declare
fun {Sum N} {SumAux N 0} end

{Browse {Sum 6}}