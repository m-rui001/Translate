// =====================================================================
// 图 4.21 —— 油酸甲酯与 3-(甲氨基)丙腈的氢甲酰化/还原胺化反应式
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_21.png（774×163 px）
//
// 有机骨架全部用社区专业化学库 typed-smiles（SMILES → 骨架式）绘制，
// 由 Rust/WASM 插件完成键长、键角与芳环排版；其余加号、箭头、条件文字
// 与收率用 CeTZ 按原图像素坐标摆放。
//
// 各 SMILES 对应分子：
//   反应物 1：油酸甲酯（顺式-9-十八碳烯酸甲酯）
//             MeO-C(=O)-(CH2)7-CH=CH-(CH2)7-CH3
//             SMILES: COC(=O)CCCCCCC/C=C\CCCCCCCC
//             （"/C=C\" 表示顺式 Z 双键，与原图两条平行线一致）
//   反应物 2：3-(甲氨基)丙腈  NC-CH2-CH2-NH-CH3
//             SMILES: CNCCC#N（旋转 180° 使 NC- 在左、N-CH3 在右，与原图一致）
//   产  物 ：氢甲酰化生成醛后再经还原胺化得到的分支产物
//             MeO-C(=O)-(CH2)7-CH(CH2-N(CH3)-CH2-CH2-CN)-(CH2)8-CH3
//             SMILES: COC(=O)CCCCCCC(CN(C)CCC#N)CCCCCCCCC
//
// 说明：typed-smiles 在 CeTZ 中以 1 个键长 = 1 cm 绘制骨架，
// 原图长链键长仅约 8–15 px，故用 draw.scale(键长 cm) 缩放几何图形；
// 原子标签字号由 font-size 单独控制（不随 draw.scale 缩放）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 画布：原图 774×163，宽 15 cm，保持原图宽高比
#let W = 15
#let u = W / 774
#set page(width: W * 1cm, height: 163 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.85pt, lang: "en")

// 原图像素坐标（左上原点，y 向下）→ 画布坐标（cm，y 向上）
#let P(x, y) = (x * u, -y * u)

// 缩放后的分子：bond = 键长（cm），坐标原点为分子中心 P(x, y)
#let molecule(smi, x, y, bond: 0.25, fs: 7.5pt, rot: 0deg, mir: none) = {
  draw.group({
    draw.scale(bond, origin: P(x, y))
    smiles-cetz(
      smi, origin: P(x, y), color: false, font-size: fs,
      rotation: rot, mirror: mir,
    )
  })
}

#context canvas({
  // 白色底板，固定画布范围
  draw.rect(P(0, 0), P(774, 163), fill: white, stroke: none)

  // --- 反应物 1：油酸甲酯（顺式双键；旋转 -30° 使长链横向展开，贴合原图走向） ---
  molecule("COC(=O)CCCCCCC/C=C\\CCCCCCCC", 132, 72, bond: 0.26, fs: 7.5pt, rot: -30deg)

  // --- 加号 ---
  draw.content(P(207, 68), text(size: 8.22pt, weight: "bold")[+], anchor: "center")

  // --- 反应物 2：3-(甲氨基)丙腈 NC-CH2-CH2-NH-CH3 ---
  molecule("CNCCC#N", 292, 72, bond: 0.30, fs: 8.5pt, rot: 180deg)

  // --- 反应箭头 ---
  draw.line(P(349, 60), P(520, 60), stroke: 1.4pt)
  draw.line(P(532, 60), P(515, 53), stroke: 1.4pt)
  draw.line(P(532, 60), P(515, 67), stroke: 1.4pt)

  // --- 箭头上方条件 ---
  draw.content(P(442, 18), text(size: 6.71pt)[CO/H#sub[2]], anchor: "center")
  draw.content(P(442, 40), text(size: 6.71pt)[[Rh]], anchor: "center")

  // --- 箭头下方条件（逐行按原位摆放，n 为斜体） ---
  draw.content(P(442, 90), text(size: 6.71pt)[acetonitrile/#text(style: "italic")[n]-heptane], anchor: "center")
  draw.content(P(442, 113), text(size: 6.71pt)[T = 120°C，4 h，3 次运行，], anchor: "center")
  draw.content(P(442, 137), text(size: 6.71pt)[p(CO/H#sub[2]) = 50 bar], anchor: "center")

  // --- 产物：支链还原胺化产物（主链甲基朝右、支链 CH2-N(CH3)-CH2CH2CN 朝上） ---
  molecule("COC(=O)CCCCCCC(CN(C)CCC#N)CCCCCCCCC", 640, 68, bond: 0.21, fs: 7pt)

  // --- 收率 ---
  draw.content(P(636, 119), text(size: 6.85pt, weight: "bold")[Y = 61-65%], anchor: "center")
})
