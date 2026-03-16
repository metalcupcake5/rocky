function [a_l, b_l, a_r, b_r] = motor_calibration()
    %load the motor calibration data
    motor_data = load("data/motor_data.csv");
    
    %unpack the motor calibration data
    t = motor_data(:,1);
    y_L = motor_data(:,2); v_L = motor_data(:,3);
    y_R = motor_data(:,4); v_R = motor_data(:,5);
    %plot the motor calibration data
    figure(1);
    subplot(2,1,1);
    hold on
    plot(t,v_L,'k','linewidth',1);
    plot(t,v_R,'r','linewidth',1);
    xlabel('time (sec)'); ylabel('wheel speed (m/sec)');
    title('Motor Calibration Data');
    h1 = legend('Left Wheel','Right Wheel');
    set(h1,'location','southeast');
    subplot(2,1,2);
    hold on
    plot(t,y_L,'k','linewidth',1);
    plot(t,y_R,'r--','linewidth',1);
    xlabel('time (sec)'); ylabel('wheel command (-)');
    title('Motor Calibration Data');
    h2 = legend('Left Wheel','Right Wheel');
    set(h2,'location','southeast');
    figure()
    start = 206;
    finish = start + 99;
    t_start = motor_data(start, 1);
    rocky_data = zeros(100, 3);
    
    rocky_data(:, 1) = motor_data(start:finish, 1) - t_start;
    rocky_data(:, 2) = motor_data(start:finish, 3);
    rocky_data(:, 3) = motor_data(start:finish, 2);
    
    [k_l, tau_l] = Rocky_MotorParems(rocky_data);
    rocky_data(:, 1) = motor_data(start:finish, 1) - t_start;
    rocky_data(:, 2) = motor_data(start:finish, 5);
    rocky_data(:, 3) = motor_data(start:finish, 4);
    [k_r, tau_r] = Rocky_MotorParems(rocky_data);
    
    a_l = 1 / tau_l;
    b_l = k_l;
    a_r = 1 / tau_r;
    b_r = k_r;
end