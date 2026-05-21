function y = LinearInterp(x,xTabulated,yTabulated)
% this function calculates a Linear Interpolation of the value x and the
% tabulated values for x and y based on the value of x

for b = 1:(length(xTabulated))
    if (x < xTabulated(1)) || (x > xTabulated(length(xTabulated)))
        y = -99;
    elseif (xTabulated(b) >= x)
        x0 = xTabulated(b-1);
        x1 = xTabulated(b);
        y0 = yTabulated(b-1);
        y1 = yTabulated(b);
        y = y0 + ((x - x0) * ((y1 - y0) / (x1 - x0)));
        return
    end
end

end
