# ``Colorimetry``

Represent colors in perceptual and display color spaces, convert between them, and measure their luminance.

## Overview

Colorimetry provides color types for the OkLCh, sRGB, and Display P3 color spaces. Use ``OKLCHColor`` to work with a
color in terms of its perceived lightness, chroma, and hue. Use ``SRGBColor`` and ``DisplayP3Color`` to work with the
gamma-encoded red, green, and blue components that a display shows.

### Convert between color spaces

Create an ``OKLCHColor`` from an ``SRGBColor`` or a ``DisplayP3Color``, or create either RGB color from an
``OKLCHColor``. You can also create an ``SRGBColor`` from a ``DisplayP3Color``. Conversions pass through the CIE XYZ
color space with a D65 white point. Because sRGB and Display P3 share that white point, converting between them
doesn't require chromatic adaptation.

### Map colors into a gamut

A color can fall outside the gamut of the color space you convert it to. For example, Display P3 includes more
saturated colors than sRGB, and OkLCh can describe colors that no display can show. When you convert an out-of-gamut
color, Colorimetry gamut maps it: it reduces the color's chroma at the same lightness and hue until clipping its
components changes it by less than a just noticeable difference (JND), and returns the clipped color. To clip each
component without first reducing chroma, use an initializer like ``SRGBColor/init(clipping:)``.

To check whether a gamut contains a color, use ``ColorGamut/contains(_:)``. To find the most chromatic color that a
gamut can show at a particular lightness and hue, convert a color whose chroma exceeds the gamut. Gamut mapping reduces
its chroma to the edge of the gamut.

Conversions and gamut mapping produce the same results as [CSS Color 4](https://www.w3.org/TR/css-color-4/).

### Measure luminance

Use ``SRGBColor/relativeLuminance`` to get a color's relative luminance as WCAG 2.2 defines it, from 0 for black to 1
for white. WCAG calculates the contrast ratio between two colors from their relative luminance.

## Topics

### Colors

- ``OKLCHColor``
- ``SRGBColor``
- ``DisplayP3Color``

### Gamuts

- ``ColorGamut``
