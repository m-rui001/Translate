// =====================================================================
// 图 7.49 —— 试样内部孔隙体积的 CT 三维重建（矢量示意）
// 原图：figures/fig7.49.jpg（778×366）。左：Volume [mm³] 彩色色标
// 与灰色试样轮廓（内部彩色孔隙分布，局部圆圈放大显示圆孔）；右：
// 黑底的三视图（细长试样、正交截面与底部圆形截面），标注 “Top”、
// “20 mm”、“1×1×2.5 mm”。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 778
#let H = 366
#let kit = kit(W, H, wcm: 14.5)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 14.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

// 色标颜色（蓝→青→绿→黄→红→紫）
#let stops = (rgb("#2a2aa8"), rgb("#2a8ac8"), rgb("#3ab06a"), rgb("#c8c83a"), rgb("#e08a2a"), rgb("#d02020"), rgb("#8a1a8a"))
#let cmap(t) = {
  let tt = calc.max(0, calc.min(1, t)) * (stops.len() - 1)
  let i = int(calc.floor(tt))
  let i2 = calc.min(i + 1, stops.len() - 1)
  if tt - i < 0.5 { stops.at(i) } else { stops.at(i2) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：色标 =================
  txt(8, 32, [Volume [mm³]], size: 7.0pt, fill: black, anchor: "west")
  // 竖向渐变色标（分段）
  for i in range(60) {
    let y0 = 42 + i * 4.0
    let y1 = y0 + 4.0
    rect(14, y0, 24, y1, fill: cmap(1 - i / 59), stroke: none)
  }
  // 刻度数值（由上至下递减）
  let vals = ("11.86", "10.69", "9.51", "8.33", "7.15", "5.97", "4.80", "3.62", "2.44", "1.27", "0.00")
  for (i, v) in vals.enumerate() {
    txt(28, 43 + i * 23.6, v, size: 5.8pt, fill: black, anchor: "west")
  }

  // ================= 左中：灰色试样轮廓 + 彩色孔隙 =================
  // 试样外形（带圆角的水平长条）
  draw.rect(P(70, 140), P(240, 220), radius: 14pt, fill: rgb("#e8e8e8"), stroke: st(rgb("#a8a8a8"), 1.2pt))
  // 内部彩色孔隙点（主要集中在左端，红/蓝）
  let pores = (
    (82, 152, 5, 0.98), (90, 168, 4, 0.95), (84, 186, 5, 0.9), (96, 200, 4, 0.85),
    (112, 150, 3, 0.25), (122, 162, 3, 0.3), (136, 152, 3, 0.28), (150, 160, 3, 0.3),
    (118, 178, 3, 0.32), (132, 190, 3, 0.26), (148, 182, 3, 0.3), (162, 170, 3, 0.28),
    (160, 196, 3, 0.3), (174, 152, 3, 0.25), (180, 190, 3, 0.3), (190, 168, 3, 0.26),
    (204, 204, 3, 0.3), (216, 156, 3, 0.28), (230, 186, 3, 0.25),
  )
  for (px, py, pr, t) in pores {
    circle(px, py, pr, fill: cmap(t), stroke: none)
  }
  // 试样左缘红色细带
  ln((76, 150), (76, 210), stroke: st(rgb("#c02020"), 2.4pt))

  // ================= 中：圆圈放大（孔截面） =================
  // 放大圆（显示环形孔隙壁）
  circle(236, 182, 88, fill: none, stroke: st(rgb("#b0b0b0"), 1.1pt))
  // 圆内试样轮廓（继续灰色带）
  draw.rect(P(190, 146), P(340, 218), radius: 10pt, fill: rgb("#eeeeee"), stroke: st(rgb("#b8b8b8"), 1.0pt))
  // 圆内环状孔隙（蓝色弧）
  for i in range(40) {
    let a = -1.9 + i * 0.08
    let px = 258 + 42 * calc.cos(a)
    let py = 178 + 34 * calc.sin(a)
    circle(px, py, 2.0, fill: cmap(0.12), stroke: none)
  }
  // 中央圆孔
  circle(264, 184, 26, fill: white, stroke: st(rgb("#a0a0a0"), 1.2pt))
  // 下方弧线
  for i in range(26) {
    let a = 0.2 + i * 0.09
    let px = 258 + 44 * calc.cos(a)
    let py = 214 + 30 * calc.sin(a)
    if py < 220 { circle(px, py, 1.8, fill: cmap(0.1), stroke: none) }
  }
  // 放大圆上的小引线
  ln((196, 150), (150, 156), stroke: st(rgb("#9a9a9a"), 0.5pt))

  // ================= 右：黑底三视图 =================
  rect(400, 12, 776, 350, fill: rgb("#141414"), stroke: none)
  // 视图 1：细长试样（正面）
  rect(458, 46, 506, 252, fill: rgb("#6a6a7a"), stroke: st(rgb("#3a3a4a"), 0.8pt))
  // 内部竖向细纹与少量蓝点
  for k in range(8) {
    ln((464 + k * 5, 56), (464 + k * 5, 244), stroke: st(rgb("#4a4a6a"), 0.5pt))
  }
  for (px, py) in ((474, 82), (482, 118), (488, 150), (472, 196), (492, 224), (480, 228)) {
    circle(px, py, 2.2, fill: cmap(0.1), stroke: none)
  }
  // 绿色十字定位线
  ln((440, 150), (524, 150), stroke: st(rgb("#4aa04a"), 0.7pt))
  ln((482, 32), (482, 266), stroke: st(rgb("#4aa04a"), 0.7pt))

  // 视图 2：细长试样（另一投影，右）
  rect(620, 60, 648, 236, fill: rgb("#5e5e6e"), stroke: st(rgb("#3a3a4a"), 0.8pt))
  for k in range(4) {
    ln((624 + k * 6, 68), (624 + k * 6, 228), stroke: st(rgb("#44445a"), 0.5pt))
  }
  for (px, py) in ((632, 96), (638, 142), (630, 188), (640, 210)) {
    circle(px, py, 1.8, fill: cmap(0.1), stroke: none)
  }
  // 视图 3：底部圆形截面
  circle(482, 300, 34, fill: rgb("#3a3a44"), stroke: st(rgb("#8a8a9a"), 1.0pt))
  circle(482, 300, 22, fill: rgb("#22222a"), stroke: st(rgb("#6a6a7a"), 0.8pt))
  circle(482, 300, 8, fill: rgb("#0e0e12"), stroke: st(rgb("#5a5a6a"), 0.6pt))
  // 截面上的蓝点
  for (px, py) in ((462, 288), (494, 292), (476, 318)) {
    circle(px, py, 1.8, fill: cmap(0.1), stroke: none)
  }
  // 白色标注
  txt(430, 260, [20 mm], size: 5.2pt, fill: rgb("#e8e8e8"), anchor: "west")
  txt(740, 286, [顶部], size: 5.8pt, fill: rgb("#e8e8e8"), anchor: "east")
  txt(752, 330, [1×1×2.5 mm], size: 4.6pt, fill: rgb("#d8d8d8"), anchor: "east")
})
