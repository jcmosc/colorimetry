#if canImport(Darwin)
import Darwin
#elseif canImport(Glibc)
import Glibc
#elseif canImport(Musl)
import Musl
#endif

/// The sRGB transfer function, which Display P3 shares.
///
/// `lin_sRGB` and `gam_sRGB` in https://www.w3.org/TR/css-color-4/#color-conversion-code. Negative components
/// reflect the function about the origin.
enum SRGBTransferFunction {
    /// The gamma-encoded form of a linear-light component.
    static func gammaEncoded(_ linearLight: Double) -> Double {
        let magnitude = abs(linearLight)
        guard magnitude > 0.0031308 else {
            return 12.92 * linearLight
        }
        return (1.055 * pow(magnitude, 1 / 2.4) - 0.055) * (linearLight < 0 ? -1 : 1)
    }

    /// The linear-light form of a gamma-encoded component.
    static func linearLight(_ gammaEncoded: Double) -> Double {
        let magnitude = abs(gammaEncoded)
        guard magnitude > 0.04045 else {
            return gammaEncoded / 12.92
        }
        return pow((magnitude + 0.055) / 1.055, 2.4) * (gammaEncoded < 0 ? -1 : 1)
    }
}
