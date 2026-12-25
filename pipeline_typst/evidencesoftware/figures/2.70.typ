// 图 2.70 —— 候选项数量对响应时间与准确率的影响（上下两幅散点图）
// 原图：figures/2.70.png（750×1500）
// 说明：横轴为对数刻度的候选项数量；彩色“+”为不同受试者/条件，
// 黑线为总体回归线，黄线为其区间/边界线。
#import "hug13_kit.typ": *

#fig(750, 1500, wcm: 10.5, (u, P) => {
  let cols = (red, rgb("#00d000"), blue, rgb("#00e0e0"), rgb("#d000d0"), rgb("#e0e000"), rgb("#b0c000"))
  // x 轴：候选项数量（对数分布）位置表
  let XT = (1, 2, 4, 6, 8, 10, 12, 15, 20)
  let XP = (170, 200, 340, 410, 455, 500, 530, 575, 690)
  let X(v) = XP.at(XT.position(v))

  // ============ 上幅：响应时间（秒） ============
  let Yt(v) = 45 + (40 - v) * 15
  line(u, ((135, 25), (135, 650)), color: ink, w: 2.0pt)
  line(u, ((135, 650), (735, 650)), color: ink, w: 2.0pt)
  for v in (10, 20, 30, 40) {
    line(u, ((135, Yt(v)), (148, Yt(v))), color: ink, w: 1.5pt)
    txt(u, 122, Yt(v), str(v), size: 8.5pt, anchor: "east")
  }
  for i in range(XT.len()) {
    if XT.at(i) in (2, 5, 10, 20) or XT.at(i) == 2 {
      // 仅标注原始轴上的刻度数字
    }
  }
  // 只标注 2,5,10,20
  for (v, px) in ((2, 200), (5, 360), (10, 500), (20, 690)) {
    line(u, ((px, 650), (px, 640)), color: ink, w: 1.5pt)
    txt(u, px, 680, str(v), size: 8.5pt)
  }
  txt(u, 420, 718, [候选项数量], size: 11pt)
  txt(u, 60, 330, [响应时间（秒）], size: 9.75pt, rot: -90deg)

  // 上幅散点
  for ci in range(cols.len()) {
    for xi in range(XT.len()) {
      let xv = XT.at(xi)
      let xpx = XP.at(xi)
      for rep in range(2) {
        let rx = xpx + 6 * calc.sin(xi * 2.3 + ci * 1.4 + rep * 1.7)
        let base = 4.8 + 1.9 * calc.log(xv, base: 2.2) + 1.2 * xi / 3
        let a = calc.abs(calc.sin(xi * 1.7 + ci * 0.9 + rep * 2.1))
        let b = calc.cos(xi * 2.6 + ci * 1.9 + rep * 0.8)
        let yy = base * (0.55 + 1.25 * a) + 1.1 * b
        // 红色在较大候选数时有若干高值离群点
        if ci == 0 and xi >= 3 and calc.sin(xi * 3.1 + rep) > 4.0 { yy = yy + 18 }
        if yy < 3 { yy = 3 }
        if yy > 41 { yy = 41 }
        mark(u, "plus", rx, Yt(yy), s: 7.5, color: cols.at(ci), w: 1.9pt)
      }
    }
  }
  // 上幅回归线（黑线居中，两条黄线在其上下）
  line(u, ((200, Yt(6.5)), (690, Yt(17.2))), color: ink, w: 1.8pt)
  line(u, ((200, Yt(5.7)), (690, Yt(16.2))), color: rgb("#e0e000"), w: 1.8pt)
  line(u, ((200, Yt(7.4)), (690, Yt(18.6))), color: rgb("#e0e000"), w: 1.8pt)

  // ============ 下幅：准确率 ============
  let Yb(v) = 1400 - v * 600
  line(u, ((135, 770), (135, 1400)), color: ink, w: 2.0pt)
  line(u, ((135, 1400), (735, 1400)), color: ink, w: 2.0pt)
  for v in (0.2, 0.4, 0.6, 0.8, 1.0) {
    line(u, ((135, Yb(v)), (148, Yb(v))), color: ink, w: 1.5pt)
    txt(u, 122, Yb(v), str(v), size: 8.5pt, anchor: "east")
  }
  for (v, px) in ((2, 200), (5, 360), (10, 500), (20, 690)) {
    line(u, ((px, 1400), (px, 1390)), color: ink, w: 1.5pt)
    txt(u, px, 1430, str(v), size: 8.5pt)
  }
  txt(u, 420, 1470, [候选项数量], size: 11pt)
  txt(u, 58, 1090, [准确率], size: 11pt, rot: -90deg)

  // 下幅散点
  for ci in range(cols.len()) {
    for xi in range(XT.len()) {
      let xv = XT.at(xi)
      let xpx = XP.at(xi)
      for rep in range(2) {
        let rx = xpx + 6 * calc.sin(xi * 2.1 + ci * 1.3 + rep * 1.9)
        let base = 0.92 - 0.035 * xi + 0.06 * calc.sin(xi * 1.5 + ci * 0.8)
        let a = calc.sin(xi * 2.3 + ci * 1.7 + rep * 2.5)
        let yy = base + 0.27 * a
        if yy < 0.15 { yy = 0.15 }
        if yy > 1.0 { yy = 1.0 }
        mark(u, "plus", rx, Yb(yy), s: 7.5, color: cols.at(ci), w: 1.9pt)
      }
    }
  }
  // 下幅回归线（黑线、黄线）
  line(u, ((200, Yb(0.84)), (690, Yb(0.49))), color: ink, w: 1.8pt)
  line(u, ((200, Yb(0.80)), (690, Yb(0.53))), color: rgb("#e0e000"), w: 1.8pt)
  line(u, ((200, Yb(0.86)), (690, Yb(0.55))), color: rgb("#e0e000"), w: 1.8pt)
})
