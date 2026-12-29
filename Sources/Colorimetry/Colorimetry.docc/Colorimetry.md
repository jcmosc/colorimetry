# ``Colorimetry``

Represent colors in perceptual and display color spaces, convert between them, and measure their difference,
luminance, and contrast.

## Overview

Use Colorimetry to work with colors in the OkLCh, sRGB, and Display P3 color spaces. An ``OKLCHColor`` describes a color
by its perceived lightness, chroma, and hue. An ``SRGBColor`` or a ``DisplayP3Color`` describes a color by its
gamma-encoded red, green, and blue components.

### Convert between color spaces

To convert a color, pass it to an initializer of the type you want. You can create an ``OKLCHColor`` from an
``SRGBColor`` or a ``DisplayP3Color``, and create either of those types from an ``OKLCHColor``. You can also create an
``SRGBColor`` directly from a ``DisplayP3Color``.

Conversions use the CIE XYZ color space with a D65 white point as an intermediate step. Because sRGB and Display P3 also
use the D65 white point, converting between them doesn't require chromatic adaptation.

### Map colors into a gamut

A color can be outside the gamut of the color space you convert it to. For example, Display P3 includes more saturated
colors than sRGB, and OkLCh can describe colors that no display can show. To check whether a gamut contains a color, use
``ColorGamut/contains(_:)``.

When you convert a color that's outside the gamut, Colorimetry maps it into the gamut. Gamut mapping reduces the color's
chroma until the difference between the color and its clipped version is no longer noticeable, and then returns the
clipped version. To clip a color without reducing its chroma first, use an initializer like
``SRGBColor/init(clipping:)``.

You can also use gamut mapping to find the most vivid color that a gamut contains for a particular lightness and hue.
Convert a color with a chroma that's too large for the gamut, and gamut mapping reduces it to the edge of the gamut.

Conversions and gamut mapping produce the same results as [CSS Color 4](https://www.w3.org/TR/css-color-4/).

### Measure color difference

To measure how different two colors look, use ``OKLCHColor/oklabDifference(from:)``. This method returns the distance
between the colors in the Oklab color space, known as ΔE OK. To make sure that an observer can tell two colors apart,
choose colors with a difference of at least ``OKLabColorDifference/justNoticeable``.

### Measure luminance and contrast

Relative luminance is the luminance of a color relative to the luminance of white. It ranges from `0` for black to `1`
for white. To get this value, use ``SRGBColor/relativeLuminance``. The Web Content Accessibility Guidelines (WCAG) use
the relative luminance of two colors to calculate the contrast ratio between them.

To calculate the contrast ratio, use ``SRGBColor/wcagContrastRatio(with:)``. The ratio ranges from `1`, for two colors
with the same luminance, to `21`, for black and white. Compare it with ``WCAGContrastRatio/accessibilityText`` or
``WCAGContrastRatio/accessibilityNonText`` to determine whether the colors meet the requirements of WCAG 2.2 at level
AA.

## Topics

### Colors

- ``OKLCHColor``
- ``SRGBColor``
- ``DisplayP3Color``

### Gamuts

- ``ColorGamut``

### Measurements

- ``OKLabColorDifference``
- ``WCAGContrastRatio``
