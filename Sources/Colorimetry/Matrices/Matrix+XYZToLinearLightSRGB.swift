extension Matrix {
    /// The matrix from D65 XYZ to linear-light sRGB.
    ///
    /// `XYZ_to_lin_sRGB` in https://www.w3.org/TR/css-color-4/#color-conversion-code
    static let xyzToLinearLightSRGB = Matrix(
        (12831 / 3959, -329 / 214, -1974 / 3959),
        (-851781 / 878810, 1_648_619 / 878810, 36519 / 878810),
        (705 / 12673, -2585 / 12673, 705 / 667)
    )
}
