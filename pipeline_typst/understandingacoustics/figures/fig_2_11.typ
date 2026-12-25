// 图 2.11：黏性阻尼（指数衰减，左）与库仑摩擦阻尼（线性衰减，右）的位移时间波形
#set page(width: 14cm, height: 6.25cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 11pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1120
#let H = 500
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 使用简洁排版避免公式重叠（字号与行距按原图比例收敛）
  draw.content(P(2, 22), anchor: "north-west", text(size: 8pt, fill: ink)[图 2.11（左）黏性])
  draw.content(P(2, 52), anchor: "north-west", text(size: 8pt, fill: ink)[阻尼力 $F_("vis") = -R_m v$，])
  draw.content(P(2, 82), anchor: "north-west", text(size: 8pt, fill: ink)[产生按指数])
  draw.content(P(2, 112), anchor: "north-west", text(size: 8pt, fill: ink)[衰减的振幅。（右）])
  draw.content(P(2, 142), anchor: "north-west", text(size: 8pt, fill: ink)[摩擦（库仑）])
  draw.content(P(2, 172), anchor: "north-west", text(size: 8pt, fill: ink)[阻尼力 $F_d = -mu$])
  draw.content(P(2, 202), anchor: "north-west", text(size: 8pt, fill: ink)[$(m g)$，产生按])
  draw.content(P(2, 232), anchor: "north-west", text(size: 8pt, fill: ink)[时间线性衰减的振幅。])
  draw.content(P(2, 262), anchor: "north-west", text(size: 8pt, fill: ink)[（图引自 Pippard [19]）])

  // 左波形：指数衰减
  let left = range(0, 1900).map(i => {
    let x = 320 + i * 0.2
    let a = 185 * calc.exp(-(x - 320) / 105)
    P(x, 195 - a * calc.sin(2 * calc.pi * (x - 320) / 19))
  })
  draw.line(..left, stroke: 1.4pt + ink)
  // 右波形：线性衰减
  let right = range(0, 1400).map(i => {
    let x = 760 + i * 0.2
    let a = 185 * calc.max(0, 1 - (x - 760) / 320)
    P(x, 190 - a * calc.sin(2 * calc.pi * (x - 760) / 17))
  })
  draw.line(..right, stroke: 1.4pt + ink)

  // 底部图注
  draw.content(P(2, 440), anchor: "north-west", text(size: 9pt, fill: ink)[图 2.11，直到质量块静止。每周期的衰减量恒定，因此振幅])
  draw.content(P(2, 478), anchor: "north-west", text(size: 9pt, fill: ink)[随时间线性减小，而非按指数衰减 [19]。])
})
