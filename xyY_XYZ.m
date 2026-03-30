function [XYZ] = xyY_XYZ(xyY)
    % xyY: 1x3 vector [x, y, Y]
    x = xyY(1);
    y = xyY(2);
    Y_val = xyY(3);

    X = (x * Y_val) / y;
    Y = Y_val;
    Z = ((1 - x - y) * Y_val) / y;

    XYZ = [X, Y, Z];
end