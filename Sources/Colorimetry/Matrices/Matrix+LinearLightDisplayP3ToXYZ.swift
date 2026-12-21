extension Matrix {
    /// The matrix from linear-light Display P3 to D65 XYZ.
    ///
    /// `lin_P3_to_XYZ` in https://www.w3.org/TR/css-color-4/#color-conversion-code
    static let linearLightDisplayP3ToXYZ = Matrix(
        (608311 / 1_250_200, 189793 / 714400, 198249 / 1_000_160),
        (35783 / 156275, 247089 / 357200, 198249 / 2_500_400),
        (0, 32229 / 714400, 5_220_557 / 5_000_800)
    )
}
