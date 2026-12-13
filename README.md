# Affine Transformations on Images

University group project (Linear Algebra, Analytic and Differential Geometry), MATLAB.
My part: the practical implementation.

## What it does
Applies translation, rotation, scaling, shearing and reflection to an image using 3x3
matrices in homogeneous coordinates.

## Files
- `transformari_matrici.m`: matrix version. Uses inverse mapping with bilinear interpolation
  and shows how transformations compose (translation x rotation x scaling).
- `transformari_afine.m`: animated version of every transformation, step by step.
- `imagine.jpg`: test image.

## How to run
Put the scripts and `imagine.jpg` in the same folder and run either script in MATLAB.
Press any key in the command window to move to the next animation.

## Results
![Rotation](images/rotatie.png)
![Composition](images/compunere.png)

## Notes
Order matters: affine transformations do not commute, so `T * R * S` is not the same as `S * R * T`.
