// 图 2.68 —— 不同时间尺度（1、2、3、4、5、10 年）下的归一化天数
// 原图：figures/2.68.png（747×748）
// 说明：多种颜色的“+”标记与折线表示不同条件/系列，纵轴为归一化天数。
#import "hug13_kit.typ": *

#fig(747, 748, wcm: 10.5, (u, P) => {
  let xs = (1, 2, 3, 4, 5, 10)
  let XT = (1, 2, 3, 4, 5, 10)
  let XP = (145, 200, 258, 320, 385, 700)
  let X(v) = {
    let idx = xs.position(v)
    XP.at(idx)
  }
  let Y(v) = 635 - v * 54.7
  // 各颜色系列（按 1,2,3,4,5,10 年的值）
  let series = (
    (rgb("#80ff00"), (1.0, 1.55, 2.6, 3.3, 3.7, 4.35)),
    (rgb("#00ff00"), (0.95, 1.75, 2.3, 2.95, 3.05, 3.35)),
    (rgb("#00ffff"), (0.9, 1.35, 1.55, 2.05, 2.5, 3.0)),
    (rgb("#ff0000"), (1.0, 1.9, 2.2, 2.5, 3.05, 4.0)),
    (rgb("#0000ff"), (1.05, 1.7, 3.4, 4.05, 5.15, 6.65)),
    (rgb("#ff00ff"), (1.0, 1.95, 3.0, 3.85, 5.05, 9.8)),
    (rgb("#e0e000"), (1.0, 1.45, 1.55, 1.6, 1.65, 1.45)),
    (rgb("#8000ff"), (1.0, 1.1, 1.35, 1.35, 1.35, 1.25)),
    (rgb("#ff8000"), (1.0, 1.55, 1.5, 1.65, 1.75, 1.95)),
    (rgb("#ff80c0"), (1.0, 1.9, 2.9, 3.85, 6.05, 9.9)),
    (rgb("#0080c0"), (0.95, 1.5, 3.3, 4.0, 5.4, 4.4)),
  )
  for s in series {
    let col = s.at(0)
    let vals = s.at(1)
    let pts = ()
    for i in range(vals.len()) {
      pts.push((XP.at(i), Y(vals.at(i))))
    }
    line(u, pts, color: col, w: 2.0pt)
    for p in pts {
      mark(u, "plus", p.at(0), p.at(1), s: 10, color: col, w: 2.4pt)
    }
  }
  // 坐标轴
  line(u, ((145, 20), (145, 635)), color: ink, w: 2.0pt)
  line(u, ((145, 635), (735, 635)), color: ink, w: 2.0pt)
  for i in range(xs.len()) {
    line(u, ((XP.at(i), 635), (XP.at(i), 625)), color: ink, w: 1.5pt)
    txt(u, XP.at(i), 670, str(xs.at(i)), size: 8.5pt)
  }
  for v in (0, 2, 4, 6, 8, 10) {
    line(u, ((145, Y(v)), (158, Y(v))), color: ink, w: 1.5pt)
    txt(u, 130, Y(v), str(v), size: 8.5pt, anchor: "east")
  }
  txt(u, 430, 712, [年], size: 11pt)
  txt(u, 62, 330, [天数（归一化）], size: 8.5pt, rot: -90deg)
})
