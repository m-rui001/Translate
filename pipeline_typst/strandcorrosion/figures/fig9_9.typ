// 图 9.9 黏结—滑移区的确定：四个阶段的滑移区、有效黏结段与钢绞线应力分布
#set page(width: 14.5cm, height: 9.2cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.0pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(14.5, 9.2)
  let panel(y0, tag, nSlip: 1) = {
    let X = 0.9
    let W = 12.0
    let H = 0.62
    // 单元编号
    for (i, sx) in ((0, X + 0.2), (1, X + 1.4), (2, X + 4.2), (3, X + 8.0), (4, X + 10.6)) {
      content((sx, y0 + H + 0.22), anchor: "south", text(size: 5.2pt, ("1", "2", "3", "..n..i", "e..f..n").at(if i < 3 { i } else if i == 3 { 3 } else { 4 })))
    }
    rect((X, y0), (X + W, y0 + H), fill: luma(246), stroke: 0.55pt + ink)
    // 阶段着色滑移区（蓝色）
    rect((X + W * 0.15, y0 + 0.04), (X + W * (0.15 + 0.2 * nSlip), y0 + H - 0.04), fill: rgb("#dbe8f5"), stroke: (paint: blue, thickness: 0.45pt, dash: "dashed"))
    // 荷载施加点
    arrow((X + W * 0.35 + 0.15 * nSlip, y0 + H + 0.55), (X + W * 0.35 + 0.15 * nSlip, y0 + H + 0.05), th: 0.55pt)
    lbl(X + W * 0.35 + 0.15 * nSlip + 0.15, y0 + H + 0.42, [荷载], size: 5.4pt)
    // 钢绞线
    line((X - 0.2, y0 + H * 0.42), (X + W + 0.2, y0 + H * 0.42), stroke: 1.0pt + ink)
    // 应变/应力分布曲线（下方）
    let pts = ()
    for k in range(31) {
      let xx = X + k * W / 30
      let yy = y0 - 0.9 + 0.75 * (1 - calc.exp(-(k * 0.35) / (0.5 + nSlip * 0.4)))
      pts.push((xx, yy))
    }
    line(..pts, stroke: (paint: red, thickness: 0.7pt))
    lbl(X + W * 0.55, y0 - 0.25, [应力分布], size: 5.2pt)
    lbl(X + 6.9, y0 - 0.95, [(#tag)], size: 6.4pt)
    lbl(X + W - 0.5, y0 + H + 0.1, [L_s], size: 5.2pt, fill: blue)
  }
  panel(7.8, "a")
  panel(5.5, "b")
  panel(3.2, "c")
  panel(0.9, "d")
})
