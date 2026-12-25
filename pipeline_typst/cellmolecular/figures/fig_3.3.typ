// =====================================================================
// 图 3.3 —— 多肽链的化学结构（含 α 碳与侧链 R 基）
// 原图：figures/fig_3.3.png（1088×461）
// 按原图逐原子标注，蓝色标出 amino end / more amino acids / carboxyl end，
// 红色标出 α 碳；侧链用圆角框示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1088
#let H = 461
#let k = kit(W, H, wcm: 14.5)
#let (P, rect, ln, poly, txt, u) = (k.P, k.rect, k.ln, k.poly, k.txt, k.u)

#set page(width: 14.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let bblue = rgb("#1414c8")
#let rred = rgb("#d61f1f")
#let bond = 1.5pt
#let at = 8pt


#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 原子算子：主链原子标签
  let A(x, y, s, size: at, fill: ink) = txt(x, y, s, size: size, fill: fill)

  // ---------------- 主链水平单键 ----------------
  // 底行原子 x 坐标
  let nx = (55, 160, 225, 305, 390, 470, 570, 670, 735, 820, 895, 985)
  // 水平键
  for (a, b) in ((55, 160), (160, 225), (225, 305), (305, 390), (390, 470),
                 (570, 670), (670, 735), (735, 820), (820, 895), (895, 985)) {
    ln((a + 17, 270), (b - 17, 270), stroke: st(ink, bond))
  }
  // 470(C) 到 570(N) 的虚线（表示更多氨基酸）
  for i in range(6) {
    ln((488 + i * 12, 270), (496 + i * 12, 270), stroke: st(ink, bond))
  }
  ln((985 + 17, 270), (1030, 270), stroke: st(ink, bond))
  A(1045, 270, [OH])

  // 主链原子字母
  A(25, 270, [H])
  ln((32, 270), (43, 270), stroke: st(ink, bond))
  A(58, 270, [N])
  A(160, 270, [C])
  A(225, 270, [C])
  A(305, 270, [N])
  A(390, 270, [C])
  A(470, 270, [C])
  A(570, 270, [N])
  A(670, 270, [C])
  A(735, 270, [C])
  A(820, 270, [N])
  A(895, 270, [C])
  A(985, 270, [C])

  // ---------------- 主链上方 H / O ----------------
  // N-H
  for x in (58, 305, 570, 820) {
    A(x, 232, [H])
    ln((x, 244), (x, 258), stroke: st(ink, bond))
  }
  // C-H（α 碳上方）
  for x in (160, 670) {
    A(x, 232, [H])
    ln((x, 244), (x, 258), stroke: st(ink, bond))
  }
  // 羰基 O（双键）
  for x in (225, 470, 735, 985) {
    A(x, 210, [O])
    ln((x - 7, 222), (x - 7, 255), stroke: st(ink, 1.1pt))
    ln((x + 7, 222), (x + 7, 255), stroke: st(ink, 1.1pt))
  }

  // ---------------- 侧链与端基 ----------------
  // 第一个残基侧链：CH2-OH（下方圆角框）
  rect(115, 310, 215, 445, fill: none, stroke: st(ink, 1pt), radius: 6pt)
  A(160, 350, [CH#sub[2]])
  ln((160, 365), (160, 395), stroke: st(ink, bond))
  A(160, 415, [OH])
  ln((160, 283), (160, 332), stroke: st(ink, bond))

  // 第二个残基侧链：CH2-C(=O)OH（上方不规则圆角框）
  rect(345, 15, 500, 215, fill: none, stroke: st(ink, 1pt), radius: 12pt)
  A(390, 165, [CH#sub[2]])
  ln((390, 150), (390, 118), stroke: st(ink, bond))
  A(390, 95, [C])
  A(390, 48, [O])
  ln((390 - 7, 62), (390 - 7, 82), stroke: st(ink, 1.1pt))
  ln((390 + 7, 62), (390 + 7, 82), stroke: st(ink, 1.1pt))
  ln((405, 95), (430, 95), stroke: st(ink, bond))
  A(455, 95, [OH])
  ln((390, 280), (390, 182), stroke: st(ink, bond))
  // 该 α 碳下方的 H
  A(390, 340, [H])
  ln((390, 283), (390, 325), stroke: st(ink, bond))

  // 第三个残基侧链：CH2-CH(CH3)2（下方圆角框）
  rect(545, 320, 760, 452, fill: none, stroke: st(ink, 1pt), radius: 8pt)
  A(670, 350, [CH#sub[2]])
  ln((670, 363), (670, 395), stroke: st(ink, bond))
  A(670, 412, [CH])
  ln((655, 425), (610, 440), stroke: st(ink, bond))
  ln((690, 425), (735, 440), stroke: st(ink, bond))
  A(585, 432, [H#sub[3]C])
  A(730, 432, [CH#sub[3]])
  ln((670, 283), (670, 337), stroke: st(ink, bond))

  // 第四个残基侧链：CH2-CH3（上方圆角框）
  rect(830, 100, 960, 222, fill: none, stroke: st(ink, 1pt), radius: 8pt)
  A(895, 185, [CH#sub[2]])
  A(895, 130, [CH#sub[3]])
  ln((895, 145), (895, 172), stroke: st(ink, bond))
  ln((895, 283), (895, 198), stroke: st(ink, bond))
  // α 碳下方 H
  A(895, 340, [H])
  ln((895, 283), (895, 325), stroke: st(ink, bond))

  // ---------------- α 碳红色标记 ----------------
  for x in (160, 390, 670, 895) {
    ln((x - 12, 300), (x + 12, 310), stroke: st(rred, 1pt))
    A(x, 320, [α], size: 9pt, fill: rred)
  }

  // ---------------- 蓝色说明文字 ----------------
  txt(90, 105, [氨基\端], size: 14pt, fill: bblue, weight: "bold", style: "italic")
  txt(610, 52, [更多\氨基酸], size: 14pt, fill: bblue, weight: "bold", style: "italic")
  // 指向虚线处的蓝色箭头
  ln((575, 130), (520, 255), stroke: st(bblue, 1.4pt), mark: (end: "stealth", scale: 0.6, fill: bblue))
  txt(1025, 345, [羧基\端], size: 11.5pt, fill: bblue, weight: "bold", style: "italic")
})
