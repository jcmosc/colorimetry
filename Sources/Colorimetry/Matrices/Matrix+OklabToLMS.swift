extension Matrix {
    /// The matrix from Oklab to the cube roots of the LMS cone responses.
    ///
    /// `OKLab_to_LMS` in https://www.w3.org/TR/css-color-4/#color-conversion-code
    static let oklabToLMS = Matrix(
        (1, 0.3963377773761749, 0.2158037573099136),
        (1, -0.1055613458156586, -0.0638541728258133),
        (1, -0.0894841775298119, -1.2914855480194092)
    )
}
