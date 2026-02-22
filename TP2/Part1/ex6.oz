declare
fun {MultListAux List Acc}
   if List == nil then Acc
   else {MultListAux List.2 Acc*List.1}
   end
end
fun {MultList List} 
    case List 
    of nil then 0
    else {MultListAux List 1}
    end
end

{Browse {MultList nil}}