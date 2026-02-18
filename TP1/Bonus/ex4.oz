declare 
fun {PGCD M N}
    if N == 0 then M
    else {PGCD N (M mod N)}
    end
end