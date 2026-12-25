// =====================================================================
// 图 7.39 —— 经 HIP 处理试样考虑成形取向的拉伸性能变化
// 原图：figures/fig7.39.jpg（778×246）
// 结构：左右两幅分组柱状图（左：强度 MPa；右：伸长率/断面收缩率 %），
//       每组含屈服/抗拉（或伸长率/收缩率）两根柱、误差棒，并附 ASTM
//       限值线与底部数值表。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 778
#let H = 246
#let kit = kit(W, H, wcm: 14.5)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 14.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let blue = rgb("#3a6ea5")
#let red = rgb("#c0392b")

// 通用分组柱状图
#let barchart(x0, y0, x1, y1, vmin, vmax, yticks, yunit, title, groups, limits, legend) = {
  txt((x0 + x1) / 2, 16, title, size: 7.6pt, fill: black, weight: "bold")
  // 网格
  for v in yticks {
    let y = y1 - (v - vmin) / (vmax - vmin) * (y1 - y0)
    ln((x0, y), (x1, y), stroke: st(rgb("#d0d0d0"), 0.7pt))
    txt(x0 - 4, y, str(int(v)), size: 5.6pt, anchor: "east")
  }
  ln((x0, y0), (x0, y1), stroke: st(rgb("#333333"), 1pt))
  ln((x0, y1), (x1, y1), stroke: st(rgb("#333333"), 1pt))
  txt(x0 + 14, y0 + 10, yunit, size: 5.6pt, fill: rgb("#333333"))
  // 限值线
  for (val, col, dash, label) in limits {
    let y = y1 - (val - vmin) / (vmax - vmin) * (y1 - y0)
    ln((x0, y), (x1, y), stroke: st(col, 1.1pt, dash: dash))
    txt(x1 - 4, y - 6, label, size: 4.6pt, fill: col, anchor: "east")
  }
  // 柱
  let ng = groups.len()
  let gw = (x1 - x0) / ng
  for (gi, g) in groups.enumerate() {
    let gx = x0 + gw * (gi + 0.5)
    let bw = gw * 0.32
    for (bi, (name, val, err, col)) in g.bars.enumerate() {
      let cx = gx + (if bi == 0 { -bw * 0.6 } else { bw * 0.6 })
      let yv = y1 - (val - vmin) / (vmax - vmin) * (y1 - y0)
      rect(cx - bw / 2, yv, cx + bw / 2, y1, fill: col, stroke: none)
      // 误差棒
      let e = err / (vmax - vmin) * (y1 - y0)
      ln((cx, yv - e), (cx, yv + e), stroke: st(black, 0.7pt))
      ln((cx - 4, yv - e), (cx + 4, yv - e), stroke: st(black, 0.7pt))
      ln((cx - 4, yv + e), (cx + 4, yv + e), stroke: st(black, 0.7pt))
    }
    txt(gx, y1 + 10, g.label, size: 5.4pt, fill: rgb("#333333"))
  }
  // 底部图例与数值表
  let ty = y1 + 28
  for (li, (name, col)) in legend.enumerate() {
    draw.rect(P(x0 + 2, ty + li * 10), P(x0 + 7, ty + li * 10 + 5), fill: col, stroke: none)
    txt(x0 + 10, ty + li * 10 + 2.5, name, size: 5.0pt, anchor: "west")
  }
  // 表格
  let tx = x0 + 96
  for (gi, g) in groups.enumerate() {
    txt(tx + gi * 78, ty - 6, g.label, size: 5.2pt)
    for (bi, (name, val, err, col)) in g.bars.enumerate() {
      txt(tx + gi * 78, ty + 7 + bi * 10, str(val), size: 5.2pt)
    }
  }
  // 表头线
  ln((tx - 24, ty - 14), (tx + ng * 82 + 8, ty - 14), stroke: st(rgb("#999999"), 0.6pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 左图：强度 ----------
  barchart(46, 44, 372, 150, 750, 1000, (750, 800, 850, 900, 950, 1000), [MPa],
    [HIP 后的拉伸性能],
    (
      (label: [竖向性能], bars: (([屈服], 858.87, 2, blue), ([抗拉], 958.00, 7, red))),
      (label: [横向性能], bars: (([屈服], 856.68, 2, blue), ([抗拉], 967.17, 8, red))),
    ),
    (
      (895, rgb("#555555"), (3pt, 2pt), [抗拉强度极限 ASTM F2924]),
      (825, rgb("#1f3a6a"), none, [屈服强度极限 ASTM F2924]),
    ),
    (([屈服强度（MPa）], blue), ([抗拉强度（MPa）], red)))

  // ---------- 右图：伸长率/收缩率 ----------
  barchart(456, 44, 760, 150, 0, 60, (0, 10, 20, 30, 40, 50, 60), [%],
    [HIP 后的拉伸性能],
    (
      (label: [竖向性能], bars: (([伸长率], 16.75, 1.2, blue), ([RA], 54.00, 8, red))),
      (label: [横向性能], bars: (([伸长率], 16.25, 1.2, blue), ([RA], 41.42, 1.2, red))),
    ),
    (
      (16, rgb("#555555"), (3pt, 2pt), [断面收缩率极限 ASTM F2924]),
      (10, rgb("#1f3a6a"), none, [伸长率极限 ASTM F2924]),
    ),
    (([伸长率（%）], blue), ([断面收缩率（%）], red)))
})
