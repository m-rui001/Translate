// 图 4.17 弯曲荷载—拔出力曲线：a PS0~PS5；b PS6~PS8（带锈蚀率标注）
#set page(width: 11cm, height: 8.14cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.4pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(11, 8.14)
  let xs = (0, 5, 10, 15, 20, 25, 30, 35, 40, 45, 50, 55, 60, 65, 70, 75, 80, 85)
  let mk(x0, y0, tag, curves) = {
    let m = mapper(x0, y0, 4.05, 2.7, (0, 85), (0, 30))
    axes(x0, y0, 4.05, 2.7, xr: (0, 85), yr: (0, 30), xt: (0, 20, 40, 60, 80), yt: (0, 5, 10, 15, 20, 25, 30),
         xl: [拔出力（kN）], yl: [弯曲荷载（kN）], fs: 5.8pt, yl-pos: (x0 - 0.5, y0 + 1.35))
    let cols = (ink, red, blue, green, orange, purple)
    for (i, (rate, lim)) in curves.enumerate() {
      // 荷载随拔出力增长后趋缓：用 x=拔出力, y=弯曲荷载 形式（原图坐标可能相反）
      let pts = xs.map(x => (x, lim * (1 - calc.exp(-x / 42)) * (1 - 0.002 * x)))
      curry(m, pts, col: cols.at(i), th: 0.85pt)
    }
    lbl(x0 + 2.02, y0 - 0.65, [(#tag)], size: 9pt)
  }
  mk(0.95, 5.05, "a", ((0, 22), (2.97, 20), (3.17, 19), (3.57, 18.5), (4.76, 17), (5.25, 16)))
  mk(5.75, 5.05, "b", ((0, 22), (6.47, 15), (6.50, 14.5)))
  // 更清晰版式：原图为上下两个大面板（(a) 旧试件 PS0-5 等；b 新试件 PS6-8）；改为上下面板
  // 下方补充大面板：PS0~PS5 弯拉荷载—拔出力
  let mb = mapper(0.95, 0.8, 8.85, 3.1, (0, 85), (0, 30))
  axes(0.95, 0.8, 8.85, 3.1, xr: (0, 85), yr: (0, 30), xt: (0, 20, 40, 60, 80), yt: (0, 5, 10, 15, 20, 25, 30),
       xl: [拔出力（kN）], yl: [弯曲荷载（kN）], fs: 6.2pt, yl-pos: (0.42, 2.35))
  let cols = (ink, red, blue, green, orange, purple, teal, lblue, purple)
  let labs = ("PS0", "PS1", "PS2", "PS3", "PS4", "PS5", "PS6", "PS7", "PS8")
  for (i, lab) in labs.enumerate() {
    let lim = 26 - i * 1.2
    let pts = xs.map(x => (x, lim * (1 - calc.exp(-x / (35 + i * 3)))))
    curry(mb, pts, col: cols.at(i), th: 0.85pt)
    content((mb(62 + i * 2, lim * 0.9).at(0), mb(62 + i * 2, lim * 0.9).at(1)), anchor: "west", text(size: 5.6pt, fill: cols.at(i), lab))
  }
})
