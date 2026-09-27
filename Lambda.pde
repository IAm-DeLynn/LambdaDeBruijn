
interface Term {
  Term shift(int threshold, int amt);
  Term subst(int t, Term s);
  Term step();
}

final class Var implements Term {
  int index;
  
  Var(int _index) {
    index = _index;
  }
  
  Term shift(int threshold, int amt) {
    if(index >= threshold) return new Var(index + amt);
    return this;
  }
  
  Term subst(int i, Term s) {
         if(index == i) return s;
    else if(index >  i) return new Var(index - 1);
    
    return this;
  }
  
  Term step() {
    return null;
  }
  
  String toString() {
    return "VAR(" + index + ")";
  }
}

final class Abstr implements Term {
  Term body;
  
  Abstr(Term _body) {
    body = _body;
  }
  
  Term shift(int threshold, int amt) {
    return new Abstr(body.shift(threshold + 1, amt));
  }
  
  Term subst(int i, Term s) {
    return new Abstr(body.subst(i + 1, body.shift(0, 1)));
  }
  
  Term beta(Term arg) {
    return body.subst(0, arg);
  }
  
  Term step() {
    Term bodyStep = body.step();
    
    if(bodyStep != null) return new Abstr(bodyStep);
    
    return null;
  }
  
  String toString() {
    return "ABSTR(" + body + ")";
  }
}

final class Appl implements Term {
  Term term1, term2;
  
  Appl(Term _term1, Term _term2) {
    term1 = _term1;
    term2 = _term2;
  }
  
  Term shift(int threshold, int amt) {
    return new Appl(term1.shift(threshold, amt), term2.shift(threshold, amt));
  }
  
  Term subst(int i, Term s) {
    return new Appl(term1.subst(i, s), term2.subst(i, s));
  }
  
  Term step() {
    if(term1 instanceof Abstr) return ((Abstr)term1).beta(term2);
    
    Term term1Step = term1.step();
    
    if(term1Step != null) return new Appl(term1Step, term2);
    
    Term term2Step = term2.step();
    
    if(term2Step != null) return new Appl(term1Step, term2Step);
    
    return null;
  }
  
  String toString() {
    return "APPL(" + term1 + ", " + term2 + ")";
  }
}
