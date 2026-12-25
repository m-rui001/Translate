// 图 4.13 不同粘结长度试件的拉拔力—滑移曲线：a S 系列；b R 系列（两排共 4 面板）
#set page(width: 15cm, height: 8.8cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.4pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 8.8)
  let panel(x0, y0, tag, curves, ymax) = {
    let m = mapper(x0, y0, 6.1, 3.1, (0, 1.0), (0, ymax))
    axes(x0, y0, 6.1, 3.1, xr: (0, 1.0), yr: (0, ymax), xt: (0, 0.2, 0.4, 0.6, 0.8, 1.0), yt: (0, 20, 40, 60, 80, 100),
         xf: v => str(calc.round(v, digits: 1)), xl: [滑移（mm）], yl: [拔出力（kN）], fs: 6.2pt, yl-pos: (x0 - 0.52, y0 + 1.55))
    let cols = (ink, red, blue, green, orange, purple)
    let xs = (0, 0.03, 0.07, 0.12, 0.2, 0.3, 0.42, 0.55, 0.7, 0.85, 1.0)
    for (i, lim) in curves.enumerate() {
      let pts = xs.map(x => (x, lim * (1 - calc.exp(-x / (0.12 + i * 0.02)))))
      curry(m, pts, col: cols.at(i), th: 0.85pt)
    }
    lbl(x0 + 3.05, y0 - 0.72, [(#tag)], size: 9.5pt)
  }
  let L = (0, 1, 2, 3)
  // 四面板近似：S-0（无锈）、S-5、R-0、R-5，多曲线为不同粘结长度 10D~17D
  let mk(scale) = (10, 20, 32, 45, 58, 72).map((v, i) => v * scale)
  panel(0.95, 5.35, "a", (10, 22, 35, 48, 62, 75), 90)
  panel(8.05, 5.35, "b", (9, 19, 31, 43, 55, 67), 90)
  panel(0.95, 0.95, "c", (11, 24, 38, 52, 66, 80), 90)
  panel(8.05, 0.95, "d", (8, 17, 28, 39, 50, 62), 90)
})
