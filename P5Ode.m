tspan = [0 0.01];
x0 = [0 0];

[t,x] = ode45(@sistema, tspan, x0);

plot(t,x(:,1))
grid on
xlabel('Tiempo')
ylabel('Salida y(t)')

function dx = sistema(t,x)

u = 1;   % escalón

dx = zeros(2,1);

dx(1) = x(2);

dx(2) = 2.5e8*u ...
        - 5e3*x(2) ...
        - 1e8*x(1);

end