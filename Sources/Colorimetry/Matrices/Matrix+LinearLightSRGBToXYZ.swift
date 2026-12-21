extension Matrix {
    /// The matrix from linear-light sRGB to D65 XYZ.
    ///
    /// `lin_sRGB_to_XYZ` in https://www.w3.org/TR/css-color-4/#color-conversion-code
    static let linearLightSRGBToXYZ = Matrix(
        (506752 / 1_228_815, 87881 / 245763, 12673 / 70218),
        (87098 / 409605, 175762 / 245763, 12673 / 175545),
        (7918 / 409605, 87881 / 737289, 1_001_167 / 1_053_270)
    )
}
