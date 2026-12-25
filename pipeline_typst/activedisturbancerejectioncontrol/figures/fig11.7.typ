// =====================================================================
// 图 11.7 —— 同步降压变换器等效电路（含寄生参数与负载）
// 原图：figures/fig11.7.png（730×220）
// 输入 V_in；高侧/低侧 MOSFET 构成同步开关；L 与 r_L+r_CS；
// 两组输出滤波电容 C1+r_C1、C2+r_C2；负载 Load；输出电压 V_out。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 730
#let kit = kit(730, 220, wcm: 13.5)
#let (P, rect, circle, ln, arr, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.txt, kit.u)

#set page(width: 13.5cm, height: 220 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let cw = 0.9pt + ink
#let wire(a, b) = ln(a, b, stroke: st(ink, 0.9pt))
#let dot(x, y) = draw.circle(P(x, y), radius: 2.8 * u, fill: ink, stroke: none)

// 电感线圈：k 个上凸半波（用平滑折线近似）
#let coil(x0, x1, y, n: 4) = {
  let dx = (x1 - x0) / n
  for k in range(n) {
    let pts = ()
    for j in range(0, 13) {
      let a = 3.14159265 * j / 12
      pts.push((x0 + k * dx + dx * (1 - calc.cos(a)) / 2, y - 7 * calc.sin(a)))
    }
    pl(pts, stroke: st(ink, 0.9pt))
  }
}

// 电阻矩形（水平）
#let res_h(x0, x1, y) = {
  draw.rect(P(x0, y - 6), P(x1, y + 6), fill: white, stroke: st(ink, 0.9pt))
}
// 电阻矩形（竖直）
#let res_v(x, y0, y1) = {
  draw.rect(P(x - 8, y0), P(x + 8, y1), fill: white, stroke: st(ink, 0.9pt))
}
// 电容（水平极板，竖直引线）
#let cap_v(x, y1, y2) = {
  ln((x - 12, y1), (x + 12, y1), stroke: st(ink, 0.9pt))
  ln((x - 12, y2), (x + 12, y2), stroke: st(ink, 0.9pt))
}
// 竖直 N-MOSFET（漏极在上、源极在下）
#let nmos_v(x, ytop, ybot) = {
  // 漏极/源极引线
  wire((x, ytop), (x, 92))
  wire((x, 118), (x, ybot))
  // 沟道（三段竖直短条）
  for dy in (0, 9, 18) {
    ln((x, 92 + dy), (x, 92 + dy + 8), stroke: st(ink, 0.9pt))
  }
  // 栅极板与栅极引线（右侧带箭头）
  ln((x + 8, 92), (x + 8, 118), stroke: st(ink, 0.9pt))
  wire((x + 8, 105), (x + 22, 105))
  wire((x + 22, 105), (x + 22, 118))
  arr((x + 22, 118), (x + 22, 109), col: ink, t: 0.8pt, scale: 0.28)
}
// 水平 N-MOSFET（串在顶部导线中）
#let nmos_h(x0, x1, y) = {
  let xc = (x0 + x1) / 2
  wire((x0, y), (xc - 14, y))
  wire((xc + 14, y), (x1, y))
  // 漏极/源极连接
  wire((xc - 14, y), (xc - 14, y - 8))
  wire((xc - 14, y - 8), (xc - 7, y - 8))
  wire((xc + 14, y), (xc + 14, y - 8))
  wire((xc + 14, y - 8), (xc + 7, y - 8))
  // 沟道（三段水平短条）
  for dx in (0, 9, 18) {
    ln((xc - 14 + dx, y - 8), (xc - 14 + dx + 8, y - 8), stroke: st(ink, 0.9pt))
  }
  // 栅极板与引线
  ln((xc - 14, y - 16), (xc + 14, y - 16), stroke: st(ink, 0.9pt))
  wire((xc, y - 16), (xc, y - 26))
  arr((xc, y - 26), (xc, y - 18), col: ink, t: 0.8pt, scale: 0.28)
}

#context canvas({
  draw.rect(P(0, 0), P(W, 220), fill: white, stroke: none)

  // ---------- 输入源 V_in（左侧电池符号） ----------
  wire((60, 58), (60, 88))
  ln((42, 88), (78, 88), stroke: st(ink, 1.2pt))  // 长极板(+)
  ln((50, 100), (70, 100), stroke: st(ink, 2.0pt)) // 短极板(−)
  wire((60, 100), (60, 160))
  txt(48, 76, [$+$], size: 10pt)
  txt(48, 124, [$-$], size: 10pt)
  txt(100, 100, [$V_("in")$], size: 10pt, anchor: "west")

  // ---------- 顶部主回路 ----------
  // 输入上端 → 高侧开关 → 节点 A
  wire((60, 58), (100, 58))
  nmos_h(100, 142, 58)
  wire((142, 58), (190, 58))
  // 电感 + 寄生电阻
  coil(190, 230, 58, n: 4)
  wire((230, 58), (245, 58))
  res_h(245, 290, 58)
  wire((290, 58), (330, 58))
  wire((330, 58), (400, 58))
  wire((400, 58), (465, 58))
  wire((465, 58), (575, 58))
  // 底部回路
  wire((60, 160), (165, 160))
  wire((165, 160), (330, 160))
  wire((330, 160), (400, 160))
  wire((400, 160), (465, 160))
  wire((465, 160), (575, 160))

  // ---------- 低侧开关（节点 A 到地） ----------
  nmos_v(165, 58, 160)

  // ---------- C1 支路 ----------
  wire((330, 58), (330, 88))
  cap_v(330, 88, 96)
  wire((330, 96), (330, 112))
  res_v(330, 112, 136)
  wire((330, 136), (330, 160))

  // ---------- C2 支路 ----------
  wire((400, 58), (400, 88))
  cap_v(400, 88, 96)
  wire((400, 96), (400, 112))
  res_v(400, 112, 136)
  wire((400, 136), (400, 160))

  // ---------- 负载 ----------
  wire((465, 58), (465, 75))
  draw.rect(P(452, 75), P(480, 135), fill: white, stroke: st(ink, 0.9pt))
  draw.content(P(466, 105), text(size: 9.4pt, fill: ink)[负载], angle: -90deg)
  wire((465, 135), (465, 160))

  // ---------- 输出电压表 ----------
  wire((575, 58), (575, 92))
  draw.circle(P(575, 105), radius: 13 * u, fill: white, stroke: st(ink, 0.9pt))
  draw.content(P(575, 105), text(size: 10pt, fill: ink)[V])
  wire((575, 118), (575, 160))

  // ---------- 节点圆点 ----------
  for (x, y) in ((165, 58), (330, 58), (400, 58), (465, 58), (165, 160), (330, 160), (400, 160), (465, 160)) {
    dot(x, y)
  }

  // ---------- 文字标注 ----------
  txt(200, 88, [$L$], size: 10pt)
  txt(268, 86, [$r_L + r_("CS")$], size: 9.6pt)
  txt(356, 82, [$C_1$], size: 10pt, anchor: "west")
  txt(352, 120, [$r_(C_1)$], size: 9.6pt, anchor: "west")
  txt(426, 82, [$C_2$], size: 10pt, anchor: "west")
  txt(422, 120, [$r_(C_2)$], size: 9.6pt, anchor: "west")
  txt(600, 105, [$V_("out")$], size: 10pt, anchor: "west")
})
