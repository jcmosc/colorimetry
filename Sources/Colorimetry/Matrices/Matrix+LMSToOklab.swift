extension Matrix {
    /// The matrix from the cube roots of the LMS cone responses to Oklab.
    ///
    /// `LMStoOKLab` in https://www.w3.org/TR/css-color-4/#color-conversion-code
    static let lmsToOklab = Matrix(
        (0.2104542683093140, 0.7936177747023054, -0.0040720430116193),
        (1.9779985324311684, -2.4285922420485799, 0.4505937096174110),
        (0.0259040424655478, 0.7827717124575296, -0.8086757549230774)
    )
}
