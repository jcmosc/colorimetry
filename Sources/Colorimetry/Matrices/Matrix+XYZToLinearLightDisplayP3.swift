extension Matrix {
    /// The matrix from D65 XYZ to linear-light Display P3.
    ///
    /// `XYZ_to_lin_P3` in https://www.w3.org/TR/css-color-4/#color-conversion-code
    static let xyzToLinearLightDisplayP3 = Matrix(
        (446124 / 178915, -333277 / 357830, -72051 / 178915),
        (-14852 / 17905, 63121 / 35810, 423 / 17905),
        (11844 / 330415, -50337 / 660830, 316169 / 330415)
    )
}
