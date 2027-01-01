# `intervalx` – Formatting mathematical intervals and inequalities.

---

![Static Badge](https://img.shields.io/badge/LaTeX_3-blue?style=for-the-badge&logo=LaTeX&logoColor=%23008080&labelColor=%23EDE9E9&color=%23008080)

![Static Badge](https://img.shields.io/badge/Requires-expl3_2024--12--08-purple?style=flat-square) ![Static Badge](https://img.shields.io/badge/Verification_system-l3build-%2300007D?style=flat-square)

---

## Description

When typing an open interval as `$]a,b[$`, a closing bracket is being used in place of an opening fence and vice versa. This leads to the wrong spacing in, say, `$]-a,b[$` or `$A\in]a,b[=B$`. The package attempts to solve this using:

```TeX
\interval{a}{b}            % -> [a,b]
\interval[open]{a}{b}      % -> ]a,b[
\interval[open left]{a}{b} % -> ]a,b]
```
The package also supports fence scaling and ensures that the enclosing fences will end up having the proper closing and opening types.

## Author

This package is maintained by Valentin Dao: vdao.texdev@gmail.com

## License

Released under the [LaTeX Project Public License v1.3c](https://www.latex-project.org/lppl/lppl-1-3c.pdf) or later.

This work has the LPPL maintenance status `maintained`.
