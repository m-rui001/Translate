// 图 6.17  任务环境与机器人类型之间的双因素交互作用
// 原图 1358×798
#import "_kit.typ": *
#fig(1358, 798, wcm: 14, h => {
  let (P, rect, txt, ln, pl) = (h.P, h.rect, h.txt, h.ln, h.pl)
  let bgc = rgb("#ebebeb")
  let purple = rgb("#5d3a6e")
  let green = rgb("#43b581")
  let sans = "Arial"
  let X0 = 60
  let X1 = 1110
  let Y0 = 10
  let B = 700
  rect(X0, Y0, X1, B, fill: bgc, stroke: none)
  // y 值 1..7 映射到 700..55
  let Y(v) = B - (v - 1) * (645 / 6)
  for v in range(2, 8) {
    ln((X0, Y(v)), (X1, Y(v)), stroke: st(white, 1.4pt))
  }
  // 三组柱中心
  let centers = (170, 400, 630, 860, 1075)  // 实际每对：Air(170,300), Land(400,535), Water(630,770)?? 重新按原图
  // 原图柱 x 位置：UAV/Air 160-285，UGV/Air 295-420；Land 500-625, 630-755；Water 830-955, 970-1095
  let bars = (
    (160, 285, 2.93, 1.45, 4.42, purple, 0),
    (295, 420, 5.08, 3.74, 6.44, green, 1),
    (500, 625, 5.13, 3.64, 6.60, purple, 0),
    (630, 755, 3.20, 1.84, 4.56, green, 1),
    (830, 955, 6.17, 5.34, 6.98, purple, 0),
    (970, 1095, 6.02, 5.24, 6.70, green, 1),
  )
  for (x0, x1, h, lo, hi, col, idx) in bars {
    // 柱体填充与描边
    rect(x0, Y(h), x1, B, fill: col, stroke: st(col, 2pt))
    // 斜线阴影（浅色）
    let ytop = Y(h)
    for k in range(0, 30) {
      let xx = x0 + k * 16
      let p0 = (xx, B)
      let p1 = (xx + 46, ytop)
      // 粗略裁剪到柱内
      if xx + 46 <= x1 {
        ln((xx, B), (xx + 46, ytop), stroke: st(rgb("#ffffff"), 0.8pt))
      }
    }
    // 误差棒（细线 + 端帽）
    let cx = (x0 + x1) / 2
    ln((cx, Y(lo)), (cx, Y(hi)), stroke: st(col, 1.8pt))
    ln((cx - 16, Y(lo)), (cx + 16, Y(lo)), stroke: st(col, 1.8pt))
    ln((cx - 16, Y(hi)), (cx + 16, Y(hi)), stroke: st(col, 1.8pt))
  }
  // 交互作用虚线
  let line-pts(col, ys) = {
    let xs = (222, 563, 893)
    for i in range(0, 2) {
      ln((xs.at(i), Y(ys.at(i))), (xs.at(i + 1), Y(ys.at(i + 1))), stroke: st(col, 2pt, dash: "dashed"))
    }
  }
  line-pts(purple, (2.93, 5.13, 6.17))
  line-pts(green, (5.08, 3.20, 6.02))
  // 坐标刻度与标签
  for v in range(1, 8) {
    txt(48, Y(v) + 6, str(v), size: 9.5pt, anchor: "east", font: sans)
  }
  for (cx, lab) in ((290, "Air"), (627, "Land"), (962, "Water")) {
    txt(cx, 738, lab, size: 10pt, font: sans)
  }
  txt(585, 780, [任务环境], size: 11pt, weight: "bold", font: sans)
  txt(34, 360, [平均任务难度], size: 11pt, angle: -90deg, weight: "bold", font: sans)
  // 图例
  txt(1126, 292, [机器人类型], size: 9.5pt, weight: "bold", font: sans, anchor: "west")
  rect(1127, 322, 1154, 344, fill: purple, stroke: st(ink, 1pt))
  txt(1164, 333, [无人机], size: 9pt, anchor: "west", font: sans)
  rect(1127, 358, 1154, 380, fill: green, stroke: st(ink, 1pt))
  txt(1164, 369, [地面无人车], size: 9pt, anchor: "west", font: sans)
})
