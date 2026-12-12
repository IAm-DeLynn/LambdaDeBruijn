
// Combinators
// Based on: https://esolangs.org/wiki/Combinatory_logic#Table_of_combinators

// Classic Combinators
Term B     = abstr(abstr(abstr(appl(var(2), appl(var(1), var(0))))));
Term C     = abstr(abstr(abstr(appl(appl(var(2), var(0)), var(1)))));
Term I     = abstr(var(0));
Term K     = abstr(abstr(var(1)));
Term K2    = abstr(abstr(var(0)));
Term M     = abstr(appl(var(0), var(0)));
Term T     = abstr(abstr(appl(var(0), var(1))));
Term S     = abstr(abstr(abstr(appl(appl(var(2), var(0)), appl(var(1), var(0))))));
Term W     = abstr(abstr(appl(appl(var(1), var(0)), var(0))));
Term Y     = abstr(appl(abstr(appl(var(1), appl(var(0), var(0)))), abstr(appl(var(1), appl(var(0), var(0))))));
Term iota  = abstr(appl(appl(var(0), S), K));

// Other Combinators
Term A     = abstr(abstr(appl(var(1), var(0))));
Term X     = abstr(appl(appl(appl(var(0), K), S), K));

// Aliases
Term APPL  = A;
Term COMP  = C;
Term FIX   = Y;
Term ID    = I;
Term SELF  = M;

// Church calculus
// Based on https://en.wikipedia.org/wiki/Church_encoding

// Logic
Term TRUE  = abstr(abstr(var(1))); 
Term FALSE = abstr(abstr(var(0)));
Term IF    = abstr(abstr(abstr(appl(appl(var(2), var(1)), var(0)))));
Term NOT   = abstr(abstr(abstr(appl(appl(var(2), var(0)), var(1)))));
Term AND   = abstr(abstr(appl(appl(var(1), var(0)), var(1))));
Term OR    = abstr(abstr(appl(appl(var(1), var(1)), var(0))));
Term IMPL  = abstr(abstr(appl(appl(OR, appl(NOT, var(1))), var(0))));

// Arithmetic
Term ZERO  = abstr(abstr(var(0)));
Term ONE   = abstr(abstr(appl(var(1), var(0))));
Term TWO   = abstr(abstr(appl(var(1), appl(var(1), var(0)))));
Term SUCC  = abstr(abstr(abstr(appl(var(1), appl(var(2), var(1), var(0))))));
Term ADD   = abstr(abstr(abstr(abstr(appl(var(3), var(1), appl(var(2), var(1), var(0)))))));
Term MULT  = abstr(abstr(abstr(abstr(appl(var(3), appl(var(2), var(1)), var(0))))));
Term POW   = abstr(abstr(appl(var(0), var(1))));
Term PRED  = abstr(abstr(abstr(appl(var(2), abstr(abstr(appl(var(0), appl(var(1), var(3))))), abstr(var(1)), I))));
Term SUB   = abstr(abstr(appl(var(0), PRED, var(1))));

// Other Terms

Term OMEGA = appl(abstr(appl(var(0), var(0))), abstr(appl(var(0), var(0))));
