// 图 3.25 —— 惩罚点数的四种响应模式（仅图表）
// 原图：figures/3.25.png（1719×1663）
#import "hug13_kit.typ": *

#fig(770, 790, wcm: 7.8, (u, P) => {
  // ============ 右下：惩罚点数 vs 合作者规范 ============
  let x0 = 115
  let x1 = 735
  let y0 = 645
  let y1 = 60
  let X(v) = x0 + v / 100 * (x1 - x0)
  let Y(v) = y0 - (v - 0.5) / 6.0 * (y0 - y1)
  line(u, ((x0, y1 - 20), (x0, y0)), color: ink, w: 2.0pt)
  line(u, ((x0, y0), (x1, y0)), color: ink, w: 2.0pt)
  for v in (0, 20, 40, 60, 80, 100) {
    line(u, ((X(v), y0), (X(v), y0 + 12)), color: ink, w: 1.4pt)
    txt(u, X(v), y0 + 42, str(v), size: 8pt)
  }
  for v in (1, 2, 3, 4, 5, 6) {
    line(u, ((x0, Y(v)), (x0 - 12, Y(v))), color: ink, w: 1.4pt)
    txt(u, x0 - 22, Y(v), str(v), size: 8pt, anchor: "east")
  }
  txt(u, (x0 + x1) / 2, y0 + 95, [合作者规范（%）], size: 9pt)
  txt(u, x0 - 75, (y0 + y1) / 2, [惩罚点数], size: 9pt, rot: -90deg)

  let curves = (
    (red, ((5,5.35),(20,5.35),(40,5.35),(60,5.32),(80,5.30),(90,5.30),(95,5.30))),
    (rgb("#60e000"), ((5,1.8),(20,2.3),(30,2.8),(40,3.3),(50,3.9),(60,4.3),(70,4.9),(80,5.1),(90,5.8),(95,6.3))),
    (cyan, ((5,5.55),(20,4.9),(30,4.0),(40,3.3),(50,2.8),(60,2.5),(70,2.0),(80,1.5),(90,0.8),(95,0.75))),
    (rgb("#8000e0"), ((5,3.6),(20,3.8),(30,4.0),(40,4.2),(50,3.8),(60,4.1),(70,4.4),(80,4.4),(90,4.4),(95,5.1))),
  )
  for c in curves {
    line(u, c.at(1).map(p => (X(p.at(0)), Y(p.at(1)))), color: c.at(0), w: 2.2pt)
    for p in c.at(1) {
      mark(u, "plus", X(p.at(0)), Y(p.at(1)), s: 10, color: c.at(0), w: 2.4pt)
    }
  }
  // 图例
  let lg = (("固定惩罚", red), ("增加", rgb("#60e000")), ("递减", cyan), ("其他模式", rgb("#8000e0")))
  for i in range(lg.len()) {
    let yy = y0 - 205 + i * 50
    swatch(u, x0 + 45, yy, 28, fill: lg.at(i).at(1), color: ink, w: 2.0pt)
    txt(u, x0 + 125, yy + 19, lg.at(i).at(0), size: 8pt, anchor: "west")
  }
})
