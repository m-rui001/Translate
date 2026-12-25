// =====================================================================
// p124_0 —— 产羔时母羊体况评分与羔羊存活率关系散点图
// 原图：p124_0.jpg（980×538）
// 内容：横轴 Ewe condition score at lambing 1–5，纵轴 Lamb survival (%) 30–100；
//       蓝色散点（7 个）与橙色散点（7 个）各配一条黑色点状回归线。
// 说明：散点中心由原图彩色像素连通域定位，坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 980
#let H = 538
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.5pt, lang: "zh", region: "cn")

#let c-blue = rgb("#1f6fd0")
#let c-orange = rgb("#d06020")
#let axis-col = rgb("#b0b0b0")

// 蓝色散点（像素坐标）
#let blue = ((199, 374), (304, 342), (410, 279), (516, 231), (621, 212), (726, 162), (832, 156))
// 橙色散点（像素坐标）
#let orange = ((198, 112), (304, 104), (410, 100), (516, 94), (620, 92), (726, 92), (832, 90))

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标轴 ----------------
  draw.line(P(85, 494), P(930, 494), stroke: st(axis-col, 0.9pt))
  draw.line(P(85, 494), P(85, 35), stroke: st(axis-col, 0.9pt))
  // x 轴刻度 1–5
  let xt = ((85, "1"), (295, "2"), (505, "3"), (710, "4"), (920, "5"))
  for t in xt {
    draw.line(P(t.at(0), 494), P(t.at(0), 503), stroke: st(axis-col, 0.9pt))
    txt(t.at(0), 512, t.at(1), size: 8pt)
  }
  // y 轴刻度 30–100 每 10
  for i in range(0, 8) {
    let v = 30 + i * 10
    let y = 494 - (v - 30) * 6.443
    draw.line(P(76, y), P(85, y), stroke: st(axis-col, 0.9pt))
    txt(68, y, str(v), size: 8pt, anchor: "east")
  }
  // 轴标题
  txt(520, 532, [产羔时母羊体况评分], size: 8.8pt)
  txt(22, 262, [羔羊存活率（%）], size: 9pt, angle: -90deg)

  // ---------------- 点状回归线 ----------------
  draw.line(P(195, 120), P(895, 82), stroke: st(ink, 1.6pt, dash: (array: (1.6pt, 2.4pt))))
  draw.line(P(196, 389), P(896, 149), stroke: st(ink, 1.6pt, dash: (array: (1.6pt, 2.4pt))))

  // ---------------- 散点 ----------------
  for p in orange {
    circle(p.at(0), p.at(1), 4.6, fill: c-orange, stroke: st(c-orange, 0.6pt))
  }
  for p in blue {
    circle(p.at(0), p.at(1), 4.6, fill: c-blue, stroke: st(c-blue, 0.6pt))
  }
})
