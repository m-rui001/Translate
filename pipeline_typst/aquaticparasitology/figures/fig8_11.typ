// ── 图 8.11  岩岸螺围隔实验中短命大型藻类覆盖度的百分比变化（美国缅因州）──
// 原图 1250×1652：两面板上下排列。(a) 短命藻类合计覆盖度变化（Control、Infected、
// Uninfected 三个处理）；(b) 四种短命藻类（Porphyra sp.、Neosiphonia sp.、
// Spermothamnion sp.、Ulva lactuca）的覆盖度变化，每个物种含三个处理（白、红、蓝）。
// 所有柱带黑色描边与误差棒；零线为粗黑横线。坐标沿用原图像素（左上原点、y 向下）。
#set page(width: 13.1cm, height: 17.12cm, margin: 0.3cm)
#set text(font: ("Calibri", "Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1250
#let H = 1652
#let u = 12.5cm / W
#let P(x, y) = (x * u, -(y * u))

// 原图配色
#let cBlue = rgb("#45628c")
#let cRed = rgb("#eb6e6c")

#let T(x, y, body, size: 10pt, weight: "regular", style: "normal", ang: 0deg) = draw.content(
  P(x, y),
  text(size: size, weight: weight, style: style, rotate(ang, reflow: true, body)),
  anchor: "center",
)

// 柱：x0/x1 左右边，ytop/ybot 上下边（ybot < ytop 时表示向下延伸）
#let bar(x0, x1, ytop, ybot, fill) = draw.rect(
  P(x0, ytop), P(x1, ybot), fill: fill, stroke: (paint: black, thickness: 1.3pt),
)

// 误差棒：竖直细线 + 上下横帽（横帽半宽 13px）
#let err(cx, ytop, ybot) = {
  draw.line(P(cx, ytop), P(cx, ybot), stroke: (paint: black, thickness: 1.4pt))
  draw.line(P(cx - 13, ytop), P(cx + 13, ytop), stroke: (paint: black, thickness: 1.4pt))
  draw.line(P(cx - 13, ybot), P(cx + 13, ybot), stroke: (paint: black, thickness: 1.4pt))
}

// 纵轴：轴线、刻度与数值、零线；yticks 为 (y, 标注) 列表
#let yaxis(tt, bb, yticks, zero-y, title, title-y) = {
  draw.line(P(158.5, tt), P(158.5, bb), stroke: (paint: black, thickness: 1.6pt))
  for it in yticks {
    draw.line(P(130, it.at(0)), P(158.5, it.at(0)), stroke: (paint: black, thickness: 1.4pt))
    draw.content(P(126, it.at(0)), text(size: 11pt, weight: "bold", it.at(1)), anchor: "east")
  }
  // 零线贯穿整个面板宽度
  draw.line(P(97, zero-y), P(1246, zero-y), stroke: (paint: black, thickness: 1.8pt))
  T(16.5, title-y, title, size: 11pt, weight: "bold", ang: -90deg)
}

#context canvas({
  draw.rect((0pt, 0pt), (12.5cm, -16.52cm), fill: white, stroke: none)

  // ── 面板字母 ─────────────────────────────────────────────────
  T(138, 23, [a], size: 20pt, weight: "bold")
  T(138, 720, [b], size: 20pt, weight: "bold")

  // ══════════════════ 面板 (a)：短命藻类合计 ══════════════════
  yaxis(82, 589, ((82.5, [20]), (166.5, [15]), (251, [10]), (335, [5]), (419, [0]), (503, [-5]), (587, [-10])),
    419, [短命藻类覆盖变化（%）], 370)
  // Control（+16.2%，误差 12–21）
  bar(328, 495, 146, 419, cBlue)
  err(411.5, 50, 235)
  // Infected（+5.1%）
  bar(655, 822, 333, 419, cBlue)
  err(738.5, 250, 393)
  // Uninfected（−1.0%）
  bar(982, 1148, 419, 436, cBlue)
  err(1065, 328, 499)
  T(411, 514, [对照], size: 11pt, weight: "bold")
  T(738, 514, [感染], size: 11pt, weight: "bold")
  T(1065, 514, [未感染], size: 11pt, weight: "bold")

  // ══════════════════ 面板 (b)：各短命物种 ══════════════════
  yaxis(781, 1288, ((782, [20]), (866, [15]), (950, [10]), (1034, [5]), (1118, [0]), (1202, [-5]), (1286, [-10])),
    1118, [覆盖度变化（%）], 1073)

  // Porphyra sp.：三柱均向下（−6.2%、−4.9%、−4.9%）
  bar(241.5, 298.5, 1118, 1222, white)
  err(270, 1189, 1239)
  bar(298.5, 355.5, 1118, 1201, cRed)
  err(327, 1175, 1225)
  bar(355.5, 412, 1118, 1201, cBlue)
  err(384, 1168, 1239)

  // Neosiphonia sp.：Control 高柱（+19.4%），Infected (+7.4%)、Uninfected (+5.1%)
  bar(494.5, 552.5, 792, 1118, white)
  err(523.5, 716, 860)
  bar(552.5, 609.5, 993, 1118, cRed)
  err(581, 932, 1048)
  bar(609.5, 665.5, 1033, 1118, cBlue)
  err(637.5, 993, 1077)

  // Spermothamnion sp.：Control (+0.8%)、Infected (+1.2%)、Uninfected (−1.8%)
  bar(744, 801, 1104, 1118, white)
  err(772.5, 1078, 1130)
  bar(800, 858, 1098, 1118, cRed)
  err(829, 1067, 1127)
  bar(857, 915, 1118, 1148, cBlue)
  err(886, 1131, 1161)

  // Ulva lactuca：Control (+0.8%)、Infected（≈0，无柱）、Uninfected (−0.9%)
  bar(995, 1052, 1105, 1118, white)
  err(1023.5, 1090, 1126)
  bar(1109, 1167, 1118, 1134, cBlue)
  err(1138, 1115, 1151)

  // 四个物种名（逆时针旋转 90°，斜体）
  T(327, 1352, [Porphyra sp.], size: 10.5pt, style: "italic", ang: -90deg)
  T(580, 1384, [Neosiphonia sp.], size: 10.5pt, style: "italic", ang: -90deg)
  T(829, 1428, [Spermothamnion sp.], size: 10.5pt, style: "italic", ang: -90deg)
  T(1081, 1369, [Ulva lactuca], size: 10.5pt, style: "italic", ang: -90deg)

  // 图例（右侧中部）
  draw.rect(P(967, 840), P(1004, 876), fill: white, stroke: (paint: black, thickness: 1.3pt))
  draw.content(P(1016, 858), text(size: 10.5pt)[对照], anchor: "west")
  draw.rect(P(967, 895), P(1004, 931), fill: cRed, stroke: (paint: black, thickness: 1.3pt))
  draw.content(P(1016, 913), text(size: 10.5pt)[感染], anchor: "west")
  draw.rect(P(966, 954), P(1004, 990), fill: cBlue, stroke: (paint: black, thickness: 1.3pt))
  draw.content(P(1016, 972), text(size: 10.5pt)[未感染], anchor: "west")
})
