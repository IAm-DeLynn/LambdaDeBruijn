
Term I    = parse("λ0");                            // I = λx.x = λ0
Term K    = parse("λλ1");                           // K = λx.λy.x = λλ1
Term KI   = parse("λλ0");                           // KI = K I = (λx.λy.x) (λz.z) = λy.λz.z = λλ0
Term S    = parse("λλλ ``2 0 `1 0");                // S = λx.λy.λz.x z (y z) = λλλ ``2 0 `1 0
Term iota = parse("λ ``0 λλλ ``2 0 `1 0 λλ1");      // iota = λx.x S K = λ ``0 λλλ ``2 0 `1 0 λλ1
Term X    = parse("λ ```0 λλ1 λλλ ``2 0 `1 0 λλ1"); // X = λx.x K S K = λ ```0 K S K = λ ```0 λλ1 λλλ ``2 0 `1 0 λλ1
Term M    = parse("λ`0 0");                         // M = λx.x x = λ `0 0
