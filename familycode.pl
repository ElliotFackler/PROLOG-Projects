parent(jens, ragnar).
parent(olaf, jens).
parent(greta, jens).
parent(jens, sigrid).
parent(jens, bjorn).
parent(ida, sigrid).
parent(ida, bjorn).
female(sigrid).
female(ida).
male(bjorn).
male(ragnar).



sister(A,B):-
    female(A),
    parent(C,A),
    parent(C,B),
    A \= B.


descendant(A,B):-
    parent(B,A).
descendant(A,B):-
    parent(C,A),
    descendant(C,B).


firstPair([A,A|_]).


del3([A,B,_|D],[A,B|D]).

prefixp([],_).
prefixp([A|B], [A|BB]):- prefixp(B, BB).
