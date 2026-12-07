
// Based on: https://esolangs.org/wiki/Combinatory_logic#Table_of_combinators

Term A    = parse("λλ `1 0");                       // A = λx.λy.x y = λλ `1 0
Term B    = parse("λλλ `2 `1 0");                   // B = λx.λy.λz.x (y z) = λλλ `2 `1 0
Term C    = parse("λλλ `1 0");                      // C = λx.λy.λz.x z y = λλλ ``2 0 1
Term I    = parse("λ0");                            // I = λx.x = λ0
Term K    = parse("λλ1");                           // K = λx.λy.x = λλ1
Term K2   = parse("λλ0");                           // K2 = λx.λy.y = λλ0
Term M    = parse("λ`0 0");                         // M = λx.x x = λ `0 0
Term T    = parse("λλ `0 1");                       // T = λx.λy.y x = λλ `0 1
Term S    = parse("λλλ ``2 0 `1 0");                // S = λx.λy.λz.x z (y z) = λλλ ``2 0 `1 0
Term W    = parse("λλ ``1 0 0");                    // W = λx.λy.x y y = λλ ``1 0 0
Term X    = parse("λ ```0 λλ1 λλλ ``2 0 `1 0 λλ1"); // X = λx.x K S K = λ ```0 K S K = λ ```0 λλ1 λλλ ``2 0 `1 0 λλ1
Term Y    = parse("λ `λ `1 `0 0 λ `1 `0 0");        // Y = λf.(λx.f (x x))(λx.f (x x)) = λ `λ `1 `0 0 λ `1 `0 0
Term iota = parse("λ ``0 λλλ ``2 0 `1 0 λλ1");      // iota = λx.x S K = λ ``0 λλλ ``2 0 `1 0 λλ1
