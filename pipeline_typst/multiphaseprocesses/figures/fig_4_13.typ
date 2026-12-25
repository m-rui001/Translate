// =====================================================================
// 图 4.13 —— β-月桂烯的调聚反应：尾-尾与尾-头调聚物（typed-smiles 重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_13.png（842×296 px）
//
// 全部有机骨架用社区化学库 typed-smiles（SMILES → 骨架式）绘制：
//   β-月桂烯     CH2=CH-C(=CH2)-CH2-CH2-CH=C(CH3)2
//                SMILES: C=CC(=C)CCC=C(C)C
//   尾-尾调聚物  (CH3)2C=CH-CH2-CH2-C(=CH2)-CH2-CH2-CH2-CH=C(CH2CH2CH=C(CH3)2)-CH2NEt2
//                SMILES: CC(C)=CCCC(=C)CCC!sC=C(CCC=C(C)C)CN(CC)CC
//                （!s 为波浪键：新生成的 C=C 旁的 C–C 单键，表示构型未定）
//   尾-头调聚物  (CH3)2C=CH-CH2-CH2-C(=CH2)-CH2-CH2-CH2-C(=CH-CH2NEt2)-CH2-CH2-CH=C(CH3)2
//                SMILES: CC(C)=CCCC(=C)CCCC(=C!sCN(CC)CC)CCC=C(C)C
// 反应箭头、条件文字与说明文字仍用 CeTZ 按原图像素坐标摆放。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 画布：原图 842×296，宽 17 cm，保持原图宽高比
#let W = 17
#let H = 296
#let u = W / 842
#set page(width: W * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")
#let c-ink = rgb("#1A1A1A")

// 画布单位长度 L（cm）= 目标键长（原图键长约 20 px ≈ 0.40 cm）。
// smiles-cetz 在外部 canvas 中键长恒为 1 个画布单位，故把画布单位设为
// 目标键长，再用 P() 把原图像素坐标换算为“画布单位”。
// 同时 scale = L / (30pt) 使 smiles-cetz 内部按 1 单位 = 30pt·scale 计算
// 原子标签边距（否则 N 等杂原子标签会与键相撞）。
#let L = 0.38
#let sc = L / (30pt / 1cm)
#let P(x, y) = (x * u / L, -y * u / L)

// 原子标签字号与键线宽
#let mol-font = 10pt
#let mol-stroke = 1.1pt

#let bond-stroke = stroke(paint: c-ink, thickness: mol-stroke)

// 说明/条件文字（原图为无衬线；说明文字加粗）
#let lab(x, y, body, bold: true, size: 9.5pt) = draw.content(
  P(x, y),
  text(size: size, weight: if bold { "bold" } else { "regular" }, fill: c-ink, body),
  anchor: "center",
)

#context canvas(length: L * 1cm, {
  // 白色底板，固定画布边界
  draw.rect(P(0, 0), P(842, 296), fill: white, stroke: none)

  // --- 反应物：β-月桂烯（旋转 -90° 使末端 =CH2 朝上、异丙烯基朝下） ---
  smiles-cetz(
    "C=CC(=C)CCC=C(C)C",
    origin: P(57, 99), color: false, scale: sc, font-size: mol-font,
    bond-stroke: mol-stroke, rotation: -90deg,
  )

  // --- 反应箭头：[Pd] 催化 ---
  draw.line(P(104, 102), P(215, 102), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.line(P(204, 94), P(222, 102), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.line(P(204, 110), P(222, 102), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  lab(176, 76, [[Pd]], size: 10pt)
  lab(176, 124, [HNEt#sub[2]], bold: false, size: 10pt)
  lab(176, 146, [DMF/#emph[n]-heptane], bold: false, size: 10pt)
  lab(176, 166, [T = 100°C, 4 h], bold: false, size: 10pt)

  // --- 产物 1：尾-尾调聚物（tt-telomer） ---
  smiles-cetz(
    "CC(C)=CCCC(=C)CCC!sC=C(CCC=C(C)C)CN(CC)CC",
    origin: P(355, 112), color: false, scale: sc, font-size: mol-font,
    bond-stroke: mol-stroke,
  )

  // --- 两个加号：第一个位于两种调聚物之间，第二个位于 “other telomers” 之前 ---
  draw.content(P(482, 104), text(size: 13pt, fill: c-ink)[+], anchor: "center")
  draw.content(P(744, 102), text(size: 13pt, fill: c-ink)[+], anchor: "center")

  // --- 产物 2：尾-头调聚物（tail-to-head telomer） ---
  smiles-cetz(
    "CC(C)=CCCC(=C)CCCC(=C!sCN(CC)CC)CCC=C(C)C",
    origin: P(608, 100), color: false, scale: sc, font-size: mol-font,
    bond-stroke: mol-stroke,
  )

  // --- 说明文字（按原图位置） ---
  lab(55, 204, [β-月桂烯])
  lab(55, 228, [X = 91%])
  lab(335, 204, [尾-尾])
  lab(335, 233, [调聚物])
  lab(335, 253, [（尾-尾调聚物）])
  lab(335, 272, [S = 93%])
  lab(602, 204, [尾-头调聚物])
  lab(800, 91, [其他])
  lab(800, 111, [调聚物])
})
