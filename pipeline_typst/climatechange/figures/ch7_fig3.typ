// =====================================================================
// 图 7-3 —— pH 标度与常见物质
// 原图：figures/ch7_fig3.png（1200×193）
// 0（酸性）→ 7（中性）→ 14（碱性）渐变色带；
// 上方标注电池酸、柠檬汁、黑咖啡、海水、小苏打、漂白剂及雨水范围。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1200
#let H = 193
#let kit = kit(W, H, wcm: 15.0)
#let (P, rect, ln, txt, pl) = (kit.P, kit.rect, kit.ln, kit.txt, kit.pl)
#let u = kit.u

#set page(width: 15.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.2pt, lang: "zh", region: "cn")

#let ph(v) = 134 + v * 65.2

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 渐变色带（x 60..1130，y 58..146）
  for i in range(0, 268) {
    let x0 = 60 + i * 4
    let x1 = x0 + 4.2
    let f = (x0 - 60) / 1070.0
    let r = if f < 0.5 { 238 } else { int(calc.round(238 + (138 - 238) * (f - 0.5) * 2)) }
    let g = if f < 0.5 { int(calc.round(146 + (230 - 146) * f * 2)) } else { int(calc.round(230 + (138 - 230) * (f - 0.5) * 2)) }
    let b = if f < 0.5 { int(calc.round(50 + (230 - 50) * f * 2)) } else { int(calc.round(230 + (192 - 230) * (f - 0.5) * 2)) }
    rect(x0, 58, x1, 146, fill: rgb(r, g, b), stroke: none)
  }
  // 左端箭头（橙色）与右端箭头（蓝紫）
  pl(((60, 58), (8, 102), (60, 146)), fill: rgb("#ef8a3a"), stroke: st(luma(60), 1.2pt), close: true)
  pl(((1130, 58), (1192, 102), (1130, 146)), fill: rgb("#8a8ac0"), stroke: st(luma(60), 1.2pt), close: true)
  // 色带上下描边
  ln((60, 58), (1130, 58), stroke: st(luma(70), 1.2pt))
  ln((60, 146), (1130, 146), stroke: st(luma(70), 1.2pt))

  // 文字 Acid / Neutral / Base
  txt(55, 102, [酸性], size: 13pt)
  txt(575, 102, [中性], size: 13pt)
  txt(1100, 102, [基线], size: 13pt, fill: white)

  // pH 刻度与数字 0..14
  for v in range(0, 15) {
    let x = ph(v)
    ln((x, 146), (x, 170), stroke: st(luma(60), 1.2pt))
    txt(x, 180, str(v), size: 12pt)
  }

  // 上方标注（竖线 + 文字）
  let labels = ((0, "蓄电池酸液", "(pH 0)"), (2, "柠檬汁", "(pH 2)"), (5, "黑咖啡", "(pH 5)"), (8, "海水", "(pH 8)"), (9.5, "小苏打", "(pH 9.5)"), (13.5, "漂白剂", "(pH 13.5)"))
  for l in labels {
    let x = ph(l.at(0))
    ln((x, 40), (x, 73), stroke: st(luma(60), 1.0pt))
    txt(x, 14, l.at(1), size: 8.6pt)
    txt(x, 34, l.at(2), size: 8.6pt)
  }

  // 雨水范围（pH 5–7）
  let x5 = ph(5)
  let x7 = ph(7)
  ln((x5, 46), (x5, 60), stroke: st(rgb("#d03030"), 1.0pt))
  ln((x7, 46), (x7, 60), stroke: st(rgb("#d03030"), 1.0pt))
  ln((x5, 52), (x7, 52), stroke: st(rgb("#d03030"), 1.2pt), mark: (start: "stealth", end: "stealth", scale: 0.55, fill: rgb("#d03030")))
  txt((x5 + x7) / 2, 42, [雨水], size: 8.6pt, fill: rgb("#d03030"))
  txt((x5 + x7) / 2, 60, [（pH 5 至 7）], size: 8.6pt, fill: rgb("#d03030"))
})
