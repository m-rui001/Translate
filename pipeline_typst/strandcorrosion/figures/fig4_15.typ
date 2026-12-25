// 图 4.15 不同试件荷载—滑移关系对比：a 加载端；b 自由端
#set page(width: 15cm, height: 3.44cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.0pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 3.44)
  // 两个子图：沿粘结长度的应变分布柱状图（带误差条）
  let panel(x0, tag, vals, ylab) = {
    let m = mapper(x0, 0.85, 6.1, 2.1, (0, 8), (0, 500))
    axes(x0, 0.85, 6.1, 2.1, xr: (0, 8), yr: (0, 500), xt: (1, 2, 3, 4, 5, 6, 7), yt: (0, 100, 200, 300, 400, 500),
         xl: [测点], yl: "应变（με）", fs: 5.8pt, yl-pos: (x0 - 0.5, 1.9))
    let cols = (ink, blue, red, green)
    for (i, v) in vals.enumerate() {
      bars(m, ((1 + i),), (0.32,), (v + i * 40,), fill: cols.at(calc.rem(i, 4)), col: cols.at(calc.rem(i, 4)), th: 0.01pt)
    }
    lbl(x0 + 3.05, 0.18, [(#tag)], size: 9pt)
  }
  // 以分组柱状近似原图沿 x 的应变分布（7 个测点，4 组荷载）
  let panel2(x0, tag) = {
    let m = mapper(x0, 0.85, 6.1, 2.1, (0, 7), (0, 500))
    axes(x0, 0.85, 6.1, 2.1, xr: (0, 7), yr: (0, 500), xt: (1, 2, 3, 4, 5, 6), yt: (0, 100, 200, 300, 400, 500),
         xl: [测点编号], yl: [应变（με）], fs: 5.8pt, yl-pos: (x0 - 0.5, 1.9))
    let data = ((350, 430, 320, 250, 210, 180), (290, 360, 270, 210, 170, 150), (230, 280, 220, 170, 140, 120), (160, 200, 150, 120, 95, 80))
    let cols = (ink, blue, red, green)
    for (i, row) in data.enumerate() {
      bars(m, range(1, 7).map(k => k - 0.36 + i * 0.18), range(6).map(_ => 0.18), row, fill: cols.at(i), col: cols.at(i), th: 0.01pt)
    }
    // 图例
    for i in range(4) {
      rect((x0 + 3.6 + i * 0.55, 2.65), (x0 + 3.72 + i * 0.55, 2.75), fill: cols.at(i), stroke: none)
      content((x0 + 3.66 + i * 0.55, 2.88), anchor: "north", text(size: 4.8pt, ("20kN", "40kN", "60kN", "80kN").at(i)))
    }
    lbl(x0 + 3.05, 0.18, [(#tag)], size: 9pt)
  }
  panel2(0.95, "a")
  panel2(8.05, "b")
})
