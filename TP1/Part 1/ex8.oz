/*
chaque fonction redefini ses variable localement ainsi il
est inutile de donner les noms des variables d'un environnement 
plus grand a des variables d'un environnement plus petit

Dans la declaration de P changer X par W et Y par X (Y fictif pointe maintenant vers la valeur de X)

Dans la declaration de Q changer Y par W et Z par Y (Z fictif pointe maintenant vers la valeur de Y)
*/

local P Q X Y Z in 
    fun {P W}
        W * X + Z
    end
    fun {Q W}
        X * W + Y
    end
    X = 1
    Y = 2
    Z = 3
    {Browse {P 4}}
    {Browse {Q 4}}
    {Browse {Q {P 4}}}
end