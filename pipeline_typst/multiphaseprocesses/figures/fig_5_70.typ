// =====================================================================
// 图 5.70 —— 1-十二碳烯氢甲酰化反应网络（骨架结构式 + 反应箭头）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_5_70.png（909×395 px）
//
// 有机分子骨架一律用社区化学库 typed-smiles（SMILES → 骨架式）生成，
// 键长、键角、锯齿链与末端双键/羰基均由 Rust/WASM 排版；其余文字、
// 反应箭头与条件标注仍按原图像素坐标用 CeTZ 摆放。
//
// 反应网络（各 SMILES 对应的分子）：
//   1-dodecene   SMILES: CCCCCCCCCCC=C        （1-十二碳烯，末端双键）
//   tridecanal   SMILES: O=CCCCCCCCCCCCC      （十三碳醛，正构醛）
//   b-aldehyde   SMILES: CCCCCCCCCC(CC)C=O    （支链醛，图中画作 2-乙基十一碳醛）
//   dodecane     SMILES: CCCCCCCCCCCC         （正十二烷）
//   iso-dodecene SMILES: CCCCCCCCCC=CC        （内烯烃，十二碳-2-烯）
//   反应路径：
//     1-dodecene —(r1, CO+H2)→ tridecanal
//     1-dodecene —(r6, CO+H2)→ b-aldehyde
//     1-dodecene ⇌(r2 可逆)  iso-dodecene
//     1-dodecene —(r3, H2)→ dodecane
//     iso-dodecene —(r4, H2)→ dodecane
//     iso-dodecene —(r5, CO+H2)→ b-aldehyde
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 画布：原图 909×395 px，宽 18 cm，保持原图宽高比
#let W = 909
#let H = 395
#let u = 18 / W
#set page(width: 18cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10.5pt, lang: "zh", region: "cn")

// 原图像素坐标（左上原点，y 向下）→ 画布坐标（cm，y 向上）
#let P(x, y) = (x * u, -y * u)

// 原图骨架键长约 37 px → 37 × u ≈ 0.73 cm；mol() 的 s 参数即键长（cm）
#let arrow-st = stroke(paint: rgb("#111111"), thickness: 1.2pt)

// 水平箭头（开口 V 形箭头，dir=1 向右，dir=-1 向左）
#let harrow(x1, y, x2, dir: 1) = {
  draw.line(P(x1, y), P(x2 - dir * 10, y), stroke: arrow-st)
  draw.line(P(x2, y), P(x2 - dir * 12, y - 6), stroke: arrow-st)
  draw.line(P(x2, y), P(x2 - dir * 12, y + 6), stroke: arrow-st)
}

// 双向斜箭头（线两端各带开口 V 形箭头）
#let biarrow(x1, y1, x2, y2) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: arrow-st)
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / l, dy / l)
  let hx = -uy * 7
  let hy = ux * 7
  // 右下端箭头
  draw.line(P(x2 - ux * 12 + hx, y2 - uy * 12 + hy), P(x2, y2), P(x2 - ux * 12 - hx, y2 - uy * 12 - hy), stroke: arrow-st)
  // 左上端箭头
  draw.line(P(x1 + ux * 12 + hx, y1 + uy * 12 + hy), P(x1, y1), P(x1 + ux * 12 - hx, y1 + uy * 12 - hy), stroke: arrow-st)
}

// 单向斜箭头
#let darrow(x1, y1, x2, y2) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: arrow-st)
  let dx = x2 - x1
  let dy = y2 - y1
  let l = calc.sqrt(dx * dx + dy * dy)
  let (ux, uy) = (dx / l, dy / l)
  let hx = -uy * 7
  let hy = ux * 7
  draw.line(P(x2 - ux * 12 + hx, y2 - uy * 12 + hy), P(x2, y2), P(x2 - ux * 12 - hx, y2 - uy * 12 - hy), stroke: arrow-st)
}

// 在 CeTZ 中放置一个 typed-smiles 分子：
//   smiles-cetz 的几何尺寸以 1 个 canvas 单位（此处 1 cm）为 1 个键长，
//   因此用 translate + scale 包一层来精确控制键长（s 为键长 cm）。
//   color: false 取单色黑；font-size 用绝对字号（不随 group 缩放）。
#let mol(smiles, x, y, s: 0.73, rot: 0deg, mirror: none, fs: 10.5pt) = draw.group({
  draw.translate(P(x, y))
  draw.scale(s)
  smiles-cetz(
    smiles,
    origin: (0, 0), color: false, scale: 1.0,
    font-size: fs, bond-stroke: 1.5pt,
    rotation: rot, mirror: mirror,
  )
})

// =====================================================================
#context canvas({
  // 白色底板，固定画布范围
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ------------------------------------------------------------------
  // 1) 左中部：1-dodecene（CH2=CH-(CH2)9-CH3，12 碳末端烯烃）
  //    SMILES: CCCCCCCCCCC=C，末端 C=C 在右端
  // ------------------------------------------------------------------
  draw.content(P(168, 166), text(size: 10.5pt)[1-dodecene], anchor: "center")
  // 键长 0.73 cm（≈37 px，与原图一致），水平放置、末端双键在右
  mol("CCCCCCCCCCC=C", 191, 195, s: 0.735, fs: 10.5pt)

  // ------------------------------------------------------------------
  // 2) 右上部：tridecanal（CH3(CH2)11-CHO，正构十三碳醛）
  //    SMILES: O=CCCCCCCCCCCCC，醛基在右端
  // ------------------------------------------------------------------
  draw.content(P(698, 22), text(size: 10.5pt)[tridecanal], anchor: "center")
  // 13 碳正构醛，水平镜像使 CHO 在右端
  mol("O=CCCCCCCCCCCCC", 704, 52, s: 0.66, mirror: "horizontal", fs: 10.5pt)

  // ------------------------------------------------------------------
  // 3) 右中部：b-aldehyde（支链醛，2-乙基十一碳醛）
  //    SMILES: CCCCCCCCCC(CC)C=O，主链水平、醛基向上、乙基在右
  // ------------------------------------------------------------------
  draw.content(P(690, 155), text(size: 10.5pt)[b-aldehyde], anchor: "center")
  // 支链醛：醛基朝上、乙基在右
  mol("CCCCCCCCCC(CC)C=O", 718, 184, s: 0.73, fs: 10.5pt)

  // ------------------------------------------------------------------
  // 4) 左下部：dodecane（正十二烷，饱和锯齿链）
  //    SMILES: CCCCCCCCCCCC
  // ------------------------------------------------------------------
  draw.content(P(185, 370), text(size: 10.5pt)[dodecane], anchor: "center")
  mol("CCCCCCCCCCCC", 191, 343, s: 0.74, fs: 10.5pt)

  // ------------------------------------------------------------------
  // 5) 右下部：iso-dodecene（内烯烃，十二碳-2-烯）
  //    SMILES: CCCCCCCCCC=CC，双键位于右起第 2~3 个碳之间
  // ------------------------------------------------------------------
  draw.content(P(690, 368), text(size: 10.5pt)[iso-dodecene], anchor: "center")
  mol("CCCCCCCCCC=CC", 704, 343, s: 0.73, fs: 10.5pt)

  // ------------------------------------------------------------------
  // 6) 反应箭头与条件标注
  // ------------------------------------------------------------------
  // r1：1-dodecene → tridecanal（斜向右上）
  darrow(378, 170, 515, 69)
  draw.content(P(418, 104), text(size: 10.5pt)[CO + H#sub[2]], anchor: "center")
  draw.content(P(453, 134), text(size: 10.5pt)[r#sub[1]], anchor: "center")

  // r6：1-dodecene → b-aldehyde（水平向右）
  harrow(394, 188, 516, dir: 1)
  draw.content(P(443, 173), text(size: 10.5pt)[CO + H#sub[2]], anchor: "center")
  draw.content(P(450, 209), text(size: 10.5pt)[r#sub[6]], anchor: "center")

  // r2：1-dodecene ⇌ iso-dodecene（斜向双向箭头）
  biarrow(394, 207, 519, 313)
  draw.content(P(408, 262), text(size: 10.5pt)[r#sub[2]], anchor: "center")

  // r4：iso-dodecene → dodecane（水平向左）
  harrow(521, 340, 374, dir: -1)
  draw.content(P(452, 323), text(size: 10.5pt)[H#sub[2]], anchor: "center")
  draw.content(P(454, 361), text(size: 10.5pt)[r#sub[4]], anchor: "center")

  // r5：iso-dodecene → b-aldehyde（竖直向上）
  draw.line(P(705, 340), P(705, 212), stroke: arrow-st)
  draw.line(P(699, 223), P(705, 209), P(711, 223), stroke: arrow-st)
  draw.content(P(720, 265), text(size: 10.5pt)[r#sub[5]], anchor: "center")
  draw.content(P(633, 265), text(size: 10.5pt)[CO + H#sub[2]], anchor: "center")

  // r3：1-dodecene → dodecane（竖直向下）
  draw.line(P(185, 222), P(185, 318), stroke: arrow-st)
  draw.line(P(179, 307), P(185, 320), P(191, 307), stroke: arrow-st)
  draw.content(P(136, 262), text(size: 10.5pt)[H#sub[2]], anchor: "center")
  draw.content(P(200, 262), text(size: 10.5pt)[r#sub[3]], anchor: "center")
})
