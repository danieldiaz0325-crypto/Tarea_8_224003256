clear;
clc;
close all;

Ra = 2;     
La = 0.023;  
Kt = 0.01;   
Ke = 0.01; 
b = 0.0012; 
J = 0.001;  
Va = 1;   

t_span = [0 5];
x0 = [0; 0; 0];  

[t, x] = ode45(@(t,x) motor_ode(t, x, Ra, La, Kt, Ke, b, J, Va), t_span, x0);

theta = x(:,1); 
omega = x(:,2); 
ia    = x(:,3);

figure('Name', 'Respuesta del Motor DC');

subplot(3,1,1);
plot(t, theta, 'b-', 'LineWidth', 2);
title('Respuesta del Motor DC a un Escalón de 12V');
ylabel('Posición \theta_m [rad]');
grid on;

subplot(3,1,2);
plot(t, omega, 'r-', 'LineWidth', 2);
ylabel('Velocidad \omega_m [rad/s]');
grid on;

subplot(3,1,3);
plot(t, ia, 'g-', 'LineWidth', 2);
ylabel('Corriente i_a [A]');
xlabel('Tiempo [s]');
grid on;

function dxdt = motor_ode(t, x, Ra, La, Kt, Ke, b, J, Va)

    dxdt = zeros(3,1);
    
    dxdt(1) = x(2); 
  
    dxdt(2) = (Kt/J) * x(3) - (b/J) * x(2);
    
    dxdt(3) = (1/La) * Va - (Ke/La) * x(2) - (Ra/La) * x(3);
end