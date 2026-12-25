// 图 4.12 不同锈蚀率试件的粘结应力—滑移骨架曲线：a S 系列；b R 系列（含特征点 τc、τy、τu）
#set page(width: 15cm, height: 6.96cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.4pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 6.96)
  let panel(x0, tag, curves, labs) = {
    let m = mapper(x0, 1.05, 5.9, 4.6, (0, 1.0), (0, 4.5))
    axes(x0, 1.05, 5.9, 4.6, xr: (0, 1.0), yr: (0, 4.5), xt: (0, 0.2, 0.4, 0.6, 0.8, 1.0), yt: (0, 1, 2, 3, 4),
         xf: v => str(calc.round(v, digits: 1)), xl: [滑移（mm）], yl: [粘结应力（MPa）], fs: 6.6pt, yl-pos: (x0 - 0.55, 3.35))
    let cols = (ink, red, blue, green, orange, purple)
    let xs = (0, 0.03, 0.06, 0.1, 0.14, 0.2, 0.28, 0.38, 0.5, 0.64, 0.8, 1.0)
    for (i, (tc, ty, tu)) in curves.enumerate() {
      // 弹性上升→τc（约 0.06mm）→硬化至 τy（约 0.25mm）→峰值 τu→软化
      let pts = (
        (0, 0), (0.03, tc * 0.55), (0.065, tc), (0.12, tc + (ty - tc) * 0.35), (0.2, tc + (ty - tc) * 0.75),
        (0.27, ty), (0.38, ty + (tu - ty) * 0.6), (0.48, tu), (0.6, tu * 0.96), (0.75, tu * 0.88), (0.95, tu * 0.78), (1.0, tu * 0.74),
      )
      curry(m, pts, col: cols.at(i), th: 0.9pt)
    }
    for (i, lab) in labs.enumerate() {
      content((x0 + 4.55, 4.45 - i * 0.26), anchor: "west", text(size: 5.8pt, fill: cols.at(i), lab))
    }
    lbl(x0 + 2.95, 0.18, [(#tag)], size: 9.5pt)
  }
  panel(0.95, "a", ((2.35, 3.3, 4.1), (2.2, 3.15, 3.85), (2.1, 3.05, 3.65), (1.95, 2.95, 3.45), (1.75, 2.75, 3.15), (1.55, 2.5, 2.85)),
        ("0", "2.97%", "3.57%", "4.76%", "5.25%", "5.24%"))
  panel(8.05, "b", ((2.35, 3.3, 4.05), (2.2, 3.1, 3.8), (2.05, 2.95, 3.65), (1.85, 2.7, 3.35), (1.6, 2.4, 2.95), (1.35, 2.15, 2.65)),
        ("0", "6.47%", "6.50%", "7.54%", "8.12%", "9.24%"))
})
