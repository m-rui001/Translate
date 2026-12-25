// 图 7.11 数值模型中沿钢绞线方向的应力变化（四个子图，不同断裂位置的应力重分布）
#set page(width: 15cm, height: 7.6cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.6pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 7.6)
  let panel(x0, y0, tag, frac) = {
    let w = 5.7
    let h = 2.65
    let m = mapper(x0, y0, w, h, (0, 4000), (0, 1500))
    axes(x0, y0, w, h, xr: (0, 4000), yr: (0, 1500),
         xt: (0, 1000, 2000, 3000, 4000), yt: (0, 500, 1000, 1500), fs: 6.0pt,
         xl: [距离（mm）], yl: [应力（MPa）], yl-pos: (x0 - 0.68, y0 + h / 2),
         xl-pos: (x0 + w / 2, y0 - 0.72))
    let pts = ()
    for k in range(81) {
      let x = k * 4000 / 80
      let y = if frac < 0 { 1100 * (1 - calc.exp(-x / 360)) } else { 950 * (1 - calc.exp(-((x - frac) / 380) * ((x - frac) / 380))) }
      pts.push((x, y))
    }
    curry(m, pts, col: red, th: 1.0pt)
    if frac >= 0 {
      line(m(frac, 0), m(frac, 1500), stroke: (paint: gray, thickness: 0.5pt, dash: "dashed"))
    } else {
      line(m(1000, 0), m(1000, 1500), stroke: (paint: gray, thickness: 0.5pt, dash: "dashed"))
    }
    lbl(x0 + 0.22, y0 + h - 0.2, [(#tag)], size: 8pt, anchor: "west")
  }
  // 上排：未断裂（a，端部传递段）与断口位于 1000 mm（b）
  panel(1.1, 4.3, "a", -1)
  panel(8.2, 4.3, "b", 1000)
  // 下排：断口位于 1400 mm（c）与 2000 mm（d）
  panel(1.1, 1.05, "c", 1400)
  panel(8.2, 1.05, "d", 2000)
})
