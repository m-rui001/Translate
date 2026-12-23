// =====================================================================
// 图 3.61 —— 氢甲酰化–还原胺化（氢氨甲基化）串联反应示意图
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_3_61.png（885×251 px）
//
// 有机分子骨架全部由 typed-smiles（SMILES → 骨架式）绘制：
//   底物  CH2=CH-(CH2)7-CH3                 1-decene        SMILES: C=CCCCCCCC
//   醛    O=CH-CH2-CH2-(CH2)7-CH3           undecanal       SMILES: {H}C(=O)CCCCCCCCCC
//   亚胺  (Et)2N-CH=CH-CH2-(CH2)7-CH3       enamine         SMILES: {N(Et)_2}C({H})=CCCCCCCCC
//   胺    (Et)2N-CH2-CH2-CH2-(CH2)7-CH3     N,N-diethylundecan-1-amine
//                                                           SMILES: {N(Et)_2}C({H})CCCCCCCCCC
//   重复单元括号 ( )7 为 CeTZ 文字标注，叠放在骨架链上。
// 三段拼图色块、反应箭头、条件文字等仍用 CeTZ 按原图像素坐标摆放。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "@preview/typed-smiles:0.14.0": smiles-cetz

// 画布：原图 885×251，宽 18 cm
#let u = 18 / 885
#set page(width: 18cm, height: 251 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// 调色板（取自原图）
#let c-blue  = rgb("#18AEE4") // 蓝色段（还原胺化）
#let c-green = rgb("#89C763") // 绿色段（氢甲酰化）
#let c-gray  = rgb("#EBEBEA") // 灰色段（底物）
#let c-edge  = rgb("#939597") // 拼图轮廓灰
#let c-ink   = rgb("#222222") // 文字与化学键

#let edge-st = stroke(paint: c-edge, thickness: 1.5pt)
#let mol-scale = 0.27
#let mol-font = 10pt
// 用 CeTZ group scale 缩放 typed-smiles 分子（smiles-cetz 内部的 scale 参数
// 在当前 canvas 单位下不生效，故在外部统一按键长 cm 缩放）
#let mol(smi, x, y, s: mol-scale, rot: 0deg, mirror: none) = draw.group({
  draw.scale(s, origin: P(x, y))
  smiles-cetz(smi, origin: P(x, y), color: false, rotation: rot, mirror: mirror, font-size: mol-font, bond-stroke: 0.42pt)
})

// ---------------------------------------------------------------------
// 基础图形（色块与拼图轮廓）
// ---------------------------------------------------------------------
#let disc(cx, cy, r, col) = draw.circle(P(cx, cy), radius: r * u, fill: col, stroke: none)
#let arc-stroke(cx, cy, r, a0, a1, st: edge-st) = {
  let n = 40
  let pts = ()
  for i in range(n + 1) {
    let a = (a0 + (a1 - a0) * i / n) * 1deg
    pts.push(P(cx + r * calc.cos(a), cy - r * calc.sin(a)))
  }
  draw.line(..pts, stroke: st)
}
// 反应箭头（水平直线 + 开放 V 形箭头）
#let rxn-arrow(x0, x1, y, hl: 11, hw: 7) = {
  draw.line(P(x0, y), P(x1, y), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.line(P(x1, y), P(x1 - hl, y - hw), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.line(P(x1, y), P(x1 - hl, y + hw), stroke: stroke(paint: c-ink, thickness: 1.2pt))
}
#let chem(body) = text(size: 11pt, fill: c-ink, body)
// 重复单元括号（大号圆括号 + 下标 7）
#let brackets(cx, cy) = {
  draw.content(P(cx - 8, cy - 1), text(size: 22pt, fill: c-ink)[(], anchor: "center")
  draw.content(P(cx + 8, cy - 1), text(size: 22pt, fill: c-ink)[)], anchor: "center")
  draw.content(P(cx + 17, cy + 12), text(size: 9pt, fill: c-ink)[7], anchor: "center")
}

#context canvas({
  // 白色底板：固定画布为原图范围 (0,0)~(885,251)
  draw.rect(P(0, 0), P(885, 251), fill: white, stroke: none)

  // -------------------------------------------------------------------
  // 1. 拼图式背景色块（y = 42..138）
  // -------------------------------------------------------------------
  // 1a. 蓝色块（右段）
  draw.rect(P(358, 42), P(871, 138), radius: 8 * u, fill: c-blue, stroke: edge-st)
  // 1b. 灰色块（左段）
  draw.rect(P(12, 42), P(163, 138), radius: 6 * u, fill: c-gray, stroke: edge-st)
  // 1c. 绿色块（中段）
  draw.rect(P(162, 42), P(359, 138), fill: c-green, stroke: none)
  disc(155, 90.5, 25.5, c-green)
  disc(366, 91.5, 27.5, c-green)
  draw.line(P(162, 42), P(358.5, 42), stroke: edge-st)
  draw.line(P(162, 138), P(358.5, 138), stroke: edge-st)
  draw.line(P(162, 42), P(162, 66), stroke: edge-st)
  draw.line(P(162, 115), P(162, 138), stroke: edge-st)
  arc-stroke(155, 90.5, 25.5, 74, 286)
  draw.line(P(358.5, 42), P(358.5, 65.5), stroke: edge-st)
  draw.line(P(358.5, 117.5), P(358.5, 138), stroke: edge-st)
  arc-stroke(366, 91.5, 27.5, -74, 74)
  // 1d. 灰色块左缘的凹口
  draw.circle(P(19.6, 90), radius: 24.4 * u, fill: white, stroke: edge-st)

  // -------------------------------------------------------------------
  // 2. 顶部两段反应名称
  // -------------------------------------------------------------------
  draw.content(P(295, 25), text(size: 12.5pt, fill: c-ink)[Hydroformylation], anchor: "center")
  draw.content(P(652, 25), text(size: 12.5pt, fill: c-ink)[Reductive Amination], anchor: "center")

  // -------------------------------------------------------------------
  // 3. 底物：1-癸烯 CH2=CH-(CH2)7-CH3（SMILES: C=CCCCCCCC）
  // -------------------------------------------------------------------
  mol("C=CCCCCCCC", 90, 88, s: 0.25)
  brackets(102, 94)

  // -------------------------------------------------------------------
  // 4. 第一步：氢甲酰化（[Rh] / CO/H2），生成十一醛
  // -------------------------------------------------------------------
  rxn-arrow(161, 226, 100)
  draw.content(P(200, 77), chem[[Rh]], anchor: "center")
  draw.content(P(183, 107), chem[CO/H#sub[2]], anchor: "center")
  // 醛：O=CH-CH2-CH2-(CH2)7-CH3（SMILES: {H}C(=O)CCCCCCCCCC）
  mol("{H}C(=O)CCCCCCCCCC", 292, 88, s: 0.24)
  brackets(336, 94)

  // -------------------------------------------------------------------
  // 5. 第二步：与 HN(Et)2 缩合脱水，生成烯胺
  // -------------------------------------------------------------------
  draw.content(P(429, 62), chem[HN(Et)#sub[2]], anchor: "center")
  draw.content(P(460, 124), chem[H#sub[2]O], anchor: "center")
  // 可逆反应双线箭头（鱼叉式）
  draw.line(P(401, 91), P(490, 91), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.line(P(490, 91), P(480, 83), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.line(P(401, 94), P(490, 94), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  draw.line(P(401, 94), P(410, 102), stroke: stroke(paint: c-ink, thickness: 1.2pt))
  // 胺进攻的弯箭头（HN(Et)2 → 反应箭头）
  draw.line(P(404, 71), P(405, 80), P(409, 87), P(418, 91), P(430, 92), stroke: stroke(paint: c-ink, thickness: 1.25pt))
  // 脱水弯箭头（反应箭头 → H2O）：弧形折线 + 末端 V 形箭头
  draw.line(P(430, 94), P(438, 97), P(446, 102), P(453, 108), P(459, 114), stroke: stroke(paint: c-ink, thickness: 1.25pt))
  draw.line(P(459, 114), P(450, 111), stroke: stroke(paint: c-ink, thickness: 1.25pt))
  draw.line(P(459, 114), P(467, 108), stroke: stroke(paint: c-ink, thickness: 1.25pt))
  // 烯胺：(Et)2N-CH=CH-CH2-(CH2)7-CH3（SMILES: {N(Et)_2}C({H})=CCCCCCCCC）
  mol("{N(Et)_2|offset=(0.3, 1.0)}C({H})=CCCCCCCCC", 558, 88, s: 0.26, mirror: "vertical")
  brackets(598, 94)

  // -------------------------------------------------------------------
  // 6. 第三步：催化加氢（[Rh] / H2），生成叔胺
  // -------------------------------------------------------------------
  rxn-arrow(636, 724, 90)
  draw.content(P(684, 78), chem[[Rh]], anchor: "center")
  draw.content(P(690, 104), chem[H#sub[2]], anchor: "center")
  // 产物：(Et)2N-CH2-CH2-CH2-(CH2)7-CH3（SMILES: {N(Et)_2}C({H})CCCCCCCCCC）
  mol("{N(Et)_2|offset=(0.3, 1.0)}C({H})CCCCCCCCCC", 796, 88, s: 0.25, mirror: "vertical")
  brackets(833, 94)

  // -------------------------------------------------------------------
  // 7. 底部大括号与总反应名称
  // -------------------------------------------------------------------
  {
    let br = ((15, 164), (15, 174), (18, 181), (25, 183), (428, 183), (441, 197),
      (454, 183), (857, 183), (865, 181), (869, 174), (869, 164))
    draw.line(..br.map(p => P(p.at(0), p.at(1))), stroke: stroke(paint: c-ink, thickness: 1.6pt), join: "round")
  }
  draw.content(P(438, 236), text(size: 14pt, fill: c-ink)[Hydroaminomethylation], anchor: "center")
})
