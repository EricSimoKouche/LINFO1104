declare
BT = btree(42
        left: btree(26
                    left: btree(54
                                left: empty
                                right: btree(18
                                            left: empty
                                            right: empty))
                    right: empty)
        right: btree(37
                    left: btree(11
                                left: empty
                                right: empty)
                    right: empty)
        )
fun {Promenade BT}
    fun {ToList T}
        case T
        of empty then nil
        [] btree(V left: L right: R) then 
            V | {Append {ToList L} {ToList R}}
        end
    end
in 
    {FoldL {ToList BT} fun {$ X Y} (X+Y) end 0}
end
fun {SumTree BT}
    case BT 
    of empty then 0
    [] btree(V left: L right: R) then 
        V + {SumTree L} + {SumTree R}
    end
end

{Browse {SumTree BT}}