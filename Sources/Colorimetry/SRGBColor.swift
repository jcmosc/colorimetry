/// A color in the sRGB color space.
///
/// The red, green, and blue components are gamma encoded, and range from `0` to `1`.
public struct SRGBColor: Hashable, Sendable {
    /// The amount of red in the color.
    public var red: Double

    /// The amount of green in the color.
    public var green: Double

    /// The amount of blue in the color.
    public var blue: Double

    /// Creates a color from red, green, and blue component values.
    public init(red: Double, green: Double, blue: Double) {
        self.red = red
        self.green = green
        self.blue = blue
    }

    /// The relative luminance of the color, from `0` for black to `1` for white.
    ///
    /// Relative luminance is the luminance of a color relative to the luminance of white. This property calculates it
    /// with the formula in [WCAG 2.2](https://www.w3.org/TR/WCAG22/#dfn-relative-luminance).
    public var relativeLuminance: Double {
        let (linearLightRed, linearLightGreen, linearLightBlue) = linearLightComponents
        return 0.2126 * linearLightRed + 0.7152 * linearLightGreen + 0.0722 * linearLightBlue
    }
}

extension SRGBColor {
    /// Creates an sRGB color from an OkLCh color, mapping it into the sRGB gamut.
    ///
    /// If the color is outside the sRGB gamut, this initializer reduces its chroma to bring it into gamut. To clip the
    /// color's components instead, use ``init(clipping:)``.
    public init(_ color: OKLCHColor) {
        self.init(linearLight: ColorGamut.sRGB.gamutMappedLinearLightComponents(of: color))
    }

    /// Creates an sRGB color from a Display P3 color, mapping it into the sRGB gamut.
    ///
    /// If the color is outside the sRGB gamut, this initializer reduces its chroma to bring it into gamut.
    public init(_ color: DisplayP3Color) {
        self.init(OKLCHColor(color))
    }

    /// Creates an sRGB color from an OkLCh color, clipping each component to the sRGB gamut.
    ///
    /// To preserve the lightness and hue of a color that's outside the gamut more closely, use
    /// ``init(_:)-(OKLCHColor)`` instead.
    public init(clipping color: OKLCHColor) {
        self.init(linearLight: ColorGamut.sRGB.clippedLinearLightComponents(of: color))
    }
}

extension SRGBColor {
    /// Creates a color from linear-light components.
    init(linearLight components: (Double, Double, Double)) {
        self.init(
            red: SRGBTransferFunction.gammaEncoded(components.0),
            green: SRGBTransferFunction.gammaEncoded(components.1),
            blue: SRGBTransferFunction.gammaEncoded(components.2)
        )
    }

    /// The linear-light components.
    var linearLightComponents: (Double, Double, Double) {
        (
            SRGBTransferFunction.linearLight(red),
            SRGBTransferFunction.linearLight(green),
            SRGBTransferFunction.linearLight(blue)
        )
    }
}
