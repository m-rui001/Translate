// =====================================================================
// 图 4.39 —— 三种产物收率随反应时间的变化（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_39.png（529×531 px）
//
// 内容：横轴 time / h（0–50 h），纵轴 yield / %（0–100 %）。
//   菱形（l-aldehyde）：收率由 48% 升至 69%，带误差棒；
//   三角形（b-aldehyde）：收率约 1.5%，几乎不随时间变化；
//   圆形（int.-olefins）：收率约 18%，几乎恒定。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算为 cm。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 529
#let H = 531
#let u = 14 / W // 画布宽 14 cm
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 17pt, lang: "zh", region: "cn")

// 原图像素 → 画布坐标（cm，y 向上）
#let P(x, y) = (x * u, -y * u)

// ------------------------- 调色板与线型 -------------------------
#let c-ink  = rgb("#221F20") // 坐标框、刻度、文字、误差棒
#let c-fill = rgb("#6D6E70") // 数据点灰色填充
#let st-frame = stroke(paint: c-ink, thickness: 2pt, join: "miter")
#let st-tick  = stroke(paint: c-ink, thickness: 1.6pt)
#let st-mark  = stroke(paint: c-ink, thickness: 1.4pt, join: "round")
#let st-err   = stroke(paint: c-ink, thickness: 1.2pt)

// ------------------------- 坐标框几何（原图像素） -------------------------
#let xl = 97
#let xr = 515
#let yt = 24
#let yb = 446
// 横轴：t=0 h → x=97，每 10 h 对应 80 px
#let tx(t) = 97 + t * 8.0
// 纵轴：yield=0 → y=446，每 10 % 对应 42.1 px
#let ty(v) = 446 - v * 4.21

// ------------------------- 数据点（原图像素坐标） -------------------------
// 菱形：l-aldehyde（t 从 4 h 起每 2 h 一点，共 24 点）
#let diamonds = (
  (129, 243), (144, 219), (161, 200), (177, 192), (194, 186), (210, 181),
  (226, 178), (241, 176), (258, 174), (273, 171), (290, 169), (305, 167),
  (322, 166), (338, 165), (354, 163), (369, 161), (386, 160), (402, 158),
  (418, 156), (434, 155), (450, 155), (466, 156), (482, 156), (499, 155),
)
// 圆形：int.-olefins（同一组时间点）
#let circles = (
  (128, 375), (145, 369), (161, 370), (177, 369), (194, 367), (210, 369),
  (226, 368), (242, 368), (258, 368), (274, 368), (290, 367), (306, 367),
  (321, 368), (338, 368), (354, 367), (369, 368), (386, 367), (402, 366),
  (418, 367), (434, 368), (450, 365), (467, 366), (483, 367), (499, 369),
)
// 三角形：b-aldehyde（同一组时间点，几乎全部位于 yield≈1.6% 水平）
#let triangles = (
  (128, 439), (144, 439), (161, 439), (177, 439), (194, 439), (210, 439),
  (226, 439), (242, 439), (258, 439), (274, 439), (290, 439), (306, 439),
  (321, 439), (338, 439), (354, 439), (369, 439), (386, 438), (402, 439),
  (418, 439), (434, 439), (450, 439), (467, 439), (483, 439), (499, 439),
)

// ------------------------- 数据点符号 -------------------------
// 菱形（半对角线 9.5 px）
#let diamond(cx, cy) = {
  draw.line(
    P(cx, cy - 9.5), P(cx + 9.5, cy), P(cx, cy + 9.5), P(cx - 9.5, cy),
    close: true, fill: c-fill, stroke: st-mark,
  )
}
// 圆形（半径 7.5 px）
#let dot(cx, cy) = {
  draw.circle(P(cx, cy), radius: 7.5 * u, fill: c-fill, stroke: st-mark)
}
// 正三角形（底边 16 px，高 14 px，顶点朝上）
#let tri(cx, cy) = {
  draw.line(
    P(cx, cy - 7), P(cx + 8, cy + 7), P(cx - 8, cy + 7),
    close: true, fill: c-fill, stroke: st-mark,
  )
}
// 菱形误差棒：竖线 ±9 px，上下端各一条宽 13 px 的端帽
#let errbar(cx, cy) = {
  draw.line(P(cx, cy - 9), P(cx, cy + 9), stroke: st-err)
  draw.line(P(cx - 6.5, cy - 9), P(cx + 6.5, cy - 9), stroke: st-err)
  draw.line(P(cx - 6.5, cy + 9), P(cx + 6.5, cy + 9), stroke: st-err)
}

// =====================================================================
#canvas({
  // 白色底板固定整页边界
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 数据系列 =================
  // 菱形 + 误差棒
  for (cx, cy) in diamonds { errbar(cx, cy) }
  for (cx, cy) in diamonds { diamond(cx, cy) }
  // 圆形
  for (cx, cy) in circles { dot(cx, cy) }
  // 三角形（最低一组，位于底轴上方）
  for (cx, cy) in triangles { tri(cx, cy) }

  // ================= 坐标框 =================
  draw.rect(P(xl, yt), P(xr, yb), stroke: st-frame)

  // ---- 纵轴刻度（每 5 % 一档，10 % 的整数倍为长刻度；左右两侧向内） ----
  for v in range(0, 101, step: 5) {
    let py = ty(v)
    let len = if calc.rem(v, 10) == 0 { 14 } else { 7 }
    draw.line(P(xl, py), P(xl + len, py), stroke: st-tick)
    draw.line(P(xr - len, py), P(xr, py), stroke: st-tick)
  }
  // ---- 横轴刻度（下轴：5 h 短、10 h 长；上轴：每 5 h 一档，统一长度 13） ----
  for t in range(0, 51, step: 5) {
    let px = tx(t)
    let len = if calc.rem(t, 10) == 0 { 14 } else { 7 }
    draw.line(P(px, yb), P(px, yb - len), stroke: st-tick)
    draw.line(P(px, yt), P(px, yt + 13), stroke: st-tick)
  }

  // ================= 刻度数字 =================
  // 横轴：0 ~ 50（下框下方）
  for t in range(0, 51, step: 10) {
    draw.content(P(tx(t), 468), text(size: 11.5pt, fill: c-ink)[#t], anchor: "center")
  }
  // 纵轴：0 ~ 100（左侧，右对齐）
  for v in range(0, 101, step: 10) {
    draw.content(P(84, ty(v)), text(size: 11.5pt, fill: c-ink)[#v], anchor: "east")
  }

  // ================= 轴标题 =================
  // 横轴：time / h（斜体，下方居中）
  draw.content(P(306, 508), text(size: 18pt, style: "italic", fill: c-ink)[time / h],
    anchor: "center")
  // 纵轴：yield / %（斜体，逆时针旋转 90°）
  draw.content(P(36, 250), angle: 90deg,
    text(size: 18pt, style: "italic", fill: c-ink)[yield / %])

  // ================= 图例框 =================
  draw.rect(P(310, 48), P(492, 131),
    radius: 12 * u, fill: white, stroke: stroke(paint: c-ink, thickness: 1.6pt))
  // 第一行：菱形 l-aldehyde
  diamond(334, 68)
  draw.content(P(360, 69), text(size: 14pt, style: "italic", fill: c-ink)[l-aldehyde],
    anchor: "west")
  // 第二行：三角形 b-aldehyde
  tri(334, 95)
  draw.content(P(360, 96), text(size: 14pt, style: "italic", fill: c-ink)[b-aldehyde],
    anchor: "west")
  // 第三行：圆形 int.-olefins
  dot(334, 121)
  draw.content(P(360, 122), text(size: 14pt, fill: c-ink)[int.-olefins],
    anchor: "west")
})
