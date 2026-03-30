import numpy as np
import cv2
import matplotlib.pyplot as plt
from scipy.interpolate import interp1d

# Custom OETF
# build a map that translates code values to luminance for a given camera system using reference spectroradiometer

code_values = np.array([1, 3, 5, 10, 16, 26, 40, 57, 85, 102, 123, 138, 154])
measurements = np.array([0.25, 0.89, 2.1, 3.4, 6, 8, 16.5, 18, 32, 41, 55, 62, 72])
interp_function = interp1d(
    code_values,
    measurements,
    kind='cubic',
    fill_value="extrapolate"
)

code_value = 
return float(interp_function(code_value))


# delta E --> add some gain to the paint to match luminance? 
# proportional EOTFs!