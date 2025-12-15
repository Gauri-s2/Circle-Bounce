/*

This is the basic structure for all your ControlP5 programs.

Find the details of all widgets at 
http://www.sojamo.de/libraries/controlP5/#examples

May 2020 - Aaron Quesnelle

*/

import controlP5.*;

ControlP5 cp5;

controlP5.Button refreshButton;
controlP5.Textfield diameterCirclesText;
controlP5.Textfield speedCirclesText;

PFont skateFont;

int diameter = 100;
int speed = 3;

int circle1X = 100;
int circle1Y = 100;
int circle1Xdirection = 1;
int circle1Ydirection = 1;

int circle2X = 350;
int circle2Y = 250;
int circle2Xdirection = -1;
int circle2Ydirection = 1;

int circle3X = 500;
int circle3Y = 200;
int circle3Xdirection = -1;
int circle3Ydirection = -1;

float red = random(255);
float blue = 0;
float green = 0;
color currentColour = color(red, green, blue);


void setup()
{ println(circle1X, circle2X, circle3X);
  pixelDensity(1);
  noStroke();

  size(800, 500);
  skateFont = createFont("SkateBrand.otf", 40);
  
  cp5 = new ControlP5(this);
  
  refreshButton = cp5.addButton("refreshClick")
                      .setPosition(390, 50)
                      .setSize(150, 50)
                      .setCaptionLabel("Refresh")
                      .setFont(skateFont)
                      .setColorBackground(color(0))
                      .setColorLabel(255)
                      ;
  
  
  speedCirclesText = cp5.addTextfield("speedTextfield")
                    .setPosition(220, 50)
                    .setSize(150, 50)
                    .setCaptionLabel("Speed")
                    .setFont(skateFont)
                    .setColorCaptionLabel(color(0))
                    .setColorBackground(color(0))
                    .setColorForeground(color(255))
                    ;   
 diameterCirclesText = cp5.addTextfield("diameterTextFIeld")
                    .setPosition(50, 50)
                    .setSize(150,50)
                    .setCaptionLabel("Diameter")
                    .setFont(skateFont)
                    .setColorBackground(color(0))
                    .setColorCaptionLabel(color(0))
                    .setColorForeground(color(255))
  ;
  generateRandomColour();
  
}

void draw()
{
  background(255);
  
  fill(currentColour);
  animateCircles();
 
}


void animateCircles(){
  
  animateCircle1();
  animateCircle2();
  animateCircle3();        
  
  //println(circle1X, circle2X, circle3X);
}

void animateCircle1(){
  circle1X += speed * circle1Xdirection;
  circle1Y += speed * circle1Ydirection;
  
  if (circle1X > width-diameter/2 || circle1X < 0 + diameter/2){
    circle1Xdirection *= -1;
  }
  
  if (circle1Y > height-diameter/2 || circle1Y < 0+ diameter/2){
    circle1Ydirection *= -1;
  }
  ellipse(circle1X, circle1Y, diameter, diameter);
}

void animateCircle2(){
  circle2X += speed * circle2Xdirection;
  circle2Y += speed * circle2Ydirection;
  
  if (circle2X > width-diameter/2 || circle2X < 0 + diameter/2){
    circle2Xdirection *= -1;
  }
  
  if (circle2Y > height-diameter/2 || circle2Y < 0+ diameter/2){
    circle2Ydirection *= -1;
  }
  ellipse(circle2X, circle2Y, diameter, diameter);
}

void animateCircle3(){
  circle3X += speed * circle3Xdirection;
  circle3Y += speed * circle3Ydirection;
  
  if (circle3X > width-diameter/2 || circle3X < 0 + diameter/2){
    circle3Xdirection *= -1;
  }
  
  if (circle3Y > height-diameter/2 || circle3Y < 0+ diameter/2){
    circle3Ydirection *= -1;
  }
  ellipse(circle3X, circle3Y, diameter, diameter);
}


void generateRandomColour(){
 float r = random(255);
  float g = random(255);
  float b = random(255);
  currentColour = color(r, g, b);
}


void refreshClick(){
  diameter = int(diameterCirclesText.getText());
  speed = int(speedCirclesText.getText());
}
    

void keyPressed(){
  if(key ==ENTER){
    refreshClick();
  }
  
}



  
