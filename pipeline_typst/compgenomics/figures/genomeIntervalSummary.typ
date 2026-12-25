// 基因组区间信息汇总：TFBS 位置（绿块）、甲基化百分比（红柱）、read 覆盖度（蓝面积）。原图 766×278。
#set page(width: 14cm, height: 5.08cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 14.0 / 766
#let P(x, y) = (x * u, -y * u)
#let rnd(i, k) = calc.abs(calc.fract(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453))

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(766, 278), fill: rgb("#050505"), stroke: none)
  draw.content(P(408, 18), text(size: 10.4pt, fill: rgb("#d8d8d8"))[包含不同信息的基因组区间], anchor: "center")
  // 三个轨道框
  let tx0 = 112
  let tx1 = 750
  let box(y0, y1) = draw.rect(P(tx0, y0), P(tx1, y1), fill: none, stroke: 1.4pt + rgb("#777777"))
  box(32, 88)
  box(100, 178)
  box(190, 254)
  // 左侧标签
  draw.content(P(104, 46), text(size: 7.8pt, fill: rgb("#d0d0d0"))[TFBS], anchor: "east")
  draw.content(P(104, 68), text(size: 7.8pt, fill: rgb("#d0d0d0"))[位置], anchor: "east")
  draw.content(P(104, 120), text(size: 7.8pt, fill: rgb("#d0d0d0"))[Percent], anchor: "east")
  draw.content(P(104, 142), text(size: 7.8pt, fill: rgb("#d0d0d0"))[Methylation], anchor: "east")
  draw.content(P(104, 208), text(size: 7.8pt, fill: rgb("#d0d0d0"))[Read], anchor: "east")
  draw.content(P(104, 230), text(size: 7.8pt, fill: rgb("#d0d0d0"))[Coverage], anchor: "east")
  // 轨道 1：TFBS 绿色小矩形
  let tfbs = (
    (150, 40), (170, 42), (190, 40), (230, 60), (250, 62), (280, 52), (320, 64), (340, 50),
    (360, 52), (390, 62), (450, 68), (470, 70), (490, 72), (520, 64), (540, 66), (580, 70),
    (610, 48), (640, 60), (660, 66), (680, 62), (710, 50), (730, 54),
  )
  for (x, y) in tfbs {
    draw.rect(P(x, y), P(x + 16, y + 7), fill: rgb("#3ad83a"), stroke: none)
  }
  // 轨道 2：红色甲基化柱（高度变化）
  let x = tx0 + 2
  let i = 0
  while x < tx1 - 4 {
    let gap = rnd(i, 3) > 0.18
    if gap {
      let h = 10 + rnd(i, 5) * 48
      draw.rect(P(x, 174 - h), P(x + 4, 174), fill: rgb("#e02040"), stroke: none)
    }
    x += 5.6
    i += 1
  }
  // 轨道 3：蓝色 read 覆盖度面积
  let cov = range(120).map(k => {
    let t = k / 119
    let x = tx0 + 2 + t * (tx1 - tx0 - 4)
    let env = 10 + 46 * calc.exp(-calc.pow((t - 0.18) / 0.11, 2)) + 54 * calc.exp(-calc.pow((t - 0.56) / 0.18, 2)) + 44 * calc.exp(-calc.pow((t - 0.66) / 0.14, 2))
    let y = 250 - env * (0.75 + 0.25 * rnd(k, 9))
    P(x, y)
  })
  draw.line(..cov, P(tx1 - 2, 250), P(tx0 + 2, 250), close: true, fill: rgb("#3a3ab0"), stroke: rgb("#5a5ae0"))
})
