function [x, y, tFlight, range, hMax] = projectile(v0, thetaDeg, h0, g)
%PROJECTILE  Compute a projectile trajectory ignoring air resistance.
%   Author: Seunayo E. Johnson
%
%   [x, y, tFlight, range, hMax] = projectile(v0, thetaDeg, h0, g)
%   returns the trajectory coordinates x and y sampled at 500 evenly
%   spaced times from launch to impact, together with the analytical
%   time of flight, horizontal range and maximum height.
%
%   Inputs:
%       v0       - initial speed (m/s), must be > 0
%       thetaDeg - launch angle above the horizontal (degrees, 0..90)
%       h0       - initial height above the ground (m), must be >= 0
%       g        - gravitational acceleration (m/s^2); optional, default 9.81
%
%   Example:
%       [x, y, tFlight, range, hMax] = projectile(20, 45, 0);

    % Use standard gravity when g is not supplied.
    if nargin < 4 || isempty(g)
        g = 9.81;
    end

    % Split the initial speed into horizontal and vertical components.
    vx = v0 * cosd(thetaDeg);
    vy = v0 * sind(thetaDeg);

    % Solve h0 + vy*t - (1/2)*g*t^2 = 0 for the positive root (impact time).
    tFlight = (vy + sqrt(vy^2 + 2 * g * h0)) / g;

    % Evaluate x(t) and y(t) for every time step at once (vectorised).
    t = linspace(0, tFlight, 500);
    x = vx * t;
    y = h0 + vy * t - 0.5 * g * t.^2;

    % Horizontal distance at impact and peak height above the ground.
    range = vx * tFlight;
    hMax = h0 + vy^2 / (2 * g);
end
