// 图 5.22 锈蚀梁的试验与计算力—位移曲线：a 梁 PS1、PS3、PS5、PS7；b 梁 PS2、PS4、PS6、PS9
#set page(width: 15cm, height: 6.1cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.0pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 6.1)
  let panel(x0, tag, names, cols) = {
    let m = mapper(x0, 0.9, 6.2, 4.4, (0, 12), (0, 300))
    axes(x0, 0.9, 6.2, 4.4, xr: (0, 12), yr: (0, 300), xt: (0, 2, 4, 6, 8, 10, 12), yt: (0, 50, 100, 150, 200, 250, 300),
         xl: [位移（mm）], yl: [荷载（kN）], fs: 6.2pt, yl-pos: (x0 - 0.55, 3.1))
    let labs = ("0.9σ_y", "1.2σ_y", "0.25σ_y", "0.8σ_y")
    for (i, nm) in names.enumerate() {
      let lim = 280 * (1 - i * 0.1)
      let peak = 3.6 - i * 0.35
      let pts = ((0, 0), (1.0, lim * 0.38), (2.0, lim * 0.72), (peak, lim * 0.93), (peak + 0.4, lim), (peak + 1.6, lim * 0.98), (12, lim * 0.97))
      curry(m, pts, col: cols.at(i), th: 1.0pt)
      content((m(peak + 1.0, lim * 0.93).at(0), m(peak + 1.0, lim * 0.93).at(1)), anchor: "west", text(size: 6.2pt, fill: cols.at(i), nm))
      // 残余段虚线（屈服后下降）
      if i < 2 {
        curry(m, ((peak + 0.4, lim), (peak + 2.0, lim * 0.86), (peak + 4.2, lim * 0.78)), col: cols.at(i), th: 0.8pt, dash: "dashed")
      }
    }
    // 注释（屈服强度）
    lbl(x0 + 4.7, 4.4, [0.9$σ_y$], size: 6.2pt, fill: cols.at(0))
    lbl(x0 + 5.1, 4.0, [1.2$σ_y$], size: 6.2pt, fill: cols.at(1))
    lbl(x0 + 4.2, 2.2, [0.25$σ_y$], size: 6.2pt, fill: cols.at(2))
    lbl(x0 + 5.4, 2.95, [0.8$σ_y$], size: 6.2pt, fill: cols.at(3))
    lbl(x0 + 3.1, 0.12, [(#tag)], size: 9.5pt)
  }
  panel(0.95, "a", ("PS1", "PS3", "PS5", "PS7"), (red, blue, green, orange))
  panel(8.1, "b", ("PS2", "PS4", "PS6", "PS9"), (red, blue, green, orange))
})
