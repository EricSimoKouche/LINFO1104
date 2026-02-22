declare 
fun {PrefixAux L1 L2}
    if L1 == nil then true
    elseif L1.1 == L2.1 then 
        {PrefixAux L1.2 L2.2}
    else 
        false
    end
end
fun {Prefix L1 L2}
    if {Length L1} > {Length L2} then false
    else {PrefixAux L1 L2}
    end
end
fun {Append List1 List2} 
    if List1 == nil then List2
    else
        List1.1 | {Append List1.2 List2}
    end
end
/*
    I is the index indicating where we are in the list
    Res is the list containaing the indexes corresponding to the expected Result
*/
% fun {FindStringAux L1 L2 I Res} 
%     case L2 
%     of nil then {Reverse Res}
%     [] _|T then
%         if {Prefix L1 L2} then {FindStringAux L1 T (I+1) I|Res}
%         else {FindStringAux L1 T (I+1) Res}
%         end
%     end
% end
% fun {FindString L1 L2} 
%     case L1
%     of nil then nil
%     else {FindStringAux L1 L2 1 nil}
%     end
% end
fun {FindString L1 L2}
    fun {Loop List I Acc}
        case List
        of nil then {Reverse Acc}
        [] _|T then 
            if {Prefix L1 List} then {Loop T (I+1) I|Acc}
            else {Loop T (I+1) Acc}
            end
        end
    end
in 
    if L1 == nil then nil 
    else {Loop L2 1 nil}
    end
end

{Browse {FindString nil [a b b a]}}
{Browse {FindString [a b a b] [a b a b a b]}}
{Browse {FindString [a] [a b a b a b]}}
{Browse {FindString [c] [a b a b a b]}}