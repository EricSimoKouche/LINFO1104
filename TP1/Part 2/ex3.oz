declare 
fun {Foo N}
    if (N < 10) then 1
    else 1 + {Foo (N div 10)}
    end
end

{Browse {Foo 0}}
{Browse {Foo ~666}}