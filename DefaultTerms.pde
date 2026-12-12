
// Combinators
// Based on: https://esolangs.org/wiki/Combinatory_logic#Table_of_combinators

// Classic Combinators
final Term B     = abstr(abstr(abstr(appl(var(2), appl(var(1), var(0))))));
final Term C     = abstr(abstr(abstr(appl(appl(var(2), var(0)), var(1)))));
final Term I     = abstr(var(0));
final Term K     = abstr(abstr(var(1)));
final Term K2    = abstr(abstr(var(0)));
final Term M     = abstr(appl(var(0), var(0)));
final Term T     = abstr(abstr(appl(var(0), var(1))));
final Term S     = abstr(abstr(abstr(appl(appl(var(2), var(0)), appl(var(1), var(0))))));
final Term W     = abstr(abstr(appl(appl(var(1), var(0)), var(0))));
final Term Y     = abstr(appl(abstr(appl(var(1), appl(var(0), var(0)))), abstr(appl(var(1), appl(var(0), var(0))))));
final Term iota  = abstr(appl(appl(var(0), S), K));

// Other Combinators
final Term A     = abstr(abstr(appl(var(1), var(0))));
final Term X     = abstr(appl(appl(appl(var(0), K), S), K));

// Aliases
final Term APPL  = A;
final Term COMP  = B;
final Term FIX   = Y;
final Term ID    = I;
final Term SELF  = M;

// Church calculus
// Based on https://en.wikipedia.org/wiki/Church_encoding

// Logic
final Term TRUE  = abstr(abstr(var(1))); 
final Term FALSE = abstr(abstr(var(0)));
final Term IF    = abstr(abstr(abstr(appl(appl(var(2), var(1)), var(0)))));
final Term NOT   = abstr(abstr(abstr(appl(appl(var(2), var(0)), var(1)))));
final Term AND   = abstr(abstr(appl(appl(var(1), var(0)), var(1))));
final Term OR    = abstr(abstr(appl(appl(var(1), var(1)), var(0))));
final Term IMPL  = abstr(abstr(appl(appl(OR, appl(NOT, var(1))), var(0))));

// Arithmetic
final Term ZERO  = abstr(abstr(var(0)));
final Term ONE   = abstr(abstr(appl(var(1), var(0))));
final Term TWO   = abstr(abstr(appl(var(1), appl(var(1), var(0)))));
final Term SUCC  = abstr(abstr(abstr(appl(var(1), appl(var(2), var(1), var(0))))));
final Term ADD   = abstr(abstr(abstr(abstr(appl(var(3), var(1), appl(var(2), var(1), var(0)))))));
final Term MULT  = abstr(abstr(abstr(abstr(appl(var(3), appl(var(2), var(1)), var(0))))));
final Term POW   = abstr(abstr(appl(var(0), var(1))));
final Term PRED  = abstr(abstr(abstr(appl(var(2), abstr(abstr(appl(var(0), appl(var(1), var(3))))), abstr(var(1)), I))));
final Term SUB   = abstr(abstr(appl(var(0), PRED, var(1))));

// Pairs
final Term PAIR  = abstr(abstr(abstr(appl(var(0), var(2), var(1)))));
final Term FST   = abstr(appl(var(0), K));
final Term SND   = abstr(appl(var(0), K2));

// Lists
final Term NIL   = abstr(abstr(var(0)));
final Term CONS  = PAIR;
final Term HEAD  = FST;
final Term TAIL  = SND;

// Other Terms

final Term OMEGA = appl(abstr(appl(var(0), var(0))), abstr(appl(var(0), var(0))));
