// =====================================================================
// 图 13.3 —— 典型的全氟化 PFAS 分子（线性异构体）
// 原图：figures/fig13.3.jpg（805×488 px，书内英文原图，改编自
// Mueller 与 Yingling (2017)）
// 2×2 四个分子：左上全氟辛酸（PFOA）、右上全氟己酸（PFHxA）、
// 左下全氟辛烷磺酸（PFOS）、右下全氟辛烷磺酰胺（FOSA）。
// 每个分子用虚线圆角框圈出全氟烷基“尾”（alkyl 'tail'）与
// 官能团“头”（functional group 'head'）。
// 有机骨架一律用 typed-smiles（SMILES → 骨架式，全氟碳链每个 C 上
// 标注 C、F 原子）；虚线框与文字用 CeTZ 绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

#let W = 14
#let px-w = 880
#let px-h = 512
#let u = W / px-w

// 键长：原图一个 C–C 键约 34.5 px；typed-smiles 的画布单位长度即键长
#let B = 34.5
#let L = B * u
#let P(x, y) = (x / B, -y / B)

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let c-ink = rgb("#1b1b1b")
// 碳原子标签（原图把每个骨架 C 显式写出）
#let cs(s) = text(size: 8.4pt, fill: c-ink, s)

// 沿碳链方向（屏幕坐标 -30°）旋转的圆角虚线框
#let rbox(cx, cy, hl, hw, r: 16) = {
  let a = -30deg
  let dx = (calc.cos(a), calc.sin(a))          // 沿链方向（y 向下）
  let px = (-calc.sin(a), calc.cos(a))         // 垂直方向
  // 四个角（沿链 + / -、垂直 + / -）
  let cs-xy = (
    (cx + hl * dx.at(0) + hw * px.at(0), cy + hl * dx.at(1) + hw * px.at(1)),
    (cx - hl * dx.at(0) + hw * px.at(0), cy - hl * dx.at(1) + hw * px.at(1)),
    (cx - hl * dx.at(0) - hw * px.at(0), cy - hl * dx.at(1) - hw * px.at(1)),
    (cx + hl * dx.at(0) - hw * px.at(0), cy + hl * dx.at(1) - hw * px.at(1)),
  )
  // 每个角沿两条邻边内缩 r 后，用二次贝塞尔（以角点为控制点）画出圆角
  let dirs = ((-1, 0), (0, -1), (1, 0), (0, 1))   // 从前一角到后一角/从后一角到前一角方向
  let cmds = ()
  for i in range(4) {
    let c0 = cs-xy.at(i)
    let prev = cs-xy.at(calc.rem(i + 3, 4))
    let next = cs-xy.at(calc.rem(i + 1, 4))
    let to = (norm: calc.sqrt(calc.pow(next.at(0) - c0.at(0), 2) + calc.pow(next.at(1) - c0.at(1), 2)))
    let from = (norm: calc.sqrt(calc.pow(prev.at(0) - c0.at(0), 2) + calc.pow(prev.at(1) - c0.at(1), 2)))
    let p-in = (
      c0.at(0) + r * (prev.at(0) - c0.at(0)) / from.norm,
      c0.at(1) + r * (prev.at(1) - c0.at(1)) / from.norm,
    )
    let p-out = (
      c0.at(0) + r * (next.at(0) - c0.at(0)) / to.norm,
      c0.at(1) + r * (next.at(1) - c0.at(1)) / to.norm,
    )
    if i == 0 {
      cmds.push(("M", P(p-in.at(0), p-in.at(1))))
    } else {
      cmds.push(("L", P(p-in.at(0), p-in.at(1))))
    }
    cmds.push(("Q", P(c0.at(0), c0.at(1)), P(p-out.at(0), p-out.at(1))))
  }
  cmds.push(("Z",))
  draw.svg-path(..cmds, fill: none,
    stroke: (paint: c-ink, thickness: 0.9pt, dash: (2.8pt, 2.8pt)))
}

// 普通文字
#let lab(x, y, body, sz: 10.5pt, anchor: "center") = draw.content(P(x, y), anchor: anchor,
  text(size: sz, fill: c-ink, body))
// 沿链方向旋转的文字（-30°）
#let rlab(x, y, body, sz: 10pt) = draw.content(P(x, y), anchor: "center",
  text(size: sz, fill: c-ink, rotate(-30deg, reflow: true, body)))

// 四个全氟碳链的 SMILES（均从 CF3 端写起；碳原子索引依次为 0,4,7,...）
// PFOA：CF3(CF2)6COOH（8 个碳）；碳索引 0,4,7,10,13,16,19,22
#let smi-pfoa = "C(F)(F)(F)C(F)(F)C(F)(F)C(F)(F)C(F)(F)C(F)(F)C(F)(F)C(=O)O"
// PFHxA：CF3(CF2)4COOH（6 个碳）；碳索引 0,4,7,10,13,16
#let smi-pfhxa = "C(F)(F)(F)C(F)(F)C(F)(F)C(F)(F)C(F)(F)C(=O)O"
// PFOS：CF3(CF2)7SO3H（8 个碳）；碳索引 0,4,7,10,13,16,19,22
#let smi-pfos = "C(F)(F)(F)C(F)(F)C(F)(F)C(F)(F)C(F)(F)C(F)(F)C(F)(F)C(F)(F)S(=O)(=O)O"
// FOSA：CF3(CF2)7SO2NH2
#let smi-fosa = "C(F)(F)(F)C(F)(F)C(F)(F)C(F)(F)C(F)(F)C(F)(F)C(F)(F)C(F)(F)S(=O)(=O)N"

// 8 碳链的碳索引标注与 6 碳链的碳索引标注
#let ann8 = (
  (0, cs("C")), (4, cs("C")), (7, cs("C")), (10, cs("C")),
  (13, cs("C")), (16, cs("C")), (19, cs("C")), (22, cs("C")),
)
#let ann6 = (
  (0, cs("C")), (4, cs("C")), (7, cs("C")), (10, cs("C")),
  (13, cs("C")), (16, cs("C")),
)

#context canvas(length: L * 1cm, {
  // 白色满幅底板
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)

  // ==================== 左上：全氟辛酸（PFOA） ====================
  smiles-cetz(smi-pfoa, origin: P(156, 102), color: false, font-size: 8pt,
    bond-stroke: 0.95pt, rotation: -30deg, atom-annotations: ann8)
  // 烷基尾框与头基框
  rbox(141, 111, 138, 56)
  rbox(296, 56, 46, 37)
  rlab(105, 72, [烷基“尾”], sz: 10pt)
  rlab(392, 35, [官能团“头”], sz: 9pt)
  lab(8, 12, [全氟辛酸], sz: 11pt, anchor: "west")
  lab(8, 36, [（PFOA）], sz: 11pt, anchor: "west")

  // ==================== 右上：全氟己酸（PFHxA） ====================
  smiles-cetz(smi-pfhxa, origin: P(590, 121), color: false, font-size: 8pt,
    bond-stroke: 0.95pt, rotation: -30deg, atom-annotations: ann6)
  rbox(576, 126, 104, 56)
  rbox(736, 56, 46, 37)
  rlab(548, 82, [烷基“尾”], sz: 10pt)
  rlab(800, 32, [官能团“头”], sz: 9pt)
  lab(492, 12, [全氟己酸], sz: 11pt, anchor: "west")
  lab(492, 36, [（PFHxA）], sz: 11pt, anchor: "west")

  // ==================== 左下：全氟辛烷磺酸（PFOS） ====================
  smiles-cetz(smi-pfos, origin: P(176, 389), color: false, font-size: 8pt,
    bond-stroke: 0.95pt, rotation: -30deg, atom-annotations: ann8)
  rbox(161, 398, 138, 56)
  rbox(366, 288, 47, 42)
  rlab(155, 342, [烷基“尾”], sz: 10pt)
  rlab(435, 245, [官能团“头”], sz: 9pt)
  lab(240, 464, [全氟辛烷磺酸], sz: 9.2pt, anchor: "center")
  lab(240, 483, [（PFOS）], sz: 9.2pt, anchor: "center")

  // ==================== 右下：全氟辛烷磺酰胺（FOSA） ====================
  smiles-cetz(smi-fosa, origin: P(561, 379), color: false, font-size: 8pt,
    bond-stroke: 0.95pt, rotation: -30deg, atom-annotations: ann8)
  rbox(546, 388, 138, 56)
  rbox(760, 290, 47, 44)
  rlab(655, 315, [烷基“尾”], sz: 10pt)
  rlab(812, 250, [官能团“头”], sz: 9pt)
  lab(700, 462, [全氟辛烷], sz: 9.6pt, anchor: "center")
  lab(700, 483, [磺酰胺], sz: 9.6pt, anchor: "center")
})
