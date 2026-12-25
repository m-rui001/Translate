// =============================================================
// 图 ch07_fig6 —— 受试者与模型匹配/不匹配时目标场强差异箱线图及 Welch/Levene 检验
// 原图：ch07_fig6.jpg（1200×1216）
// 说明：示意结构按原图量取；曲线/示意形态为手工编码的矢量近似。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 1200
#let H = 1216
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 5.0pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  
  let blue = rgb("#8296b0"); let pink = rgb("#c99a96")
  // 面板 a
  txt(450, 24, "IDLPFC 8 通道（单通道/总电流上限）=（1 mA，2 mA）", size: 12.4pt)
  txt(8, 50, "a", size: 16.1pt, weight: "bold")
  axes(k, 135, 50, 1185, 565, (0, 2), (0.04, 0.14), xticks: (), yticks: (0.04,0.06,0.08,0.10,0.12,0.14), ylabel: "法向电场 ⟨En⟩ (V/m)", label-size: 8.7pt, tick-size: 7.4pt, ylab-pad: 70)
  // 两组箱线图：0.25 和 0.50
  for (gx, b1, b2) in ((420, (0.060,0.065,0.067,0.069,0.053,0.055), (0.052,0.060,0.071,0.091,0.039,0.040)), (960, (0.079,0.085,0.093,0.097,0.073,0.075), (0.077,0.085,0.094,0.105,0.062,0.060))) {
    let mb = mapf(135, 50, 1185, 565, (0, 2), (0.04, 0.14))
    for (off, tup, fillc) in ((-70, b1, blue), (70, b2, pink)) {
      let x0 = gx + off - 55; let x1 = gx + off + 55
      rect(x0, (mb.y)(tup.at(2)), x1, (mb.y)(tup.at(3)), fill: fillc, stroke: st(rgb("#555555"), 1pt))
      ln((x0, (mb.y)(tup.at(1))), (x1, (mb.y)(tup.at(1))), stroke: st(rgb("#555555"), 1.5pt))
      ln((gx+off, (mb.y)(tup.at(3))), (gx+off, (mb.y)(tup.at(4))), stroke: st(rgb("#555555"), 1pt))
      ln((gx+off - 30, (mb.y)(tup.at(4))), (gx+off+30, (mb.y)(tup.at(4))), stroke: st(rgb("#555555"), 1pt))
      ln((gx+off, (mb.y)(tup.at(1))), (gx+off, (mb.y)(tup.at(5))), stroke: st(rgb("#555555"), 1pt))
      ln((gx+off - 30, (mb.y)(tup.at(5))), (gx+off+30, (mb.y)(tup.at(5))), stroke: st(rgb("#555555"), 1pt))
    }
  }
  // 显著性括号
  for (x0, x1, y, lab) in ((420, 960, 0.120, "Welch p = 7.57e-04"), (420, 960, 0.132, "Welch p = 4.27e-09"), (495, 635, 0.099, "Welch p = 0.792"), (495, 635, 0.088, "Levene p = 0.044"), (890, 1030, 0.109, "Welch p = 0.651"), (890, 1030, 0.112, "Levene p = 0.733")) {
    let m = mapf(135, 50, 1185, 565, (0, 2), (0.04, 0.14))
    ln((x0, (m.y)(y)), (x1, (m.y)(y)), stroke: st(ink, 1pt))
    ln((x0, (m.y)(y)), (x0, (m.y)(y - 0.002)), stroke: st(ink, 1pt)); ln((x1, (m.y)(y)), (x1, (m.y)(y - 0.002)), stroke: st(ink, 1pt))
    txt((x0+x1)/2, (m.y)(y) - 12, lab, size: 8.1pt)
  }
  txt(430, 610, "目标 En = 0.25 V/m", size: 9.3pt); txt(985, 610, "目标 En = 0.50 V/m", size: 9.3pt)
  // 面板 b
  txt(450, 650, "IDLPFC 8 通道（单通道/总电流上限）=（2 mA，4 mA）", size: 12.4pt)
  txt(8, 672, "b", size: 16.1pt, weight: "bold")
  axes(k, 135, 672, 1185, 1190, (0, 2), (0.05, 0.25), xticks: (), yticks: (0.05,0.10,0.15,0.20,0.25), ylabel: "法向电场 ⟨En⟩ (V/m)", label-size: 8.7pt, tick-size: 7.4pt, ylab-pad: 70)
  for (gx, b1, b2) in ((420, (0.066,0.072,0.075,0.083,0.067,0.071), (0.058,0.068,0.075,0.122,0.040,0.042)), (960, (0.106,0.122,0.126,0.128,0.111,0.114), (0.102,0.120,0.132,0.176,0.085,0.090))) {
    let mb = mapf(135, 672, 1185, 1190, (0, 2), (0.05, 0.25))
    for (off, tup, fillc) in ((-70, b1, blue), (70, b2, pink)) {
      let x0 = gx + off - 55; let x1 = gx + off + 55
      rect(x0, (mb.y)(tup.at(2)), x1, (mb.y)(tup.at(3)), fill: fillc, stroke: st(rgb("#555555"), 1pt))
      ln((x0, (mb.y)(tup.at(1))), (x1, (mb.y)(tup.at(1))), stroke: st(rgb("#555555"), 1.5pt))
      ln((gx+off, (mb.y)(tup.at(3))), (gx+off, (mb.y)(tup.at(4))), stroke: st(rgb("#555555"), 1pt))
      ln((gx+off - 30, (mb.y)(tup.at(4))), (gx+off+30, (mb.y)(tup.at(4))), stroke: st(rgb("#555555"), 1pt))
      ln((gx+off, (mb.y)(tup.at(1))), (gx+off, (mb.y)(tup.at(5))), stroke: st(rgb("#555555"), 1pt))
      ln((gx+off - 30, (mb.y)(tup.at(5))), (gx+off+30, (mb.y)(tup.at(5))), stroke: st(rgb("#555555"), 1pt))
    }
  }
  for (x0, x1, y, lab) in ((420, 960, 0.210, "Welch p = 5.80e-07"), (420, 960, 0.240, "Welch p = 8.04e-11"), (495, 635, 0.138, "Welch p = 0.651"), (495, 635, 0.128, "Levene p = 0.023"), (890, 1030, 0.196, "Welch p = 0.815"), (890, 1030, 0.200, "Levene p = 0.039")) {
    let m = mapf(135, 672, 1185, 1190, (0, 2), (0.05, 0.25))
    ln((x0, (m.y)(y)), (x1, (m.y)(y)), stroke: st(ink, 1pt))
    ln((x0, (m.y)(y)), (x0, (m.y)(y - 0.003)), stroke: st(ink, 1pt)); ln((x1, (m.y)(y)), (x1, (m.y)(y - 0.003)), stroke: st(ink, 1pt))
    txt((x0+x1)/2, (m.y)(y) - 12, lab, size: 8.1pt)
  }
  txt(430, 1235, "目标 En = 0.25 V/m", size: 9.3pt); txt(985, 1235, "目标 En = 0.50 V/m", size: 9.3pt)
  rect(880, 1010, 1180, 1100, fill: rgb("#f7f7f7"), stroke: st(rgb("#999999"), 0.8pt))
  rect(895, 1030, 960, 1050, fill: blue, stroke: st(ink, 0.8pt)); txt(970, 1040, "被试 ID = 配置 ID", size: 8.1pt, anchor: "west")
  rect(895, 1065, 960, 1085, fill: pink, stroke: st(ink, 0.8pt)); txt(970, 1075, "被试 ID ≠ 配置 ID", size: 8.1pt, anchor: "west")
})
