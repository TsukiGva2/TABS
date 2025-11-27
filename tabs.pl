% TABS.pl - Rodrigo Monteiro Junior - 2025

/*
 * E|----------5/6-6-6-5/6-6-6-6-6-6------------------------------------|
 * B|-------6--5/6-6-6-5/6-6-6-6-6-6-9-8-6-6----------------------------|
 * G|---6h7--------------------------------6h7--------------------------|
 * D|-8----------------------------------------8-6--8-8-8-8-8-8-8-8-----|
 * A|-----------------------------------------------8-8-8-8-8-8-8-8-----|
 * E|-------------------------------------------------------------------|
 */

:- use_module(library(dcg/basics)).

:-op(600, xfy, ^).
:-op(700, xfy, #=>).
:-op(500, xf, #).

:-det('#=>'/2).
:-det(s_note/3).
:-det(transpose/3).

tab(E,B,G,D,A,E1) -->
                 blanks,
    read_tab(E), blanks,
    read_tab(B), blanks,
    read_tab(G), blanks,
    read_tab(D), blanks,
    read_tab(A), blanks,
    read_tab(E1).

read_tab(Notes) -->
    [_], [0'|], strtab(0, Notes), [0'|].

strtab(Pos, Notes) -->
    skip(Pos, Place),
    strtab_next(Place, Notes).

strtab_next(Place, [Note-Place|Notes]) -->
    note(Note), !,
    strtab(Place, Notes).

strtab_next(_, []) -->
    [].

note(Note) -->
    digit(D),
    digits(Ds),
    { number_codes(N, [D|Ds])
    },
    note_tail(N, Note).

note_tail(N, h(N,Note)) -->
    [0'h],
    note(Note).

note_tail(N, N/Note) -->
    [0'/],
    note(Note).

note_tail(N, N) -->
    [].

skip(Acc, Count) -->
    [0'-], !,
    { Acc_ is Acc + 1
    },
    skip(Acc_, Count).

skip(Acc, Acc) -->
    [].

%#=>(+note, -sharp).
#=>((c#) ^ Octave,  d   ^ Octave ) :- !.
#=>( c   ^ Octave, (c#) ^ Octave ) :- !.
#=>( b   ^ Octave,  c   ^ Octave_) :- !, Octave_ is Octave + 1.
#=>((a#) ^ Octave,  b   ^ Octave ) :- !.
#=>( a   ^ Octave, (a#) ^ Octave ) :- !.
#=>((g#) ^ Octave,  a   ^ Octave ) :- !.
#=>( g   ^ Octave, (g#) ^ Octave ) :- !.
#=>((f#) ^ Octave,  g   ^ Octave ) :- !.
#=>( f   ^ Octave, (f#) ^ Octave ) :- !.
#=>( e   ^ Octave,  f   ^ Octave ) :- !.
#=>((d#) ^ Octave,  e   ^ Octave ) :- !.
#=>( d   ^ Octave, (d#) ^ Octave ).

%note(+string, +number, -note).
s_note(1, Number, Note) :- transpose(e^5, Number, Note).
s_note(2, Number, Note) :- transpose(b^4, Number, Note).
s_note(3, Number, Note) :- transpose(g^4, Number, Note).
s_note(4, Number, Note) :- transpose(d^4, Number, Note).
s_note(5, Number, Note) :- transpose(a^4, Number, Note).
s_note(6, Number, Note) :- transpose(e^4, Number, Note).

%transpose(+note, +n, -transposed).
transpose(Note, 0, Note)  :- !.
transpose(Note, N, Trans) :-
    Note #=> Sharp, N_ is N - 1,
    transpose(Sharp, N_, Trans).

/** <examples> Your example queries go here, e.g.
?-
*/
