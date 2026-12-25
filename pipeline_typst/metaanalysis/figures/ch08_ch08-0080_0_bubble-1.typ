// ============================================================
// 图 8.5 元回归气泡图（发表年份 vs 标准化均数差）
// 原图：ch08_ch08-0080_0_bubble-1.png（1536×1344）
// 气泡大小表示研究权重，斜线为元回归拟合线。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1800
#let H = 1344
#let k = kit(W, H, wcm: 14.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let dot = k.dot

#set page(width: 14.0cm, height: 14.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.6pt, lang: "zh", region: "cn")

// 研究气泡：(x, y, 半径, 标签, 标签 x, 标签 y)
#let bubbles = (
  (1132, 185, 18, [DanitzOrsillo], 1045, 185),
  (1150, 360, 24, [Shapiro et al.], 1085, 360),
  (1418, 465, 16, [Kang et al.], 1340, 465),
  (1225, 780, 25, [Call et al.], 1470, 760),
  (1395, 772, 27, [Gallego et al.], 1490, 800),
  (1330, 873, 17, [Phang et al.], 1470, 840),
  (1235, 823, 18, [Frogeli et al.], 1470, 880),
  (1235, 850, 18, [Warnecke et al.], 1470, 920),
  (1190, 834, 16, [Song & Lindquist], 720, 790),
  (1005, 878, 14, [Hazlett-Stevens & Oren], 720, 830),
  (1105, 884, 12, [Ratanasiripong], 720, 870),
  (860, 933, 13, [Rasanen et al.], 720, 910),
  (980, 939, 14, [Frazier et al.], 720, 950),
  (780, 955, 16, [Lever Taylor et al.], 720, 990),
  (780, 977, 18, [Cavanagh et al.], 720, 1030),
  (795, 1071, 24, [de Vibe et al.], 720, 1070),
  (325, 1016, 18, [Hintz et al.], 235, 1015),
  (200, 1115, 14, [Kuhlmann et al.], 170, 1118),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 绘图边框 ----
  draw.rect(P(158, 152), P(1450, 1128), fill: none, stroke: st(ink, 1.0pt))

  // ---- 回归斜线 ----
  ln((205, 1112), (1408, 728), stroke: st(ink, 1.2pt))

  // ---- 气泡 ----
  for b in bubbles {
    let (x, y, r, lab, lx, ly) = b
    dot(x, y, r, fill: rgb("#9e9e9e"), stroke: st(ink, 1.1pt))
  }
  // ---- 引线与标签（左列右对齐、右列左对齐，错开排布避免重叠） ----
  for b in bubbles {
    let (x, y, r, lab, lx, ly) = b
    if lx > 1400 {
      ln((lx - 3, ly), (x + r, y), stroke: st(rgb("#999999"), 0.4pt))
      txt(lx, ly, lab, size: 6.0pt, anchor: "west")
    } else {
      ln((lx + 3, ly), (x - r, y), stroke: st(rgb("#999999"), 0.4pt))
      txt(lx, ly, lab, size: 6.0pt, anchor: "east")
    }
  }

  // ---- 坐标刻度 ----
  for (x, lab) in ((220, "1980"), (505, "1990"), (790, "2000"), (1076, "2010"), (1362, "2020")) {
    ln((x, 1128), (x, 1150), stroke: st(ink, 0.9pt))
    txt(x, 1190, lab, size: 9pt)
  }
  for (y, lab) in ((900, "0.5"), (610, "1.0"), (345, "1.5")) {
    ln((136, y), (158, y), stroke: st(ink, 0.9pt))
    txt(100, y, lab, size: 9pt, angle: -90deg)
  }
  txt(790, 1285, [协变量年份], size: 10pt)
  txt(28, 640, [标准化均数差], size: 10pt, angle: -90deg)
})
