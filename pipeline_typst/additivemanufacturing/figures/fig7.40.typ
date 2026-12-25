// =====================================================================
// 图 7.40 —— 经与未经 HIP 处理的拉伸试验性能对比
// 原图：figures/fig7.40.jpg（778×269）
// 结构：左右两幅分组柱状图（左：MPa；右：%），每组两根柱（蓝/红）
//       带误差棒；含 ASTM 限值线与底部数值表。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 778
#let H = 269
#let kit = kit(W, H, wcm: 14.5)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 14.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let blue = rgb("#3a6ea5")
#let red = rgb("#c0392b")

#let barchart(x0, y0, x1, y1, vmin, vmax, yticks, yunit, title, groups, limits, legend) = {
  txt((x0 + x1) / 2, 16, title, size: 7.6pt, fill: black, weight: "bold")
  for v in yticks {
    let y = y1 - (v - vmin) / (vmax - vmin) * (y1 - y0)
    ln((x0, y), (x1, y), stroke: st(rgb("#d0d0d0"), 0.7pt))
    txt(x0 - 4, y, str(int(v)), size: 5.6pt, anchor: "east")
  }
  ln((x0, y0), (x0, y1), stroke: st(rgb("#333333"), 1pt))
  ln((x0, y1), (x1, y1), stroke: st(rgb("#333333"), 1pt))
  txt(x0 + 14, y0 + 10, yunit, size: 5.6pt, fill: rgb("#333333"))
  for (val, col, dash, label) in limits {
    let y = y1 - (val - vmin) / (vmax - vmin) * (y1 - y0)
    ln((x0, y), (x1, y), stroke: st(col, 1.1pt, dash: dash))
    txt(x1 - 4, y - 6, label, size: 4.6pt, fill: col, anchor: "east")
  }
  let ng = groups.len()
  let gw = (x1 - x0) / ng
  for (gi, g) in groups.enumerate() {
    let gx = x0 + gw * (gi + 0.5)
    let bw = gw * 0.32
    for (bi, (name, val, err, col)) in g.bars.enumerate() {
      let cx = gx + (if bi == 0 { -bw * 0.6 } else { bw * 0.6 })
      let yv = y1 - (val - vmin) / (vmax - vmin) * (y1 - y0)
      rect(cx - bw / 2, yv, cx + bw / 2, y1, fill: col, stroke: none)
      let e = err / (vmax - vmin) * (y1 - y0)
      ln((cx, yv - e), (cx, yv + e), stroke: st(black, 0.7pt))
      ln((cx - 4, yv - e), (cx + 4, yv - e), stroke: st(black, 0.7pt))
      ln((cx - 4, yv + e), (cx + 4, yv + e), stroke: st(black, 0.7pt))
    }
    txt(gx, y1 + 10, g.label, size: 5.8pt, fill: rgb("#333333"))
  }
  let ty = y1 + 30
  for (li, (name, col)) in legend.enumerate() {
    draw.rect(P(x0 + 2, ty + li * 10), P(x0 + 7, ty + li * 10 + 5), fill: col, stroke: none)
    txt(x0 + 10, ty + li * 10 + 2.5, name, size: 5.0pt, anchor: "west")
  }
  let tx = x0 + 104
  for (gi, g) in groups.enumerate() {
    txt(tx + gi * 82, ty - 6, g.label, size: 5.4pt)
    for (bi, (name, val, err, col)) in g.bars.enumerate() {
      txt(tx + gi * 82, ty + 7 + bi * 10, str(val), size: 5.4pt)
    }
  }
  ln((tx - 24, ty - 14), (tx + ng * 86 + 8, ty - 14), stroke: st(rgb("#999999"), 0.6pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 左图：强度 ----------
  barchart(50, 44, 372, 160, 750, 1050, (750, 800, 850, 900, 950, 1000, 1050), [MPa],
    [无 HIP 与 HIP],
    (
      (label: [无 HIP], bars: (([屈服], 920.07, 2, blue), ([抗拉], 1015.37, 20, red))),
      (label: [HIP], bars: (([屈服], 857.78, 2, blue), ([抗拉], 962.58, 48, red))),
    ),
    (
      (895, rgb("#555555"), (3pt, 2pt), [抗拉强度极限 ASTM F2924]),
      (825, rgb("#1f3a6a"), none, [屈服强度极限 ASTM F2924]),
    ),
    (([屈服强度（MPa）], blue), ([抗拉强度（MPa）], red)))

  // ---------- 右图：伸长率/收缩率 ----------
  barchart(456, 44, 760, 160, 0, 60, (0, 10, 20, 30, 40, 50, 60), [%],
    [无 HIP 与 HIP],
    (
      (label: [无 HIP], bars: (([伸长率], 15.25, 1.0, blue), ([RA], 41.75, 8, red))),
      (label: [HIP], bars: (([伸长率], 16.50, 1.0, blue), ([RA], 47.71, 7, red))),
    ),
    (
      (16, rgb("#555555"), (3pt, 2pt), [断面收缩率极限 ASTM F2924]),
      (10, rgb("#1f3a6a"), none, [伸长率极限 ASTM F2924]),
    ),
    (([伸长率（%）], blue), ([断面收缩率（%）], red)))
})
