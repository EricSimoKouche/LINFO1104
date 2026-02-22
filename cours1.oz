declare
fun {SumDigitsR N}
    if (N == 0) then 0
    else 
        (N mod 10) + {SumDigitsR (N div 10)}
    end
end

declare 
fun {SumDigitsR2 N A}
    if N == 0 then A
    else {SumDigitsR2 (N div 10) ((N mod 10) + A)}
    end
end

declare
fun {Fact1 N}
    if N == 0 then 1
    else N * {Fact1 N-1} 
    end
end 

% this is terminal recursion or tail-recursion
declare
fun {Fact2 I A}
    if I == 0 then A
    else {Fact2 I-1 I*A}
    end
end

% a while loop in functionnal programming 
% calculate the sul of the n first number
declare 
fun {IsDone S}
    if S < 0 then true 
    else false
    end
end

declare 
fun {Transform S} S - 1 end

declare 
fun {While S A}
    if {IsDone S} then A
    else {While {Transform S} S + A} end /*tail recursion*/
end


{Browse {While 3 0}}