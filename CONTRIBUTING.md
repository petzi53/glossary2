# Contributing to glossary2

Thank you for your interest in contributing to glossary2! This is a
community-maintained fork of Lisa DeBruine’s excellent
[glossary](https://github.com/debruine/glossary) package. We welcome
contributions in the form of bug reports, feature requests, and pull
requests.

## About This Fork

glossary2 is a maintained fork addressing critical bugs and enhancements
to the original glossary package. While we maintain this independently,
we remain open to collaboration with the original author and upstream
improvements.

## How to Contribute

### Reporting Bugs

If you encounter a bug, please open an
[issue](https://github.com/petzi53/glossary2/issues) with:

1.  **A clear description** of the problem
2.  **Steps to reproduce** the issue (ideally with a minimal
    reproducible example)
3.  **Expected vs. actual behavior**
4.  **Your environment** (R version, OS, package version)

### Suggesting Enhancements

We’re open to feature requests and improvements. When suggesting an
enhancement:

1.  **Describe the use case** — what problem does this solve?
2.  **Provide examples** of how you’d use the feature
3.  **Keep it focused** — one feature per issue

### Submitting Pull Requests

We welcome pull requests! Here’s how to get started:

1.  **Fork the repository** and create a new branch for your feature/fix

    ``` bash
    git checkout -b feature/your-feature-name
    ```

2.  **Make your changes** and ensure they follow the existing code
    style:

    - Use the `r-package-development` and `peter-global` skills for R
      coding conventions
    - Keep code clean, well-commented, and documented
    - Update roxygen comments (`#'`) for changed functions

3.  **Add or update tests**:

    ``` r

    devtools::test()  # Run test suite
    devtools::check() # Check package for issues
    ```

4.  **Update documentation**:

    ``` r

    devtools::document()  # Re-generate roxygen docs
    ```

5.  **Keep pull requests focused**:

    - One feature/bugfix per PR
    - Reference related issues with `#issue_number` in your PR
      description
    - Large refactors should be discussed in an issue first

6.  **Commit with clear messages**:

    - Use conventional commits where possible: `fix:`, `feat:`, `docs:`,
      `test:`, etc.
    - Example: `fix: exact case-insensitive term matching`

## Code of Conduct

This project is committed to providing a welcoming and inclusive
environment. Be respectful and kind to all contributors.

## Maintenance Notes

- **Response times:** This is maintained on a best-effort basis. I may
  not respond immediately, but I will do my best to review PRs and
  issues as time permits.
- **Scope:** Keep changes focused on glossary functionality. Major
  refactors or architectural changes should be discussed first.
- **Attribution:** If you’re fixing or improving code from the original
  package by Lisa DeBruine, please acknowledge that in your commit
  message.

## Questions?

Feel free to open an issue with questions or suggestions. You can also
check the
[FORK_NOTES.md](https://www.peter-baumgartner.net/glossary2/FORK_NOTES.md)
for details on differences from upstream.

------------------------------------------------------------------------

**Thanks for contributing to glossary2!**
