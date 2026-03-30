function [Lab] = xyz_to_Lab(xyz,Y)
%xyz_to_Lab
%   Converts xyz chromaticity coordinates to XYZ tristimulus values from
%   inputted brightness. Converts XYZ values to Lab values for perceptual
%   comparison

sz = size(xyz, 1);
Lab = zeros(sz, 3);

for i=1:sz
    x = xyz(i, 1);
    y = xyz(i, 2);
    z = xyz(i, 3);

    Yi = Y(i);
    X = x * Yi / z; 
    Z = z * Yi / y;

    Lab(i, :) = xyz2lab([X Yi Z]);
end


