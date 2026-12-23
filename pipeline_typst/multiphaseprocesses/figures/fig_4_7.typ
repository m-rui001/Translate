// =====================================================================
// 图 4.7 —— 1-辛烯加氢制正辛烷反应图（typed-smiles 重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_7.png（948×159 px）
//
// 自左至右：
//   1-辛烯骨架式（末端双键）→ 上方催化剂 [PETTP/Ru]，下方反应条件
//   (50 bar H₂, 80°C / 三乙二醇单甲醚 / 正庚烷) → 正辛烷骨架式（Y>97%，10 次连续）
//   右侧给出 PETTP 配体结构式：P( 苯环–O–(CH₂CH₂O)n–H )₃
//
// 有机骨架一律用 typed-smiles 由 SMILES 生成（SMILES→骨架式）：
//   * 1-辛烯：C=CCCCCCC（8 个碳，末端 C=C）
//   * 正辛烷：CCCCCCCC（8 个碳饱和直链）
//   * PETTP 单臂：{P}(c1ccc(OCCO)cc1)（P 对位连苯环，苯环对位连 –O–CH₂CH₂–OH）
// 其余括号、下标 n/3、文字与箭头仍用 CeTZ 按原图像素坐标摆放。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 画布尺寸按原图比例：948 : 159，宽 18 cm
#let u = 18 / 948
#set page(width: 18cm, height: 159 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)
// 原图像素长度 → Typst 长度
#let L(px) = px * u * 1cm

#let c-ink = rgb("#1D1D1B")

// 用于括号/箭头的线条样式
#let sw-bond = stroke(paint: c-ink, thickness: L(2.2))

// 细长圆括号：以正弦曲线近似，x 为括号中线，side=-1 左括号 / +1 右括号
#let paren(x, cy, h, bulge, side) = {
  let pts = ()
  for k in range(0, 13) {
    let t = k / 12
    let yy = cy - h / 2 + t * h
    let xx = x + side * bulge * calc.sin(calc.pi * t)
    pts.push(P(xx, yy))
  }
  draw.line(..pts, stroke: sw-bond)
}

// 居中文字（px 为字号，像素单位）
#let txt(x, y, px, body, italic: false, weight: "regular") = {
  draw.content(P(x, y), anchor: "center",
    text(size: L(px), fill: c-ink, weight: weight, style: if italic { "italic" } else { "normal" }, body))
}

// 在指定原图像素位置画一个 typed-smiles 分子：
// `s` 为键长（cm），同时作为 CeTZ 缩放因子；font-size 为最终字号。
// smiles-cetz 需要在外层 canvas 内使用，且其几何坐标以 1 单位 = 1 cm 计，
// 故用 group + scale 把键长缩到 s cm。
#let mol(smiles, x, y, s, font-size: 9pt, rotation: 0deg, mirror: none, abbreviate: none) = {
  draw.group({
    draw.translate(P(x, y))
    draw.scale(s)
    if mirror == none and abbreviate == none {
      smiles-cetz(smiles, origin: (0, 0), color: false, scale: s, font-size: font-size, rotation: rotation)
    } else if abbreviate == none {
      smiles-cetz(smiles, origin: (0, 0), color: false, scale: s, font-size: font-size, rotation: rotation, mirror: mirror)
    } else if mirror == none {
      smiles-cetz(smiles, origin: (0, 0), color: false, scale: s, font-size: font-size, rotation: rotation, abbreviate: abbreviate)
    } else {
      smiles-cetz(smiles, origin: (0, 0), color: false, scale: s, font-size: font-size, rotation: rotation, mirror: mirror, abbreviate: abbreviate)
    }
  })
}

#place(top + left, context canvas({
  // 白色底板：铺满整张原图范围，固定画布边界
  draw.rect(P(0, 0), P(948, 159), fill: white, stroke: none)

  // -------------------------------------------------------------------
  // 1. 左侧：1-辛烯骨架式（末端 C=C 双键）
  //    SMILES: C=CCCCCCC（CH₂=CH–(CH₂)₅–CH₃）
  // -------------------------------------------------------------------
  mol("C=CCCCCCC", 92, 32, 0.58, font-size: 9pt, mirror: "horizontal")
  txt(97, 69, 18, [1-octene])

  // -------------------------------------------------------------------
  // 2. 反应箭头 + 催化剂 + 条件
  // -------------------------------------------------------------------
  // 长水平箭头：自 (212,42) 至 (440,42)，开放 V 形箭头
  draw.line(P(212, 42), P(434, 42), stroke: sw-bond)
  draw.line(P(440, 42), P(424, 33), stroke: sw-bond)
  draw.line(P(440, 42), P(424, 51), stroke: sw-bond)
  // 催化剂（箭头上方）
  txt(357, 22, 22, [[PETTP/Ru]])
  // 反应条件（箭头下方逐行居中）
  txt(332, 62, 21, [50 bar H#sub[2], 80°C])
  txt(331, 86, 21, [triethylene glycol])
  txt(331, 111, 21, [monomethyl ether/])
  draw.content(P(328, 137), anchor: "center", text(size: L(21), fill: c-ink)[#text(style: "italic")[n]-heptane])

  // -------------------------------------------------------------------
  // 3. 右侧产物：正辛烷骨架式与产率说明
  //    SMILES: CCCCCCCC（正辛烷直链）
  // -------------------------------------------------------------------
  mol("CCCCCCCC", 556, 23, 0.60, font-size: 9pt)
  txt(547, 78, 20, [octane])
  txt(552, 96, 18, [Y > 97% in])
  txt(550, 120, 18, [10 consecutive runs])

  // -------------------------------------------------------------------
  // 4. 最右侧：PETTP 配体结构式
  //    SMILES: {P}(c1ccc(OCCO)cc1) —— 单臂：P–对亚苯基–O–CH₂CH₂–OH
  //    rotation: 90deg 使 P 朝左、OH 端朝右（与原图一致）
  //    内部重复单元 (CH₂CH₂O)_n 与整臂 ()_3 的括号/下标用 CeTZ 叠加
  // -------------------------------------------------------------------
  txt(829, 21, 19, [PETTP =])

  // 单臂骨架（原点在臂中心）
  mol("{P}(c1ccc([O])cc1)", 771, 98, 0.51, font-size: 9.5pt, rotation: 90deg)
  // 手动补画乙二醇重复单元 –CH₂CH₂O–H（原图为 U 形，typed-smiles 默认锯齿无法复现）
  draw.line(P(829, 88), P(846, 72), P(874, 72), P(878, 88), stroke: sw-bond)
  draw.content(P(882, 93), anchor: "center", text(size: L(19), fill: c-ink)[O])
  draw.line(P(888, 93), P(903, 93), stroke: sw-bond)
  draw.content(P(908, 93.5), anchor: "center", text(size: L(19), fill: c-ink)[H])

  // 外层大括号（包住整条臂）与下标 3
  paren(733, 97, 66, 8, -1)
  paren(915, 98, 70, 8, 1)
  txt(930, 136, 18, [3])

  // 内层括号（包住重复单元 CH₂CH₂O）与下标 n
  paren(843, 86, 48, 9, -1)
  paren(890, 88, 50, 10, 1)
  txt(902, 115, 18, [n])
}))
