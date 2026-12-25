// 图 4.8 S 系列试件粘结应力沿试件长度分布：a S-0；b S-2；c S-5；d S-9（40、80、120 kN 及极限荷载）
#set page(width: 14.5cm, height: 11.6cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.4pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(14.5, 11.6)
  let xs = (10, 15, 20, 25, 30, 35, 40, 45, 50, 55, 60, 65, 70, 75, 80, 85, 90, 95, 100, 105, 110, 115, 120)
  // 单峰形粘结应力分布：峰位 peak 随荷载移动
  let dist(peak, amp, w) = xs.map(x => {
    let y = amp * calc.exp(-0.5 * ((x - peak) / w) * ((x - peak) / w))
    (x, y)
  })
  let panel(x0, y0, tag, maxamp, peaks, maxlab) = {
    let m = mapper(x0, y0, 5.7, 4.35, (0, 120), (0, 15))
    axes(x0, y0, 5.7, 4.35, xr: (0, 120), yr: (0, 15), xt: (0, 20, 40, 60, 80, 100, 120), yt: (0, 3, 6, 9, 12, 15),
         xl: [$x$ (cm)], yl: [$τ$ (MPa)], fs: 6.4pt, yl-pos: (x0 - 0.58, y0 + 2.2))
    let cols = (ink, red, blue, teal)
    let kinds = ("square", "circle", "tri", "cross")
    for (i, pk) in peaks.enumerate() {
      let amp = if i == 3 { maxamp } else { maxamp * (0.45 + i * 0.17) }
      let pts = dist(pk, amp, 6.5)
      curry(m, pts, col: cols.at(i), th: 0.85pt)
      marks(m, pts, col: cols.at(i), kind: kinds.at(i), r: 0.055)
    }
    // 荷载标注（带引线箭头）
    let labs = ("40kN", "80kN", "120kN", maxlab)
    for (i, pk) in peaks.enumerate() {
      let amp = if i == 3 { maxamp } else { maxamp * (0.45 + i * 0.17) }
      let (px, py) = m(pk, amp)
      let lx = px + 1.0
      let ly = py + 0.55
      line((px + 0.1, py), (lx, ly), stroke: 0.5pt + cols.at(i))
      content((lx + 0.03, ly), anchor: "west", text(size: 5.9pt, fill: cols.at(i), labs.at(i)))
    }
    lbl(x0 + 2.85, y0 - 0.68, [(#tag)], size: 9.5pt)
  }
  panel(0.95, 6.6, "a S-0", 13.0, (23, 23, 54, 96), [最大（260 kN）])
  panel(8.05, 6.6, "b S-2", 9.4, (23, 24, 50, 86), [最大（260 kN）])
  panel(0.95, 1.0, "c S-5", 6.2, (23, 36, 55, 82), [最大（260 kN）])
  panel(8.05, 1.0, "d S-9", 5.9, (22, 40, 48, 74), [最大（110 kN）])
})
