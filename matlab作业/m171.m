clear; clc;
theta = linspace(0, pi, 2000);
r = cos(3*theta);

subplot(2,2,1);
polarplot(theta, r, 'b');

pax = gca;
pax.ThetaZeroLocation = 'top';
pax.ThetaDir = 'clockwise';
title('r = cos3\theta');
