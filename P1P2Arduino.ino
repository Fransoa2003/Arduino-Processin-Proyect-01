#include "BluetoothSerial.h"
#include <DHT.h>
#define pin 32
#define DHTTYPE DHT11

BluetoothSerial conexion;

DHT dht(pin, DHTTYPE);

void setup() {
  Serial.begin(115200);
  conexion.begin("ESP_FRANSOA");
  dht.begin();


}

void loop() {
  delay(3000);
  float h = dht.readHumidity();
  float t = dht.readTemperature();
  float tf = dht.readTemperature(true);


  Serial.print("Humedad: ");
  Serial.println(h);
  Serial.print("Temperatura C°: ");
  Serial.println(t);
  Serial.print("Temperatura F°: ");
  Serial.println(tf);

  conexion.println(String(h) + "-" + String(t) + "-" + String(tf));
}
