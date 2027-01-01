%MAIN  Simulate and compare projectile trajectories for several launch angles.
%   Author: Seunayo E. Johnson
%
%   Press Enter at a prompt to accept the default (20 m/s, [30 45 60] degrees,
%   0 m). Invalid answers trigger a clear error message and a new prompt.
%   Plots all trajectories on one figure, prints a results table and saves
%   the figure as trajectories.png.

clear; clc; close all;

g = 9.81; % gravitational acceleration (m/s^2)

% --- Ask for the initial speed (m/s) and re-ask until it is valid ---
while true
    try
        reply = input('Initial speed in m/s (Enter = 20): ');
    catch
        fprintf('Error: speed must be a number greater than 0.\n');
        continue;
    end
    if isempty(reply)
        v0 = 20;
        break;
    end
    if ~isnumeric(reply) || ~isscalar(reply) || ~isfinite(reply) || reply <= 0
        fprintf('Error: speed must be a single number greater than 0.\n');
    else
        v0 = reply;
        break;
    end
end

% --- Ask for one or more launch angles (degrees) ---
while true
    try
        reply = input('Launch angles in degrees, e.g. [30 45 60] (Enter = [30 45 60]): ');
    catch
        fprintf('Error: angles must be numbers between 0 and 90 degrees.\n');
        continue;
    end
    if isempty(reply)
        angles = [30 45 60];
        break;
    end
    if ~isnumeric(reply) || ~isvector(reply) || any(~isfinite(reply)) ...
            || any(reply < 0) || any(reply > 90)
        fprintf('Error: all angles must be numbers between 0 and 90 degrees.\n');
    else
        angles = reply(:).';
        break;
    end
end

% --- Ask for the initial height (m) ---
while true
    try
        reply = input('Initial height in m (Enter = 0): ');
    catch
        fprintf('Error: height must be a number greater than or equal to 0.\n');
        continue;
    end
    if isempty(reply)
        h0 = 0;
        break;
    end
    if ~isnumeric(reply) || ~isscalar(reply) || ~isfinite(reply) || reply < 0
        fprintf('Error: height must be a single number greater than or equal to 0.\n');
    else
        h0 = reply;
        break;
    end
end

% --- Compute each trajectory and plot them all on one figure ---
nAngles = numel(angles);
tFlight = zeros(1, nAngles);
range = zeros(1, nAngles);
hMax = zeros(1, nAngles);

figure('Color', 'w');
hold on;
for k = 1:nAngles
    [x, y, tFlight(k), range(k), hMax(k)] = projectile(v0, angles(k), h0, g);
    plot(x, y, 'LineWidth', 1.5, 'DisplayName', sprintf('%g deg', angles(k)));
end

xlabel('Horizontal distance (m)');
ylabel('Height (m)');
title(sprintf('Projectile Trajectories (v_0 = %g m/s, h_0 = %g m) - Author: Seunayo E. Johnson', v0, h0));
legend('Location', 'best');
grid on;
hold off;

saveas(gcf, 'trajectories.png');

% --- Print a results table ---
fprintf('\nResults (g = %.2f m/s^2, v_0 = %g m/s, h_0 = %g m)\n', g, v0, h0);
fprintf('-------------------------------------------------------------\n');
fprintf('%12s %14s %14s %14s\n', 'Angle (deg)', 'Flight (s)', 'Range (m)', 'Max h (m)');
fprintf('-------------------------------------------------------------\n');
for k = 1:nAngles
    fprintf('%12g %14.3f %14.3f %14.3f\n', angles(k), tFlight(k), range(k), hMax(k));
end
fprintf('-------------------------------------------------------------\n');
fprintf('Plot saved to trajectories.png\n');
