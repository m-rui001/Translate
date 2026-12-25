// 图 4.9 R 系列试件粘结应力沿试件长度分布：a R-0；b R-2；c R-5；d R-9
#set page(width: 14.5cm, height: 11.3cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.4pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(14.5, 11.3)
  let xs = range(0, 25).map(i => 10 + i * 4.6)
  let dist(peak, amp, w) = xs.map(x => (x, amp * calc.exp(-0.5 * ((x - peak) / w) * ((x - peak) / w))))
  let panel(x0, y0, tag, maxamp, peaks, maxlab) = {
    let m = mapper(x0, y0, 5.7, 4.2, (0, 120), (0, 15))
    axes(x0, y0, 5.7, 4.2, xr: (0, 120), yr: (0, 15), xt: (0, 20, 40, 60, 80, 100, 120), yt: (0, 3, 6, 9, 12, 15),
         xl: [$x$ (cm)], yl: [$τ$ (MPa)], fs: 6.4pt, yl-pos: (x0 - 0.58, y0 + 2.1))
    let cols = (ink, red, blue, teal)
    for (i, pk) in peaks.enumerate() {
      let amp = if i == 3 { maxamp } else { maxamp * (0.42 + i * 0.18) }
      let pts = dist(pk, amp, 7.0)
      curry(m, pts, col: cols.at(i), th: 0.85pt)
      marks(m, pts, col: cols.at(i), kind: ("square", "circle", "tri", "cross").at(i), r: 0.055)
    }
    let labs = ("40kN", "80kN", "120kN", maxlab)
    for (i, pk) in peaks.enumerate() {
      let amp = if i == 3 { maxamp } else { maxamp * (0.42 + i * 0.18) }
      let (px, py) = m(pk, amp)
      line((px + 0.1, py), (px + 1.0, py + 0.55), stroke: 0.5pt + cols.at(i))
      content((px + 1.05, py + 0.55), anchor: "west", text(size: 5.9pt, fill: cols.at(i), labs.at(i)))
    }
    lbl(x0 + 2.85, y0 - 0.65, [(#tag)], size: 9.5pt)
  }
  panel(0.95, 6.45, "a R-0", 8.6, (23, 30, 52, 88), [最大（260 kN）])
  panel(8.05, 6.45, "b R-2", 8.1, (23, 33, 55, 85), [最大（260 kN）])
  panel(0.95, 0.95, "c R-5", 6.0, (25, 42, 55, 80), [最大（260 kN）])
  panel(8.05, 0.95, "d R-9", 5.9, (27, 46, 55, 74), [最大（110 kN）])
})
