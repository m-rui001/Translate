// 图 7.5 各国国家贫困线与人均 GDP 的关系（对数横轴）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, gray, lgray, gridc
#let W = 1022
#let H = 606
#let wcm = 15.5
#let (u, P, rect, circle, ln, arr, pl, curve, dot, txt) = kit(W, H, wcm: wcm)
#let fs(px) = px * (wcm / 2.54 * 72 / W) * 1pt
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial"), lang: "en")
#let soft = rgb("#777777")
#let red = rgb("#c05a66")
#let green = rgb("#6a9a3a")
#let purple = rgb("#9a5a8a")
#let blue = rgb("#4a6a9a")
// 对数横轴：$1,000 在 x=120，$100,000 在 x=900（每 10 倍约 390px）
#let XL(gdp) = 120 + calc.log(gdp / 1000, base: 10) * 390
// 纵轴：$0 在 y=520，$35 在 y=80
#let YL(d) = 520 - d * (440 / 35)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(18, 122, [国家 \ 贫困线 \ （每日）], size: fs(20), anchor: "north-west")
  for (d, y) in ((0, 520), (5, 457), (10, 394), (15, 331), (20, 268), (25, 206), (30, 143), (35, 80)) {
    ln((100, y), (960, y), col: gridc, t: 1.1pt)
    txt(92, y, [\$] + str(d), size: fs(17), anchor: "east")
  }
  // 对数横轴刻度和网格
  for (g, t) in ((1000, "\$1,000"), (2000, "\$2,000"), (5000, "\$5,000"), (10000, "\$10,000"), (20000, "\$20,000"), (100000, "\$100,000")) {
    let x = XL(g)
    ln((x, 60), (x, 520), col: gridc, t: 1.1pt)
    txt(x, 536, t, size: fs(16))
  }
  ln((120, 60), (120, 520), col: gray, t: 2.0pt)
  ln((120, 520), (960, 520), col: gray, t: 2.0pt)
  txt(440, 560, [人均年 GDP（对数尺度）], size: fs(19))
  // 国际贫困线 $2.15
  ln((100, YL(2.15)), (960, YL(2.15)), col: gray, t: 2.4pt, dash: (5pt, 4pt))
  txt(900, YL(2.15) - 12, [国际贫困线：\$2.15], size: fs(17), fill: soft, anchor: "east")
  // 国家点（region 颜色；gdp,  poverty line, size, label, label position）
  let pts = (
    (900, 36.4, 21, "United States", "left"), (880, 36.0, 8, "", "left"), (900, 32.8, 7, "Canada", "right"), (890, 31.0, 6, "", "left"), (890, 30.4, 8, "Germany", "left"),
    (850, 27.4, 8, "United Kingdom", "left"), (840, 26.8, 7, "", "left"), (830, 24.8, 7, "Italy", "left"), (820, 23.2, 6, "", "left"), (810, 21.0, 7, "Czechia", "left"),
    (790, 17.0, 7, "Portugal", "left"), (770, 13.0, 7, "Argentina", "left"), (760, 11.5, 6, "", "left"), (760, 9.8, 9, "Russia", "left"), (750, 7.8, 9, "Kazakhstan", "left"),
    (740, 7.6, 7, "Chile", "left"), (720, 6.5, 8, "Brazil", "left"), (640, 5.5, 10, "China", "left"), (620, 3.8, 17, "Sri Lanka", "left"), (650, 3.4, 9, "", "left"),
    (480, 10.8, 6, "Bolivia", "right"), (450, 6.8, 6, "Honduras", "right"), (520, 6.0, 6, "Iraq", "right"), (540, 4.0, 7, "Laos", "right"), (500, 4.2, 9, "Pakistan", "left"),
    (420, 2.7, 9, "", "left"), (380, 2.6, 6, "Haiti", "left"), (330, 2.3, 5, "Benin", "left"), (300, 2.5, 8, "Ethiopia", "right"), (250, 2.3, 6, "", "left"),
    (190, 2.2, 5, "Niger", "left"), (160, 2.1, 5, "", "left"),
  )
  for (g, d, s, name, pos) in pts {
    let x = XL(g)
    let y = YL(d)
    let c = if g > 30000 { blue } else if g > 16000 { purple } else if g > 4000 { green } else { red }
    circle(x, y, s, fill: c, stroke: none)
    if name != "" {
      if pos == "left" { txt(x + s + 4, y - 12, name, size: fs(17), fill: c, anchor: "north-west") }
      else { txt(x - s - 4, y - 12, name, size: fs(17), fill: c, anchor: "north-east") }
    }
  }
})
