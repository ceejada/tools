function [deltaE] = xyY_deltaE(calibrated, target)

sz = size(calibrated, 1);
Lab1 = zeros(sz, 3);
Lab2 = zeros(sz, 3);
deltaE = zeros(sz, 1);

for i = 1:sz
    % Convert xyYmac to XYZ
    x1 = calibrated(i,1); y1 = calibrated(i,2); Y1 = calibrated(i,3);
    if y1 == 0
        X1 = 0; Z1 = 0;
    else
        X1 = x1 * Y1 / y1;
        Z1 = (1 - x1 - y1) * Y1 / y1;
        XYZ1 = [X1 Y1 Z1];
    end

    % Convert xyYbenq to XYZ
    x2 = target(i,1); y2 = target(i,2); Y2 = target(i,3);
    if y2 == 0
        X2 = 0; Z2 = 0;
    else
        X2 = x2 * Y2 / y2;
        Z2 = (1 - x2 - y2) * Y2 / y2;
        XYZ2 = [X2 Y2 Z2];

    end

    % Convert to Lab
    %white_point = [0.95047, 1.00000, 1.08883];  % D65
    white_point = [0.967, 1.000, 0.825]; % DCI
    ref_white = 48.0;

    XYZ1 = XYZ1 / ref_white;
    XYZ2 = XYZ2 / ref_white;

    XYZ1 = XYZ1 ./ white_point;
    XYZ2 = XYZ2 ./ white_point;

    f = @(t) (t > 0.008856) .* (t.^(1/3)) + ...
             (t <= 0.008856) .* ((903.3 * t + 16) / 116);

    fX1 = f(XYZ1(1));
    fY1 = f(XYZ1(2));
    fZ1 = f(XYZ1(3));
    fX2 = f(XYZ2(1));
    fY2 = f(XYZ2(2));
    fZ2 = f(XYZ2(3));

    L1 = 116 * fY1 - 16;
    a1 = 500 * (fX1 - fY1);
    b1 = 200 * (fY1 - fZ1);

    L2 = 116 * fY2 - 16;
    a2 = 500 * (fX2 - fY2);
    b2 = 200 * (fY2 - fZ2);
        
    Lab1(i,:) = [L1 a1 b1] 
    Lab2(i,:) = [L2 a2 b2]

    deltaE(i) = sqrt( (L1-L2)^2 + (a1-a2)^2 + (b1-b2)^2 );
end

end