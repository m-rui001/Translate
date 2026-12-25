// ============================================================
// 图 10.5 聚类自助法（wild bootstrap）结果图：Naive-F 统计量密度
// 原图：ch10_ch10-0223_0_unnamed-chunk-299-1.png（960×576）
// 黑色密度曲线在虚线（F = 5.5）左侧的面积为 p 值区域。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gridc

#let W = 960
#let H = 576
#let k = kit(W, H, wcm: 11.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 11.0cm, height: 11.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 映射：x 0→146, 20→342；y 0→465, 0.05→300
#let px(x) = 146 + x * 9.8
#let py(y) = 465 - y * 3300

#let curve = (
  (0.0, 0.105), (1.5, 0.120), (3.0, 0.132), (4.5, 0.137), (6.0, 0.125), (7.5, 0.105),
  (9.0, 0.082), (10.5, 0.062), (12.0, 0.047), (14.0, 0.034), (16.0, 0.023),
  (18.0, 0.016), (20.0, 0.013), (22.0, 0.010), (24.0, 0.011), (26.5, 0.0145),
  (29.0, 0.0125), (32.0, 0.011), (35.0, 0.008), (38.0, 0.006), (42.0, 0.0045),
  (46.0, 0.0035), (49.0, 0.003), (51.0, 0.0035), (55.0, 0.004), (59.0, 0.0025),
  (63.0, 0.002), (67.0, 0.0018), (71.0, 0.001), (75.0, 0.0008), (79.0, 0.0006), (82.0, 0.0004),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 网格 ----
  for x in (146, 244, 342, 440, 538, 636, 734, 832, 930) {
    ln((x, 10), (x, 500), stroke: st(gridc, 0.8pt))
  }
  for y in (52, 135, 217, 300, 382, 465) {
    ln((95, y), (945, y), stroke: st(gridc, 0.8pt))
  }

  // ---- 阴影区域（曲线左侧至 x=5.5） ----
  let left = curve.filter(q => q.at(0) <= 5.5)
  let shadow = ((px(0), py(0)),) + left.map(q => (px(q.at(0)), py(q.at(1)))) + ((px(5.5), py(0)),)
  draw.line(..shadow.map(q => P(q.at(0), q.at(1))), fill: rgb("#cfe8f0"), stroke: none, close: true)

  // ---- 密度曲线 ----
  draw.line(..curve.map(q => P(px(q.at(0)), py(q.at(1)))), stroke: st(ink, 2.0pt))

  // ---- 虚线（F = 5.5） ----
  draw.line(P(px(5.5), 28), P(px(5.5), 492), stroke: st(ink, 2.0pt), dash: (7pt, 6pt))

  // ---- 坐标轴与刻度 ----
  ln((95, 10), (95, 500), stroke: st(ink, 0pt))
  for (x, lab) in ((146, "0"), (342, "20"), (538, "40"), (734, "60"), (930, "80")) {
    ln((x, 465), (x, 475), stroke: st(ink, 1.0pt))
    txt(x, 505, lab, size: 13pt)
  }
  for (y, lab) in ((465, "0.00"), (300, "0.05"), (135, "0.10")) {
    ln((85, y), (95, y), stroke: st(ink, 1.0pt))
    txt(75, y, lab, size: 13pt, anchor: "east")
  }
  txt(30, 290, [Density], size: 15pt, angle: -90deg)
  txt(520, 548, [Naive-F statistic], size: 16pt)
})
