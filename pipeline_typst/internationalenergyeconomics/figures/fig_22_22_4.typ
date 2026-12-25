// =====================================================================
// 图 22.4 —— 长期投资均衡：年度能源租金 + 固定成本与装机容量
// 原图：fig_22_22_4.png（875×431 px）
// 说明：纵轴为 Annual energy rent and annual fixed costs；
//       下降曲线为 Energy rent，水平线为 Fixed costs，二者交点即
//       Long-term investment equilibrium（对应最优装机容量）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 875
#let H0 = 452
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "en")

#let txt(x, y, s, size: 8.5pt, fill: luma(30), anchor: "center") = {
  draw.content(P(x, y), text(size: size, fill: fill)[#s], anchor: anchor)
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 坐标轴（带箭头）
  draw.line(P(18, 380), P(18, 30), stroke: (paint: black, thickness: 1pt))
  draw.line(P(12, 38), P(18, 24), P(24, 38), close: true, fill: black, stroke: none)
  draw.line(P(18, 380), P(590, 380), stroke: (paint: black, thickness: 1pt))
  draw.line(P(582, 374), P(596, 380), P(582, 386), close: true, fill: black, stroke: none)

  // 纵轴标题（多行）
  txt(98, 30, "年度能量租金", size: 8pt)
  txt(98, 46, "与年度固定成本", size: 8pt)

  // 下降的 Energy rent 曲线（指数衰减形状，按原图取点）
  let curve = (
    (20, 80), (55, 100), (95, 124), (140, 150), (190, 180), (235, 205),
    (265, 222), (310, 245), (360, 265), (420, 283), (475, 295), (520, 302),
  )
  draw.line(..curve.map(p => P(p.at(0), p.at(1))), stroke: (paint: rgb("#7F7F7F"), thickness: 1.1pt))

  // 固定成本水平线
  draw.line(P(18, 215), P(515, 215), stroke: (paint: black, thickness: 1pt))
  txt(535, 215, "固定成本", size: 8.5pt, anchor: "west")
  txt(555, 274, "能量租金", size: 8.5pt, anchor: "west")

  // 交点（短期/长期均衡点）
  draw.circle(P(228, 215), radius: 4.5 * u * 1cm, fill: black, stroke: none)
  // 垂线到最优装机容量
  draw.line(P(228, 215), P(228, 380), stroke: (paint: rgb("#7F7F7F"), thickness: 0.9pt, dash: "dashed"))
  txt(195, 152, "长期", size: 8pt)
  txt(195, 168, "投资", size: 8pt)
  txt(195, 184, "均衡", size: 8pt)
  txt(228, 394, "最优", size: 8.5pt)
  txt(228, 411, "装机容量", size: 8.5pt)
  txt(228, 428, "与峰值需求", size: 8.5pt)

  // 右下角标签：装机容量 vs 峰值需求
  txt(755, 330, "装机容量", size: 8.5pt)
  draw.line(P(615, 342), P(880, 342), stroke: (paint: black, thickness: 0.8pt))
  txt(755, 360, "峰值需求", size: 8.5pt)
})
