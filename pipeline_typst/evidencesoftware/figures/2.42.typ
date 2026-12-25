// 图 2.42 —— 专家、中级与初学者在 5 次试验中的召回行数（上下两面板）
// 原图：figures/2.42.png（745×1580）
// 说明：绿色=专家，蓝色=中级，红色=初学者；上下面板对应两种比例条件。
#import "hug13_kit.typ": *

#fig(745, 1580, wcm: 10.5, (u, P) => {
  let X = lin(0.8, 5.16, 100, 720)
  let grnc = rgb("#00ff00")
  let bluc = rgb("#0000ff")
  let redc = rgb("#ff0000")
  let exp1 = ((1, 6.6), (2, 16.8), (3, 17.2), (4, 15.7), (5, 19.6))
  let mid1 = ((1, 4.8), (2, 7.1), (3, 10.2), (4, 12.1), (5, 14.7))
  let nov1 = ((1, 3.3), (2, 4.1), (3, 5.5), (4, 6.3), (5, 7.9))
  let exp2 = ((1, 2.6), (2, 3.9), (3, 6.9), (4, 8.5), (5, 9.4))
  let mid2 = ((1, 2.9), (2, 2.8), (3, 4.2), (4, 7.1), (5, 7.7))
  let nov2 = ((1, 1.4), (2, 2.3), (3, 5.3), (4, 5.05), (5, 6.4))

  let panel(yaxis-top, yaxis-bot, ymin, ymax, d-expert, d-mid, d-nov) = {
    let Y(v) = yaxis-bot - (v - ymin) / (ymax - ymin) * (yaxis-bot - yaxis-top)
    line(u, ((100, yaxis-top), (100, yaxis-bot)), color: ink, w: 1.5pt)
    line(u, ((100, yaxis-bot), (720, yaxis-bot)), color: ink, w: 1.5pt)
    for v in (5, 10, 15, 20) {
      line(u, ((100, Y(v)), (109, Y(v))), color: ink, w: 1.3pt)
      txt(u, 88, Y(v), str(v), size: 8.5pt, anchor: "east")
    }
    for xv in (1, 2, 3, 4, 5) {
      line(u, ((X(xv), yaxis-bot), (X(xv), yaxis-bot + 8)), color: ink, w: 1.3pt)
      txt(u, X(xv), yaxis-bot + 30, str(xv), size: 8.5pt)
    }
    txt(u, 410, yaxis-bot + 58, [试验], size: 11pt)
    txt(u, 52, (yaxis-top + yaxis-bot) / 2, [召回行数], size: 9.75pt, rot: -90deg)
    let draw-d(d, col) = {
      line(u, d.map(p => (X(p.at(0)), Y(p.at(1)))), color: col, w: 1.7pt)
      for p in d {
        mark(u, "plus", X(p.at(0)), Y(p.at(1)), s: 7, color: col, w: 2.0pt)
      }
    }
    draw-d(d-expert, grnc)
    draw-d(d-mid, bluc)
    draw-d(d-nov, redc)
    // 图例
    let y0 = yaxis-top + 35
    let lg = (("专家", grnc), ("中级", bluc), ("初学者", redc))
    for i in range(lg.len()) {
      swatch(u, 132, y0 + i * 42, 27, fill: lg.at(i).at(1), color: ink, w: 1.9pt)
      txt(u, 230, y0 + i * 42 + 14, lg.at(i).at(0), size: 11pt, anchor: "west")
    }
  }
  panel(25, 650, 1, 21, exp1, mid1, nov1)
  panel(900, 1495, 1, 21, exp2, mid2, nov2)
})
