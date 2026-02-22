declare
fun {DictionaryFilter D F}
    case D 
    of leaf then nil
    [] dict(info:I key: K left: L right: R) then
        if {F I} then 
            K#I | {Append {DictionaryFilter L F} {DictionaryFilter R F}}
        else
            {Append {DictionaryFilter L F} {DictionaryFilter R F}} 
        end
    end
end

local Old Class Val in
    Class = dict(key:10
                info:person('Christian' 19)
                left:dict(key:7
                            info:person('Denys' 25)
                            left:leaf
                            right:dict(key:9
                                info:person('David' 7)
                                left:leaf
                                right:leaf))
                right:dict(key:18
                            info:person('Rose' 12)
                            left:dict(key:14
                                info:person('Ann' 27)
                                left:leaf
                                right:leaf)
                right:leaf))
    fun {Old Info}
        Info.2 > 20
    end
    Val = {DictionaryFilter Class Old}
    {Browse Val}
end
