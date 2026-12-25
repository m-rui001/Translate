// 参考译本图 4-12(d)：不同密钥假设 k=101,...,105 下的五条候选轨迹（示意重绘）
#set page(width: 16cm, height: 16 * 770 / 1736 * 1cm, margin: 0pt)
#set text(font: "Arial", size: 8pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16.0
#let u = W / 1736.0
#let P(x, y) = (x * u, -y * u)
// 绘制一条基线 + 高斯尖峰序列
#let trace(y0, spikes, seed) = {
  let pts = ()
  for i in range(0, 520) {
    let x = 5 + i * (1726 / 519)
    let y = y0 + 2.2 * calc.sin(0.41 * x + seed) + 1.6 * calc.sin(0.97 * x + 2 * seed)
    for (x0, amp, w) in spikes {
      let dx = (x - x0) / w
      y += amp * calc.exp(-dx * dx)
    }
    pts.push(P(x, y))
  }
  draw.line(..pts, stroke: (paint: black, thickness: 0.8pt))
}

#canvas({
  draw.rect(P(0, 0), P(1736, 770), fill: white, stroke: none)
  draw.rect(P(2, 2), P(1734, 768), stroke: (paint: black, thickness: 1pt))
  // 五条轨迹及其 k 标签
  draw.content(P(58, 45), text(size: 8pt, weight: "bold")[k=101], anchor: "west")
  trace(85, ((327, -30, 4), (437, -25, 4), (443, 62, 5)), 0.5)
  draw.content(P(58, 185), text(size: 8pt, weight: "bold")[k=102], anchor: "west")
  trace(225, ((330, 28, 4), (437, 55, 5), (441, -24, 4), (622, 16, 4)), 1.7)
  draw.content(P(58, 335), text(size: 8pt, weight: "bold")[k=103], anchor: "west")
  trace(378, ((315, 36, 4), (450, -34, 4), (630, 66, 5), (675, 86, 5), (765, -112, 5), (790, -82, 5), (815, -96, 5), (860, -36, 4), (905, -86, 5), (980, -82, 5)), 2.9)
  draw.content(P(58, 497), text(size: 8pt, weight: "bold")[k=104], anchor: "west")
  trace(540, ((330, 18, 4), (435, -48, 5), (440, 24, 4), (605, -18, 4), (628, 22, 4)), 4.1)
  draw.content(P(58, 650), text(size: 8pt, weight: "bold")[k=105], anchor: "west")
  trace(695, ((335, -34, 4), (435, -38, 5), (443, 42, 4), (622, 14, 4), (750, -22, 4), (790, -14, 4), (850, -14, 4), (900, -24, 4), (980, -14, 4)), 5.3)
})
