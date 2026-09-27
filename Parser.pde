
Term parse(String s) {
  return new Parser(s).parse();
}

class Parser {
  private String s;
  private int pos = 0;
  
  Parser(String _s) {
    s = trim(_s);
  }
  
  private void next() {
    if(pos < s.length()) pos++;
  }
  
  private Character consume() {
    if(pos < s.length()) {
      char output = current();
      
      next();
      
      return output;
    }
    
    return null;
  }
  
  private Character current() {
    if(pos < s.length()) return s.charAt(pos);
    
    return null;
  }
  
  boolean isEOF() {
    return pos >= s.length();
  }
  
  private boolean expect(Character c) {
    if(!isEOF() && current().equals(c)) {
      consume();
      return true;
    } else {
      consume();
      System.err.println("Unexpected character '" + current() + "' at pos " + pos + ", expected '" + c + "'");
      return false;
    }
  }
  
  Term parse() {
    Term output = parseTerm();
    
    return output;
  }
  
  private Term parseTerm() {
    Term func = parseAtom();
    
    while(!isEOF()) {
      Term arg = parseAtom();
      if(arg != null) func = new Appl(func, arg);
      else break;
    }
    
    return func;
  }
  
  private Term parseAtom() {
    while(!isEOF() && Character.isWhitespace(current())) {
      consume();
    }
      
    if(!isEOF() && Character.isDigit(current())) return parseVar();
    
    switch(current()) {
      case 'λ':
      consume();
      return new Abstr(parseTerm());
      
      case '(':
      consume();
      
      Term term = parseTerm();
      
      if(!expect(')')) return null;
      return term;
      
      default:
      System.err.println("Unexpected character '" + current() + "' at pos " + pos + ", expected '(', 'λ', digit. Term parsing halted");
      return null;
    }
  }
  
  private Var parseVar() {
    if(Character.isDigit(current())) {
      String strIndex = "";
      
      while(!isEOF() && Character.isDigit(current())) {
        strIndex += current();
        consume();
      }
      
      return new Var(parseInt(strIndex));
    } else {
      System.err.println("Unexpected character '" + current() + "' at pos " + pos + ", expected digit. Var parsing halted");
      
      return null;
    }
  }
}
