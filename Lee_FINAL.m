clear; close; clc;

%% Main script
% This is the implementation of each function
% Set up variables for each function
V = [50 100];
file = "grades.csv";
v0 = 50;
theta = pi/4;
g = 9.81;
t = 0:0.1:5;

% Call each function
func1(V);
func2(file);
[x, y, Mtransformed] = func3(v0, theta, g, t);


% Display Mtransformed at t = 5 seconds
disp('Mtransformed(x, y): ')
disp(Mtransformed(:, end))

%% Function 1
% This function takes in a vector and calculates the range with a plot
% showing the range vs angle
function func1(v)
% Set up counter and gravity variables, and the theta containing angles
counter = 1;
g = 9.81;
theta = linspace(0, pi/2, 100);

% For loop to iterate through all angles in between 0 and pi/2
for i = theta
    % Create and build on vectors of the range for each angle and each
    % velocity
    R1(counter) = ((v(1)^2)/g) * sin(2*i);
    R2(counter) = ((v(2)^2)/g) * sin(2*i);
    counter = counter + 1;
end
% Plot the range vectors against the angle vector
plot(theta, R1, "b");
hold on
plot(theta, R2, "r--");
grid on;
% Making legend
l1 = ["v1 = " + num2str(v(1)) + " m/s"];
l2 = ["v2 = " + num2str(v(2)) + " m/s"];
legend(l1, l2);
% Making titles
title("Cannon Range");
xlabel("Cannon Angle [radians]");
ylabel("Range [meters]");
hold off
end

%% Function 2
% This function takes in a file of grades and calculates their weighted
% average. Also displays students below a 70.
function func2(filename)
% Read in data to table for names
data = readtable(filename);
names = data(:, 1);

% Read into matrix for numbers
data2 = readmatrix(filename);

% Seperate into columns based on data type
hwAvg = data2(:, 2);
quizAvg = data2(:, 3);
examAvg = data2(:, 4);

% Converting table of names to array for display purposes
nameArr = table2array(names);
disp('Names of students below 70% :')

% For loop to calculate each students weighted grade
for i = 1:3
    grade(i) = (0.3 * hwAvg(i)) + (0.2 * quizAvg(i)) + (0.5 * examAvg(i));
    % Check if below 70 and display name if they are
    if grade(i) < 70
        disp(nameArr(i));
    end
end
end

%% Function 3
% This function take sin a state vector and returns 2 position vectors and
% a transformed matrix
function [x, y, Mtransformed] = func3(v0, theta, g, t)
% Create position vectors with time
    x = (v0 * cos(theta)) .* t;
    y = (v0 * sin(theta) .* t) - (0.5 * g .* t.^2);
    % Create M and XY and multiply them
    XY = [x;y];
    M = [2 0; 0 1];
    Mtransformed = M * XY;

    % Generate plot of the transformed data
    figure(2) % Using figure to show both plots 
    plot(t, Mtransformed(1, :), "go");
    hold on
    plot(t, Mtransformed(2, :), "msquare");
    % Add legend and titles
    title("Modified Trajectory")
    xlabel("time [s]")
    ylabel("position [m]")
    legend("x(modified)", "y(modified)")
    hold off

end