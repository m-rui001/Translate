// 图 13.5 三种屏蔽计算示例（上/中/下）：SE、R、A 与 M 随频率变化曲线
#import "./_kit.typ": *
#fig(575, 930, 11.0, u => {
  let x0 = 66.0
  let x1 = 560.0
  let panel(y0, y1, mode) = {
    let lx(f) = x0 + (calc.log(f) - calc.log(10)) / 9.0 * (x1 - x0)
    let ly(v) = y0 - (v + 50) / 450.0 * (y0 - y1)
    for i in range(0, 10) {
      let x = x0 + i * (x1 - x0) / 9.0
      ln(u, (x, y1), (x, y0), stroke: 0.3pt + rgb("#d8d8d8"))
    }
    for (v, lab) in ((400, "400"), (350, "350"), (300, "300"), (250, "250"), (200, "200"), (150, "150"), (100, "100"), (50, "50"), (0, "0"), (-50, "-50")) {
      let y = ly(v)
      if y >= y1 - 1 and y <= y0 + 1 {
        ln(u, (x0, y), (x1, y), stroke: 0.3pt + rgb("#d8d8d8"))
        txt(u, x0 - 5, y, lab, size: 5pt, anchor: "right")
      }
    }
    rect(u, x0, y1, x1, y0, stroke: 0.5pt + rgb("#999999"))
    for (i, lab) in ((0, "10赫兹"), (1, "100赫兹"), (2, "1kHz"), (3, "10kHz"), (4, "100kHz"), (5, "1兆赫兹"), (6, "10兆赫兹"), (7, "100兆赫兹"), (8, "1GHz"), (9, "10GHz")) {
      txt(u, x0 + i * (x1 - x0) / 9.0, y0 + 9, lab, size: 4.6pt)
    }
    txt(u, (x0 + x1) / 2, y0 + 20, "频率 f [Hz]", size: 6pt)
    txt(u, 20, (y0 + y1) / 2, "损耗 [分贝]", size: 6pt, angle: 90deg)
    // 图例
    let items = (("反射损耗R", rgb("#d97706"), true), ("吸收损失A", rgb("#777777"), true), ("多次反射损耗校正M", green, true), ("屏蔽效能SE", rgb("#1f4e9c"), false))
    for (i, it) in items.enumerate() {
      let y = y1 + 8 + i * 9
      ln(u, (x0 + 4, y), (x0 + 20, y), stroke: 1.0pt + it.at(1), dash: if it.at(2) { (3pt, 2pt) } else { none })
      txt(u, x0 + 23, y, it.at(0), size: 4.6pt, anchor: "left")
    }
    // 曲线
    if mode == 0 {
      // 典型平面波：R 160->70，A 0->高频急升，SE 约 128 后急升
      curve(u, ((lx(10), ly(163)), (lx(1e4), ly(130)), (lx(1e6), ly(110)), (lx(1e10), ly(72))), stroke: 1.0pt + rgb("#d97706"), dash: (4pt, 2pt))
      curve(u, ((lx(10), ly(0)), (lx(1e4), ly(0)), (lx(1e5), ly(2)), (lx(1e6), ly(6)), (lx(1e7), ly(26)), (lx(3e7), ly(42)), (lx(1e8), ly(115)), (lx(1.3e8), ly(180)), (lx(1.6e8), ly(260)), (lx(1.9e8), ly(340))), stroke: 1.0pt + rgb("#777777"), dash: (4pt, 2pt))
      curve(u, ((lx(10), ly(-40)), (lx(1e3), ly(-26)), (lx(1e5), ly(-10)), (lx(1e7), ly(-1)), (lx(1e10), ly(0))), stroke: 1.0pt + green, dash: (4pt, 2pt))
      curve(u, ((lx(10), ly(125)), (lx(1e5), ly(122)), (lx(1e6), ly(126)), (lx(1e7), ly(146)), (lx(3e7), ly(170)), (lx(1e8), ly(220)), (lx(1.5e8), ly(310))), stroke: 1.3pt + rgb("#1f4e9c"))
    } else if mode == 1 {
      // 较高导电材料：R 高，SE 低频由 R 主导下降后上升
      curve(u, ((lx(10), ly(160)), (lx(1e3), ly(130)), (lx(1e5), ly(100)), (lx(1e7), ly(70)), (lx(1e10), ly(55))), stroke: 1.0pt + rgb("#d97706"), dash: (4pt, 2pt))
      curve(u, ((lx(10), ly(300)), (lx(1e2), ly(250)), (lx(1e4), ly(210)), (lx(1e6), ly(220)), (lx(1e7), ly(250)), (lx(2e7), ly(340)), (lx(3e7), ly(420))), stroke: 1.0pt + rgb("#777777"), dash: (4pt, 2pt))
      curve(u, ((lx(10), ly(-40)), (lx(1e4), ly(-10)), (lx(1e6), ly(0)), (lx(1e10), ly(0))), stroke: 1.0pt + green, dash: (4pt, 2pt))
      curve(u, ((lx(10), ly(300)), (lx(1e3), ly(260)), (lx(1e4), ly(212)), (lx(1e5), ly(214)), (lx(1e6), ly(244)), (lx(5e6), ly(310)), (lx(1e7), ly(400))), stroke: 1.3pt + rgb("#1f4e9c"))
    } else {
      // 低导电/低频磁场：R 低，SE 低频小
      curve(u, ((lx(10), ly(150)), (lx(1e2), ly(115)), (lx(1e4), ly(80)), (lx(1e6), ly(50)), (lx(1e10), ly(40))), stroke: 1.0pt + rgb("#d97706"), dash: (4pt, 2pt))
      curve(u, ((lx(10), ly(0)), (lx(1e3), ly(0)), (lx(1e4), ly(4)), (lx(1e5), ly(15)), (lx(1e6), ly(50)), (lx(1e7), ly(105)), (lx(3e7), ly(160))), stroke: 1.0pt + rgb("#777777"), dash: (4pt, 2pt))
      curve(u, ((lx(10), ly(-30)), (lx(1e3), ly(-6)), (lx(2e3), ly(0)), (lx(1e10), ly(0))), stroke: 1.0pt + green, dash: (4pt, 2pt))
      curve(u, ((lx(10), ly(-25)), (lx(1e2), ly(-10)), (lx(1e3), ly(0)), (lx(1e4), ly(14)), (lx(1e5), ly(40)), (lx(1e6), ly(85)), (lx(5e6), ly(150)), (lx(2e7), ly(220))), stroke: 1.3pt + rgb("#1f4e9c"))
    }
  }
  panel(342, 44, 0)
  panel(640, 348, 1)
  panel(914, 640, 2)
})
