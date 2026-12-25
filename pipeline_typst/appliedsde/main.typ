#show "…": it => text(font: "Noto Serif SC", it)
// ============================================================
//  《应用随机微分方程》中文译本 —— 主文件
//  Simo Särkkä, Arno Solin, Applied Stochastic Differential Equations
//  Cambridge University Press, IMS Textbooks, 2019
//  Typst 0.15.1
// ============================================================
#import "template.typ": *
#import "figures.typ": *

#show: book

// ---------------- 封面 / 扉页 / 版权 / 目录 ----------------
#cover-page()
#title-page()
#copyright-page()
#toc-page()

// ---------------- 正文 ----------------
#pagebreak()
#set page(numbering: "1", number-align: center)
#counter(page).update(1)

#include "front.typ"
#include "chapters/01_intro.typ"
#include "chapters/02_ode.typ"
#include "chapters/03_pragmatic.typ"
#include "chapters/04_ito.typ"
#include "chapters/05_distributions.typ"
#include "chapters/06_linear_stats.typ"
#include "chapters/07_theorems.typ"
#include "chapters/08_simulation.typ"
#include "chapters/09_nonlinear.typ"
#include "chapters/10_filtering.typ"
#include "chapters/11_parameter_estimation.typ"
#include "chapters/12_ml.typ"
#include "chapters/13_epilogue.typ"
#include "chapters/refs.typ"
#include "chapters/symbols.typ"
#include "chapters/examples.typ"
#include "chapters/algorithms.typ"
#include "chapters/index.typ"
