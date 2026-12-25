// =====================================================================
// 图 5.5 —— 风险矩阵（左缘被裁的排版片段）与风险推导流程图
// 原图：figures/fig05-05.png（762×1142 px）
// 上半为图 5.4 风险矩阵的左侧裁剪版（表头仅存 “f damage during /
//   etime of the product”，行等级 >50% … <1/1000000，列 1–4，
//   格内 H/S/M/L 不变），下方带空白框；中部为被裁的图注文字
//   “组合 的 严重程度 的 伤害 与 概率 推导 由”与“1, 表4”；
// 下半为 5 步风险推导流程图（1 描述→2 识别→3 风险情景→4 概率情景→5 风险）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 762
#let H = 1142
#let u = 13.0 / W
#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#111111")
#let lw = (paint: ink, thickness: 1.3pt)
#let th = (paint: ink, thickness: 1.0pt)

#let txt(x, y, body, size: 10.5pt, anchor: "center", style: "normal") = {
  draw.content(P(x, y), anchor: anchor, text(size: size, style: style, fill: ink, body))
}
#let ln(a, b, s: lw, mark: none) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: s, mark: mark)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上半：裁剪的风险矩阵 =================
  draw.rect(P(10, 10), P(703, 492), fill: none, stroke: lw)
  // 被裁的左表头文字（左端截断）
  txt(8, 32, [产品可预见寿命期内], size: 11pt, anchor: "west", style: "italic")
  txt(8, 58, [发生损伤的概率], size: 11pt, anchor: "west", style: "italic")
  // 右侧表头
  txt(470, 27, [伤害严重程度], size: 11pt, style: "italic")
  ln((241, 47), (703, 47), s: th)
  ln((241, 10), (241, 492), s: th)
  for x in (357, 472, 588) {
    ln((x, 47), (x, 492), s: th)
  }
  for (cx, lab) in ((299, "1"), (414, "2"), (530, "3"), (645, "4")) {
    txt(cx, 74, lab, size: 10.5pt, style: "italic")
  }
  let ybs = (96, 145, 194, 244, 293, 343, 392, 442, 491)
  for yy in ybs.slice(1) { ln((10, yy), (703, yy), s: th) }
  let probs = (
    "> 50 %", "> 1/10", "> 1/100", "> 1/1000",
    "> 1/10000", "> 1/100000", "> 1/1000000", "< 1/1000000",
  )
  for i in range(8) {
    let cy = (ybs.at(i) + ybs.at(i + 1)) / 2
    txt(38, cy, probs.at(i), size: 10.5pt, anchor: "west", style: "italic")
  }
  let grades = (
    ("H", "S", "S", "S"),
    ("M", "S", "S", "S"),
    ("M", "S", "S", "S"),
    ("L", "H", "S", "S"),
    ("L", "M", "H", "S"),
    ("L", "L", "M", "H"),
    ("L", "L", "L", "M"),
    ("L", "L", "L", "L"),
  )
  let cxs = (299, 414, 530, 645)
  for i in range(8) {
    let cy = (ybs.at(i) + ybs.at(i + 1)) / 2
    for j in range(4) {
      txt(cxs.at(j), cy, grades.at(i).at(j), size: 10.5pt, style: "italic")
    }
  }
  // 下方空白框
  draw.rect(P(8, 500), P(703, 649), fill: none, stroke: lw)

  // ================= 中部被裁图注文字 =================
  txt(372, 690, [组合    的    严重程度 的 伤害 与    概率    推导 由], size: 10.5pt)
  txt(0, 722, [1, 表4], size: 10pt, anchor: "west")

  // ================= 下半：5 步风险流程图 =================
  // 1 描述
  draw.rect(P(165, 735), P(385, 815), fill: white, stroke: th)
  txt(275, 762, [1. 描述：], size: 10.5pt)
  txt(275, 792, [产品+危险], size: 10.5pt)
  // 2 识别
  draw.rect(P(558, 735), P(755, 815), fill: white, stroke: th)
  txt(656, 762, [2. 识别：], size: 10.5pt)
  txt(656, 792, [潜在用户], size: 10.5pt)
  // 3 风险椭圆
  // 扁椭圆：rx=128, ry=72（用多边形近似）
  let ell-pts = ()
  for k in range(48) {
    let a = k * 360deg / 48
    ell-pts.push((458 + 128 * calc.cos(a), 915 + 72 * calc.sin(a)))
  }
  draw.line(..ell-pts.map(p => P(p.at(0), p.at(1))), close: true, fill: rgb("#dcdcdc"), stroke: th)
  // 连接：1、2 → 3
  ln((385, 775), (458, 775), s: th)
  ln((558, 775), (458, 775), s: th)
  ln((458, 775), (458, 843), s: th, mark: (end: "stealth", scale: 0.5, fill: ink))
  // 椭圆内文字
  txt(458, 866, [3. 风险], size: 10.5pt)
  txt(458, 896, [情景与], size: 10.5pt)
  txt(458, 924, [严重程度], size: 10.5pt)
  txt(458, 954, [预期的], size: 10.5pt)
  txt(458, 984, [伤害], size: 10.5pt)
  // 4 概率情景
  draw.rect(P(165, 1015), P(365, 1115), fill: white, stroke: th)
  txt(265, 1045, [4. 概率], size: 10.5pt)
  txt(265, 1074, [情景与], size: 10.5pt)
  txt(265, 1102, [伤害], size: 10.5pt)
  // 5 风险
  draw.rect(P(548, 1025), P(752, 1115), fill: white, stroke: th)
  txt(650, 1052, [5. 概率+], size: 10.5pt)
  txt(650, 1082, [严重程度=风险], size: 10.5pt)
  // 3 → 4（左下）与 3 → 5（右下）
  ln((384, 915), (265, 915), s: th)
  ln((265, 915), (265, 1010), s: th, mark: (end: "stealth", scale: 0.5, fill: ink))
  ln((536, 915), (650, 915), s: th)
  ln((650, 915), (650, 1020), s: th, mark: (end: "stealth", scale: 0.5, fill: ink))
  // 4 → 5
  ln((365, 1070), (543, 1070), s: th, mark: (end: "stealth", scale: 0.5, fill: ink))
})
