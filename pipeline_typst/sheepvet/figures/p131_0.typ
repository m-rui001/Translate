// =====================================================================
// p131_0 —— 一年四季牧草生长率（kg/ha/day）与营养价值变化示意
// 原图：p131_0.jpg（814×463）
// 内容：两条曲线：绿色实线 high-quality/high-quantity（春季单一高产峰），
//       橄榄色虚线 low-quality/high-quantity（早春高峰、夏季归零、秋冬回升）；
//       六组 DMD/ME/CP 和品质-数量标注；右上方 8 种牧草拉丁名列表；
//       横轴按季节标注 SPRING / SUMMER / AUTUMN / WINTER。
// 说明：两条曲线按原图像素逐段量取（坐标像素制）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 814
#let H = 463
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.2pt, lang: "zh", region: "cn")

#let c-green = rgb("#5aa028")
#let c-olive = rgb("#9aa020")
#let c-red = rgb("#8a1a3a")
#let c-gray = rgb("#555555")

// 绿色实线：高产高质（春季单峰，随后回落；秋冬为低产高质）
#let solid = (
  (130, 393), (150, 390), (170, 385), (190, 376), (205, 362), (220, 340),
  (235, 310), (250, 275), (265, 232), (280, 190), (295, 160), (310, 142),
  (325, 133), (340, 135), (355, 148), (370, 175), (385, 200), (400, 230),
  (415, 262), (430, 295), (450, 325), (470, 342), (490, 350), (520, 355),
  (545, 330), (570, 313), (595, 305), (620, 312), (645, 334), (670, 354),
  (695, 368), (720, 378), (745, 386), (770, 393), (790, 397),
)
// 橄榄色虚线：低质高产（早春双峰、夏季归零、秋冬再起）
#let dashed = (
  (100, 235), (120, 222), (145, 205), (170, 180), (195, 150), (215, 122),
  (235, 103), (250, 100), (268, 105), (288, 122), (308, 152), (328, 190),
  (348, 240), (365, 286), (380, 336), (390, 376), (395, 397),
  // 夏季谷底后秋冬回升段
  (430, 360), (470, 352), (510, 343), (545, 332), (580, 314), (610, 300),
  (640, 293), (670, 296), (700, 318), (720, 335), (745, 330), (765, 312),
  (782, 288), (790, 270),
)

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标轴 ----------------
  draw.line(P(118, 397), P(795, 397), stroke: st(ink, 1.1pt))
  draw.line(P(118, 397), P(118, 22), stroke: st(ink, 1.1pt))
  // y 刻度 0–140 每 20
  for i in range(0, 8) {
    let v = i * 20
    let y = 397 - v * 2.68
    draw.line(P(111, y), P(118, y), stroke: st(ink, 1pt))
    txt(106, y, if v == 0 {[0]} else {str(v)}, size: 6.6pt, anchor: "east", weight: "bold")
  }
  // 轴标题
  txt(40, 210, [牧草生长速率（kg/ha/日）], size: 7.6pt, weight: "bold", angle: -90deg)
  // 季节标签
  txt(200, 433, [春季], size: 9.5pt)
  txt(415, 433, [夏季], size: 9.5pt)
  txt(575, 433, [秋季], size: 9.5pt)
  txt(735, 433, [冬季], size: 9.5pt)

  // ---------------- 两条曲线 ----------------
  pl(dashed, stroke: st(c-olive, 1.8pt, dash: (array: (4pt, 2.6pt))))
  pl(solid, stroke: st(c-green, 1.9pt))

  // ---------------- 品质/数量文字标注（深红） ----------------
  txt(355, 120, [低质], size: 7.4pt, fill: c-red)
  txt(355, 146, [高量], size: 7.4pt, fill: c-red)
  txt(205, 300, [高质], size: 7.4pt, fill: c-red)
  txt(205, 323, [高量], size: 7.4pt, fill: c-red)
  txt(425, 310, [低质], size: 7.4pt, fill: c-red)
  txt(425, 332, [低量], size: 7.4pt, fill: c-red)
  txt(690, 250, [高质], size: 7.4pt, fill: c-red)
  txt(690, 272, [低量], size: 7.4pt, fill: c-red)

  // ---------------- 六组 DMD / ME / CP 数值 ----------------
  let blocks = (
    (200, 183, ("65-80% DMD", "9-12.0MJ/kg", "14-22%CP")),
    (372, 243, ("65-70% DMD", "9.5-10.5MJ/kg", "10-12%CP")),
    (450, 308, ("50-55% DMD", "7-8MJ/kg", "6-8%CP")),
    (605, 246, ("65-80% DMD", "9-12.0MJ/kg", "14-22%CP")),
  )
  for b in blocks {
    let y = b.at(1)
    for line in b.at(2) {
      txt(b.at(0), y, line, size: 6.8pt)
      y = y + 20
    }
  }

  // ---------------- 右上角牧草拉丁名列表 ----------------
  let species = (
    "Trifolium subterraneum",
    "Medicago spp",
    "Lolium rigidum; L. perenne",
    "Dactylis glomerata",
    "Festuca arundinacea",
    "Phalaris aquatica",
    "Bromus diandra; B. rigidus",
    "Hordeum leporinum",
  )
  for i in range(0, 8) {
    txt(562, 45 + i * 20, species.at(i), size: 6.6pt, weight: "bold", style: "italic", anchor: "west")
  }
})
