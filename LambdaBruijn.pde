
interface Term {
  Term shift(int amt, int cutoff);
  Term subst();
}

final class Var implements Term {
  int index;
  
  Var(int _index) {
    index = _index;
  }
  
  Var shift(int amt, int cutoff) {
    if(index >= cutoff) return new Var(index + amt);
    else                return this;
  }
  
  String toString() {
    return str(index);
  }
}

final class Abstr implements Term {
  Term term;
  
  Abstr(Term _term) {
    term = _term;
  }
  
  Abstr shift(int amt, int cutoff) {
    return new Abstr(term.shift(amt, cutoff + 1));
  }
  
  String toString() {
    return "\u03BB." + term;
  }
}

final class Appl implements Term {
  Term term1, term2;
  
  Appl(Term _term1, Term _term2) {
    term1 = _term1;
    term2 = _term2;
  }
  
  Appl shift(int amt, int cutoff) {
    return new Appl(term1.shift(amt, cutoff + 1), term2.shift(amt, cutoff + 1));
  }
  
  String toString() {
    if(term1 instanceof Abstr) return "(" + term1 + ") " + term2;
    else                       return       term1 + " "  + term2;
  }
}
