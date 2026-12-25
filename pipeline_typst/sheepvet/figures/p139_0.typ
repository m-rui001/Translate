// =====================================================================
// p139_0 —— Dry or early-pregnant ewes (50 kg)：牧草高度与采食量/干物质采食量关系
// 原图：p139_0.jpg（663×411）
// 内容：横轴 Pasture height (cm) 40–80（每 5cm 一刻度），
//       纵轴 Feed-on-offer (kg/ha) or DMI (g/day) 0–30；
//       黑、红、蓝三条上升曲线（红/蓝/黑分别对应不同品质或补充水平），
//       另有一条深红水平参考线（约 6.0 kg/ha）。
// 说明：坐标按原图像素量取（原点 (55,300)，x 每 5cm 约 69.5px，y 每 1 单位 9.6px）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 663
#let H = 411
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

#let c-red = rgb("#b01020")
#let c-blue = rgb("#1f4fa0")
#let c-black = rgb("#222222")

// 像素换算：x 轴 40 → 55，每 5cm 为 69.5px；y 轴 0 → 300，每 1 单位 9.6px
#let X(v) = 55 + (v - 40) * 13.9
#let Y(v) = 300 - v * 9.6

#let hs = (40, 50, 60, 70, 80)
#let black = (2.9, 5.2, 8.2, 11.5, 15.4)
#let red = (2.2, 4.6, 8.1, 12.0, 16.4)
#let blue = (1.5, 3.9, 7.1, 10.5, 13.7)

#let topts(vals) = range(0, 5).map(i => (X(hs.at(i)), Y(vals.at(i))))

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标轴与刻度 ----------------
  draw.line(P(55, 300), P(630, 300), stroke: st(ink, 1pt))
  draw.line(P(55, 300), P(55, 8), stroke: st(ink, 1pt))
  // x 刻度 40–80 每 5
  for i in range(0, 9) {
    let v = 40 + i * 5
    let x = X(v)
    draw.line(P(x, 300), P(x, 306), stroke: st(ink, 0.9pt))
    txt(x, 323, str(v), size: 8pt)
  }
  // y 刻度 0–30 每 5
  for i in range(0, 7) {
    let v = i * 5
    let y = Y(v)
    draw.line(P(48, y), P(55, y), stroke: st(ink, 0.9pt))
    if v == 0 { txt(42, y, [0], size: 8pt, anchor: "east") } else { txt(42, y, str(v), size: 8pt, anchor: "east") }
  }
  // 轴标题
  txt(335, 352, [草层高度（cm）], size: 9pt, weight: "bold")
  txt(18, 155, [牧草供应量（kg/ha）或干物质采食量（g/日）], size: 8.6pt, weight: "bold", angle: -90deg)
  // 标题
  txt(335, 22, [空怀或妊娠早期母羊（50 kg）], size: 9pt, weight: "bold")

  // ---------------- 水平参考线 ----------------
  draw.line(P(55, Y(6.0)), P(620, Y(6.0)), stroke: st(c-red, 1.6pt))

  // ---------------- 三条曲线 ----------------
  pl(topts(black), stroke: st(c-black, 1.9pt))
  pl(topts(red), stroke: st(c-red, 1.9pt, dash: (array: (4pt, 2.6pt))))
  pl(topts(blue), stroke: st(c-blue, 1.9pt))
})
