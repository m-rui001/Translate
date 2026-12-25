// =====================================================================
// 表 9.1 —— 三阶弹性常数与各文献符号的对照（Toupin–Bernstein 等）
// 原图：figures/tab_9.1.png（1095×286 px）
//   列：Toupin and Bernstein (1961)、Murnaghan (1951)、Bland (1969)、
//       Eringen and Suhubi (1974)、Standard c_IJK（两列）
// 纯 Typst 表格排版（无位图）。
// =====================================================================
#set page(width: 17cm, height: 4.4cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "en")

#table(
  columns: (2.7cm, 2.2cm, 2.1cm, 3.0cm, 3.4cm, 3.4cm),
  stroke: none,
  align: (left + bottom, left + bottom, left + bottom, left + bottom, left + bottom, left + bottom),
  inset: (x: 4pt, y: 4pt),
  table.header(
    [Toupin and Bernstein #text(fill: blue)[(1961)]], [Murnaghan #text(fill: blue)[(1951)]], [Bland #text(fill: blue)[(1969)]],
    [Eringen and Suhubi #text(fill: blue)[(1974)]], [Standard, $c_(I J K)$], [],
  ),
  table.hline(stroke: 1pt),
  [$nu_1 = 2 cal(C)$], [$l = cal(B) + cal(C)$], [$alpha = 1/3 cal(C)$], [$l_E = 1/3 cal(A) + cal(B) + 1/3 cal(C)$], [$c_(123) = 2 cal(C)$], [$c_(111) = 2 cal(A) + 6 cal(B) + 2 cal(C)$],
  table.hline(stroke: 0.5pt),
  [$nu_2 = cal(B)$], [$m = 1/2 cal(A) + cal(B)$], [$beta = cal(B)$], [$m_E = -cal(A) - 2 cal(B)$], [$c_(144) = cal(B)$], [$c_(112) = 2 cal(B) + 2 cal(C)$],
  table.hline(stroke: 0.5pt),
  [$nu_3 = 1/4 cal(A)$], [$n = cal(A)$], [$gamma = 1/3 cal(A)$], [$n_E = cal(A)$], [$c_(456) = 1/4 cal(A)$], [$c_(166) = 1/2 cal(A) + cal(B)$],
  table.hline(stroke: 1pt),
)
