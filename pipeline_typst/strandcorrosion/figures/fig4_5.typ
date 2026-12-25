// 图 4.5 不同荷载水平下混凝土表面应变沿测点分布：a S 系列；b R 系列
#set page(width: 14.5cm, height: 6.24cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(14.5, 6.24)
  let mk(x0, tag, vals, ymax) = {
    let m = mapper(x0, 1.0, 5.55, 4.15, (0, 9), (0, ymax))
    axes(x0, 1.0, 5.55, 4.15, xr: (0, 9), yr: (0, ymax), xt: (1, 2, 3, 4, 5, 6, 7, 8), yt: (0, 200, 400, 600, 800, 1000),
         xl: [测点编号], yl: [混凝土应变（με）], fs: 6.2pt, yl-pos: (x0 - 0.55, 3.05))
    let cols = (ink, blue, green, red, orange, purple, teal, blue, red, green)
    for (i, row) in vals.enumerate() {
      bars(m, range(1, 9).map(k => k - 0.37 + i * 0.074 - 0.074 * 4), range(8).map(_ => 0.074), row, fill: cols.at(calc.rem(i, 10)), col: luma(220), th: 0.2pt)
    }
    lbl(x0 + 2.77, 0.18, [(#tag)], size: 9pt)
    // 图例：20kN~200kN
    for i in range(10) {
      rect((x0 + 1.25 + i * 0.48, 4.95), (x0 + 1.37 + i * 0.48, 5.05), fill: cols.at(i), stroke: none)
      content((x0 + 1.25 + i * 0.48, 5.18), anchor: "north", text(size: 5.2pt, str((i + 1) * 20) + "kN"))
    }
  }
  // 9 个测点，10 级荷载（S 系列，峰值在第 2、3 点附近）
  let S = (
    (120, 430, 360, 180, 90, 60, 50, 40),
    (150, 560, 470, 220, 120, 80, 60, 50),
    (180, 700, 580, 280, 160, 100, 70, 60),
    (200, 850, 680, 340, 200, 120, 90, 70),
    (220, 960, 760, 400, 240, 150, 110, 80),
    (230, 1020, 820, 460, 280, 180, 130, 100),
    (210, 980, 880, 520, 340, 220, 160, 120),
    (190, 900, 930, 580, 400, 260, 190, 150),
    (170, 820, 980, 640, 460, 300, 230, 170),
    (160, 760, 1020, 700, 520, 350, 260, 200),
  )
  mk(0.95, "a", S, 1100)
  mk(8.0, "b", S.map(row => row.map(v => v * 0.86)), 1000)
})
