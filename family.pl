

sister(a,b):-
    female(a),
    a \= b,
    parent(c,a),
    parent(c,b).


descendant(a,b):-
    parent(b,a).

descendant(a,b):-
    parent(c,a),
    descendant(c,b).
