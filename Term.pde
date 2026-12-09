
import java.util.Objects;

interface Term {
  Term shift(int threshold, int amt);
  Term subst(int t, Term s);
  boolean isRedex();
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
    
    return this;
  }
  
  boolean isRedex() {
    return true;
  }
  
  Term step() {
    return this;
  }
  
  int hashCode() {
    return Objects.hashCode(index);
  }
  
  boolean equals(Object o) {
    if(o == this) return true;
    if(!(o instanceof Var)) return false;
    
    return index == ((Var)o).index;
  }
  
  String toString() {
    return "" + index;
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
    return new Abstr(body.subst(i + 1, s.shift(0, 1)));
  }
  
  Term beta(Term arg) {
    return body.subst(0, arg.shift(0, 1)).shift(0, -1);
  }
  
  boolean isRedex() {
    if(body.isRedex()) return true;
                  else return false;
  }
  
  Term step() {
    if(!body.isRedex()) return new Abstr(body.step());
                  else return this;
  }
  
  int hashCode() {
    return Objects.hashCode(body);
  }
  
  boolean equals(Object o) {
    if(o == this) return true;
    if(!(o instanceof Abstr)) return false;
    
    return Objects.equals(body, ((Abstr)o).body);
  }
  
  String toString() {
    return "λ" + body;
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
  
  boolean isRedex() {
    return term1.isRedex() && term2.isRedex();
  }
  
  Term step() {
    if(term1 instanceof Abstr) return ((Abstr)term1).beta(term2);
    
    if(!term1.isRedex()) return new Appl(term1.step(), term2);
    if(!term2.isRedex()) return new Appl(term1, term2.step());
    
    return this;
  }
  
  int hashCode() {
    return Objects.hash(term1, term2);
  }
  
  boolean equals(Object o) {
    if(o == this) return true;
    if(!(o instanceof Appl)) return false;
    
    return Objects.equals(term1, ((Appl)o).term1) && Objects.equals(term2, ((Appl)o).term2);
  }
  
  
  String toString() {
    return "`" + term1 + " " + term2;
  }
}



Term reduce(Term term) {
  while(!term.isRedex()) term = term.step();
  
  return term;
}

Term[] reduceTrace(Term term) {
  Term[] output = {term};
  
  while(!output[output.length - 1].isRedex()) {
    output = (Term[])append(output, output[output.length - 1].step());
  }
  
  return output;
}



Appl appl(Term term1, Term term2) {
  return new Appl(term1, term2);
}

Term apply(Term term1, Term term2) {
  return reduce(appl(term1, term2));
}

Abstr abstr(Term body) {
  return new Abstr(body);
}

Var var(int index) {
  return new Var(index);
}
