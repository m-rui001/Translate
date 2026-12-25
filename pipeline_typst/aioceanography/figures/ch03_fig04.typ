// =====================================================================
// 图 ch03_fig04 —— ConvLSTM 单元内部结构（含预测状态拼接）
// 原图 806×369：输入 [C^(n-1):Ĉ^n] 与 [H^(n-1):Ĥ^n]，四个门 f/i/g/o，
// 顶部细胞状态线 C_t^n → 输出，右下 H_t^n 输出
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 806
#let H = 369
#let wcm = 13.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

#let gfill = rgb("#f0d878")
#let opfill = rgb("#e09070")
#let red = rgb("#d04040")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 浅绿圆角外框
  rect(84, 10, 742, 340, fill: rgb("#e4f0d0"), stroke: rgb("#6a9a4a"), radius: 18pt)

  // 顶部细胞状态主线：⊗ → ⊕ → 输出 C_t^n
  circ(262, 68, 14, fill: opfill, stroke: 0.8pt)
  txt(262, 68, [$times$], size: 12pt)
  circ(486, 68, 14, fill: opfill, stroke: 0.8pt)
  txt(486, 68, [$+$], size: 14pt)
  // 输入 [C^(n-1):Ĉ^n]
  txt(26, 68, [$[C^(n-1) : hat(C)^n]$], size: 12pt)
  ln(((168, 68), (248, 68)), stroke: 1pt)
  ln(((276, 68), (472, 68)), stroke: 1pt)
  ln(((500, 68), (686, 68)), stroke: 1pt)
  arr((690, 68), (744, 68), stroke: 1pt, scale: 0.55)
  txt(760, 52, [$C_t^n$], size: 13pt)
  // 主线红色底框（输入拼接部分）
  ln(((178, 98), (178, 248)), stroke: (paint: red, thickness: 1.2pt))

  // 四个门方块：f_t(σ), i_t(tanh), g_t(σ), o_t(σ)
  let gates = (
    (140, 228, "σ", [f_t]),
    (288, 228, "tanh", [i_t]),
    (436, 228, "σ", [g_t]),
    (578, 228, "σ", [o_t]),
  )
  for g in gates {
    rect(g.at(0), g.at(1), g.at(0) + 78, g.at(1) + 40, fill: gfill, stroke: 0.8pt, radius: 8pt)
    txt(g.at(0) + 39, g.at(1) + 20, g.at(2), size: 11pt)
    // 门本体标签
    txt(g.at(0) + 18, g.at(1) - 32, g.at(3), size: 11pt, style: "italic")
  }
  // tanh 方块（右上）
  rect(632, 112, 710, 152, fill: gfill, stroke: 0.8pt, radius: 8pt)
  txt(671, 132, [tanh], size: 11pt)
  circ(678, 186, 14, fill: opfill, stroke: 0.8pt)
  txt(678, 186, [$times$], size: 12pt)

  // 门 → 运算的连线
  arr((179, 228), (179, 84), stroke: 0.9pt, scale: 0.5)      // f_t → ×
  ln(((262, 100), (262, 228)), stroke: 0.9pt)
  arr((486, 100), (486, 138), stroke: 0.9pt, scale: 0.5)     // i_t → ×(g)
  ln(((327, 228), (327, 180), (472, 180), (472, 84)), stroke: 0.9pt)
  ln(((436, 210), (436, 138)), stroke: 0.9pt)
  circ(436, 168, 14, fill: opfill, stroke: 0.8pt)
  txt(436, 168, [$times$], size: 12pt)
  arr((671, 112), (671, 96), stroke: 0.9pt, scale: 0.5)
  ln(((660, 68), (660, 96)), stroke: 0.9pt)
  ln(((710, 132), (718, 132), (718, 186), (692, 186)), stroke: 0.9pt)
  ln(((617, 228), (617, 190), (664, 190)), stroke: 0.9pt)
  // 输出 h_t^n
  ln(((692, 186), (770, 186), (770, 268)), stroke: 1pt)
  arr((770, 268), (778, 268), stroke: 1pt, scale: 0.55)
  txt(786, 252, [$H_t^n$], size: 13pt)

  // 底部输入 [H^(n-1):Ĥ^n] 总线
  txt(26, 300, [$[H^(n-1) : hat(H)^n]$], size: 12pt)
  ln(((158, 288), (640, 288)), stroke: 1pt)
  // 总线到四个门
  ln(((178, 268), (178, 268)), stroke: 0.9pt)
  for x in (179, 327, 475, 617) {
    ln(((x, 288), (x, 268)), stroke: 0.9pt)
  }
  // 红色反馈线（底部）
  ln(((160, 272), (690, 272)), stroke: (paint: red, thickness: 1.1pt))
  ln(((690, 272), (690, 200)), stroke: (paint: red, thickness: 1.1pt))
  // 右上红色线与 C 主线连接
  ln(((622, 98), (622, 272)), stroke: (paint: red, thickness: 1.1pt))
  // 输出 H_t 标签旁箭头向下
  ln(((770, 118), (770, 118)), stroke: 1pt)
})
