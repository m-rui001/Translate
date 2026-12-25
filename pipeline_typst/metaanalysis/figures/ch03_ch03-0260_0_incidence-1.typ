// ============================================================
// 图 3.4 事件时间数据的示例（6 名受试者的随访年数）
// 原图：ch03_ch03-0260_0_incidence-1.png（1344×480）
// 每人一行深灰条带，按年分段，右侧最多到第 10 年。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1344
#let H = 480
#let k = kit(W, H, wcm: 11.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 11.0cm, height: 11.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

// 受试者及其随访年数（自上而下）
#let rows = (("Victoria", 10), ("Rebecca", 2), ("Nicole", 6), ("Marvin", 5), ("Marie", 9), ("Lea", 10))
#let y0 = 30
#let dy = 66
#let x0 = 170
#let x1 = 1285
#let bar-h = 26

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  let i = 0
  for (name, yrs) in rows {
    let yc = y0 + i * dy
    txt(150, yc, name, size: 10pt, anchor: "east")
    for yr in range(0, yrs) {
      let xa = x0 + (x1 - x0) * yr / 10
      let xb = x0 + (x1 - x0) * (yr + 1) / 10
      draw.rect(P(xa + 1, yc - bar-h / 2), P(xb - 1, yc + bar-h / 2),
        fill: rgb("#3d3d3d"), stroke: none, radius: 1pt)
    }
    i += 1
  }

  // 纵轴（位于第 10 年处）与横轴
  ln((x1, 0), (x1, 443), stroke: st(ink, 0.7pt))
  for yr in range(0, 11) {
    let x = x0 + (x1 - x0) * yr / 10
    txt(x, 438, str(yr), size: 10pt)
  }
  txt(730, 468, [Year], size: 11pt)
})
