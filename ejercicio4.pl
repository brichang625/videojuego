mas_fuerte(P1, P2) :-
    personaje(P1, Nivel1, _),
    personaje(P2, Nivel2, _),
    Nivel1 > Nivel2.

mismo_objeto(P1, P2, Obj) :-
    inventario(P1, Inventario1),
    inventario(P2, Inventario2),
    member(Obj, Inventario1),
    member(Obj, Inventario2).