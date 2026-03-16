function l_eff = pendulum_calibration()
    gyrodata = load("data/pendulum.txt");
    start = 44;
    stop = 1193;
    t = gyrodata(start:stop, 1);
    measurement = gyrodata(start:stop, 2);
    
    params = regress_underdamped_response(t, measurement); % function from hw 2
    y_func = @(t_in) 3.14+(0.211*cos(4.9*t_in)+0.108*sin(4.9*t_in)).*exp(-0.236*t_in);
    plot(t, measurement); hold on;
    plot(t, y_func(t))
    
    omega_n = params.omega_n;
    l_eff = 9.81 / omega_n ^ 2;
end