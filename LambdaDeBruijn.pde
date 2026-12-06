
// λ

Term I = new Abstr(new Var(0));                                                                                         // I = λx.x = λ0
Term K = new Abstr(new Abstr(new Var(1)));                                                                              // K = λx.λy.x = λλ1
Term KI = new Abstr(new Abstr(new Var(0)));                                                                             // KI = λx.λy.y = λλ0
Term S = new Abstr(new Abstr(new Abstr(new Appl(new Appl(new Var(2), new Var(0)), new Appl(new Var(1), new Var(0)))))); // S = λx.λy.λz.x z (y z) = λλλ ``2 0 `1 0
Term iota = new Abstr(new Appl(new Appl(new Var(0), S), K));                                                            // iota = λx.x S K = λ ``0 S K
Term X = new Abstr(new Appl(new Appl(new Appl(new Var(0), K), S), K));                                                  // X = λx.x K S K = λ ```0 K S K
Term SELF = new Abstr(new Appl(new Var(0), new Var(0)));

void setup() {
  println(parse("λλ1"));
}
