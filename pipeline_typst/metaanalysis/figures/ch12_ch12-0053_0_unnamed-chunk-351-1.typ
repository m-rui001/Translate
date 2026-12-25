// ============================================================
// 图 12.5 统计图形：网络比较数量 C = S(S−1)/2 随治疗数 S 的二次增长
// 原图：ch12_ch12-0053_0_unnamed-chunk-351-1.png（768×576）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 768
#let H = 576
#let k = kit(W, H, wcm: 9.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 9.0cm, height: 9.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 映射：S 0→131, 20→721；C 0→473, 150→97
#let px(s) = 131 + s * (721 - 131) / 20
#let py(c) = 473 - c * (473 - 97) / 150

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 曲线 ----
  let pts = range(0, 101).map(i => {
    let s = i / 100 * 20
    (px(s), py(s * (s - 1) / 2))
  })
  draw.line(..pts.map(q => P(q.at(0), q.at(1))), stroke: st(ink, 3.6pt))

  // ---- 公式标注 ----
  txt(340, 120, [$C = S (S - 1) / 2$], size: 20pt)

  // ---- 坐标轴 ----
  ln((131, 10), (131, 495), stroke: st(ink, 1.4pt))
  ln((131, 473), (755, 473), stroke: st(ink, 1.4pt))
  for (c, lab) in ((0, "0"), (50, "50"), (100, "100"), (150, "150")) {
    ln((121, py(c)), (131, py(c)), stroke: st(ink, 1.2pt))
    txt(105, py(c), lab, size: 14pt, anchor: "east")
  }
  for (s, lab) in ((0, "0"), (5, "5"), (10, "10"), (15, "15"), (20, "20")) {
    ln((px(s), 473), (px(s), 482), stroke: st(ink, 1.2pt))
    txt(px(s), 504, lab, size: 14pt)
  }
  txt(38, 255, [Number of comparisons (C)], size: 16pt, angle: -90deg)
  txt(420, 552, [Number of treatments/conditions in network (S)], size: 16pt)
})
