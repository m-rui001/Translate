// 参考译本图 4-12(c)：两条噪声轨迹（含突发振荡）与底部稀疏脉冲轨迹（示意重绘）
#set page(width: 16cm, height: 16 * 770 / 1738 * 1cm, margin: 0pt)
#set text(font: "Arial", size: 8pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16.0
#let u = W / 1738.0
#let P(x, y) = (x * u, -y * u)
// 平滑窗口
#let win(x, a, b, f: 30) = {
  let up = calc.max(0, calc.min(1, (x - a) / f))
  let dn = calc.max(0, calc.min(1, (b - x) / f))
  up * up * (3 - 2 * up) * dn * dn * (3 - 2 * dn)
}

#canvas({
  draw.rect(P(0, 0), P(1738, 770), fill: white, stroke: none)
  draw.rect(P(2, 2), P(1736, 768), stroke: (paint: black, thickness: 1pt))
  // 第一条噪声轨迹
  let p1 = ()
  for i in range(0, 520) {
    let x = 5 + i * (1728 / 519)
    let b = win(x, 285, 535)
    let y = 140 + 36 * calc.sin(0.19 * x) + 22 * calc.sin(0.47 * x + 1.2) + 12 * calc.sin(1.07 * x) + 48 * calc.sin(0.83 * x) * b
    p1.push(P(x, y))
  }
  draw.line(..p1, stroke: (paint: black, thickness: 0.7pt))
  // 第二条噪声轨迹
  let p2 = ()
  for i in range(0, 520) {
    let x = 5 + i * (1728 / 519)
    let b = win(x, 285, 535)
    let y = 340 + 34 * calc.sin(0.17 * x + 2.1) + 21 * calc.sin(0.52 * x) + 11 * calc.sin(1.15 * x + 0.4) + 46 * calc.sin(0.89 * x + 0.7) * b
    p2.push(P(x, y))
  }
  draw.line(..p2, stroke: (paint: black, thickness: 0.7pt))
  // 中间水平线
  draw.line(P(6, 485), P(1730, 485), stroke: (paint: black, thickness: 0.8pt))
  // 底部稀疏脉冲轨迹
  let spikes = ((188, -20, 4), (318, 98, 5), (508, 80, 5), (620, 22, 4), (668, 66, 5), (688, -80, 5), (708, 112, 6), (732, 85, 5), (760, -62, 5), (788, 96, 6), (825, 70, 5), (858, 92, 5), (905, 104, 5), (980, 82, 6), (1050, 22, 4))
  let p3 = ()
  for i in range(0, 520) {
    let x = 5 + i * (1728 / 519)
    let y = 625 + 2 * calc.sin(0.53 * x) + 1.5 * calc.sin(1.21 * x + 1)
    for (x0, amp, w) in spikes {
      let dx = (x - x0) / w
      y += amp * calc.exp(-dx * dx)
    }
    p3.push(P(x, y))
  }
  draw.line(..p3, stroke: (paint: black, thickness: 0.8pt))
})
