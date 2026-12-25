// =====================================================================
// 图 3.6 —— 二硫键的形成（Formation of a Disulfide Bridge）
// 原图：figures/fig_3.6.png（1032×652）
// 左：还原型巯基（两个半胱氨酸侧链 -CH2-SH）；右：氧化后形成 -S-S-；
// 中间以 oxidation 箭头和 H2 副产物表示。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st, purple

#let W = 1032
#let H = 652
#let k = kit(W, H, wcm: 14.0)
#let (P, ln, poly, curve, txt, u) = (k.P, k.ln, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.68pt, lang: "zh", region: "cn")

#let bond = 1.6pt
#let vpurple = rgb("#7a3fa0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  txt(520, 38, [二硫键的形成], size: 12.08pt, weight: "bold")

  let A(x, y, s, size: 7.81pt, fill: ink) = txt(x, y, s, size: size, fill: fill)
  // 画一个肽段（左/右）
  // x0: 主链 N 的 x；side: 1 左、-1 右（括号方向）
  let peptide(x0, bracket-dir) = {
    // 顶部 N-C-C(=O)
    A(x0, 210, [N])
    A(x0 + 110, 210, [C])
    A(x0 + 225, 210, [C])
    // 主链水平键
    ln((x0 + 20, 210), (x0 + 88, 210), stroke: st(ink, bond))
    ln((x0 + 130, 210), (x0 + 205, 210), stroke: st(ink, bond))
    // N 上方 H
    A(x0, 148, [H])
    ln((x0, 162), (x0, 190), stroke: st(ink, bond))
    // C 上方 H
    A(x0 + 110, 148, [H])
    ln((x0 + 110, 162), (x0 + 110, 190), stroke: st(ink, bond))
    // C=O
    A(x0 + 225, 140, [O])
    ln((x0 + 225 - 7, 155), (x0 + 225 - 7, 195), stroke: st(ink, 1.2pt))
    ln((x0 + 225 + 7, 155), (x0 + 225 + 7, 195), stroke: st(ink, 1.2pt))
    // 侧链：CH2-SH ... 竖直链
    A(x0 + 110, 280, [CH#sub[2]])
    ln((x0 + 110, 225), (x0 + 110, 262), stroke: st(ink, bond))
    // 中段 SH（两个，左右用同一位置，下方会被替换）
    // 底部：C(=O)-C-N
    A(x0 - 20, 505, [O])
    A(x0 - 20, 580, [C])
    A(x0 + 110, 580, [C])
    A(x0 + 205, 580, [N])
    ln((x0 - 4, 580), (x0 + 88, 580), stroke: st(ink, bond))
    ln((x0 + 130, 580), (x0 + 188, 580), stroke: st(ink, bond))
    ln((x0 - 20 - 7, 518), (x0 - 20 - 7, 560), stroke: st(ink, 1.2pt))
    ln((x0 - 20 + 7, 518), (x0 - 20 + 7, 560), stroke: st(ink, 1.2pt))
    // 竖直主干：CH2(520) 到 C(580)
    A(x0 + 110, 520, [CH#sub[2]])
    ln((x0 + 110, 460), (x0 + 110, 502), stroke: st(ink, bond))
    ln((x0 + 110, 540), (x0 + 110, 562), stroke: st(ink, bond))
    // 括号（表示连到多肽链其余部分）
    let bx = x0 + 255
    let s = bracket-dir
    poly(((bx - s * 25, 210), (bx, 215), (bx, 580), (bx - s * 25, 585)),
         stroke: st(ink, 1.5pt))
    // 虚线接向左侧（原图：...:N 与 ...:C）
    if bracket-dir > 0 {
      for i in range(5) { ln((x0 - 40 + i * 8, 210), (x0 - 34 + i * 8, 210), stroke: st(ink, 1.2pt)) }
      for i in range(5) { ln((x0 - 78 + i * 8, 580), (x0 - 72 + i * 8, 580), stroke: st(ink, 1.2pt)) }
    } else {
      for i in range(5) { ln((x0 - 40 + i * 8, 210), (x0 - 34 + i * 8, 210), stroke: st(ink, 1.2pt)) }
      for i in range(5) { ln((x0 - 78 + i * 8, 580), (x0 - 72 + i * 8, 580), stroke: st(ink, 1.2pt)) }
    }
  }

  // 左侧肽段
  peptide(100, 1)
  // 左侧两个 SH（还原型）
  A(210, 375, [SH], fill: vpurple)
  A(210, 445, [SH], fill: vpurple)
  ln((210, 390), (210, 430), stroke: st(ink, bond))

  // 右侧肽段
  peptide(710, -1)
  // 右侧二硫键 S-S
  A(820, 380, [S], fill: vpurple)
  A(820, 450, [S], fill: vpurple)
  ln((820, 395), (820, 435), stroke: st(ink, bond))

  // 紫色标签
  txt(100, 380, [还原的\巯基\基团], size: 8.53pt, fill: vpurple, weight: "bold", anchor: "east", width: 220)
  txt(805, 380, [二硫键], size: 8.53pt, fill: vpurple, weight: "bold", anchor: "east", width: 200)

  // 氧化箭头
  txt(560, 368, [氧化], size: 11.37pt, weight: "bold")
  ln((420, 410), (660, 410), stroke: st(ink, 4pt), mark: (end: "stealth", scale: 1.1, fill: ink))
  // 支箭头指向 H2
  curve(((480, 414), (515, 425), (545, 450)), stroke: st(ink, 2.5pt))
  ln((535, 445), (555, 465), stroke: st(ink, 3pt), mark: (end: "stealth", scale: 0.8, fill: ink))
  txt(580, 490, [H#sub[2]], size: 9.24pt, fill: vpurple, weight: "bold")
})
