declare
X1 = 5 | X2
X2 = 7 | X3
X3 = 9 | nil

declare 
fun {Head List} 
    List.1
end

declare 
fun {Tail List}
    List.2
end

{Browse X1}

declare 
fun {Sum List}
    if List == nil then 0
    else 
        List.1 + {Sum List.2}
    end
end

declare 
fun {Sum2 List Acc} 
    if List == nil then Acc
    else 
        {Sum2 List.2 (Acc+List.1)}
    end
end

declare
fun {Nth List N}
   if N == 1 then {Head List}
   else
      {Nth {Tail List} N-1}
   end
end

declare
fun {Sum3 List}
   case List
   of nil then 0
   []H|T then H+{Sum3 T}
   end
end

declare
fun {Length List Acc}
   case List
   of nil then Acc
   [] X|Xr then {Length Xr Acc+1}
   end
end

/* Translation into Kernel Language */
declare
proc {Length2 List N R}
   case List
   of nil then R = N
   else
      case List
      of H|T then
	 local N1 in
	    N1 = N + 1
	    {Length2 T N1 R}
	 end
      else
	 raise typeError end /*type error : see later in the course!*/
      end
   end
end

declare
T = t(100 t(10 leaf leaf leaf) t(20 leaf leaf leaf) leaf)

declare
Tree = tree(key:'horse' value:'cheval' left:leaf right:leaf )

{Browse Tree}


