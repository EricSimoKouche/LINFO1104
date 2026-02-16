/* 
je recupere le dernier digit en recuperant le reste de la division par 10
a la fonction recursive je passe la partie entiere de la division par 10
Pour l'accumulateur je multiplie par 10 et j'ajoute le dernier digit obtenu par le reste de la division 

*/

declare 
fun {MirrorAux N Acc} 
    if (N == 0) then Acc
    else {MirrorAux N div 10 ((Acc * 10) + N mod 10)}
    end
end

declare
fun {Mirror N} {MirrorAux N 0} end

{Browse {Mirror 12345}}