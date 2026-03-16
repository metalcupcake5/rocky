function [k,tau] = Rocky_MotorParems(rocky_data)
% Input data file with time in the first column velocity in the second and
% motor input in the third
f_params = fit(rocky_data(:, 1), rocky_data(:, 2), 'c - c*exp(-a*x)');
c = f_params.c;
a = f_params.a;
X_fit = c - c*exp(-a*rocky_data(:, 1));
k = c / max(rocky_data(:, 3));
tau = 1/a;
plot(rocky_data(:, 1), rocky_data(:, 2)); hold on;
plot(rocky_data(:, 1), X_fit); hold off;
end