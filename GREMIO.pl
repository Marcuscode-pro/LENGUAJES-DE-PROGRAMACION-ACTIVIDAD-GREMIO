%--- Personajes(nombre, nivel, vida) --
personaje('Elara', 5, 100).
personaje('Kael', 3, 100).
personaje('Rin', 7, 120).
personaje('Marcos', 8, 200).
%--- MISIONES(id, nombre, dificultad ---
mision(m1, 'Bosque de Sombras', 2, 50).
mision(m2, 'Cueva del dragon', 5, 120).
mision(m3, 'Torre Arcana', 7, 200).
%--- INVENTARIOS(PERSONAJES, LISTA DE OBJETOS) ---
inventario('Elara', [espada, escudo, porcion]).
inventario('Kael', [arco, flechas]).
inventario('Rin', [varita, grimorio, pocion, amuleto]).
inventario('Marcos', [espada, escudo, porcion, grimorio,'Guantalete de Thanos']).
%--- OBJETOS REQUERIDOS POR MISION ---
requiere(m2, escudo). requiere(m2, pocion).
requiere(m3, grimorio). requiere(m3, pocion).
%--- ARMAS(nombre, daño, elemento ---
arma('Guantalete de Thanos', 90, fuego).
arma('Scar', 20, fuego).
arma('La llama', 50, veneno).

tiene('Marcos', arma('Guantalete de Thanos', 90, fuego)).

%
xp_para_subir(NivelActual, XP)   :-
        XP is NivelActual *30.
vida_restante(VidaMax, Danio, Final) :-
    Final is VidaMax - Danio.



xp_acumulada(0, 0).

xp_acumulada(N, Total) :-
        N> 0,
        N1 is N-1,
        xp_acumulada(N1, Prev),
        Total is Prev + (10 * N).

mismo_nivel(P1,P2) :-
        personaje(P1, N, _),
        personaje(P2, N, _),
        'Marcos' \== 'Elara'.

es_balanceado(P) :-
        personaje(P, _ , Vida),
        Vida =:= 100.

mas_fuerte(P1, P2) :-
        personaje(P1, N1, _),
        personaje(P2, N2, _),
        N1 > N2.

mismo_objeto(P1, P2, OBJETOS) :-
        inventario(P1, L1), inventario(P2, L2),
        member(OBJETOS, L1), member(OBJETOS, L2).