// =====================================================================
// 图 3.10 —— 模型参数的敏感性指标（吨级/龙卷风图）与条件分布
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-10.png（967×607 px）
// 画面：左侧水平条形图，参数 c_l、δT、可用性、ε_D 的敏感性指标
// T_i = KS(m_i)（0–0.3）；右侧两幅条件累积分布：
// 升力系数 P(l≤L) 与 P(l≤L|c_l=c_li)；
// 船体排水量 P(l≤L|ε_D=ε_Di)；横轴 LCOH 的实现值。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 967
#set page(width: 14cm, height: 607 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

#canvas({
  draw.rect(P(0, 0), P(967, 607), fill: white, stroke: none)

  // ============ 左侧：敏感性条形图 ============
  // 轴
  draw.line(P(140, 460), P(520, 460), stroke: 1.1pt + ink)
  draw.line(P(140, 80), P(140, 460), stroke: 1.1pt + ink)
  // 轴刻度 0..0.3
  for (i, t) in ("0", "0.05", "0.10", "0.15", "0.20", "0.25", "0.30").enumerate() {
    let x = 140 + i * 55
    draw.line(P(x, 460), P(x, 468), stroke: 0.8pt + ink)
    draw.content(P(x, 486), text(size: 6.5pt)[#t], anchor: "center")
  }
  draw.content(P(330, 515), text(size: 8.5pt)[敏感性指标 $T_i = op("KS")(m_i)$], anchor: "center")

  // 参数名与条形（向下/向右）
  let items = (($c_l$, 0.27), ($delta T$, 0.22), ([可用性], 0.16), ($epsilon_D$, 0.11))
  for (i, (nm, v)) in items.enumerate() {
    let y = 120 + i * 75
    draw.rect(P(140, y), P(140 + v * 1260, y + 34), fill: rgb("#999999"), stroke: 0.9pt + ink)
    draw.content(P(120, y + 17), text(size: 8.5pt)[#nm], anchor: "center")
    draw.content(P(140 + v * 1260 + 22, y + 17), text(size: 8pt)[#v], anchor: "center")
  }

  // ============ 右侧上图：升力系数条件分布 ============
  draw.line(P(600, 250), P(600, 70), stroke: 1.0pt + ink)
  draw.line(P(600, 250), P(900, 250), stroke: 1.0pt + ink)
  // 基准 CDF 与条件 CDF
  let cdf1 = ((610, 240), (660, 220), (710, 150), (760, 95), (820, 80), (880, 78))
  let cdf2 = ((610, 245), (670, 235), (720, 190), (770, 130), (830, 95), (880, 88))
  draw.line(..cdf1.map(p => P(p.at(0), p.at(1))), stroke: 1.1pt + ink)
  draw.line(..cdf2.map(p => P(p.at(0), p.at(1))), stroke: (paint: ink, thickness: 1.0pt, dash: "dashed"))
  draw.content(P(600, 262), text(size: 8pt)[1], anchor: "center")
  draw.content(P(600, 52), text(size: 8pt)[$P(l <= L)$], anchor: "center")
  draw.content(P(755, 45), text(size: 8pt)[升力系数], anchor: "center")
  draw.content(P(755, 278), text(size: 8pt)[$P(l <= L | c_l = c_("li"))$], anchor: "center")

  // ============ 右侧下图：船体排水量条件分布 ============
  draw.line(P(600, 500), P(600, 330), stroke: 1.0pt + ink)
  draw.line(P(600, 500), P(900, 500), stroke: 1.0pt + ink)
  let cdf3 = ((610, 490), (660, 470), (710, 400), (760, 350), (820, 335), (880, 332))
  draw.line(..cdf3.map(p => P(p.at(0), p.at(1))), stroke: 1.1pt + ink)
  draw.line(..((610, 495), (680, 485), (730, 450), (780, 390), (830, 360), (880, 350)).map(p => P(p.at(0), p.at(1))),
            stroke: (paint: ink, thickness: 1.0pt, dash: "dashed"))
  draw.content(P(600, 512), text(size: 8pt)[1], anchor: "center")
  draw.content(P(600, 312), text(size: 8pt)[$P(l <= L)$], anchor: "center")
  draw.content(P(755, 305), text(size: 8pt)[船体排水量], anchor: "center")
  draw.content(P(900, 530), text(size: 8pt)[LCOH 的实现值], anchor: "center")
  for (i, t) in (0, 10, 20, 30, 40, 50).enumerate() {
    draw.line(P(600 + i * 55, 500), P(600 + i * 55, 507), stroke: 0.8pt + ink)
    draw.content(P(600 + i * 55, 520), text(size: 8pt)[#t], anchor: "center")
  }
  // 两图之间的虚线连接
  draw.line(P(600, 280), P(600, 300), stroke: (paint: ink, thickness: 0.8pt, dash: "dashed"))
})
