%TEST_PROJECTILE  Check projectile.m against the analytical formulas.
%   Author: Seunayo E. Johnson
%
%   Run by typing 'test_projectile' in the MATLAB Command Window.
%   Each assertion stops with an error message if a check fails.

clear; clc;

g = 9.81;
tol = 1e-9;

% --- Ground-level launches at several angles ---
v0 = 20;
h0 = 0;
testAngles = [0 30 45 60 90];
for k = 1:numel(testAngles)
    theta = testAngles(k);
    [x, y, tFlight, range, hMax] = projectile(v0, theta, h0, g);

    vx = v0 * cosd(theta);
    vy = v0 * sind(theta);
    expectedT = (vy + sqrt(vy^2 + 2 * g * h0)) / g;
    expectedR = vx * expectedT;
    expectedH = h0 + vy^2 / (2 * g);

    assert(abs(tFlight - expectedT) < tol, 'Time of flight mismatch at %g deg', theta);
    assert(abs(range - expectedR) < tol, 'Range mismatch at %g deg', theta);
    assert(abs(hMax - expectedH) < tol, 'Max height mismatch at %g deg', theta);
    assert(abs(y(1) - h0) < tol, 'Start height mismatch at %g deg', theta);
    assert(abs(y(end)) < tol, 'Impact height mismatch at %g deg', theta);
    assert(abs(x(end) - range) < tol, 'Final x mismatch at %g deg', theta);
    assert(abs(max(y) - hMax) < 1e-3, 'Sampled peak mismatch at %g deg', theta);
end

% --- Launch from an elevated position ---
v0Elev = 15;
h0Elev = 10;
thetaElev = 30;
[xE, yE, tE, rE, hE] = projectile(v0Elev, thetaElev, h0Elev, g);
vxE = v0Elev * cosd(thetaElev);
vyE = v0Elev * sind(thetaElev);
expectedTE = (vyE + sqrt(vyE^2 + 2 * g * h0Elev)) / g;

assert(abs(tE - expectedTE) < tol, 'Elevated time of flight mismatch');
assert(abs(rE - vxE * expectedTE) < tol, 'Elevated range mismatch');
assert(abs(hE - (h0Elev + vyE^2 / (2 * g))) < tol, 'Elevated max height mismatch');
assert(abs(yE(1) - h0Elev) < tol, 'Elevated start height mismatch');
assert(abs(yE(end)) < tol, 'Elevated impact height mismatch');

% --- From ground level, 45 degrees must give the greatest range ---
sweepAngles = 5:5:85;
sweepRanges = zeros(size(sweepAngles));
for k = 1:numel(sweepAngles)
    [~, ~, ~, sweepRanges(k)] = projectile(v0, sweepAngles(k), 0, g);
end
[bestRange, bestIdx] = max(sweepRanges);

assert(sweepAngles(bestIdx) == 45, '45 degrees did not give the greatest range');
assert(abs(bestRange - v0^2 / g) < tol, '45-degree range does not equal v0^2/g');

fprintf('All tests passed.\n');
