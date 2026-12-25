// =====================================================================
// 图 4.1 —— 微剂量学中单次光子相互作用与电离吸收体积示意
// 原图：pipeline_typst/radiobiology/figures/fig_4.1.png（617×378 px）
// 光子穿入质量为 m 的吸收体积，击出初级电子（Primary electron）；
// 电子沿途产生点状电离（Ionization），散射光子离开体积。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12
#let u = W / 617
#set page(width: W * 1cm, height: 378 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 13pt, lang: "zh")
#let P(x, y) = (x * 617 / 933 * u, -y * 378 / 586 * u)

#let c-purp = rgb(150, 80, 160)
#let c-blue = rgb(40, 75, 160)
#let c-lblue = rgb(120, 200, 235)

#context canvas({
  draw.rect(P(0, 0), P(933, 586), fill: white, stroke: none)

  // ---------- 吸收体积（虚线圆） ----------
  draw.circle(P(465, 270), radius: 248 * u, fill: none, stroke: (paint: rgb(60, 60, 60), thickness: 1.6pt, dash: "dashed"))
  draw.content(P(390, 385), text(size: 15pt)[吸收体积，], anchor: "center")
  draw.content(P(390, 420), text(size: 15pt)[质量 m], anchor: "center")

  // ---------- 入射光子（深蓝线 + 箭头） ----------
  draw.line(P(15, 275), P(455, 250), stroke: 2.2pt + c-blue)
  draw.line(P(455, 250), P(438, 247), stroke: 2.2pt + c-blue)
  draw.line(P(455, 250), P(440, 257), stroke: 2.2pt + c-blue)
  draw.content(P(45, 255), text(size: 14pt)[光子], anchor: "center")

  // ---------- 初级电子轨迹（紫色点线，向上弯折） ----------
  // 轨迹：从 (455,248) 向上弯曲，再向右上方延伸
  let traj = ((455, 248), (448, 205), (452, 160), (470, 118), (505, 92), (550, 80), (600, 66), (650, 48), (690, 30), (710, 16))
  // 平滑加密并沿线布点
  for (i, p) in traj.enumerate() {
    if i > 0 {
      let prev = traj.at(i - 1)
      let dx = p.at(0) - prev.at(0)
      let dy = p.at(1) - prev.at(1)
      let dist = calc.sqrt(dx * dx + dy * dy)
      let n = int(dist / 12)
      for k in range(n + 1) {
        let t = k / calc.max(1, n)
        draw.circle(P(prev.at(0) + dx * t, prev.at(1) + dy * t), radius: 6.5 * u, fill: c-purp, stroke: none)
      }
    }
  }
  // 电子轨迹箭头
  draw.line(P(710, 16), P(760, 5), stroke: 2pt + black)
  draw.line(P(760, 5), P(744, 6), stroke: 2pt + black)
  draw.line(P(760, 5), P(748, 14), stroke: 2pt + black)

  // ---------- 标注：Ionization / Primary electron ----------
  draw.content(P(330, 82), text(size: 14pt)[电离], anchor: "center")
  draw.line(P(362, 100), P(445, 148), stroke: 1.6pt + black)
  draw.line(P(445, 148), P(432, 145), stroke: 1.6pt + black)
  draw.line(P(445, 148), P(434, 138), stroke: 1.6pt + black)

  draw.content(P(810, 65), text(size: 14pt)[初级电子], anchor: "center")
  draw.line(P(735, 90), P(690, 120), stroke: 1.6pt + black)
  draw.line(P(690, 120), P(702, 112), stroke: 1.6pt + black)
  draw.line(P(690, 120), P(704, 124), stroke: 1.6pt + black)

  // ---------- 散射光子（浅蓝长箭头） ----------
  draw.line(P(452, 252), P(828, 565), stroke: 2.2pt + c-lblue)
  draw.line(P(828, 565), P(812, 560), stroke: 2.2pt + c-lblue)
  draw.line(P(828, 565), P(818, 550), stroke: 2.2pt + c-lblue)
  draw.content(P(790, 545), text(size: 14pt)[散射光子], anchor: "center")
})
