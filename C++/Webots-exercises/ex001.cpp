// usando modelo de robot e-puck

#include <webots/Robot.hpp>
#include <webots/Motor.hpp>
#include <iostream>

using namespace webots;
using namespace std;

int main(){
  Robot robot;
  
  Motor *left = robot.getMotor("left wheel motor");
  Motor *right = robot.getMotor("right wheel motor");
  
  left->setPosition(INFINITY);
  right->setPosition(INFINITY);
  
  while(robot.step(32) != -1){
    left->setVelocity(0);
    right->setVelocity(1);
    
    for (int i = 0; i < 50; i++){
      robot.step(32);
    }
    
    left->setVelocity(1);
    right->setVelocity(0);
    
    for (int i = 0; i < 50; i++){
      robot.step(32);
    }
  }
  
  return 0;
}