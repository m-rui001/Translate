// =====================================================================
// 图 3.24 —— 基础位移 z_r 与有效/接触力 F_ef, F_sd 的时程响应
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-24.png（964×443 px）
// 画面：左 (a) 基础位移 z_r（m）随时间（s），峰值 z_r 标在 −0.105 处；
// 右 (b) 力 F_ef/sd（kN）随时间（s），含峰值 F_sd,peak 与 F_ef,peak
// 两条曲线（虚线/实线）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 964
#set page(width: 14cm, height: 443 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

// 折线/曲线采样（分段线性，用给定锚点）
#let curve(pts) = pts.map(p => P(p.at(0), p.at(1)))

#canvas({
  draw.rect(P(0, 0), P(964, 443), fill: white, stroke: none)

  // ================ (a) 基础位移 z_r ================
  // 坐标轴：零线在 y=200，底部时间轴在 y=380
  draw.line(P(80, 80), P(80, 380), stroke: 1.1pt + ink)
  draw.line(P(80, 380), P(440, 380), stroke: 1.1pt + ink)
  draw.line(P(80, 200), P(440, 200), stroke: (paint: ink, thickness: 0.6pt, dash: "dotted"))
  // y 刻度 0, -0.05, -0.10, -0.15
  for (i, t) in ("0", "-0.05", "-0.10", "-0.15").enumerate() {
    let y = 200 + i * 55
    draw.line(P(74, y), P(80, y), stroke: 0.8pt + ink)
    draw.content(P(45, y), text(size: 8pt)[#t], anchor: "center")
  }
  // x 刻度 0..1
  for (i, t) in ("0", "0.2", "0.4", "0.6", "0.8", "1").enumerate() {
    let x = 80 + i * 66
    draw.line(P(x, 380), P(x, 374), stroke: 0.8pt + ink)
    draw.content(P(x, 398), text(size: 7pt)[#t], anchor: "center")
  }
  // 响应曲线：从 0 迅速下落至 -0.105 后回升到 -0.055
  let zr = ((80, 200), (95, 197), (110, 250), (128, 316), (150, 293), (180, 272),
            (220, 262), (280, 262), (350, 263), (420, 263))
  draw.line(..curve(zr), stroke: 1.3pt + ink)
  // 峰值虚线
  draw.line(P(80, 316), P(128, 316), stroke: (paint: ink, thickness: 0.8pt, dash: "dashed"))
  draw.content(P(180, 340), text(size: 8.5pt)[$z_r$ 峰值], anchor: "center")
  draw.content(P(58, 280), text(size: 8.5pt)[$z_r$], anchor: "center")
  draw.content(P(60, 130), text(size: 8.5pt)[$z_r$ (m)], anchor: "center")
  draw.content(P(250, 428), text(size: 9pt)[时间 (s)], anchor: "center")
  draw.content(P(155, 105), text(size: 9pt)[(a)], anchor: "center")

  // ================ (b) 力 F_ef / F_sd ================
  // 坐标轴
  draw.line(P(530, 80), P(530, 370), stroke: 1.1pt + ink)
  draw.line(P(530, 350), P(920, 350), stroke: 1.1pt + ink)
  for (i, t) in ("0", "2", "4", "6", "8", "10").enumerate() {
    let y = 350 - i * 42
    draw.line(P(524, y), P(530, y), stroke: 0.8pt + ink)
    draw.content(P(506, y), text(size: 8pt)[#t], anchor: "center")
  }
  for (i, t) in ("0", "0.2", "0.4", "0.6", "0.8", "1").enumerate() {
    let x = 530 + i * 65
    draw.line(P(x, 350), P(x, 356), stroke: 0.8pt + ink)
    draw.content(P(x, 374), text(size: 7pt)[#t], anchor: "center")
  }
  // 力曲线：峰值约 8 kN 后衰减振荡
  let fsd = ((530, 350), (560, 340), (585, 180), (610, 150), (640, 260), (670, 290),
             (700, 230), (740, 270), (800, 280), (880, 285))
  draw.line(..curve(fsd), stroke: 1.3pt + ink)
  let fef = ((530, 350), (560, 335), (585, 240), (610, 220), (640, 290), (670, 310),
             (700, 270), (740, 295), (800, 300), (880, 302))
  draw.line(..curve(fef), stroke: (paint: ink, thickness: 1.1pt, dash: "dashed"))
  // 峰值标注与图例
  draw.line(P(610, 150), P(760, 150), stroke: (paint: ink, thickness: 0.7pt, dash: "dotted"))
  draw.content(P(800, 145), text(size: 8.5pt)[$F_("sd, peak")$], anchor: "center")
  draw.content(P(800, 215), text(size: 8.5pt)[$F_("ef, peak")$], anchor: "center")
  draw.line(P(610, 220), P(760, 220), stroke: (paint: ink, thickness: 0.7pt, dash: "dotted"))
  draw.content(P(850, 260), text(size: 8.5pt)[$F_("ef")$], anchor: "center")
  draw.content(P(850, 180), text(size: 8.5pt)[$F_("sd")$], anchor: "center")
  draw.content(P(560, 130), text(size: 8.5pt)[$F_("ef/sd")$ (kN)], anchor: "center")
  draw.content(P(720, 420), text(size: 9pt)[时间 (s)], anchor: "center")
  draw.content(P(650, 105), text(size: 9pt)[(b)], anchor: "center")
})
