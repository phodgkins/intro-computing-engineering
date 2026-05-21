function [t,psi] = MorletWavelet(f0,sigma)
t = linspace(-3, 3, 301);
psi = cos(2*pi*f0.*t).*exp(1).^((-t.^2)/(2*sigma^2));
plot(t, psi)
