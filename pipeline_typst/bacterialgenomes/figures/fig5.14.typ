// =====================================================================
// 图 5.14 —— 快速生长与慢速生长细菌中的基因组织
// 原图：pipeline_typst/bacterialgenomes/figures/fig5.14.png（1280×720）
// (A) 染色体四区示意（O 复制起点区、L/R 左右复制臂、T 终止区）；
// (B) ori 近端的 COG J 类翻译基因富集（-log10 p 值）；
// (C) ori 近端水平获得基因的耗竭；
// (D) 校正亲缘关系后基因顺序保守性 rho_GOC 与生长速率 R_l 的关系。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1280
#set page(width: W * 1cm, height: 720 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.2pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

// 箱线图 helper：x 中心，数值由 ymap 映射
#let boxplot(x, mn, q1, md, q3, mx, ymap, w: 34) = {
  draw.line(P(x, ymap(mn)), P(x, ymap(q1)), stroke: 1pt)
  draw.line(P(x, ymap(q3)), P(x, ymap(mx)), stroke: 1pt)
  draw.line(P(x - w / 2, ymap(mn)), P(x + w / 2, ymap(mn)), stroke: 1pt)
  draw.line(P(x - w / 2, ymap(mx)), P(x + w / 2, ymap(mx)), stroke: 1pt)
  draw.rect(P(x - w / 2, ymap(q3)), P(x + w / 2, ymap(q1)), fill: white, stroke: 1pt)
  draw.line(P(x - w / 2, ymap(md)), P(x + w / 2, ymap(md)), stroke: 1.6pt)
}

// 抖动点
#let jitter(x, y, n, ymap, spread: 14) = {
  for k in range(n) {
    let frac = calc.rem(k * 37 + 11, 100) / 100
    let dx = calc.rem(k * 53 + 7, spread * 2) - spread
    draw.circle(P(x + dx, ymap(y * (0.55 + 0.45 * frac))), radius: 1.6pt, fill: black, stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1280, 720), fill: white, stroke: none)

  // ================= (A) 染色体四区示意 =================
  draw.content(P(476, 32), text(size: 10.8pt)[A], anchor: "north-west")
  let cx = 585
  let cy = 205
  let r = 102
  let arc-seg(start-deg, end-deg, col, thick) = {
    let pt(deg) = (cx + r * calc.cos(deg * 1deg), cy - r * calc.sin(deg * 1deg))
    let n = int(calc.abs(end-deg - start-deg)) + 1
    for i in range(0, n) {
      let a1 = start-deg + (end-deg - start-deg) * i / n
      let a2 = start-deg + (end-deg - start-deg) * (i + 1) / n
      draw.line(P(..pt(a1)), P(..pt(a2)), stroke: (paint: col, thickness: thick))
    }
  }
  // 四段颜色环：顶部红（O，含 ori）、左深灰（L）、右绿（R）、底部蓝（T）
  arc-seg(52, 128, rgb("#d62728"), 4.5pt)
  arc-seg(152, 228, rgb("#333333"), 4.5pt)
  arc-seg(38, -38, rgb("#2c8a3e"), 4.5pt)
  arc-seg(232, 308, rgb("#3b6fb6"), 4.5pt)
  // ori / ter 短刻线
  draw.line(P(cx, cy - r - 14), P(cx, cy - r + 8), stroke: 2.2pt)
  draw.line(P(cx, cy + r - 8), P(cx, cy + r + 14), stroke: 2.2pt)
  draw.content(P(cx, cy - r - 30), text(size: 7.9pt, weight: "bold")[ori], anchor: "center")
  // 区段文字
  draw.content(P(cx, cy - 22), text(size: 7.9pt, weight: "bold")[O], anchor: "center")
  draw.content(P(cx, cy + 2), text(size: 7.2pt)[起点], anchor: "center")
  draw.content(P(cx, cy + 20), text(size: 7.2pt)[区间], anchor: "center")
  draw.content(P(cx - 50, cy - 22), text(size: 7.9pt, weight: "bold")[L], anchor: "center")
  draw.content(P(cx - 50, cy + 2), text(size: 7.2pt)[左侧], anchor: "center")
  draw.content(P(cx - 50, cy + 20), text(size: 7.2pt)[区间], anchor: "center")
  draw.content(P(cx + 50, cy - 22), text(size: 7.9pt, weight: "bold")[R], anchor: "center")
  draw.content(P(cx + 50, cy + 2), text(size: 7.2pt)[右侧], anchor: "center")
  draw.content(P(cx + 50, cy + 20), text(size: 7.2pt)[区间], anchor: "center")
  draw.content(P(cx, cy + 38), text(size: 7.9pt, weight: "bold")[T], anchor: "center")
  draw.content(P(cx, cy + 60), text(size: 7.2pt)[终点], anchor: "center")
  draw.content(P(cx, cy + 78), text(size: 7.2pt)[区间], anchor: "center")

  // ================= (B) COG J 富集 =================
  draw.content(P(28, 300), text(size: 10.8pt)[B], anchor: "north-west")
  let yb(v) = 590 - v / 10.6 * (590 - 345) // 实际绘图区 y 490..665
  // 重设：B 面板 y 0 在 660，10 在 500
  
  draw.line(P(148, 590), P(148, 345), stroke: 1pt)
  draw.line(P(148, 590), P(438, 590), stroke: 1pt)
  for v in (0, 2, 4, 6, 8, 10) {
    draw.line(P(148, yb(v)), P(142, yb(v)), stroke: 0.8pt)
    draw.content(P(136, yb(v)), text(size: 7.9pt, rotate(90deg, reflow: true)[#v]), anchor: "center")
  }
  // 阈值虚线 1.3
  draw.line(P(148, yb(1.3)), P(438, yb(1.3)), stroke: (paint: rgb("#bbbbbb"), thickness: 0.9pt, dash: "dashed"))
  // 箱线图 O/R/T/L
  boxplot(182, 0.3, 0.55, 0.75, 4.05, 8.3, yb, w: 44)
  boxplot(268, 0, 0.02, 0.05, 0.1, 0.2, yb, w: 44)
  boxplot(326, 0, 0.02, 0.05, 0.1, 0.22, yb, w: 44)
  boxplot(384, 0, 0.02, 0.05, 0.1, 0.2, yb, w: 44)
  // O 的抖动点与离群点
  jitter(182, 4.4, 16, yb, spread: 16)
  for (yy) in (1.6, 2.1, 2.6, 3.0, 3.3) { draw.circle(P(180 + calc.rem(int(yy * 10), 9), yb(yy)), radius: 1.6pt, fill: black, stroke: none) }
  // R/T/L 低值点
  for xx in (268, 326, 384) {
    for k in range(5) { draw.circle(P(xx - 12 + k * 5, yb(0.02 + 0.05 * k)), radius: 1.5pt, fill: black, stroke: none) }
  }
  // 类别标签
  for (x, lab) in ((182, "O"), (268, "R"), (326, "T"), (384, "L")) {
    draw.content(P(x, 610), text(size: 7.9pt)[#lab], anchor: "center")
  }
  // 左侧旋转标题
  draw.content(P(44, 480), text(size: 7.6pt, rotate(-90deg, reflow: true)[-log#sub[10] p-value (Fisher's exact test)]), anchor: "center")
  draw.content(P(68, 480), text(size: 7.6pt, rotate(-90deg, reflow: true)[富集]), anchor: "center")
  draw.content(P(90, 480), text(size: 7.6pt, rotate(-90deg, reflow: true)[COG category J]), anchor: "center")
  // 插图：R_l <= 1 vs R_l > 1
  let iy(v) = 500 - v / 10.5 * (500 - 335)
  draw.line(P(300, 500), P(300, 335), stroke: 0.8pt)
  draw.line(P(300, 500), P(425, 500), stroke: 0.8pt)
  for v in (0, 2, 4, 6, 8, 10) {
    draw.line(P(300, iy(v)), P(296, iy(v)), stroke: 0.6pt)
    draw.content(P(290, iy(v)), text(size: 5.8pt, rotate(90deg, reflow: true)[#v]), anchor: "center")
  }
  boxplot(330, 0, 0.1, 0.3, 0.5, 1.0, iy, w: 26)
  boxplot(392, 0.2, 3.6, 5.0, 5.6, 8.2, iy, w: 26)
  for yy in (2.5, 3.1, 3.6, 4.0, 4.4) { draw.circle(P(330, iy(yy)), radius: 1.5pt, fill: black, stroke: none) }
  jitter(392, 5.0, 6, iy, spread: 10)
  draw.content(P(370, 318), text(size: 6.8pt)[-log#sub[10] p-value], anchor: "center")
  draw.content(P(370, 332), text(size: 6.5pt)[（Fisher 精确检验）], anchor: "center")
  draw.content(P(370, 350), text(size: 6.5pt)[（起点区间）], anchor: "center")
  draw.content(P(330, 520), text(size: 6.5pt)[R#sub[l] <= 1], anchor: "center")
  draw.content(P(392, 520), text(size: 6.5pt)[R#sub[l] > 1], anchor: "center")

  // ================= (C) 水平获得基因耗竭 =================
  draw.content(P(468, 300), text(size: 10.8pt)[C], anchor: "north-west")
  let yc(v) = 590 - v / 10.6 * (590 - 345)
  draw.line(P(552, 590), P(552, 345), stroke: 1pt)
  draw.line(P(552, 590), P(850, 590), stroke: 1pt)
  for v in (0, 2, 4, 6, 8, 10) {
    draw.line(P(552, yc(v)), P(546, yc(v)), stroke: 0.8pt)
    draw.content(P(540, yc(v)), text(size: 7.9pt, rotate(90deg, reflow: true)[#v]), anchor: "center")
  }
  draw.line(P(552, yc(1.3)), P(850, yc(1.3)), stroke: (paint: rgb("#bbbbbb"), thickness: 0.9pt, dash: "dashed"))
  // O 高（约 4–10），R/T/L 接近 0–1
  boxplot(586, 1.7, 4.2, 5.05, 6.6, 9.9, yc, w: 44)
  boxplot(672, 0.1, 0.3, 0.45, 0.6, 1.4, yc, w: 44)
  boxplot(730, 0.1, 0.35, 0.5, 0.75, 2.1, yc, w: 44)
  boxplot(790, 0.1, 0.3, 0.45, 0.6, 1.4, yc, w: 44)
  for xx in (672, 730, 790) {
    for k in range(5) { draw.circle(P(xx - 12 + k * 5, yc(0.2 + 0.12 * k)), radius: 1.5pt, fill: black, stroke: none) }
  }
  for (x, lab) in ((586, "O"), (672, "R"), (730, "T"), (790, "L")) {
    draw.content(P(x, 610), text(size: 7.9pt)[#lab], anchor: "center")
  }
  draw.content(P(448, 480), text(size: 7.6pt, rotate(-90deg, reflow: true)[-log#sub[10] p-value (Fisher's exact test)]), anchor: "center")
  draw.content(P(472, 480), text(size: 7.6pt, rotate(-90deg, reflow: true)[耗竭]), anchor: "center")
  draw.content(P(494, 480), text(size: 7.6pt, rotate(-90deg, reflow: true)[水平获得基因]), anchor: "center")
  // 插图
  let iy2(v) = 500 - v / 10.5 * (500 - 335)
  draw.line(P(704, 500), P(704, 335), stroke: 0.8pt)
  draw.line(P(704, 500), P(835, 500), stroke: 0.8pt)
  for v in (0, 2, 4, 6, 8, 10) {
    draw.line(P(704, iy2(v)), P(700, iy2(v)), stroke: 0.6pt)
    draw.content(P(694, iy2(v)), text(size: 5.8pt, rotate(90deg, reflow: true)[#v]), anchor: "center")
  }
  boxplot(734, 2.6, 3.7, 4.3, 5.1, 8.3, iy2, w: 26)
  boxplot(796, 4.0, 6.0, 6.8, 7.4, 9.0, iy2, w: 26)
  jitter(734, 4.8, 6, iy2, spread: 10)
  jitter(796, 6.9, 6, iy2, spread: 10)
  draw.content(P(775, 318), text(size: 6.8pt)[-log#sub[10] p-value], anchor: "center")
  draw.content(P(775, 332), text(size: 6.5pt)[（Fisher 精确检验）], anchor: "center")
  draw.content(P(775, 350), text(size: 6.5pt)[（起点区间）], anchor: "center")
  draw.content(P(734, 520), text(size: 6.5pt)[R#sub[l] <= 1], anchor: "center")
  draw.content(P(796, 520), text(size: 6.5pt)[R#sub[l] > 1], anchor: "center")

  // ================= (D) rho_GOC vs R_l =================
  draw.content(P(880, 280), text(size: 10.8pt)[D], anchor: "north-west")
  // y -0.8..0.2 → 620..340；x 0..4 → 950..1245
  let dy(v) = 620 - (v + 0.8) / 1.0 * (620 - 340)
  let dx(v) = 950 + v / 4 * (1245 - 950)
  draw.line(P(950, 340), P(950, 620), stroke: 1pt)
  draw.line(P(950, 620), P(1245, 620), stroke: 1pt)
  for v in (-0.8, -0.6, -0.4, -0.2, 0, 0.2) {
    draw.line(P(950, dy(v)), P(945, dy(v)), stroke: 0.8pt)
    draw.content(P(940, dy(v)), text(size: 6.5pt)[#v], anchor: "east")
  }
  for v in (0, 1, 2, 3, 4) {
    draw.line(P(dx(v), 620), P(dx(v), 625), stroke: 0.8pt)
    draw.content(P(dx(v), 638), text(size: 7.2pt)[#v], anchor: "center")
  }
  draw.content(P(905, 480), text(size: 7.9pt, rotate(-90deg, reflow: true)[residual rho#sub[GOC]]), anchor: "center")
  draw.content(P(1100, 666), text(size: 8.6pt)[R#sub[l]], anchor: "center")
  // 回归线
  draw.line(P(dx(0), dy(-0.02)), P(dx(4), dy(0.115)), stroke: 1.3pt + rgb("#3a53a4"))
  // 散点（按原图聚集形态近似：x 0–1 密集，x 1.5 一簇，x 3.4 一簇）
  let xs = (0.12, 0.18, 0.25, 0.22, 0.30, 0.35, 0.42, 0.38, 0.5, 0.55, 0.62, 0.7, 0.8, 0.9, 0.15, 0.28, 0.4, 0.6, 0.75, 0.5, 0.85, 0.3, 0.45, 0.65, 0.95, 0.2, 0.35, 0.55, 0.7, 0.8, 1.0, 0.25, 0.4, 0.6, 0.75, 0.9, 1.2, 1.5, 1.5, 1.5, 1.55, 1.5, 1.5, 1.5, 3.4, 3.45, 3.5, 3.6, 3.55, 0.1, 0.3, 0.5, 0.7, 0.9)
  let ys = (0.02, 0.06, 0.1, -0.02, 0.04, -0.05, 0.08, -0.01, 0.02, 0.05, 0.0, -0.04, 0.06, -0.03, 0.1, 0.08, -0.06, 0.04, 0.09, -0.08, 0.02, 0.12, 0.05, -0.02, 0.1, -0.10, -0.04, 0.03, 0.08, -0.06, 0.0, -0.12, -0.16, -0.08, -0.2, -0.18, 0.08, -0.28, -0.3, -0.26, -0.48, -0.5, -0.47, -0.44, 0.14, 0.1, -0.02, 0.16, 0.06, -0.7, -0.72, -0.62, 0.07, 0.11)
  for i in range(xs.len()) {
    draw.circle(P(dx(xs.at(i)), dy(ys.at(i))), radius: 1.5pt, fill: black, stroke: none)
  }
  // 统计注释
  draw.content(P(925, 300), text(size: 7.2pt)[rho#sub[Spearman]  = 0.31], anchor: "north-west")
  draw.content(P(925, 318), text(size: 7.2pt)[p-value = 2.2 x 10#super[-07]], anchor: "north-west")
  // 插图箱线图：R_l <= 1 vs R_l > 1（残差）
  let qy(v) = 555 - (v + 0.28) / 0.34 * (555 - 420)
  draw.line(P(1088, 420), P(1088, 555), stroke: 0.8pt)
  draw.line(P(1088, 555), P(1230, 555), stroke: 0.8pt)
  for v in (-0.2, 0, 0.2) {
    draw.line(P(1088, qy(v)), P(1084, qy(v)), stroke: 0.6pt)
    draw.content(P(1078, qy(v)), text(size: 5.8pt)[#v], anchor: "east")
  }
  boxplot(1112, -0.26, -0.07, -0.02, 0.02, 0.06, qy, w: 26)
  boxplot(1180, 0.05, 0.07, 0.09, 0.11, 0.14, qy, w: 26)
  jitter(1112, 0.0, 6, qy, spread: 8)
  jitter(1180, 0.09, 6, qy, spread: 8)
  draw.content(P(1146, 575), text(size: 6.5pt)[R#sub[l] <= 1], anchor: "center")
  draw.content(P(1180, 575), text(size: 6.5pt)[R#sub[l] > 1], anchor: "center")
  // 显著性星号与括号
  draw.line(P(1112, 410), P(1112, 420), stroke: 0.8pt)
  draw.line(P(1112, 410), P(1180, 410), stroke: 0.8pt)
  draw.line(P(1180, 410), P(1180, 420), stroke: 0.8pt)
  draw.content(P(1146, 398), text(size: 7.2pt)[\*\*\*\*], anchor: "center")
})
