// 图 3.49 TDMA 帧结构：帧同步、时隙与保护时间
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 272 / 816, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(816, 272, wcm: 14)
  bg()
  // 顶部 Frame period 双向箭头
  arr(20, 20, 760, 20, lw: 0.9, both: true, scale: 0.3)
  txt(390, 10, [Frame period], px: 20)
  // 帧结构块
  let blocks = (
    (20, 62, "Frame\nsync"),
    (80, 132, "Frame\ngap"),
    (146, 232, "Slice 0"),
    (238, 324, "Slice 1"),
    (330, 368, "..."),
    (374, 480, "Slice n-1"),
    (486, 548, "Frame\nsync"),
  )
  for b in blocks {
    rect(b.at(0), 42, b.at(1), 94, fill: rgb("#eef6ee"), stroke: ink, lw: 0.8)
    txt((b.at(0) + b.at(1)) / 2, 68, b.at(2), px: 18)
  }
  // 下方放大：Message & Gap / Guard time / Time slice
  rect(190, 122, 380, 168, fill: white, stroke: ink, lw: 0.8)
  txt(285, 145, [Message & Gap], px: 20)
  rect(380, 122, 500, 168, fill: white, stroke: ink, lw: 0.8)
  txt(440, 145, [Guard\ntime], px: 18)
  // Time slice 双向箭头
  arr(190, 188, 500, 188, lw: 0.9, both: true, scale: 0.3)
  txt(345, 208, [Time slice], px: 20)
  // 连接线
  pl(((330, 94), (260, 120)), lw: 0.8)
  pl(((368, 94), (400, 120)), lw: 0.8)
})
