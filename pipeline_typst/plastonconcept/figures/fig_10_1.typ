// =====================================================================
// 图 10.1 —— 疲劳裂纹扩展速率与裂纹尖端阈值应力强度因子范围示意图
// 原图：figures/fig_10_1.png（1016×352）
// (a) 双对数坐标下小裂纹 / 大裂纹扩展速率曲线；(b) 小裂纹阈值应力强度因子随裂纹长度变化（硬/软）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 1016
#let H = 352
#let wcm = 14.0
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "en")

#let red = rgb("#e03020")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 疲劳裂纹扩展速率示意图 =================
  txt(18, 16, [(a)], size: 8.5pt, weight: "bold")
  // 坐标轴（左上原点，y 向下）
  arrow((104, 283), (104, 14), stroke: black + 0.8pt, head: 8, wing: 4)
  arrow((104, 283), (462, 283), stroke: black + 0.8pt, head: 8, wing: 4)

  // 双对数下的扩展速率曲线（小裂纹 → 大裂纹 → Kc）
  let dash-stroke = (paint: black, thickness: 1.1pt, dash: "dashed")
  draw.line(
    P(128, 255), P(133, 270), P(140, 274), P(147, 258), P(155, 235),
    P(175, 214), P(200, 198), P(250, 170), P(300, 149), P(335, 131),
    P(355, 112), P(367, 88), P(373, 65), P(378, 40), P(381, 28),
    stroke: dash-stroke,
  )
  txt(393, 42, [$K_c$], size: 8pt)
  txt(133, 183, [小], size: 7pt)
  txt(137, 199, [裂纹], size: 7pt)
  txt(243, 104, [大裂纹], size: 7.5pt)

  // 红色斜率标记（da/dN = C(ΔK)^m）
  ln(((206, 175), (200, 204), (335, 162), (342, 137)), stroke: red + 1.5pt)
  txt(320, 186, [$frac(d a, d N) = C (Delta K)^m$], size: 9pt)

  // 轴标题
  txt(38, 118, [疲劳裂纹扩展速率], size: 7pt, rot: -90deg)
  txt(55, 118, [（da/dN，对数坐标）], size: 7pt, rot: -90deg)
  txt(332, 303, [应力强度因子范围], size: 7.5pt)
  txt(332, 320, [$Delta K$（对数坐标）], size: 7.5pt)

  // ================= (b) 阈值应力强度因子范围 =================
  txt(504, 14, [(b)], size: 8.5pt, weight: "bold")
  arrow((578, 281), (578, 14), stroke: black + 0.8pt, head: 8, wing: 4)
  arrow((578, 281), (1005, 281), stroke: black + 0.8pt, head: 8, wing: 4)

  // 硬材料（实线）与软材料（虚线）阈值曲线
  let thick = black + 1.5pt
  draw.line(P(578, 238), P(641, 238), stroke: thick)
  draw.line(P(641, 238), P(795, 86), stroke: thick)
  draw.line(P(795, 86), P(972, 86), stroke: thick)
  draw.line(P(641, 238), P(722, 238), stroke: dash-stroke)
  draw.line(P(722, 238), P(875, 95), stroke: dash-stroke)

  // 小裂纹区标识的辅助点线
  let dot = (paint: black, thickness: 0.7pt, dash: "dotted")
  draw.line(P(878, 55), P(878, 86), stroke: dot)
  draw.line(P(878, 174), P(878, 263), stroke: dot)
  draw.line(P(878, 250), P(655, 250), stroke: dot)
  arrow((662, 250), (654, 250), stroke: dot, head: 7, wing: 3.5)
  draw.line(P(878, 74), P(655, 74), stroke: dot)
  arrow((662, 74), (654, 74), stroke: dot, head: 7, wing: 3.5)

  txt(716, 58, [小裂纹], size: 7.5pt)
  txt(735, 268, [小裂纹], size: 7.5pt)
  txt(688, 115, [更硬], size: 7.5pt)
  arrow((700, 128), (722, 146), stroke: black + 0.6pt, head: 7, wing: 3.5)
  txt(820, 205, [更软], size: 7.5pt)
  arrow((818, 186), (801, 171), stroke: black + 0.6pt, head: 7, wing: 3.5)

  // 红色空心向上箭头表示硬化使阈值提高
  draw.line(
    P(746, 200), P(746, 156), P(730, 156), P(754, 133), P(778, 156), P(762, 156), P(762, 200),
    close: true, fill: white, stroke: red + 1.6pt,
  )

  // 轴标题
  txt(506, 148, [门槛应力强度因子范围], size: 7pt, rot: -90deg)
  txt(523, 148, [$Delta K_t h$（对数坐标）], size: 7pt, rot: -90deg)
  txt(780, 306, [裂纹长度 $l$（对数坐标）], size: 8pt)
})
