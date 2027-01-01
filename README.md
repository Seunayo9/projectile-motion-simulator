# Projectile Motion Simulator

Author: Seunayo E. Johnson

## What it does

Simulates and compares projectile trajectories launched at one or more angles
from a given initial height, ignoring air resistance. It asks for the initial
speed, launch angles and initial height (pressing Enter accepts the defaults
`20 m/s`, `[30 45 60]` degrees, `0 m`), plots every trajectory on one figure,
prints a results table, and saves the plot as `trajectories.png`.

## Equations used

With initial speed `v0`, launch angle `theta` (degrees), initial height `h0`,
and gravitational acceleration `g = 9.81 m/s^2`:

- Velocity components: `vx = v0*cos(theta)`, `vy = v0*sin(theta)`
- Horizontal position: `x(t) = vx * t`
- Vertical position: `y(t) = h0 + vy * t - (1/2) * g * t^2`
- Time of flight (positive root of `y(t) = 0`):
  `tFlight = (vy + sqrt(vy^2 + 2*g*h0)) / g`
- Horizontal range: `range = vx * tFlight`
- Maximum height: `hMax = h0 + vy^2 / (2*g)`

For `h0 = 0`, the range simplifies to `range = v0^2 * sin(2*theta) / g`, which
is largest at `theta = 45` degrees.

## How to run

1. Put `main.m`, `projectile.m` and `test_projectile.m` in the same folder.
2. In MATLAB, change to that folder and run:

```matlab
main
```

3. Enter the three inputs, or press Enter three times to use the defaults.
   Invalid inputs produce an error message and are asked for again.
4. To run the tests:

```matlab
test_projectile
```

`All tests passed.` confirms that the numerical results match the analytical
formulas and that 45 degrees gives the greatest range from ground level.

## Sample plot

Running `main` with the defaults writes `trajectories.png` in the same folder:

<img width="1541" height="987" alt="image" src="https://github.com/user-attachments/assets/a3ef93e8-bb46-4757-abf2-b7debbd7ffb9" />


## Limitations

- Air resistance, drag, spin (Magnus effect) and wind are ignored.
- Constant gravitational acceleration `g = 9.81 m/s^2` is assumed, so the
  model is only valid for short distances near Earth's surface.
- The projectile is treated as a point mass; the ground is flat at `y = 0`.
- Launch angles are restricted to 0-90 degrees (no downward launches).
