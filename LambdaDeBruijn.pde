
import controlP5.*;

// λ

// Demo 

ControlP5 cp5;
PFont font;

void setup() {
  size(500, 235);
  
  font = createFont("Source Code Pro", 14);
  cp5 = new ControlP5(this);
  
  cp5.setFont(font);
  
  cp5.addButton("addLambda").setPosition(5, 5).setSize(20, 20).setColorBackground(color(255,100)).setColorForeground(color(255,192)).setCaptionLabel("λ").getCaptionLabel().toUpperCase(false);
  cp5.addButton("submit").setPosition(440, 5).setSize(55, 20).setColorBackground(color(255,100)).setColorForeground(color(255,192)).setCaptionLabel("Submit").getCaptionLabel().toUpperCase(false);
  cp5.addTextfield("input").setPosition(25, 5).setSize(415, 20).setColorBackground(color(255,100)).setColorForeground(color(255,192)).setLabel("");
  cp5.addTextarea("output").setPosition(5, 45).setSize(width - 10, height - 50).setColorBackground(color(255,100)).setColorForeground(color(255,192));
  
  textAlign(LEFT, TOP);
  textFont(font);
  
  printArray(reduce(appl(S, K)));
}

void draw() {
  background(30);
  
  text("Output:", 5, 30);
}

void printOutput(String text) {
  cp5.get(Textarea.class, "output").setText(cp5.get(Textarea.class, "output").getText() + text + "\n");
}

void input(String s) {
  printOutput("> " + s);
  
  Parser p = new Parser(s);
  
  Term term = p.parse();
  
  if(term == null) {
    printOutput(p.status);
    return;
  }
  
  Term[] trace = reduceTrace(term);
  Term redex = trace[trace.length - 1];
  
  boolean isFirst = true;
  
  for(Term t : trace) {
    if(isFirst) {
      isFirst = false;
      continue;
    }
    
    printOutput(" --> " + t);
  }
  
  cp5.get(Textfield.class, "input").setText(redex.toString());
}

void addLambda() {
  cp5.get(Textfield.class, "input").setText(cp5.get(Textfield.class, "input").getText() + "λ");
}

void submit() {
  input(cp5.get(Textfield.class, "input").getText());
}
