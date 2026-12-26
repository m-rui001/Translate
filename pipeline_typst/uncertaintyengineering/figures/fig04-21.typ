// =====================================================================
// 图 4.21 —— 模型检验（拒绝/接受模型 M）的伪代码算法流程（01–22 行）
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-21.png（997×800 px）
// 画面：纯文字伪代码，输入/输出两行 + 编号 01–22 的步骤，含缩进层级、
//       第 04 行下方的小字注释（优化实验设置 ω0 下采集数据 z）。
// 全部文字按原图逐行重排，变量用数学斜体；行号与正文分列，缩进对应原图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 997
#set page(width: 14cm, height: 800 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")

// 正文行：行号（可空）+ 起点 x + y + 内容
#let row(num, y, x, body) = {
  if num != "" {
    draw.content(P(8, y), text(size: 10.5pt, fill: c-ink)[#num#":"], anchor: "west")
  }
  draw.content(P(x, y), body, anchor: "west")
}

#canvas({
  draw.rect(P(0, 0), P(997, 800), fill: white, stroke: none)

  // --- 顶部细横线 ---
  draw.line(P(0, 9), P(997, 9), stroke: 0.8pt + c-ink)

  // --- 输入 / 输出 ---
  row("", 27, 16, text(size: 11pt)[输入：模型 $M$、检验水平 $"TOL"$（如 5%）、检验次数 $n_"tests"$、计算复杂度与范围。])
  row("", 59, 16, text(size: 11pt)[输出：是否应拒绝 $M$？是（1）或否（0）。])

  // --- 01–22 行 ---
  row("01", 92, 50, text(size: 10.5pt)[初始化 $i := 1$。])
  row("02", 123, 50, text(size: 10.5pt)[在所有可行传感器位置生成初始数据 $z_"ini"$。])
  row("03", 153, 50, text(size: 10.5pt)[若计算复杂度小且范围限于传感器位置，则])
  row("04", 186, 82, text(size: 10.5pt)[用 $z_"ini"$ 求解 (4.18) 并得到最优 $omega$。])
  // 第 04 行下方的小字注释
  draw.content(
    P(519, 228),
    text(size: 8.5pt)[在优化实验设置 $omega_0$ 下针对输入 $u_j$ 采集数据 $z$。],
    anchor: "center",
  )
  row("05", 260, 50, text(size: 10.5pt)[])
  row("06", 293, 50, text(size: 10.5pt)[否则])
  row("07", 325, 82, text(size: 10.5pt)[用 $z_"ini"$ 由 (4.16) 计算 $p_"ini"$；固定 $p_"ini"$ 求解 (4.19)，得最优 $omega$、$u$。])
  row("08", 357, 82, text(size: 10.5pt)[在最优传感器位置 $omega$、接近最优 $u$ 的输入下采集数据 $z$。])
  row("09", 388, 50, text(size: 10.5pt)[结束条件])
  row("10", 420, 50, text(size: 10.5pt)[检查测量误差是否为高斯分布：否则转至第 05/08 行或退出。])
  row("11", 448, 50, text(size: 10.5pt)[将 $z$ 划分为标定集 $z_"cal"$ 与验证集 $z_"val"$。])
  row("12", 478, 50, text(size: 10.5pt)[用 $z_"cal"$ 计算 $(p_"cal", C_"cal")$；类似地用 $z_"val"$ 得到 $p_"val"$。])
  row("13", 507, 50, text(size: 10.5pt)[确定 $alpha_"min" in (0, 1)$，使 $p_"val"$ 位于 $K(p_"cal", C_"cal", alpha_"min")$ 的边界上。])
  row("14", 536, 50, text(size: 10.5pt)[若 $alpha_"min" >= "TOL" \/ n_"tests"$，则])
  row("15", 562, 88, text(size: 10.5pt)[若 $i < n_"tests"$，则])
  row("16", 593, 122, text(size: 10.5pt)[$i := i + 1$；转至第 11 行。])
  row("17", 624, 88, text(size: 10.5pt)[否则])
  row("18", 655, 122, text(size: 10.5pt)[返回 0。])
  row("19", 685, 88, text(size: 10.5pt)[结束条件])
  row("20", 715, 50, text(size: 10.5pt)[否则若 $alpha_"min" < "TOL" \/ n_"tests"$，则])
  row("21", 747, 88, text(size: 10.5pt)[返回 1。])
  row("22", 777, 50, text(size: 10.5pt)[结束条件])

  // 页面底部细横线
  draw.line(P(0, 789), P(997, 789), stroke: 0.8pt + c-ink)
})
