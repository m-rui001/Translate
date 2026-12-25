// =====================================================================
// 图 4.x —— 构成格的有限偏序的 Hasse 图（原图 hasse_lattices.png，1035×192 px）
// 原 PNG 仅截取到各行偏序的上半部分，这里依据原书完整图补全七个 Hasse 图：
//   单点、2 链、3 链、菱形（4 点）、立方体/布尔格 B3（8 点）、
//   带中心竖点的菱形（5 点）、顶部带尾巴的菱形（5 点）。
// 元素以实心黑点表示，覆盖关系以细实线连接。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 17.0
#let PW = 1035
#let PH = 192
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

// 实心节点
#let nd(x, y) = draw.circle(P(x, y), radius: 5.5 * u, fill: black, stroke: none)
// 覆盖关系边
#let ed(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1.1pt)

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 1) 单点
  nd(95, 96)

  // 2) 2 链
  nd(165, 55); nd(165, 137); ed((165, 55), (165, 137))

  // 3) 3 链
  nd(235, 30); nd(235, 96); nd(235, 162)
  ed((235, 30), (235, 96)); ed((235, 96), (235, 162))

  // 4) 菱形
  let d = ((315, 92), (355, 50), (395, 92), (355, 134))
  for p in d { nd(p.at(0), p.at(1)) }
  ed(d.at(1), d.at(0)); ed(d.at(1), d.at(2)); ed(d.at(0), d.at(3)); ed(d.at(2), d.at(3))

  // 5) 立方体/布尔格 B3（上排 3 点、下排 3 点）
  nd(500, 20)
  let ul = ((462, 68), (500, 68), (538, 68))
  let ll = ((462, 118), (500, 118), (538, 118))
  nd(500, 168)
  for p in ul { nd(p.at(0), p.at(1)) }
  for p in ll { nd(p.at(0), p.at(1)) }
  for p in ul { ed((500, 20), p) }
  for p in ll { ed(p, (500, 168)) }
  // 上排每个二元素集合连接其包含的两个单元集
  ed(ul.at(0), ll.at(0)); ed(ul.at(0), ll.at(1))
  ed(ul.at(1), ll.at(0)); ed(ul.at(1), ll.at(2))
  ed(ul.at(2), ll.at(1)); ed(ul.at(2), ll.at(2))

  // 6) 菱形 + 中心竖点
  nd(690, 40); nd(650, 96); nd(690, 96); nd(730, 96); nd(690, 148)
  ed((690, 40), (650, 96)); ed((690, 40), (730, 96))
  ed((650, 96), (690, 148)); ed((730, 96), (690, 148))
  ed((690, 40), (690, 96)); ed((690, 96), (690, 148))

  // 7) 顶部带尾巴的菱形
  nd(860, 18); nd(860, 72)
  nd(820, 112); nd(900, 112); nd(860, 160)
  ed((860, 18), (860, 72))
  ed((860, 72), (820, 112)); ed((860, 72), (900, 112))
  ed((820, 112), (860, 160)); ed((900, 112), (860, 160))
})
