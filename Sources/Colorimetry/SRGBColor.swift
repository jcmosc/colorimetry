/// A color in the sRGB color space, with gamma-encoded components from 0 to 1.
public struct SRGBColor: Hashable, Sendable {
    public var red: Double
    public var green: Double
    public var blue: Double

    /// Creates a color from its components.
    public init(red: Double, green: Double, blue: Double) {
        self.red = red
        self.green = green
        self.blue = blue
    }

    /// The relative luminance, from 0 for black to 1 for white.
    ///
    /// https://www.w3.org/TR/WCAG22/#dfn-relative-luminance
    public var relativeLuminance: Double {
        let (linearLightRed, linearLightGreen, linearLightBlue) = linearLightComponents
        return 0.2126 * linearLightRed + 0.7152 * linearLightGreen + 0.0722 * linearLightBlue
    }
}

extension SRGBColor {
    /// Creates a color from `color`, gamut mapped to sRGB.
    public init(_ color: OKLCHColor) {
        self.init(linearLight: ColorGamut.sRGB.gamutMappedLinearLightComponents(of: color))
    }

    /// Creates a color from `color`, gamut mapped to sRGB.
    public init(_ color: DisplayP3Color) {
        self.init(OKLCHColor(color))
    }

    /// Creates a color from `color`, with each component clipped to the sRGB gamut.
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
