#import "../style.typ": *
// ============================================================
//  参考文献
// ============================================================

#heading(level: 1, numbering: none, outlined: true, bookmarked: true)[参考文献]

#block(above: 0.8em, below: 0.6em, {
  set par(first-line-indent: 0pt, leading: 0.74em, spacing: 0.55em)
  set text(size: 9.3pt)
  let refs = (
    [U. M. Ascher and L. R. Petzold. *Computer Methods for Ordinary Differential Equations and Differential-Algebraic Equations*. SIAM, 1998.],
    [C. F. Curtiss and J. O. Hirschfelder. Integration of stiff equations. *Proc. Nat. Acad. Sci.*, 38:235–243, 1952.],
    [Peter Deuflhard and Folkmar Bornemann. *Scientific Computing With Ordinary Differential Equations*, volume 42. Springer, 2012.],
    [J. R. Dormand and P. J. Prince. A family of embedded Runge-Kutta formulae. *J. Comput. Appl. Math.*, 6:19–26, 1980.],
    [E. Fehlberg. Klassische Runge-Kutta-Formeln vierter und niedrigerer Ordnung mit Schrittweiten-Kontrolle und ihre Anwendung auf Wärmeleitungsprobleme. *Computing*, 6(1):61–71, 1970.],
    [Priscilla E. Greenwood and Luis F. Gordillo. Stochastic epidemic modeling. In Gerardo Chowell, James M. Hyman, Luís M. A. Bettencourt, and Carlos Castillo-Chavez, editors, *Mathematical and Statistical Estimation Approaches in Epidemiology*, pages 31–52. Springer, 2009.],
    [Kjell Gustafsson. Using control theory to improve stepsize selection in numerical integration of ODE. *IFAC Proceedings Volumes*, 23(8):405–410, 1990.],
    [E. Hairer, S. P. Nørsett, and G. Wanner. *Solving Ordinary Differential Equations I, Nonstiff Problems*. Springer, 1991.],
    [E. Hairer and G. Wanner. *Solving Ordinary Differential Equations II, Stiff and Differential Algebraic Problems*. Springer, 1991.],
    [A. L. Hodgkin and A. F. Huxley. A quantitative description of membrane current and its application to conduction and excitation in nerve. *J Physiol*, 117:500–544, 1952.],
    [J. Keener and J. Sneyd. *Mathematical Physiology*. Springer, 2009.],
    [W. O. Kermack and A. G. McKendrick. Contributions to the mathematical theory of epidemics-I. 1927. *Bulletin of Mathematical Biology*, 53(1-2), 1991.],
    [Anne Kværnø. Singly diagonally implicit Runge-Kutta methods with an explicit first stage. *BIT Numerical Mathematics*, 44:489–502, 2004.],
    [Hans Petter Langtangen. *A Primer on Scientific Programming With Python*, volume 6. Springer, 2012.],
    [S. Rush and H. Larsen. A practical algorithm for solving dynamic membrane equations. *IEEE Transactions on Biomedical Engineering*, 25(4):389–392, 1978.],
    [Joakim Sundnes. *Introduction to Scientific Programming With Python*. Springer, 2020.],
  )
  grid(
    columns: (2.3em, 1fr),
    column-gutter: 0.45em,
    row-gutter: 0.55em,
    ..refs.enumerate().map(pair => {
      let (i, r) = pair
      (
        align(left + top, [#("[" + str(i + 1) + "]")]),
        align(left + top, r),
      )
    }).flatten(),
  )
})
