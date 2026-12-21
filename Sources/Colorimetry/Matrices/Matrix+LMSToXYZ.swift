extension Matrix {
    /// The matrix from the LMS cone responses to D65 XYZ.
    ///
    /// `LMStoXYZ` in https://www.w3.org/TR/css-color-4/#color-conversion-code
    static let lmsToXYZ = Matrix(
        (1.2268798758459243, -0.5578149944602171, 0.2813910456659647),
        (-0.0405757452148008, 1.1122868032803170, -0.0717110580655164),
        (-0.0763729366746601, -0.4214933324022432, 1.5869240198367816)
    )
}
