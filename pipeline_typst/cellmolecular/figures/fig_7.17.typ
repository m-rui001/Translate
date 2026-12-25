// =====================================================================
// 图 7.17 —— C4 光合作用：对炎热热带环境的适应
// 原图：figures/fig_7.17.jpeg（1352×1042）
// 上：叶肉细胞（PEP 羧化酶固定 CO2 → OAA → 苹果酸，运往维管束鞘）；
// 下：维管束鞘细胞（苹果酸氧化→丙酮酸+CO2，CO2 进卡尔文循环合成糖）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1352
#let H = 1042
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ellipse, circle, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.ellipse, k.circle, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.04pt, lang: "zh", region: "cn")

#let cyto = rgb("#b8b8b8")
#let chl = rgb("#10e0a0")
#let redc = rgb("#e01010")

#let cellbox(x0, y0, x1, y1) = {
  rect(x0, y0, x1, y1, fill: rgb("#e8e8e8"), stroke: st(ink, 1.5pt), radius: 34pt)
  rect(x0 + 22, y0 + 22, x1 - 22, y1 - 22, fill: cyto, stroke: st(ink, 1.4pt), radius: 26pt)
  for i in range(130) {
    let px = x0 + 35 + calc.rem(i * 61, 991) / 991 * (x1 - x0 - 70)
    let py = y0 + 35 + calc.rem(i * 97 + 31, 983) / 983 * (y1 - y0 - 70)
    circle(px, py, 1.5, fill: rgb("#a6a6a6"))
  }
}
#let chloroplast(cx, cy, rx, ry) = {
  ellipse(cx, cy, rx, ry, fill: chl, stroke: st(rgb("#101010"), 1.2pt))
  ellipse(cx, cy, rx - 6, ry - 6, fill: none, stroke: st(rgb("#0c8a64"), 1pt))
}
#let arrow(pts, col: ink, t: 2.8pt) = poly(pts, stroke: st(col, t), mark: (end: "stealth", scale: 0.6, fill: col))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 标题 ----------------
  txt(675, 38, [C4光合作用：对炎热热带环境的适应], size: 11.01pt, weight: "bold")

  // ================= 上：叶肉细胞 =================
  cellbox(20, 62, 770, 545)
  txt(585, 92, [叶肉细胞], size: 8.35pt, weight: "bold")
  chloroplast(355, 285, 285, 155)
  txt(390, 400, [叶绿体], size: 7.97pt, weight: "bold")

  txt(232, 215, [PEP], size: 8.73pt, weight: "bold")
  txt(520, 215, [OAA], size: 8.73pt, weight: "bold")
  txt(335, 168, [6CO#sub[2]], size: 8.73pt, weight: "bold")
  txt(395, 245, [PEP \羧化酶], size: 7.6pt, weight: "bold")
  // 6CO2 汇入主箭头
  arrow(((345, 185), (390, 210)), t: 2.6pt)
  // PEP → OAA
  arrow(((325, 215), (455, 215)), t: 3pt)
  // 丙酮酸 → PEP（消耗 ATP）
  txt(190, 355, [丙酮酸], size: 8.73pt, weight: "bold")
  txt(108, 300, [ATP], size: 8.73pt, weight: "bold", fill: redc)
  txt(150, 240, [ADP], size: 7.97pt, weight: "bold")
  arrow(((210, 335), (238, 250)), t: 2.8pt)
  curve(((135, 292), (170, 270), (205, 250)), stroke: st(ink, 2.4pt),
        mark: (end: "stealth", scale: 0.55, fill: ink))
  // OAA → 苹果酸（NADPH → NADP+）
  txt(540, 255, [NADPH], size: 7.22pt, weight: "bold")
  txt(440, 310, [NADP#super[+]], size: 7.22pt, weight: "bold")
  curve(((495, 260), (535, 285), (545, 305), (520, 330)), stroke: st(ink, 2.6pt),
        mark: (end: "stealth", scale: 0.55, fill: ink))
  txt(555, 355, [苹果酸], size: 8.73pt, weight: "bold")
  // 苹果酸 → 胞质并运往下游
  curve(((598, 370), (660, 385), (690, 410), (688, 450)), stroke: st(ink, 2.8pt),
        mark: (end: "stealth", scale: 0.6, fill: ink))
  txt(688, 425, [苹果酸], size: 8.73pt, weight: "bold")
  // 丙酮酸运出叶绿体
  arrow(((200, 372), (140, 460)), t: 2.8pt)
  txt(135, 472, [丙酮酸], size: 8.73pt, weight: "bold")
  txt(390, 520, [胞质], size: 7.97pt, weight: "bold")
  // 虚线：丙酮酸向下、苹果酸向下
  poly(((150, 490), (140, 555), (140, 600)), stroke: st(ink, 2.6pt, dash: (4pt, 4pt)),
       mark: (end: "stealth", scale: 0.6, fill: ink))
  poly(((680, 495), (680, 550), (685, 605)), stroke: st(ink, 2.6pt, dash: (4pt, 4pt)),
       mark: (end: "stealth", scale: 0.6, fill: ink))

  // ================= 下：维管束鞘细胞 =================
  cellbox(20, 562, 770, 1035)
  txt(430, 592, [维管束鞘细胞], size: 8.35pt, weight: "bold")
  chloroplast(360, 810, 288, 140)
  txt(140, 845, [叶绿体], size: 7.97pt, weight: "bold", angle: -32deg)
  txt(400, 1005, [胞质], size: 7.97pt, weight: "bold")

  txt(145, 610, [丙酮酸], size: 8.73pt, weight: "bold")
  txt(685, 615, [苹果酸], size: 8.73pt, weight: "bold")
  // 胞质丙酮酸进入叶绿体
  arrow(((165, 630), (220, 705)), t: 2.8pt)
  txt(175, 718, [丙酮酸], size: 8.73pt, weight: "bold")
  // 胞质苹果酸进入叶绿体
  arrow(((700, 640), (540, 680)), t: 2.8pt)
  txt(540, 715, [苹果酸], size: 8.35pt, weight: "bold")
  // 苹果酸 → 丙酮酸 + CO2（NADP+ → NADPH）
  arrow(((500, 718), (290, 720)), t: 2.8pt)
  txt(285, 675, [NADPH], size: 7.97pt, weight: "bold")
  txt(445, 675, [NADP#super[+]], size: 7.97pt, weight: "bold")
  curve(((385, 685), (450, 685), (475, 705)), stroke: st(ink, 2.4pt))
  curve(((485, 690), (430, 700), (395, 705)), stroke: st(ink, 2.4pt),
        mark: (end: "stealth", scale: 0.5, fill: ink))
  // 6CO2 进入卡尔文循环
  txt(255, 755, [6CO#sub[2]], size: 8.35pt, weight: "bold")
  circle(325, 875, 62, fill: none, stroke: st(ink, 2.6pt))
  txt(325, 875, [卡尔文\循环], size: 8.73pt, weight: "bold")
  curve(((310, 770), (315, 800), (325, 812)), stroke: st(ink, 2.6pt),
        mark: (end: "stealth", scale: 0.55, fill: ink))
  // 产物 2(3PGA) → carbohydrate
  poly(((387, 880), (420, 895), (435, 900)), stroke: st(ink, 2.4pt))
  txt(455, 905, [2 (3PGA)], size: 7.97pt, weight: "bold")
  txt(540, 820, [碳水化合物], size: 9.11pt, weight: "bold")
  arrow(((470, 860), (525, 840)), t: 2.8pt)

  // ---------------- 右侧两段说明文字 ----------------
  let para(x, y, lines, size: 10.25pt, lh: 44) = {
    for (i, s) in lines.enumerate() {
      draw.content(P(x, y + i * lh), anchor: "north-west", text(size: size, weight: "bold", s))
    }
  }
  para(822, 170, (
    [高浓度的],
    [#text(style: "italic")[PEP羧化酶] in],
    [叶肉细胞启用],
    [rapid fixation of CO#sub[2] to],
    [生成草酰乙酸（OAA）。],
    [OAA转化为苹果酸],
    [转移到],
    [adjacent #text(style: "italic")[维管束鞘]],
    [#text(style: "italic")[细胞].],
  ), size: 10.25pt, lh: 45)
  para(822, 655, (
    [苹果酸被氧化为],
    [pyruvate & CO#sub[2] in #text(style: "italic")[维管束]],
    [#text(style: "italic")[鞘细胞]. CO2 is fixed to],
    [卡尔文循环中的碳水化合物],
    [循环。丙酮酸返回到],
    [待循环的叶肉细胞],
    [返回OAA....],
  ), size: 10.25pt, lh: 45)
})
