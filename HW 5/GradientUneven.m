function deriv = GradientUneven(y,x)
% calculates the derivative of two vectors with uneven spacing

if length(x) ~= length(y)
    deriv = NaN;
    return
end

final = length(y);

% forward difference equation for first pair of digits
deriv(1) = ((y(2) - y(1)) / (x(2) - x(1)));

% backward difference equation for the last pair of digits
deriv(final) =((y(final) - y(final - 1)) / (x(final) - x(final - 1)));

% central difference equation for the rest of the digits
for i = 2:(length(x) - 1)
 deriv(i) = ((y(i + 1) - y(i - 1)) / ((x(i + 1) - x(i - 1))));
end
end