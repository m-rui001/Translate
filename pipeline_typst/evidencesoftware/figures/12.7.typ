// 图 12.7　二元运算符优先级（β 值）相对顺序及标准误（原图为书页局部截图）
// 原图：figures/12.7.png（1905×1193）
// 说明：左侧为原书英文正文与公式（按截图逐行重排），右侧为各运算符 β 值的
// 点估计（红色竖线）与置信区间（青色横线）。
#import "kit_es.typ": *

#let W = 1905
#let H = 1193
#escanvas(W, H, 15cm, (P, u) => {
  // ---------- 左侧英文正文 ----------
  let lines = (
    (22, [基于拟合模型返回的数值：$frac(e^(-2.08), e^(-2.08) + e^(0.26)) arrow.r 0.088，$]),
    (70, [二元加法运算符 #emph[+] 胜过 $==$ 的概率为：0.912。]),
    (120, [例如，主队通常被认为比客队更有优势；]),
    (166, [当开发者不确定时，他们更可能选择第一个出现的选项，]),
    (212, [即一对选项中的前者。模型可以纳入“首位获胜”这一信息，对每个]),
    (258, [项目而言，该效应在本数据中非常小）；详见 #text(fill: rgb("#d000a0"))[Github–developers/jones_prec.R] 中的]),
    (330, [模型可扩展到三个或更多条目按某种偏好准则排序的情形。]),
    (378, [例如，对于三个条目的排序：]),
    (492, [$frac(alpha_i, alpha_i + alpha_j + alpha_k) times frac(alpha_j, alpha_j + alpha_k)$]),
    (538, [Luce 包支持对两个以上条目的排序分析，包括并列]),
    (586, [（具有相同名次的条目），以及某些条目不出现的排序。]),
    (650, [Vogel、Beck、Hornig 和 Diehl#super([196]) 研究了定义的排序，]),
    (696, [涉及 2 个类别、来自 16 个 Java 程序。Java 编码规范（JCC）#super([1795])]),
    (742, [对四类定义的具体顺序作出了规定；平均而言，这些项目中有]),
    (788, [遵循 JCC 排序建议的做法：#emph[类变量（class variable）]、]),
    (834, [#emph[实例变量（或静态初始化器）、构造函数]和#emph[方法]。]),
    (892, [声明还可包含访问控制信息，通过使用关键字：private、]),
    (938, [public 以及无关键字（语言规范中给出的默认行为）。]),
    (984, [源代码中定义的顺序（按标识符可见性控制）可视为一种排序。]),
    (1030, [源文件中的声明可能……]),
  )
  for it in lines {
    draw.content(P(0, it.at(0)), anchor: "west", text(size: 6.7pt, it.at(1)))
  }

  // ---------- 右侧 β 值区间图 ----------
  let ops = (
    ("!/", 1.08, 1.02, 1.18),
    ("*", 1.07, 0.98, 1.16),
    ("^", 0.37, 0.26, 0.48),
    ("+", 0.13, 0.03, 0.23),
    ("-", -0.01, -0.05, 0.0),
    ("&", -0.43, -0.53, -0.33),
    ("<<", -0.63, -0.73, -0.53),
    ("|", -0.72, -0.82, -0.62),
    ("<", -0.83, -0.93, -0.73),
    ("%", -1.45, -1.58, -1.32),
    ("&&", -1.92, -2.02, -1.82),
    ("==", -2.0, -2.1, -1.9),
    ("||", -2.12, -2.22, -2.02),
    ("!=", -2.17, -2.27, -2.07),
  )
  let bx(v) = 1643 + v * 143
  let y0 = 486
  let dy = 45.5
  // 坐标轴
  draw.line(P(1290, 430), P(1290, 1092), stroke: (paint: black, thickness: 1pt))
  draw.line(P(1290, 1092), P(1878, 1092), stroke: (paint: black, thickness: 1pt))
  for (v, lab) in ((-2, "−2"), (-1, "−1"), (0, "0"), (1, "1")) {
    let px = bx(v)
    draw.line(P(px, 1092), P(px, 1084), stroke: (paint: black, thickness: 1pt))
    T(P, px, 1112, lab, size: 7.5, anchor: "north")
  }
  T(P, 1700, 1162, "β", size: 8.5)
  TY(P, 1215, 760, "运算符", size: 8.5)
  for i in range(ops.len()) {
    let (op, est, lo, hi) = ops.at(i)
    let y = y0 + i * dy
    draw.line(P(1290, y), P(1304, y), stroke: (paint: black, thickness: 1pt))
    T(P, 1280, y, op, size: 7.5, anchor: "east")
    draw.line(P(bx(lo), y), P(bx(hi), y), stroke: (paint: cyan, thickness: 1.1pt))
    draw.line(P(bx(est), y - 7), P(bx(est), y + 7), stroke: (paint: rgb("#e00000"), thickness: 1.1pt))
  }
})
