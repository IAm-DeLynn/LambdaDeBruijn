
// Combinators
// Based on: https://esolangs.org/wiki/Combinatory_logic#Table_of_combinators

Term A     = parse("λλ `1 0");
Term B     = parse("λλλ `2 `1 0");
Term C     = parse("λλλ `1 0");
Term I     = parse("λ0");
Term K     = parse("λλ1");
Term K2    = parse("λλ0");
Term M     = parse("λ`0 0");
Term T     = parse("λλ `0 1");
Term S     = parse("λλλ ``2 0 `1 0");
Term W     = parse("λλ ``1 0 0");
Term X     = parse("λ ```0 λλ1 λλλ ``2 0 `1 0 λλ1");
Term Y     = parse("λ `λ `1 `0 0 λ `1 `0 0");
Term iota  = parse("λ ``0 λλλ ``2 0 `1 0 λλ1");

// Others

Term OMEGA = parse("`λ `0 0 λ `0 0");
