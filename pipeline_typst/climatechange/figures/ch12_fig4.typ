// =====================================================================
// 图 12-4 —— 2010–2021 年美国公众“全球变暖六类人群”比例变化
// 原图：figures/ch12_fig4.png（1122×672）
// 六类：Alarmed、Concerned、Cautious、Doubtful、Dismissive、Disengaged。
// 纵轴：受访者百分比（0–40%）；横轴：年份 2010–2022。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1122
#let H = 672
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl, circle) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl, kit.circle)
#let u = kit.u

#set page(width: 16.87cm, height: 9.05cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let X(yr) = 82 + (yr - 2010) * (1012 - 82) / 12.0
#let Y(v) = 625 - v * (625 - 18) / 40.0

#let c-alarmed = rgb("#2f8fc8")
#let c-concerned = rgb("#2f9a4a")
#let c-cautious = rgb("#f0b020")
#let c-doubtful = rgb("#d9302a")
#let c-dismissive = rgb("#8a6a10")
#let c-disengaged = rgb("#9a9a9a")

#let series-data = (
  ("震惊", c-alarmed, (14, 12, 16, 14, 13, 12, 18, 18, 29, 31, 26, 33)),
  ("担忧", c-concerned, (31, 27, 29, 29, 31, 29, 34, 32, 30, 26, 29, 25)),
  ("谨慎", c-cautious, (23, 25, 25, 23, 23, 26, 23, 22, 17, 16, 19, 17)),
  ("怀疑", c-doubtful, (12, 15, 13, 14, 13, 15, 11, 12, 9, 10, 12, 10)),
  ("否定", c-dismissive, (11, 10, 8, 14, 13, 11, 9, 11, 9, 10, 8, 9)),
  ("不关心", c-disengaged, (10, 10, 9, 4, 7, 7, 5, 5, 5, 7, 6, 5)),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 水平网格与 y 刻度
  for v in range(0, 41, step: 5) {
    ln((82, Y(v)), (1012, Y(v)), stroke: st(rgb("#e0e0e0"), 0.8pt))
    ln((74, Y(v)), (82, Y(v)), stroke: st(rgb("#888888"), 1.0pt))
    txt(64, Y(v), str(v), size: 12pt, anchor: "east")
  }
  ln((82, 18), (82, 625), stroke: st(rgb("#888888"), 1.0pt))
  ln((82, 625), (1012, 625), stroke: st(rgb("#888888"), 1.0pt))

  // x 轴刻度与标签
  for yr in range(2010, 2023, step: 2) {
    ln((X(yr), 625), (X(yr), 634), stroke: st(rgb("#888888"), 1.0pt))
    txt(X(yr), 656, str(yr), size: 12pt)
  }
  txt(22, 330, [受访者占比], size: 11pt, angle: 90deg)

  // 各曲线
  for s in series-data {
    let vals = s.at(2)
    let pts = ()
    for i in range(vals.len()) {
      pts.push((X(2010 + i), Y(vals.at(i))))
    }
    pl(pts, stroke: st(s.at(1), 2.2pt))
    for p in pts {
      circle(p.at(0), p.at(1), 6, fill: s.at(1), stroke: none)
    }
  }

  // 右侧系列标签（按最后一年的数值放置）
  let labels = (("震惊", c-alarmed, 33), ("担忧", c-concerned, 25), ("谨慎", c-cautious, 17), ("怀疑", c-doubtful, 10), ("否定", c-dismissive, 8), ("不关心", c-disengaged, 5))
  for l in labels {
    txt(1035, Y(l.at(2)), l.at(0), size: 15pt, weight: "bold", fill: l.at(1), anchor: "west")
  }
})
