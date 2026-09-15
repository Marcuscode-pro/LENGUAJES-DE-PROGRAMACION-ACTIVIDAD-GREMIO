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
inventario('Elara', [espada, escudo, pocion]).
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


%--- CLASE 2 ---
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

%--- CLASE 3 ---
ser(presente, tercera, singular, "es").
ser(pasado, tercera, singular, "fue").

conjugar_accion(Verbo, Tiempo, Persona, Numero, C) :-
        (Verbo = "Ser" ->
                ser(Tiempo, Persona, Numero, C) ;
                C = Verbo).

%-- Verificacion de nivel ---
puede_aceptar(Personaje, ID_Mision) :-
        personaje(Personaje, Nivel, _),
        mision(ID_Mision, _, Dificultad, _),
        Nivel >= Dificultad.
%--- Tiene el objeto necesario?
 tiene_requerido(Personaje, Objeto) :-
        inventario(Personaje, Lista),
        member(Objeto, Lista).

%--- FUSIONAR INVENTARIO CON APPEND DOS PERSONAJES--- 
fusionar_equipo(P1, P2, EquipoFusionado) :-
        inventario(P1, L1), inventario(P2, L2)
        append(L1, L2, EquipoFusionado).

%--- REPORTE NARRATIVO COMBINADO TODO LO ANTERIOR ---
generar_reporte(Personaje, MisionID, Mensaje) :-
        puede_aceptar(Personaje, MisionID),
        mision(MisionID, Nombre, _, XP),
        conjugar_accion("ser", presente, tercera, singular, F),
        atomic_list_concat(
                [Personaje, F, "capaz de completar", Nombre, "por", XP, "XP"],'', Mensaje).
        
        