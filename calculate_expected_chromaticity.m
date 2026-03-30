function [xyz, nits, newXYZ] = calculate_expected_chromaticity(RGB_CV)
%calculate_expected_chromaticity 
%   Calculates the expected chromaticity coordinates of test patches at
%   certain code values for different displays. Supports Rec. 709 (709),
%   and DCI-P3 (3) for display input. Also returns expected luminance,
%   based on the displays peak luminance

cs = input('Select AWG - 1, DWG - 2, DCI-P3 - 3, Rec.709 - 4: ');
peak_luminance = input('Input peak luminance: ');

PM = zeros(3);
sz = size(RGB_CV, 1);
xyz = zeros(sz, 3);
nits = zeros(sz, 1);
newXYZ = zeros(sz, 3);

% Assigns phosphor matrix depending on user input colorspace
% Maybe consider updating this so that it calculates the PM from the
% primaries instead? But then you have to input the primaries which could
% be kind of annoying...
if cs == 4
        % Rec. 709 to XYZ matrix
        PM = [0.412390799, 0.357584339, 0.180480788;
              0.212639006, 0.715168679, 0.072192315;
              0.019330819, 0.119194780, 0.950532152];
elseif cs == 3
        % DCI-P3 to XYZ matrix
        PM = [0.445169816, 0.277134409, 0.172282670;
              0.209491678, 0.721595254, 0.068913068;
              0.0, 0.047060560, 0.907355394];
elseif cs == 1
        % Arri Wide Gamut 3 to XYZ matrix
        PM = [0.638008, 0.214704, 0.097744;
              0.291954, 0.823841, -0.115795;
              0.002798, -0.067034, 1.153294];
elseif cs == 2
        % Davinci Wide Gamut to XYZ matrix
        PM = [0.700622392, 0.148774815, 0.10105872;
              0.274118511, 0.873631896, -0.147750407;
              -0.098962913, -0.137895325, 1.325915989];
else    
    disp("Error: display type not yet supported")
end

for i = 1:sz
    % Expects linear RGB values in 3 by x matrix
    RGB_mat = [RGB_CV(i, 1), RGB_CV(i, 2), RGB_CV(i, 3)];
    
    % Finds XYZ Tristimulus values from RGB matrix using phosphor matrix
    % above
    XYZ = PM * RGB_mat(:);
    X = XYZ(1);
    Y = XYZ(2);
    Z = XYZ(3);
    
    x = X / (X + Y + Z);
    y = Y / (X + Y + Z);
    z = Z / (X + Y + Z);
 

    newXYZ(i, :) = [X, Y, Z];
    xyz(i, :) = [x, y, z];
    nits(i) = peak_luminance * Y;
end