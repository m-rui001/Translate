// 图 26.19　电子结合能能级图与 3p→2p 跃迁序列
// 左侧箭头示结合能增大方向；e(1)–e(4) 为里德堡/激发态能级，下方为 2p 芯能级。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 946
#let H = 657
#let w-cm = 7.5
#let u = w-cm / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt)
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let ink = rgb("#111111")
  let grey = rgb("#666666")
  let yellow = rgb("#f5b400")
  // 左侧结合能方向箭头
  draw.line(P(62, 14), P(62, 610), stroke: 1.4pt + ink, mark: (end: "stealth", fill: ink, scale: 0.7))
  draw.content(P(28, 300), text(size: 12pt, rotate(-90deg, reflow: true)[电子结合能 [eV]]))

  // 顶部四条虚线能级 e(1)..e(4)
  let yl = (150, 112, 76, 42)
  let en = ("2.6", "1.2", "−0.4", "−1.9")
  for i in range(0, 4) {
    let y = yl.at(i)
    draw.line(P(135, y), P(842, y), stroke: (paint: ink, thickness: 1.2pt, dash: "dashed"))
    draw.content(P(92, y), text(size: 11pt, style: "italic")[e(#(i + 1))])
    draw.content(P(878, y), text(size: 11pt)[#en.at(i)])
  }
  // 3p 实线能级
  draw.line(P(188, 268), P(838, 268), stroke: 1.6pt + ink)
  draw.content(P(146, 268), text(size: 13pt, style: "italic")[3p])
  draw.content(P(878, 268), text(size: 11pt)[9.6])
  // 2p3/2 与 2p1/2 实线能级
  draw.line(P(192, 578), P(832, 578), stroke: 1.6pt + ink)
  draw.line(P(196, 614), P(824, 614), stroke: 1.6pt + ink)
  draw.content(P(112, 570), text(size: 13pt, style: "italic")[2p₃/₂])
  draw.content(P(112, 620), text(size: 13pt, style: "italic")[2p₁/₂])
  draw.content(P(862, 570), text(size: 11pt)[202.1])
  draw.content(P(862, 620), text(size: 11pt)[203.6])
  // 2p 空心圆（初始空穴）
  draw.circle(P(280, 578), radius: 9 * u, fill: white, stroke: 1.6pt + ink)
  draw.circle(P(592, 614), radius: 9 * u, fill: white, stroke: 1.6pt + ink)
  // 两组黄点与跃迁箭头（1–4 与 1–3）
  let dot(x, y) = {
    draw.circle(P(x, y), radius: 9 * u, fill: yellow, stroke: 1.4pt + rgb("#c89000"))
  }
  // 左组（来自 2p3/2）：箭头到 e1..e4
  let starts = ((280, 578), (592, 614))
  let targetsL = ((300, 150), (378, 112), (444, 76), (515, 42))
  let xt = (285, 372, 430, 500)
  for i in range(0, 4) {
    let (tx, ty) = targetsL.at(i)
    draw.line(P(starts.at(0).at(0), starts.at(0).at(1)), P(tx - 10, ty + 14), stroke: 1.2pt + ink, mark: (end: "stealth", fill: ink, scale: 0.55))
    dot(tx, ty)
    draw.content(P(xt.at(i), 205 - i * 6), text(size: 11pt, style: "italic")[#(i + 1)])
  }
  // 右组（来自 2p1/2）：箭头到 e1,e2,e3（到 e3 下方）
  let targetsR = ((640, 150), (727, 112), (800, 76))
  let xr = (625, 700, 762)
  for i in range(0, 3) {
    let (tx, ty) = targetsR.at(i)
    draw.line(P(starts.at(1).at(0), starts.at(1).at(1)), P(tx - 10, ty + 14), stroke: 1.2pt + ink, mark: (end: "stealth", fill: ink, scale: 0.55))
    dot(tx, ty)
    draw.content(P(xr.at(i), 205 - i * 6), text(size: 11pt, style: "italic")[#(i + 1)])
  }
})
