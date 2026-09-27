
void setup() {
}

Term reduce(Term term) {
  println("IN:   " + term);
  while(true) {
    Term step = term.step();
    
    if(step == null) {
      println("OUT:  " + term);
      return term;
    }
    
    term = step;
    
    println("STEP: " + term);
  }
}

Term apply(Term term1, Term term2) {
  return reduce(new Appl(term1, term2));
}
