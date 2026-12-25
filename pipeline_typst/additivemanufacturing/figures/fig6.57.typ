// =====================================================================
// 图 6.57 —— 髋臼杯假体实物与术后 X 光片（矢量示意）
// 原图：figures/fig6.57.jpg（677×630）。两行：(a) 上行为髋臼杯
// 螺钉固定假体（正/反两面）与右上方骨盆 X 光片；(b) 下行为压配式
// 多孔髋臼杯与右下方 X 光片。图中文字：(a)、(b)、L、28 mm、
// 200 mm（及 X 光片内的 L 标记）。照片/X 光以灰阶矢量近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 677
#let H = 630
#let kit = kit(W, H, wcm: 13.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let g1 = rgb("#8a8a8a")
#let g2 = rgb("#b4b4b8")
#let g3 = rgb("#d8d8dc")
#let g4 = rgb("#5a5a5e")
#let bg = rgb("#f4f4f6")

// 髋臼杯实物（多孔杯 + 法兰耳 + 螺钉孔）
#let cup(cx, cy, s, open: false) = {
  // 半球杯体（深灰）
  ell(cx, cy, 66 * s, 58 * s, fill: g1, stroke: st(g4, 0.8pt))
  // 内侧凹面（浅灰）
  ell(cx + (if open { 6 * s } else { -4 * s }), cy - 6 * s, 46 * s, 40 * s, fill: g2, stroke: st(g4, 0.7pt))
  // 内孔（更浅）
  ell(cx + (if open { 10 * s } else { -2 * s }), cy - 8 * s, 26 * s, 22 * s, fill: g3, stroke: st(g4, 0.6pt))
  // 多孔表面纹理
  for k in range(45) {
    let a = k * 2.399
    let r = 8 + calc.rem(k * 37, 46)
    let px = cx + r * calc.cos(a) * 0.9
    let py = cy + r * calc.sin(a) * 0.8 + 8
    circle(px, py, 1.4 * s, fill: rgb("#4a4a4a"), stroke: none)
  }
  // 法兰耳（外伸耳片）
  pl(((cx - 86 * s, cy + 10 * s), (cx - 54 * s, cy + 2 * s), (cx - 48 * s, cy + 26 * s), (cx - 80 * s, cy + 34 * s)), close: true, fill: g2, stroke: st(g4, 0.7pt))
  pl(((cx + 62 * s, cy - 22 * s), (cx + 88 * s, cy - 12 * s), (cx + 82 * s, cy + 14 * s), (cx + 58 * s, cy + 6 * s)), close: true, fill: g2, stroke: st(g4, 0.7pt))
  pl(((cx - 26 * s, cy + 56 * s), (cx + 6 * s, cy + 60 * s), (cx + 2 * s, cy + 86 * s), (cx - 30 * s, cy + 80 * s)), close: true, fill: g2, stroke: st(g4, 0.7pt))
  // 螺钉孔（白圈）
  for (dx, dy) in ((-70, 20), (76, -2), (-12, 72)) {
    circle(cx + dx * s, cy + dy * s, 5 * s, fill: white, stroke: st(g4, 0.7pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: bg, stroke: none)

  // ==================== (a) 上行 ====================
  txt(18, 158, [(a)], size: 15pt, fill: black, anchor: "west", weight: "bold")
  // 左：正视图
  cup(132, 150, 1.25)
  // 中：反视图（带锁紧机构）
  cup(332, 148, 1.25, open: true)
  // 中央锁紧孔结构
  for k in range(4) {
    let a = k * calc.pi / 2 + 0.4
    circle(348 + 14 * calc.cos(a), 132 + 12 * calc.sin(a), 6, fill: rgb("#555555"), stroke: st(g4, 0.6pt))
  }
  circle(348, 132, 8, fill: g1, stroke: st(g4, 0.7pt))

  // 右上 X 光片（骨盆/髋关节置换）
  rect(474, 16, 668, 312, fill: rgb("#1a1a1a"), stroke: none)
  // 骨盆灰影（左半）
  pl(((474, 16), (560, 40), (540, 110), (500, 160), (474, 200)), close: true, fill: rgb("#5a5a5a"), stroke: none)
  ell(510, 120, 60, 70, fill: rgb("#4a4a4a"), stroke: none)
  // 股骨柄（亮白长条）
  pl(((604, 130), (624, 132), (622, 290), (610, 290)), close: true, fill: rgb("#e0e0e0"), stroke: none)
  // 假体头/杯（亮白团块）
  ell(594, 112, 34, 44, ang: -15, fill: rgb("#f0f0f0"), stroke: none)
  ell(570, 96, 24, 16, ang: 20, fill: rgb("#d8d8d8"), stroke: none)
  // 颅骨/脊柱上部灰影
  ell(560, 46, 70, 34, fill: rgb("#3a3a3a"), stroke: none)
  // 标注文字
  txt(660, 136, [L], size: 10pt, fill: rgb("#e8e8e8"), anchor: "east")
  txt(594, 272, [28 mm], size: 12pt, fill: rgb("#d8d8d8"))

  // ==================== (b) 下行 ====================
  txt(16, 430, [(b)], size: 15pt, fill: black, anchor: "west", weight: "bold")
  // 左：杯口正视图（圆形多孔面）
  let cx = 128
  let cy = 444
  circle(cx, cy, 62, fill: g1, stroke: st(g4, 0.8pt))
  // 多孔纹理
  for k in range(90) {
    let a = k * 2.399
    let r = 6 + calc.rem(k * 53, 52)
    circle(cx + r * calc.cos(a), cy + r * calc.sin(a), 1.4, fill: rgb("#4a4a4a"), stroke: none)
  }
  // 中央孔与三个椭圆形孔
  circle(cx - 6, cy - 22, 9, fill: rgb("#2a2a2a"), stroke: st(g4, 0.7pt))
  ell(cx + 24, cy + 10, 9, 12, ang: 10, fill: rgb("#b8b8b8"), stroke: st(g4, 0.6pt))
  ell(cx - 14, cy + 22, 10, 9, ang: 0, fill: rgb("#b8b8b8"), stroke: st(g4, 0.6pt))
  ell(cx + 10, cy + 34, 9, 8, ang: 0, fill: rgb("#b8b8b8"), stroke: st(g4, 0.6pt))

  // 中：杯体侧视图（反光金属碗）
  ell(324, 452, 66, 44, fill: g2, stroke: st(g4, 0.8pt))
  ell(324, 440, 54, 26, fill: rgb("#d8d8dc"), stroke: st(g4, 0.6pt))
  ell(324, 438, 34, 14, fill: rgb("#8a8a8e"), stroke: none)
  // 碗内锁紧环
  for k in range(6) {
    let a = k * calc.pi / 3
    circle(324 + 36 * calc.cos(a), 444 + 12 * calc.sin(a), 4, fill: rgb("#4a4a4a"), stroke: none)
  }
  // 高光
  ell(300, 428, 22, 8, ang: -10, fill: rgb("#f0f0f2"), stroke: none)

  // 右下 X 光片
  rect(474, 320, 668, 622, fill: rgb("#7a7a7a"), stroke: none)
  // 骨盆灰影
  pl(((474, 320), (580, 340), (560, 430), (510, 470), (474, 500)), close: true, fill: rgb("#9a9a9a"), stroke: none)
  ell(520, 400, 58, 66, fill: rgb("#8a8a8a"), stroke: none)
  // 股骨柄（亮白）
  pl(((590, 420), (622, 430), (628, 610), (600, 610)), close: true, fill: rgb("#e8e8e8"), stroke: none)
  // 假体头/杯
  ell(580, 408, 36, 40, ang: -12, fill: rgb("#f4f4f4"), stroke: none)
  // 股骨头/臼杯圆影
  ell(600, 420, 30, 26, ang: -10, fill: rgb("#d8d8d8"), stroke: none)
  // 文字
  txt(484, 612, [L], size: 9pt, fill: rgb("#e0e0e0"), anchor: "west")
  txt(600, 590, [200 mm], size: 12pt, fill: rgb("#e8e8e8"))
})
