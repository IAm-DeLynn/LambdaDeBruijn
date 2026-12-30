
Term parse(String s) {
  Parser p = new Parser(s);
  
  Term output = p.parse();
  
  if(output == null) System.err.println(p.status);
  
  return output;
}

Term exec(String s) {
  Parser p = new Parser(s);
  
  Term output = p.parse();
  
  if(output == null) {
    System.err.println(p.status);
    return null;
  }
  
  return reduce(output);
}

class Parser {
  private final Character EOF = null;
  
  private String input;
  String status;
  private int pos = 0;
  
  Parser(String _input) {
    input = _input;
    output("Ok!");
  }
  
  Parser() {
    output("Ok!");
  }
  
  boolean isEOF() {
    return pos >= input.length();
  }
  
  void next() {
    if(!isEOF()) pos++;
  }
  
  Character current() {
    if(!isEOF()) return input.charAt(pos);
    else return EOF;
  }
  
  Character consume() {
    Character c = current();
    
    next();
    
    return c;
  }
  
  boolean expect(char c) {
    if(current() != null && current().equals(c)) {
      consume();
      
      return true;
    } else {
      error("Unxpected char '" + current() + ", expected '" + c + "'!", pos);
      return false;
    }
  }
  
  void output(String msg) {
    status = msg;
  }
  
  void error(String msg) {
    status = "PARSER ERROR: " + msg;
  }
  
  void error(String msg, int pos) {
    status = "PARSER ERROR AT POS " + pos + ": " + msg;
  }
  
  void skipWS() {
    while(!isEOF() && Character.isWhitespace(current())) next();
  }
  
  Term parse() {
    try {
      Term term = parseTerm();
      skipWS();
      
      if(isEOF()) return term;
      
      error("Unparsable rest of the input is remained!", pos);
      
      return null;
    } catch(Exception e) {
      error(e.toString());
      return null;
    }
  }
  
  Term parse(String _input) {
    input = _input;
    output("Ok!");
    pos = 0;
    
    return parse();
  }
  
  Term parseTerm() {
    skipWS();
    
    if(isEOF()) {
      error("Unexpected EOF!", pos);
      return null;
    }
    
    if(Character.isDigit(current())) {
      String strIndex = "";
      
      while(!isEOF() && Character.isDigit(current())) {
        strIndex += consume();
      }
      
      return new Var(parseInt(strIndex));
    }
    
    switch(current()) {
      case 'λ':
      next();
      
      Term body = parseTerm();
      if(body != null) return new Abstr(body);
      return null;
      
      case '`':
      next();
      
      Term term1 = parseTerm();
      if(term1 == null) return null;
      
      Term term2 = parseTerm();
      if(term2 == null) return null;
      
      return new Appl(term1, term2);
      
      default:
      error("Unxpected char '" + current() + ", expected digit, 'λ', '`'! Parsing halted", pos);
      return null;
    }
  }
}
