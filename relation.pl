relation([
    [0, 0, 0, 0, 0], % t1
    [0, 1, 1, 1, 0], % t2
    [1, 0, 3, 2, 0], % t3
    [1, 0, 2, 2, 0], % t4
    [2, 1, 4, 0, 0]  % t5
]).

violate_fd(Tuples) :-  % kiemtra
    member(T1, Tuples),
    member(T2, Tuples),
    T1 \= T2,
    T1 = [A, B1, _, _, _],
    T2 = [A, B2, _, _, _],
    B1 \= B2.

satisfy_fd :-
    relation(Tuples), \+ violate_fd(Tuples).