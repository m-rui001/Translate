// 书中三个表格的中文重排（保留原表全部行列与数值）
#import "template.typ": *

// ---------- 表 2.1：宇宙核合成的基本事实 ----------
#let tab21() = {
  tabcap("2.1", [宇宙核合成的基本事实（参见 Burbidge 等（1957）、Fowler 等（1983））])
  set text(size: 7.5pt)
  set par(first-line-indent: 0em, justify: false, leading: 0.54em, spacing: 0.45em)
  table(
    columns: (2.55cm, 1.95cm, 3.05cm, 5.35cm, 2.55cm),
    inset: 3pt,
    align: (left + top, left + top, left + top, left + top, left + top),
    stroke: 0.4pt + luma(120),
    table.header(
      [*过程*], [*核合成阶段*], [*温度 / 密度 / 时标*], [*核合成过程的主要产物*], [*核合成场所*],
    ),
    [宇宙学核合成始于“大爆炸”后三分钟], [—],
    [$T approx 10^9 "K"$ \ $rho approx 1 "g cm"^(-3)$],
    [$""^1 H$, $""^2 H$, $""^3 "He"$, $""^7 "Li"$, $""^4 "He"$],
    [宇宙学“大爆炸”],
    [恒星核合成（流体静力阶段）：大爆炸后约 $10^9$ 年开始；带电粒子反应与中子俘获反应], [1. H 燃烧],
    [$T >= 10^7 "K"$ \ $rho approx 10^2 "g cm"^(-3)$ \ $t approx 10^10$ 年],
    [低质量恒星中的质子-质子链：$""^1 H -> ""^4 "He"$；高质量恒星中的 CNO 循环：$""^1 H -> ""^4 "He"$，$""^12 C, ""^16 O -> ""^14 N$],
    [恒星物理“主序星”],
    [ ], [2. He 燃烧、s 过程],
    [$T >= 10^8 "K"$ \ $rho approx 10^3 "g cm"^(-3)$ \ $t approx 10^7$ 年],
    [通过 $(alpha, gamma)$ 反应生成 $""^12 C, ""^16 O$；$""^14 N -> ""^18 O, ""^21 "Ne", ""^22 "Ne"$；$""^3 (""^4 "He") -> ""^12 C$ 跨越质量数 5 与 8 的不稳定间隙；通过 $""^21 "Ne", ""^22 "Ne"$ 上的 $(alpha, n)$ 反应产生中子],
    [“红巨星”],
    [ ], [3. C 燃烧],
    [$T >= 6 times 10^8 "K"$ \ $rho approx 10^5 "g cm"^(-3)$ \ $t approx 10^5$ 年],
    [$""^12 C + ""^12 C -> alpha + ""^20 "Ne", p + ""^23 "Na", n + ""^24 "Mg"$；$16 <= A <= 28$],
    [“洋葱皮星”，“超新星前阶段”],
    [ ],     [4. Ne 燃烧（瞬态阶段）],
    [$T >= 10^9 "K"$ \ $rho approx 10^6 "g cm"^(-3)$],
    [$""^20 "Ne" (gamma, alpha) ""^16 O$，$""^20 "Ne" (alpha, gamma) ""^24 "Mg"$，$""^24 "Mg" (alpha, gamma) ""^28 "Si"$],
    [ ],
    [ ], [5. O 燃烧],
    [$T >= 1.5 times 10^9 "K"$ \ $rho approx 10^7 "g cm"^(-3)$ \ $t approx 10^5$ 年],
    [$""^16 O + ""^16 O -> "Si", S, "Ar", "Ca", dots$；$16 <= A <= 28$],
    [ ],
    [ ], [6. Si 燃烧],
    [$T >= (3...4) times 10^9 "K"$ \ $rho approx 10^8 "g cm"^(-3)$ \ $t approx 1 "s"$],
    [$"Si" -> alpha, p, n ->$ 铁峰元素；$28 <= A <= 60$；逆 $(alpha, gamma)$ 反应：$""^28 "Si" (gamma, alpha) ""^24 "Mg" (gamma, alpha) ""^20 "Ne" (gamma, alpha) ""^16 O$；$""^16 O (gamma, alpha) ""^12 C (gamma, 3 alpha)$],
    [ ],
    [恒星核合成（爆发阶段）：恒星坍缩为中子星或黑洞期间], [7. s 过程],
    [$T >= 5 times 10^8 "K"$ \ $rho approx 10^2 "g cm"^(-3)$ \ $t approx 10^3...10^7$ 年],
    [长时标；$phi_n approx 10^5 "cm"^(-3)$；种子核上的 $(n, gamma)$ 反应；$A >= 60$],
    [“超新星”],
    [ ], [8. r 过程],
    [$T >= 10^10 "K"$ \ $rho approx 10^9 "g cm"^(-3)$ \ $t approx 10...100 "sec"$],
    [短时标；$phi_n approx 10^20 "cm"^(-3)$；种子核上的 $(n, gamma)$ 反应；$A >= 60$],
    [ ],
    [ ], [9. p 过程],
    [$T >= 2 times 10^9 "K"$ \ $rho approx 10^8 "g cm"^(-3)$ \ $t approx 10...100 "sec"$],
    [通过 $(gamma, n)$ 反应生成富质子重核],
    [ ],
    [宇宙线核合成（散裂）], [10. l 过程], [—],
    [$""^6 "Li", ""^9 "Be", ""^(10) B, ""^(11) B$；宇宙线中的 $alpha$ 与 $p$ 对 C、N、O 的散裂产生轻元素],
    [宇宙线物理],
  )
}

// ---------- 表 3.1：质子-质子链的基本事实 ----------
#let tab31() = {
  tabcap("3.1", [质子-质子链的基本事实（改编自 Kavanagh（1982）、Bahcall 等（1982）与 Haxton（1984））])
  set text(size: 7.4pt)
  set par(first-line-indent: 0em, justify: false, leading: 0.55em, spacing: 0.45em)
  table(
    columns: (5.35cm, 2.25cm, 1.55cm, 2.85cm, 1.75cm, 1.45cm, 1.75cm),
    inset: 3.5pt,
    align: (left + top, left + top, left + top, left + top, left + top, left + top, left + top),
    stroke: 0.4pt + luma(120),
    table.header(
      [*(i)* 反应（反应能不含正电子湮灭能，也不含中微子能量）],
      [*(ii)* 终止方式与局部包含的热量],
      [*(iii)* 分支百分比],
      [*(iv)* $S_(11)(0)$ [keV b]],
      [*(v)* $tau_D (0)$ [年]],
      [*(vi)* $E_("cut-max")$ [keV]],
      [*(vii)* $E_(nu, max)$ [MeV]],
    ),
    [(0) $""^1 H + e^- + ""^1 H -> ""^2 H + nu_e$], [PPI], [0.25%], [ ], [ ], [ ], [1.44（单能）],
    [(1) $""^1 H + ""^1 H -> ""^2 H + e^+ + nu_e + 1.19 "MeV"$], [ ], [99.75%], [$S_(11)(0) = 3.88 times 10^(-22)$], [$5.8 times 10^9$], [ ], [0.42],
    [(2) $""^2 H + ""^1 H -> ""^3 "He" + gamma + 5.49 "MeV"$], [$Q_("PPI") = 26.2 "MeV"$], [ ], [$S_(12)(0) 2.5 times 10^(-4)$], [$3.2 times 10^(-15)$], [15], [ ],
    [(3) $""^3 "He" + ""^3 "He" -> ""^4 "He" + 2 ""^1 H + 12.85 "MeV"$], [ ], [40%], [$S_(33)(0) 4.7 times 10^3$], [$1.5 times 10^5$], [33], [ ],
    [(4) $""^3 "He" + ""^4 "He" -> ""^7 "Be" + gamma + 1.54 "MeV"$], [ ], [31%], [$S_(34)(0) 0.52$], [$6.5 times 10^7$], [107], [ ],
    [(5) $""^7 "Be" + e^- -> ""^7 "Li" + nu_e + gamma + 0.05 "MeV"$], [PPII], [99.7%], [ ], [0.2], [ ], [0.86（90%，单能）],
    [(6) $""^7 "Li" + ""^1 H -> ""^4 "He" + ""^4 "He" + 17.34 "MeV"$], [$Q_("PPII") = 25.7 "MeV"$], [ ], [ ], [$2 times 10^(-4)$], [ ], [0.38（10%）],
    [(7) $""^7 "Be" + ""^1 H -> ""^8 B + gamma + 0.14 "MeV"$], [PPIII], [0.3%], [$S_(17)(0) = 2.9 times 10^(-2)$], [71], [117], [ ],
    [(8) $""^8 B -> ""^8 "Be" + e^+ + nu_e + 7.7 "MeV"$], [$Q_("PPIII") = 19.1 "MeV"$], [ ], [ ], [$3 times 10^(-8)$], [ ], [14.06],
    [(9) $""^8 "Be" -> ""^4 "He" + ""^4 "He" + 3.0 "MeV"$], [ ], [ ], [ ], [$10^(-19)$], [ ], [ ],
  )
}

// ---------- 表 3.2：太阳模型的基本参数 ----------
#let tab32() = {
  tabcap("3.2", [太阳模型的基本参数（采用 Bahcall 等（1982））])
  set text(size: 8.2pt)
  set par(first-line-indent: 0em, justify: false, leading: 0.58em, spacing: 0.4em)
  table(
    columns: (7.4cm, 2.4cm, 5.4cm),
    inset: 4pt,
    align: (left + top, left + top, left + top),
    stroke: 0.4pt + luma(120),
    table.header([*太阳参数*（\*）], [ ], [*数值*]),
    [光度], [$L_("⊙")$], [$3.86 times 10^33 "erg s"^(-1)$],
    [质量], [$M_("⊙")$], [$1.99 times 10^33 "g"$],
    [半径], [$R_("⊙")$], [$6.96 times 10^10 "cm"$],
    [中心氢质量丰度], [$X_c$], [$0.355$],
    [中心氦质量丰度], [$Y_c$], [$0.6222$],
    [中心重元素质量丰度], [$Z_c$], [$0.0228$],
    [太阳中心条件的平均分子量], [$mu_c$], [$0.8417$],
    table.cell(colspan: 3)[_标准太阳模型参数_（\*）],
    [中心密度], [$rho_(c,"⊙")$], [$156 "g cm"^(-3)$],
    [中心压强], [$P_(c,"⊙")$], [$2.39 times 10^(17) "dyn cm"^(-2)$],
    [中心温度], [$T_(c,"⊙")$], [$15.5 times 10^6 "K"$],
    table.cell(colspan: 3)[_解析太阳模型参数_],
    [中心密度], [$rho_(c,"⊙")$], [$3.52 "g cm"^(-3)$],
    [中心压强], [$P_(c,"⊙")$], [$1.31 times 10^(17) "dyn cm"^(-2)$],
    [中心温度], [$T_(c,"⊙")$], [$9.7 times 10^6 "K"$],
  )
  v(0.2em)
  text(size: 7.6pt, fill: luma(70))[（\*） 参数取自 Bahcall 等（1982）。]
}
