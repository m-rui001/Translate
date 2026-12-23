// =====================================================================
// 图 4.18 —— 1-烯烃氢甲酰化制直链醛/支链醛以及烯烃异构化
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_18.png（602×283 px）
//
// 有机骨架一律由 typed-smiles 生成（SMILES 中 {R} 为端基 R 的自定义原子标签，
// !s 表示波浪键；括号与下标 7 / x / 7−x 是原图的“重复单元”文字标注，用 CeTZ
// 叠加在对应 CH2 单元两侧）：
//   * 1-olefine        CH2=CH-(CH2)7-CH2-R          C=CCC{R}
//   * linear aldehyde  OHC-CH2-CH2-(CH2)7-CH2-R     O=CCCCC{R}
//   * branched aldehyde OHC-CH(CH3)-(CH2)7-CH2-R    O=CC(C)CC{R}
//     （两种醛用 mirror: "vertical" 使 C=O 朝上，与原图一致；括号均锚在链上 CH2 顶点）
//   * isomers          R-CH2-(CH2)x-CH=CH-(CH2)7−x-CH2-R
//                      CC!sC=CC{R}（波浪键表示双键位置/构型不定）
// 文字、箭头、条件与文献说明按原图像素坐标摆放。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 画布尺寸按原图比例：602 : 283，宽 14 cm
#let W = 14
#let u = W / 602
#set page(width: W * 1cm, height: 283 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

// 原图像素坐标 → 画布坐标
#let P(x, y) = (x * u, -y * u)

#let c-ink = rgb("#1D1D1B")
#let lw(px) = px * u * 1cm

// 分子键长缩放与原子标签字号（原图键长约 13 px → 约 0.32 cm）
#let mol-scale = 0.62
#let mol-font = 8.5pt

// 在 (x, y) 处用 SMILES 画分子，并用 CeTZ draw.scale 控制键长
#let mol(body, x, y, s: mol-scale, rot: 0deg, fs: mol-font, name: none, ..args) = draw.group(name: "mol-" + name, {
  draw.scale(s, origin: P(x, y))
  smiles-cetz(body, origin: P(x, y), color: false, scale: s, font-size: fs, rotation: rot, name: name, ..args)
})

// 重复单元括号：以某锚点为中心向 side 方向鼓起的细长圆弧（像素→cm 用）
#let paren(anchor, side: -1, dx: 0, h: 0.95, bulge: 0.07) = {
  let pts = ()
  for k in range(0, 13) {
    let t = k / 12
    let yy = h / 2 - t * h
    let xx = dx + side * bulge * calc.sin(calc.pi * t)
    pts.push((rel: (xx, yy), to: anchor))
  }
  draw.line(..pts, stroke: 0.8pt)
}
// 包住一个 CH2 顶点的左右括号（+ 下方下标）
#let bracket-atom(anchor, label, sub-y: -0.58) = {
  paren(anchor, side: -1, dx: -0.19)
  paren(anchor, side: 1, dx: 0.19)
  draw.content((rel: (0, sub-y), to: anchor), anchor: "center", text(size: lw(14), fill: c-ink, label))
}

// 居中文字
#let txt(x, y, px, body, weight: "regular") = {
  draw.content(P(x, y), anchor: "center", text(size: lw(px), fill: c-ink, weight: weight, body))
}
// 取代基 R 标注
#let R(x, y) = txt(x, y, 19, [R])

#context canvas({
  // 白色底板：铺满整张原图范围，固定画布边界
  draw.rect((0cm, 0cm), (W * 1cm, -283 * u * 1cm), fill: white, stroke: none)

  // ===================================================================
  // 1. 左上：1-烯烃 CH2=CH-(CH2)7-CH2-R
  // ===================================================================
  mol("C=CCC{R}", 70, 57, name: "olef", rot: 20deg)
  bracket-atom("mol-olef.olef.atom-2", [7])
  txt(77, 104, 18, [1-olefine], weight: "bold")

  // ===================================================================
  // 2. 反应箭头 + 试剂
  // ===================================================================
  draw.line(P(159, 52), P(233, 52), stroke: 1.2pt)
  draw.line(P(239, 52), P(227, 45), stroke: 1.2pt)
  draw.line(P(239, 52), P(227, 59), stroke: 1.2pt)
  txt(195, 27, 20, [CO/H#sub[2]])
  txt(197, 74, 20, [[Rh]])

  // ===================================================================
  // 3. 中上：直链醛 OHC-CH2-CH2-(CH2)7-CH2-R
  // ===================================================================
  mol("O=CCCCC{R}", 318, 45, name: "lin", rot: 20deg, mirror: "vertical")
  bracket-atom("mol-lin.lin.atom-4", [7])
  txt(338, 104, 18, [linear aldehyde], weight: "bold")

  // 加号
  txt(426, 51, 22, [+])

  // ===================================================================
  // 4. 右上：支链醛 OHC-CH(CH3)-(CH2)7-CH2-R
  // ===================================================================
  mol("O=CC(CC{R})C", 532, 45, name: "br", rot: 20deg, mirror: "vertical")
  bracket-atom("mol-br.br.atom-3", [7])
  txt(511, 106, 18, [branched aldehyde], weight: "bold")

  // ===================================================================
  // 5. 左侧中部：可逆平衡双箭头（左箭向上，右箭向下）
  // ===================================================================
  draw.line(P(64, 177), P(64, 126), stroke: 1.2pt)
  draw.line(P(64, 122), P(69, 134), stroke: 1.2pt)
  draw.line(P(74, 122), P(74, 173), stroke: 1.2pt)
  draw.line(P(74, 177), P(69, 165), stroke: 1.2pt)

  // ===================================================================
  // 6. 左下：异构烯烃混合物
  //    R-CH2-(CH2)x-CH=CH-(CH2)7−x-CH2-R
  // ===================================================================
  mol("CC!sC=CC{R}", 78, 214, name: "iso", rot: 20deg)
  // 第一组括号：跨过波浪键（分别锚在波浪键两端）
  paren("mol-iso.iso.atom-1", side: -1, dx: -0.10)
  paren("mol-iso.iso.atom-2", side: 1, dx: 0.10)
  draw.content(P(58, 238), anchor: "center", text(size: lw(14), fill: c-ink)[x])
  // 第二组括号：跨过双键右侧的 CH2（atom-4）
  bracket-atom("mol-iso.iso.atom-4", [7-x])
  txt(77, 265, 18, [isomers], weight: "bold")

  // ===================================================================
  // 7. 右下：R 取代基说明（两行，左对齐）
  // ===================================================================
  draw.content(P(262, 236), anchor: "west",
    text(size: lw(18), fill: c-ink)[R = CN (investigated by Carpentier 2013)])
  draw.content(P(262, 258), anchor: "west",
    text(size: lw(18), fill: c-ink)[R = COOMe (investigated by Behr 2016)])
})
