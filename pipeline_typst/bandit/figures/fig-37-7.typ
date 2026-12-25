// =====================================================================
// 图 37.7 —— 匹配硬币（例 37.3）中 opt*(η) 作为 c 的函数
// 原图：figures/fig-37-7.png（727×437，R 风格绘图）
// 横轴 c ∈ [0, 1]（刻度 0.2..1），纵轴 opt*(η)（0..4）：
// 当 c < 0.46 时取 0，随后单调上升至 c = 1 处的约 5。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 727
#let H = 437
#let WCM = 12.5
#let (P, rect, ln, txt, u) = {
  let k = kit(W, H, wcm: WCM)
  (k.P, k.rect, k.ln, k.txt, k.u)
}

#set page(width: WCM * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "zh", region: "cn")

// 曲线采样点（像素坐标，由原图量取）
#let pts = (
  (58, 387), (80, 386), (120, 385), (160, 384), (200, 384), (225, 384),
  (231, 383), (235, 368), (240, 350), (250, 315), (260, 286), (270, 264),
  (280, 245), (290, 228), (300, 213), (310, 199), (320, 186), (330, 174),
  (340, 163), (350, 152), (360, 142), (370, 132), (380, 122), (390, 113),
  (400, 104), (410, 95), (420, 86), (430, 78), (440, 70), (450, 62),
  (460, 55), (468, 49),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 3.4pt))

  // 坐标框
  rect(16, 16, 508, 420, fill: none, stroke: st(ink, 1.1pt))

  // 刻度与标签（原图底部/左侧略有裁切）
  for (x, lab) in ((103, "0.2"), (194, "0.4"), (285, "0.6"), (376, "0.8"), (467, "1")) {
    ln((x, 16), (x, 26), stroke: st(ink, 1pt))
    ln((x, 420), (x, 410), stroke: st(ink, 1pt))
    txt(x, 433, lab, size: 13pt)
  }
  for (y, lab) in ((117, "4"), (253, "2"), (388, "0")) {
    ln((16, y), (26, y), stroke: st(ink, 1pt))
    ln((508, y), (498, y), stroke: st(ink, 1pt))
    txt(10, y, lab, size: 13pt, anchor: "east")
  }

  // 图例框
  rect(528, 17, 711, 66, fill: white, stroke: st(ink, 1.1pt))
  draw.line(P(540, 41), P(603, 41), stroke: st(ink, 3.4pt))
  txt(615, 41, [$"opt"_* (eta)$], size: 14pt, anchor: "west")
})
