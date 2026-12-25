// 图 4.11 粘结应力—滑移关系：a S 系列；b R 系列（不同锈蚀率）
#set page(width: 14.5cm, height: 6.86cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.4pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(14.5, 6.86)
  let xs = (0, 0.02, 0.05, 0.1, 0.16, 0.24, 0.34, 0.46, 0.6, 0.8)
  let panel(x0, tag, curves, ymax, labs) = {
    let m = mapper(x0, 1.0, 5.75, 4.6, (0, 0.8), (0, ymax))
    axes(x0, 1.0, 5.75, 4.6, xr: (0, 0.8), yr: (0, ymax), xt: (0, 0.2, 0.4, 0.6, 0.8), yt: (0, 1, 2, 3, 4, 5),
         xf: v => str(calc.round(v, digits: 1)), xl: [滑移（mm）], yl: [粘结应力（MPa）], fs: 6.6pt, yl-pos: (x0 - 0.55, 3.3))
    let cols = (ink, red, blue, green, orange, purple)
    for (i, peak) in curves.enumerate() {
      let tau = peak
      let pts = xs.map(x => (x, tau * (1 - calc.exp(-x / 0.05)) * (0.55 + 0.45 * calc.exp(-x / 0.5))))
      // 调整为峰值形状：先升到峰值再下降
      let pts2 = xs.map(x => {
        let s = if x < 0.08 { x / 0.08 } else { calc.max(0.3, 1 - (x - 0.08) * 0.9) }
        (x, tau * s)
      })
      curry(m, pts2, col: cols.at(i), th: 0.9pt)
    }
    for (i, lab) in labs.enumerate() {
      content((x0 + 4.4, 4.55 - i * 0.3), anchor: "west", text(size: 5.8pt, fill: cols.at(i), lab))
    }
    lbl(x0 + 2.87, 0.2, [(#tag)], size: 9.5pt)
  }
  panel(0.95, "a", (4.1, 3.75, 3.5, 3.3, 3.0, 2.8), 5, ("0", "2.97%", "3.57%", "4.76%", "5.25%", "5.24%"))
  panel(8.1, "b", (4.05, 3.8, 3.55, 3.2, 2.9, 2.7), 5, ("0", "6.47%", "6.50%", "7.54%", "8.12%", "9.24%"))
})
