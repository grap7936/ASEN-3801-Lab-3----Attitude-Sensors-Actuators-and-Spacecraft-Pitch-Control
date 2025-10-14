%{
Author(s): Graeme Appel, Mattias Mendeloff, Natsumi Kakuda
Course: ASEN 3801 -- Aero Vehicle Dynamics and Controls Lab 3:  Attitude Sensors, Actuators, and
Spacecraft Pitch Control
Goal: Complete Applications Regarding Dynamical Systems

%}

%% Housekeeping
clc
clear
close all

%% Read in File Data for Interpretation (3.1 C. 1)

file = "MEMS and Reaction Wheel Files/2025_09_23_001_MEMS_MAN";
data = load(file);

% Clean extra data

data = data((2:end), :); % cut off the first data value for the function for visualization purposes

% Extract different columns

time = ( data(:,1) - data(1,1)); % Time in seconds (note: subtracting initial value starts time reading from 0)
Gyro_rate_data = data(:,2); % [rad/s]
Input_rate_dataRPM = data(:,3); % [RPM]


% Convert Input rate data to RPM 

Input_rate_data_RadSec = Input_rate_dataRPM .* ((2*pi)/60);

% Plot initial Input and Gyro Rate 
figure();
plot(time, Gyro_rate_data, "b", "Linewidth", 1.5)
hold on
plot(time, Input_rate_data_RadSec, "r", "Linewidth", 1.5)
hold off
title("Original Manual Gyro vs. Input Data")
xlabel("Time")
ylabel("Input and Gyro rates in [rad/s]")
legend("Gyro Rate Data", "Input Rate Data", "Location","best")

% Plot flipped sign data
figure();
plot(time, Gyro_rate_data, "b", "Linewidth", 1.5)
hold on
plot(time, -1.*Input_rate_data_RadSec, "r", "Linewidth", 1.5)
hold off
title("Manual Gyro vs. Input Data -- Flipped Signs")
xlabel("Time")
ylabel("Input and Gyro rates in [rad/s]")
legend("Gyro Rate Data", "Input Rate Data", "Location","best")

%% Plot Gyro rate vs. Input rate to analyze offset (3.1 C.2)

figure()
scatter(Input_rate_data_RadSec, Gyro_rate_data,"b", "Linewidth", 0.5)
hold on
% Plot bias, b, at y=0
yline(0,"w--", "LineWidth",1.5)

% Fit a polynomial to the data and plot the best fit line
[coeffs_Input_rate_MAN, ~] = polyfit(Input_rate_data_RadSec, Gyro_rate_data, 1);
best_fit_line = polyval(coeffs_Input_rate_MAN, Input_rate_data_RadSec);
b_RW = -0.0151; % value is same as below
plot(Input_rate_data_RadSec, best_fit_line, "g--", "LineWidth", 1.5);
title("Gyro Rate vs. Input Rate with Best Fit Line");
xlabel("Input Rate [rad/s]");
ylabel("Gyro Rate [rad/s]");
legend("Data Points", "Bias, b", "Location", "best"); 

% Plot fitted data with scale factor K
figure();
plot(time, Gyro_rate_data, "b", "Linewidth", 1.5)
hold on
plot(time, -0.8694982898.*Input_rate_data_RadSec + b_RW, "r", "Linewidth", 1.5)
hold off
title("Manual Gyro vs. Input Data -- Calibrated with K and b Values")
xlabel("Time")
ylabel("Input and Gyro rates in [rad/s]")
legend("Gyro Rate Data", "Input Rate Data", "Location","best")


%% Measure Bias and sensitivities for other tests (3.1 C.3)

% Read in other RW Files

% File/Test 1
file_RW1 = "MEMS and Reaction Wheel Files/2025_10_07_001_RWHEEL_F0.3A0.6";
data_RW1 = load(file_RW1);

% Clean extra data

data_RW1 = data((2:end), :); % cut off the first data value for the function for visualization purposes

% Extract different columns

time_RW1 = ( data_RW1(:,1) - data_RW1(1,1)); % Time in seconds (note: subtracting initial value starts time reading from 0)
Gyro_rate_data_RW1 = data_RW1(:,2); % [rad/s]
Input_rate_dataRPM_RW1 = data_RW1(:,3); % [RPM]


% Convert Input rate data to RPM 

Input_rate_data_RadSec_RW1 = Input_rate_dataRPM_RW1 .* ((2*pi)/60);

% File/Test 1
file_RW1 = "MEMS and Reaction Wheel Files/2025_10_07_001_RWHEEL_F0.3A0.6";
data_RW1 = load(file_RW1);

% Clean extra data

data_RW1 = data_RW1((2:end), :); % cut off the first data value for the function for visualization purposes

% Extract different columns

time_RW1 = ( data_RW1(:,1) - data_RW1(1,1)); % Time in seconds (note: subtracting initial value starts time reading from 0)
Gyro_rate_data_RW1 = data_RW1(:,2); % [rad/s]
Input_rate_dataRPM_RW1 = data_RW1(:,3); % [RPM]


% Convert Input rate data to RPM 

Input_rate_data_RadSec_RW1 = Input_rate_dataRPM_RW1 .* ((2*pi)/60);

% File/Test 2
file_RW2 = "MEMS and Reaction Wheel Files/2025_10_07_001_RWHEEL_F0.3A0.6";
data_RW2 = load(file_RW2);

% Clean extra data

data_RW2 = data_RW2((2:end), :); % cut off the first data value for the function for visualization purposes

% Extract different columns

time_RW2 = ( data_RW2(:,1) - data_RW2(1,1)); % Time in seconds (note: subtracting initial value starts time reading from 0)
Gyro_rate_data_RW2 = data_RW2(:,2); % [rad/s]
Input_rate_dataRPM_RW2 = data_RW2(:,3); % [RPM]


% Convert Input rate data to RPM 

Input_rate_data_RadSec_RW2 = Input_rate_dataRPM_RW2 .* ((2*pi)/60);

% File/Test 3
file_RW3 = "MEMS and Reaction Wheel Files/2025_10_07_001_RWHEEL_F0.3A0.6";
data_RW3 = load(file_RW3);

% Clean extra data

data_RW3 = data_RW3((2:end), :); % cut off the first data value for the function for visualization purposes

% Extract different columns

time_RW3 = ( data_RW3(:,1) - data_RW3(1,1)); % Time in seconds (note: subtracting initial value starts time reading from 0)
Gyro_rate_data_RW3 = data_RW3(:,2); % [rad/s]
Input_rate_dataRPM_RW3 = data_RW3(:,3); % [RPM]


% Convert Input rate data to RPM 

Input_rate_data_RadSec_RW3 = Input_rate_dataRPM_RW3 .* ((2*pi)/60);



%% Plot Gyro rate vs. Input rate to analyze offset for additional files (3.1 C.3 continued)

% Test 1

figure()
subplot(3,1,1)
scatter(Input_rate_data_RadSec_RW1, Gyro_rate_data_RW1,"b", "Linewidth", 0.5)
hold on
% Plot bias, b, at y=0
yline(0,"w--", "LineWidth",1.5)

% Fit a polynomial to the data and plot the best fit line
[coeffs_Input_rate_RW1, ~] = polyfit(Input_rate_data_RadSec_RW1, Gyro_rate_data_RW1, 1);
best_fit_line_RW1 = polyval(coeffs_Input_rate_RW1, Input_rate_data_RadSec_RW1);
zero_val_RW1 = find(Input_rate_data_RadSec_RW1 == 0);
b_RW1_vec = best_fit_line_RW1(zero_val_RW1);
b_RW1 = b_RW1_vec(1); % final bias value for test 1
plot(Input_rate_data_RadSec_RW1, best_fit_line_RW1, "g--", "LineWidth", 1.5);
title("Gyro Rate vs. Input Rate with Best Fit Line");
xlabel("Input Rate [rad/s]");
ylabel("Gyro Rate [rad/s]");
legend("Data Points", "Bias, b","Best Fit Line", "Location", "best"); 


% Test 2

subplot(3,1,2)
scatter(Input_rate_data_RadSec_RW2, Gyro_rate_data_RW2,"b", "Linewidth", 0.5)
hold on
% Plot bias, b, at y=0
yline(0,"w--", "LineWidth",1.5)

% Fit a polynomial to the data and plot the best fit line
[coeffs_Input_rate_RW2, ~] = polyfit(Input_rate_data_RadSec_RW2, Gyro_rate_data_RW2, 1);
best_fit_line_RW2 = polyval(coeffs_Input_rate_RW2, Input_rate_data_RadSec_RW2);
zero_val_RW2 = find(Input_rate_data_RadSec_RW2 == 0);
b_RW2_vec = best_fit_line_RW2(zero_val_RW2);
b_RW2 = b_RW2_vec(1); % final bias value for test 2
plot(Input_rate_data_RadSec_RW2, best_fit_line_RW2, "g--", "LineWidth", 1.5);
title("Gyro Rate vs. Input Rate with Best Fit Line");
xlabel("Input Rate [rad/s]");
ylabel("Gyro Rate [rad/s]");
legend("Data Points", "Bias, b","Best Fit Line", "Location", "best"); 

% Test 3

subplot(3,1,3)
scatter(Input_rate_data_RadSec_RW3, Gyro_rate_data_RW3,"b", "Linewidth", 0.5)
hold on
% Plot bias, b, at y=0
yline(0,"w--", "LineWidth",1.5)

% Fit a polynomial to the data and plot the best fit line
[coeffs_Input_rate_RW3, ~] = polyfit(Input_rate_data_RadSec_RW3, Gyro_rate_data_RW3, 1);
best_fit_line_RW3 = polyval(coeffs_Input_rate_RW3, Input_rate_data_RadSec_RW3);
zero_val_RW3 = find(Input_rate_data_RadSec_RW3 == 0);
b_RW3_vec = best_fit_line_RW3(zero_val_RW3);
b_RW3 = b_RW3_vec(1); % final bias value for test 3
plot(Input_rate_data_RadSec_RW3, best_fit_line_RW3, "g--", "LineWidth", 1.5);
title("Gyro Rate vs. Input Rate with Best Fit Line");
xlabel("Input Rate [rad/s]");
ylabel("Gyro Rate [rad/s]");
legend("Data Points", "Bias, b","Best Fit Line", "Location", "best");  


%% Plot time history of encoder data and calibrated gyro data using y = k*x + b_rw (3.1 C.4 i)


% Define K and b values

K = -0.8694982898;
K1 = -0.8586479662;
K2 = -0.8614312246;
K3 = -0.8636586011;
% Make into array
K_array = [K, K1, K2, K3];
K_mean = mean(K_array);
K_STD = std(K_array);

b_RW = -0.0151;
b_RW1 = -0.0151;
b_RW2 = -0.0151;
b_RW3 = -0.0151;

b_RW_array = [b_RW, b_RW1, b_RW2, b_RW3];
b_RW_mean = mean(b_RW_array);
b_RW_STD = std(b_RW_array);

% Plot Test 2
figure();
subplot(2,1,1);
% Plot fitted data with scale factor K
time_RW2 = time_RW2(9800:end); % filter out noise
time_RW2 = (time_RW2 - time_RW2(1)); % Put time in seconds
Gyro_rate_data_RW2 = Gyro_rate_data_RW2(9800:end);
Input_rate_data_RadSec_RW2_calibrated = K2.*( Input_rate_data_RadSec_RW2(9800:end)) + b_RW2;
plot(time_RW2, Gyro_rate_data_RW2, "b", "Linewidth", 1.5)
hold on
plot(time_RW2,Input_rate_data_RadSec_RW2_calibrated , "r", "Linewidth", 1.5)
hold off
title("Manual Gyro vs. Input Data -- Calibrated with K and b Values -- Test 3")
xlabel("Time in [s]")
ylabel("Input and Gyro rates in [rad/s]")
legend("Gyro Rate Data", "Input Rate Data", "Location","best")

% Plot Test 3
subplot(2,1,2);
% Plot fitted data with scale factor K
time_RW3 = time_RW3(9800:end); % filter out noise
time_RW3 = (time_RW3 - time_RW3(1)); % Put time in seconds
Gyro_rate_data_RW3 = Gyro_rate_data_RW3(9800:end);
Input_rate_data_RadSec_RW3_calibrated = K3.*(Input_rate_data_RadSec_RW3(9800:end)) + b_RW3;
plot(time_RW3, Gyro_rate_data_RW3, "b", "Linewidth", 1.5)
hold on
plot(time_RW3, Input_rate_data_RadSec_RW3_calibrated, "r", "Linewidth", 1.5)
hold off
title("Manual Gyro vs. Input Data -- Calibrated with K and b Values -- Test 2")
xlabel("Time in [s]")
ylabel("Input and Gyro rates in [rad/s]")
legend("Gyro Rate Data", "Input Rate Data", "Location","best")


%% Plot time history of calibrated measurements vs encoded measurements for the same 2 cases (3.1 C. 4. ii)

% Case 2
% Ensure bounds of inputs are equal
Input_rate_dataRPM_RW2 = Input_rate_dataRPM_RW2(9800:end);
% Define angular rate measurement error
 ang_rate_measurement_error2 = (Input_rate_data_RadSec_RW2_calibrated - Input_rate_dataRPM_RW2 )./ 1000; % divide by 1000 to reconcile units

 figure();
 subplot(2,1,1);
 plot(time_RW2, ang_rate_measurement_error2, "b", "LineWidth", 1.5);
 title("Error in Angular velocity input w.r.t Time")
 xlabel("Time in [s]")
 ylabel("Error in Input Gyro Rate data in [rad/s]")

 % Case 3
% Ensure bounds of inputs are equal
Input_rate_dataRPM_RW3 = Input_rate_dataRPM_RW3(9800:end);
% Define angular rate measurement error
 ang_rate_measurement_error3 = (Input_rate_data_RadSec_RW3_calibrated - Input_rate_dataRPM_RW3) ./ 1000; % divide by 1000 to reconcile units

 subplot(2,1,2);
 plot(time_RW3, ang_rate_measurement_error3, "b", "LineWidth", 1.5);
 title("Error in Angular velocity input w.r.t Time")
 xlabel("Time in [s]")
 ylabel("Error in Input Gyro Rate data in [rad/s]")

 %% True gyro rate measurement vs input measurement (3.1 C 4. iii)

 % Filter position data

 % Ensure variables are of correct length
 Input_rate_data_RadSec_RW2 = Input_rate_data_RadSec_RW2(9800:end);
 Input_rate_data_RadSec_RW3 = Input_rate_data_RadSec_RW3(9800:end);

 % Case 2
 figure();
 subplot(2,1,1);
plot(time_RW2, Gyro_rate_data_RW2, "r", "LineWidth", 1.5);
 hold on
 plot(time_RW2, Input_rate_data_RadSec_RW2, "b", "LineWidth",1.5)
 title("True Angular Rate Measurements for Case 2")
 xlabel("Input Gyro Rates in [rad/s]")
 ylabel("Gyro Rate data in [rad/s]")
 legend("Gyro Rate Data", "Input Rate Data", "Location","best")


 % Case 3
 subplot(2,1,2);
 plot(time_RW3, Gyro_rate_data_RW3, "r", "LineWidth", 1.5);
 hold on
 plot(time_RW3, Input_rate_data_RadSec_RW3, "b", "LineWidth",1.5)
 title("True Angular Rate Measurements for Case 3")
 xlabel("Input Gyro Rates in [rad/s]")
 ylabel("Gyro Rate data in [rad/s]")

 %% Error in true gyro rate measurement versus input measurement (3.1 C. 4. iv.)
 % 
 % true_ang_position_measurement_error2 = (Gyro_rate_data_RW2 - Input_rate_data_RadSec_RW2);


 %% Angular position error as function of encoder rate (3.1 C. 4. v.)




%% Part 3.2 a -- finding angular acceleration and torque of reaction wheels

% read in file data for each case

file_MOI1 = "RW MOI Tests/2025_10_07_001_RWHEEL_T10t5";
data_MOI1 = load(file_MOI1);
time_MOI1 = ( data_MOI1(:,1) - data_MOI1(1,1))./1000;
actual_current1 = data_MOI1(:,4);
ang_velocityRW1_RPM = data_MOI1(:,3);
ang_velocityRW1_RadSec = ang_velocityRW1_RPM .* ((2*pi)/60); % convert to [rad/s]

file_MOI2 = "RW MOI Tests/2025_10_07_001_RWHEEL_T12t5";
data_MOI2 = load(file_MOI2);
time_MOI2 = (data_MOI2(:,1) - data_MOI2(1,1))./1000;
actual_current2 = data_MOI2(:,4);
ang_velocityRW2_RPM = data_MOI2(:,3);
ang_velocityRW2_RadSec = ang_velocityRW2_RPM .* ((2*pi)/60); % convert to [rad/s]

file_MOI3 = "RW MOI Tests/2025_10_07_001_RWHEEL_T14t5";
data_MOI3 = load(file_MOI3);
time_MOI3 = (data_MOI3(:,1) - data_MOI3(1,1))./1000;
actual_current3 = data_MOI3(:,4);
ang_velocityRW3_RPM = data_MOI3(:,3);
ang_velocityRW3_RadSec = ang_velocityRW3_RPM .* ((2*pi)/60); % convert to [rad/s]

file_MOI4 = "RW MOI Tests/2025_10_07_001_RWHEEL_T16t5";
data_MOI4 = load(file_MOI4);
time_MOI4 = (data_MOI4(:,1) - data_MOI4(1,1))./1000;
actual_current4 = data_MOI4(:,4);
ang_velocityRW4_RPM = data_MOI4(:,3);
ang_velocityRW4_RadSec = ang_velocityRW4_RPM .* ((2*pi)/60); % convert to [rad/s]

file_MOI5 = "RW MOI Tests/2025_10_07_001_RWHEEL_T18t5";
data_MOI5 = load(file_MOI5);
time_MOI5 =  (data_MOI5(:,1) - data_MOI5(1,1))./1000;
actual_current5 = data_MOI5(:,4);
ang_velocityRW5_RPM = data_MOI5(:,3);
ang_velocityRW5_RadSec = ang_velocityRW5_RPM .* ((2*pi)/60); % convert to [rad/s]

% convert from motor current in amps to torque using motor data sheet information
% Find the torque constant in Nm/Amp and convert the current drawn by the motor into torque

RW_Torque_Const = 33.5*10^3; % Torque constant in [Nm/Amp] -- Note we must multiply by 1000 to convert from the initial data sheet units of [mNm/Amp]

% If the torque constant is in [Nm/Amp] and current is in [Amps], we just simply need to multiply
% out torque constant times our Amp reading for each test to determine the Actual Torque per time of each
% test

torque1_total = actual_current1 .* RW_Torque_Const;
torque1_avg = mean(torque1_total)./1000; % divide by 1000 to get output in [Nm]
torque2_total = actual_current2 .* RW_Torque_Const;
torque2_avg = mean(torque2_total)./1000; % divide by 1000 to get output in [Nm]
torque3_total = actual_current3 .* RW_Torque_Const;
torque3_avg = mean(torque3_total)./1000; % divide by 1000 to get output in [Nm]
torque4_total = actual_current4 .* RW_Torque_Const;
torque4_avg = mean(torque4_total)./1000; % divide by 1000 to get output in [Nm]
torque5_total = actual_current5 .* RW_Torque_Const;
torque5_avg = mean(torque5_total)./1000; % divide by 1000 to get output in [Nm]

% Plot angular velocity versus time and for each case and find slope of the curve


% Set 1
figure();
subplot(5,1,1)
plot(time_MOI1, ang_velocityRW1_RadSec, "r", "LineWidth",1.5)
title("Reaction Wheel MOI Test w.r.t time with Torque = 10 mNm")
xlabel("Time in [s]")
ylabel("Ang. Vel. in [Rad/s]")

% set 2
subplot(5,1,2)
plot(time_MOI2, ang_velocityRW2_RadSec, "r", "LineWidth",1.5)
title("Reaction Wheel MOI Test w.r.t time with Torque = 12 mNm")
xlabel("Time in [s]")
ylabel("Ang. Vel. in [Rad/s]")

% set 3
subplot(5,1,3)
plot(time_MOI3, ang_velocityRW3_RadSec, "r", "LineWidth",1.5)
title("Reaction Wheel MOI Test w.r.t time with Torque = 14 mNm")
xlabel("Time in [s]")
ylabel("Ang. Vel. in [Rad/s]")

% set 4
subplot(5,1,4)
plot(time_MOI4, ang_velocityRW4_RadSec, "r", "LineWidth",1.5)
ylim([0 450])
title("Reaction Wheel MOI Test w.r.t time with Torque = 16 mNm")
xlabel("Time in [s]")
ylabel("Ang. Vel. in [Rad/s]")

% set 5
subplot(5,1,5)
plot(time_MOI5, ang_velocityRW5_RadSec, "r", "LineWidth",1.5)
ylim([0 500])
title("Reaction Wheel MOI Test w.r.t time with Torque = 18 mNm")
xlabel("Time in [s]")
ylabel("Ang. Vel. in [Rad/s]")

% List slopes for each case (using 2 points and (y2-y1)/(x2-x1) )

% 1 for Torque = 10 mNm
Ang_accelRW1 = (266.708-3.68153)/(6.07-1.16);
% TorqueRW1


% 2

% 3

% 4

% 5



%% Part 3.3 figuring out S/C MOI

% load in data

file1 = "Spacecraft MOI Tests/2025_10_07_001_SC_T10t5";
data1 = load(file1);
time1 = ( data1(:,1) - data1(1,1) )./1000; %subtract first time value to read time outputs on x-axis starting from 0 then divide by 1000 to convert from seconds to milliseconds
ang_velocity1_RPM = data1(:,3);
ang_velocity1_RadSec = ang_velocity1_RPM .* ((2*pi)/60); % convert to [rad/s]


file2 = "Spacecraft MOI Tests/2025_10_07_001_SC_T12t5";
data2 = load(file2);
time2 = ( data2(:,1) - data2(1,1) )./1000; %subtract first time value to read time outputs on x-axis starting from 0 then divide by 1000 to convert from seconds to milliseconds
ang_velocity2_RPM = data2(:,3);
ang_velocity2_RadSec = ang_velocity2_RPM .* ((2*pi)/60); % convert to [rad/s]


file3 = "Spacecraft MOI Tests/2025_10_07_001_SC_T14t5";
data3 = load(file3);
time3 = ( data3(:,1) - data3(1,1) )./1000; %subtract first time value to read time outputs on x-axis starting from 0 then divide by 1000 to convert from seconds to milliseconds
ang_velocity3_RPM = data3(:,3);
ang_velocity3_RadSec = ang_velocity3_RPM .* ((2*pi)/60); % convert to [rad/s]

file4 = "Spacecraft MOI Tests/2025_10_07_001_SC_T16t5";
data4 = load(file4);
time4 = ( data4(:,1) - data4(1,1) )./ 1000; %subtract first time value to read time outputs on x-axis starting from 0 then divide by 1000 to convert from seconds to milliseconds
ang_velocity4_RPM = data4(:,3);
ang_velocity4_RadSec = ang_velocity4_RPM .* ((2*pi)/60); % convert to [rad/s]


file5 = "Spacecraft MOI Tests/2025_10_07_001_SC_T18t5";
data5 = load(file5);
time5 = ( data5(:,1) - data5(1,1) )./ 1000; %subtract first time value to read time outputs on x-axis starting from 0 then divide by 1000 to convert from seconds to milliseconds
ang_velocity5_RPM = data5(:,3);
ang_velocity5_RadSec = ang_velocity5_RPM .* ((2*pi)/60); % convert to [rad/s]



% Plot angular velocities

% Set 1
figure();
subplot(5,1,1)
plot(time1, ang_velocity1_RadSec, "r", "LineWidth",1.5)
title("S/C MOI Test w.r.t time with Torque = 10 mNm")
xlabel("Time in [s]")
ylabel("Ang. Vel. in [Rad/s]")

% set 2
subplot(5,1,2)
plot(time2, ang_velocity2_RadSec, "r", "LineWidth",1.5)
title("S/C MOI Test w.r.t time with Torque = 12 mNm")
xlabel("Time in [s]")
ylabel("Ang. Vel. in [Rad/s]")

% set 3
subplot(5,1,3)
plot(time3, ang_velocity3_RadSec, "r", "LineWidth",1.5)
title("S/C MOI Test w.r.t time with Torque = 14 mNm")
xlabel("Time in [s]")
ylabel("Ang. Vel. in [Rad/s]")

% set 4
subplot(5,1,4)
plot(time4, ang_velocity4_RadSec, "r", "LineWidth",1.5)
title("S/C MOI Test w.r.t time with Torque = 16 mNm")
xlabel("Time in [s]")
ylabel("Ang. Vel. in [Rad/s]")

% set 5
subplot(5,1,5)
plot(time5, ang_velocity5_RadSec, "r", "LineWidth",1.5)
title("S/C MOI Test w.r.t time with Torque = 18 mNm")
xlabel("Time in [s]")
ylabel("Ang. Vel. in [Rad/s]")