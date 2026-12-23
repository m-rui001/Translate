// =====================================================================
// 图 4.20 —— 油醇的氢胺甲基化反应式
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_20.png（765×159 px）
//
// 反应：油醇 HO–(CH2)8–CH=CH–(CH2)7–CH3 + Et2NH
//        --[CO/H2, Rh, MeOH/n-dodecane, 150 °C, 4 h, 30 bar]-->
//        HO–CH2–(CH2)7–CH(NEt2)–CH2–(CH2)7–CH3，Y = 49 %
//
// 骨架式用 typed-smiles 生成，原图的“(CH2)7”重复单元以括号+下标形式叠加：
//   * 油醇（顺式-9-十八碳烯-1-醇）：
//       OCC/C=C\CC  （顺式双键；C2 与 C6 为图纸上的 CH2 重复单元，各标注下标 7）
//   * 支链胺产物：
//       OCCCC({NEt_2})CCC  （NEt₂ 为支链标签；C2 与 C6 同样标注 (CH2)7）
// 其余文字、箭头与条件保留原图坐标。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

#let W = 18
#let u = W / 765
#set page(width: W * 1cm, height: 159 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 12.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = black

// 用 SMILES 画分子；s 为键长（cm），fs 为原子标签字号
#let mol(body, x, y, s: 0.62, rot: 0deg, fs: 9.5pt, name: none, ..args) = draw.group(name: "mol-" + name, {
  draw.scale(s, origin: P(x, y))
  smiles-cetz(body, origin: P(x, y), color: false, scale: s, font-size: fs, rotation: rot, name: name, ..args)
})

// 重复单元括号：以锚点为中心向 side 鼓起的细长圆弧
#let paren(anchor, side: -1, dx: 0, h: 0.74, bulge: 0.06) = {
  let pts = ()
  for k in range(0, 13) {
    let t = k / 12
    let yy = h / 2 - t * h
    let xx = dx + side * bulge * calc.sin(calc.pi * t)
    pts.push((rel: (xx, yy), to: anchor))
  }
  draw.line(..pts, stroke: 1.0pt)
}
// 一个 CH2 重复单元的两侧括号 + 下标 7
#let unit(anchor, dx: 0.22, sub-y: -0.50) = {
  paren(anchor, side: -1, dx: -dx)
  paren(anchor, side: 1, dx: dx)
  draw.content((rel: (0, sub-y), to: anchor), anchor: "center", text(size: 9pt, fill: ink)[7])
}

#context canvas({
  draw.rect((0cm, 0cm), (W * 1cm, -159 * u * 1cm), fill: white, stroke: none)

  // ================= 左侧：油醇（顺式烯醇原料） =================
  mol("OCC/C=C\\CC", 82, 68, s: 0.58, name: "ol", rot: 0deg)
  unit("mol-ol.ol.atom-2")
  unit("mol-ol.ol.atom-5")

  // 加号与胺试剂
  draw.content(P(224, 86), text(size: 14pt, "＋"), anchor: "center")
  draw.content(P(285, 86), text(size: 14pt)[Et#sub[2]NH], anchor: "center")

  // ================= 中间：反应箭头与条件 =================
  draw.line(P(352, 70), P(558, 70), stroke: 1.4pt)
  draw.line(P(558, 70), P(539, 62), stroke: 1.4pt)
  draw.line(P(558, 70), P(539, 78), stroke: 1.4pt)
  draw.content(P(456, 20), text(size: 12.5pt)[CO/H#sub[2]], anchor: "center")
  draw.content(P(456, 47), text(size: 12.5pt, "[Rh]"), anchor: "center")
  draw.content(P(456, 98), text(size: 12.5pt)[MeOH/#emph[n]-dodecane], anchor: "center")
  draw.content(P(456, 122), text(size: 12.5pt, "T = 150°C, 4 h,"), anchor: "center")
  draw.content(P(456, 146), text(size: 12.5pt)[p(CO/H#sub[2]) = 30 bar], anchor: "center")

  // ================= 右侧：支化胺产物 =================
  mol("OCCCC({NEt_2})CCC", 692, 80, s: 0.5, name: "pr", rot: 0deg, mirror: "vertical")
  unit("mol-pr.pr.atom-2")
  unit("mol-pr.pr.atom-6")
  // 产率
  draw.content(P(678, 130), text(size: 12.5pt, "Y = 49%"), anchor: "center")
})
