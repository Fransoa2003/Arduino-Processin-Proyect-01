import processing.serial.*;

Serial puerto;
String dato = "";
String h="";
String t="";
String tf="";
int tope = 30;
ArrayList<Float> humedad = new ArrayList<Float>();
ArrayList<Float> temperatura = new ArrayList<Float>();
ArrayList<Float> temperaturaF = new ArrayList<Float>();
void setup(){
  size(800,400);
  print(puerto.list());
  puerto = new Serial(this,"COM5",115200);
  puerto.bufferUntil('\n');
}

void draw(){
  background(255,255,255);
  fill(0);
  textSize(20);
  text("TEMPERATURA: ",20,30);
  text(t,50,50);
  fill(0);
  textSize(20);
  text("HUMEDAD: ",20,80);
  text(h,50,100);
  fill(0);
  textSize(20);
  text("TEMPERATURA F°: ",20,130);
  text(tf,50,150);
  
}

void serialEvent(Serial puerto){
  dato = puerto.readStringUntil('\n');
  if(dato != null){
    dato = trim(dato);
    println(dato);
    String []val = dato.split("-");
    h = val[0];
    t = val[1];
    tf = val[2];
    humedad.add(float(h));
    temperatura.add(float(t));
    temperaturaF.add(float(tf));
    
    if(humedad.size() > tope){
      humedad.remove(0);
      temperatura.remove(0);
      temperaturaF.remove(0);
    }
  }
}
