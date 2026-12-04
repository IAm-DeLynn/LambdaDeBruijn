
// final char LAMBDA = 'λ';
final char LAMBDA = '.';

void setup() {
  Term I = new Abstr(new Var(0));                                                                                          // I = λx.x = λ0
  Term K = new Abstr(new Abstr(new Var(1)));                                                                               // K = λx.λy.x = λλ1
  Term S = new Abstr(new Abstr(new Abstr(new Appl(new Appl(new Var(2), new Var(0)), new Appl(new Var(1), new Var(0))))));  // S = λx.λy.λz.x z (y z) = λλλ ``2 0 `1 0
  Term iota = new Abstr(new Appl(new Appl(new Var(0), S), K));
}
