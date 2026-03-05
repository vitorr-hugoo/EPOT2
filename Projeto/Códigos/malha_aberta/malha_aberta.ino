#include <TimerOne.h>

int D;
int escolha = 1;
unsigned long periodo = 200;
int escolhaAnterior;

void setup() {
  Serial.begin(9600);
  pinMode(A0, INPUT);
  pinMode(9, OUTPUT);
  pinMode(10, OUTPUT);
  Timer1.initialize(periodo);

}

void loop() {

  // Verifica se há dados na Serial
  if (Serial.available() > 0) {
    String s = Serial.readStringUntil("\n");  // lê número enviado
    int input = s.toInt();
    if (input == 1 || input == 2) {
      escolha = input;
    }
  }

  // Se a escolha mudou, aplica delay de 2 segundos
  if (escolha != escolhaAnterior) {
    escolhaAnterior = escolha;
    digitalWrite(9, LOW);
    digitalWrite(10, LOW);
    delay(2000);
  }
      
      D = analogRead(A0);

  //Buck
  if (escolha == 1){

      Timer1.pwm(10, 0);
      Timer1.pwm(9, D);
      
  }


    //Boost
    if (escolha == 2){      
      
      if(D>818){
        D = 818;
      }
      
      Timer1.pwm(9, 1023);
      Timer1.pwm(10, D);
    
    }
    
}