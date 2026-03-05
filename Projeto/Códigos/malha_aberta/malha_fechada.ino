#include <TimerOne.h>

int D;
int escolha = 1;
unsigned long periodo = 200;
float escolhaAnterior;
float Vref = 0;
float Vo = 0;
float Vin = 12;
float I;
float P;
float controlador_PI;
float erro_atual;
float erro_anterior;
unsigned long tempo_atual;
unsigned long tempo_anterior;

void setup() {
  Serial.begin(9600);
  pinMode(A0, INPUT);
  pinMode(9, OUTPUT);
  pinMode(10, OUTPUT);
  Timer1.initialize(periodo);

}

void loop() {
  
  Vo = (float)analogRead(A0)*25/1023;
  tempo_atual = micros();

  // Verifica se há dados na Serial
  if (Serial.available() > 0) {
    I = 0;
    erro_atual = 0;
    erro_anterior = 0;
    
    String s = Serial.readStringUntil('\n');
    Vref = s.toFloat();

    if (Vref > Vin){
      escolha = 2;
    }
    else{
      escolha = 1;
    }
  }
  
  // Se a escolha mudou, aplica delay de 2 segundos
  if (escolha != escolhaAnterior) {
    escolhaAnterior = escolha;
    digitalWrite(9, LOW);
    digitalWrite(10, LOW);
    delay(2000);
  }

      erro_atual = Vref - Vo;

      I = 1.25*(I + (erro_atual + erro_anterior)*(tempo_atual - tempo_anterior)*1e-6/2);
      P = (0.005*erro_atual);

      controlador_PI = P + I;
      D = (int)round(controlador_PI*1023);

      if (D > 1023){
        D = 1023;
      }else if (D < 0 ){
        D = 0;
      }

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
    
    erro_anterior = erro_atual;
    tempo_anterior = tempo_atual;    
}