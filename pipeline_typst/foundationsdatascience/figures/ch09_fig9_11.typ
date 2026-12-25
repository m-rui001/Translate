// 图 9.11：根节点为 1 的概率 q(p) 随叶节点为 1 的概率 p 变化（相变处斜率为 1）
// 原图 1492×643 px，坐标按原图像素（左上原点，y 向下）布置。
#set page(width: 16cm, height: 6.89cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 12.5pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1492.0
#let PH = 643.0
#let u = 16cm / PW
#let P(x, y) = (x * u, -y * u)

#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 坐标轴（原点在 (505, 506)，横轴到 p=1 处 x=960，纵轴到 y=1 处 y=28）
  let ox = 505.0
  let oy = 506.0
  let W = 455.0
  let H = 478.0
  draw.line(P(ox, 28), P(ox, oy), stroke: 1.0pt)
  draw.line(P(ox, oy), P(1100, oy), stroke: 1.0pt)

  // 刻度标签
  draw.content(P(475, 48), anchor: "center", text(size: 12.5pt)[$1$])
  draw.content(P(452, oy - H / 2), anchor: "center", text(size: 12.5pt)[$1\/2$])
  draw.content(P(476, oy - 10), anchor: "center", text(size: 12.5pt)[$0$])
  draw.content(P(ox + 12, oy + 25), anchor: "center", text(size: 12.5pt)[$0$])
  draw.content(P(ox + W / 2, oy + 25), anchor: "center", text(size: 12.5pt)[$1\/2$])
  draw.content(P(ox + W - 5, oy + 25), anchor: "center", text(size: 12.5pt)[$1$])

  // 水平虚线 y = 1/2
  draw.line(P(ox, oy - H / 2), P(1000, oy - H / 2), stroke: (paint: black, thickness: 1.0pt, dash: "dashed"))

  // 对角线 y = p
  draw.line(P(ox, oy), P(ox + W, 32), stroke: 1.0pt)

  // 三条 S 形曲线：高温（平缓）、相变临界（p=1/2 处斜率 1）、低温（陡峭）
  // 曲线 1：高温（端点约 1/3 与 2/3）
  let flat = range(0, 51).map(i => {
    let t = i / 50
    let q = 0.5 + 0.17 * calc.tanh(3.8 * (t - 0.5))
    P(ox + t * W, oy - q * H)
  })
  draw.line(..flat, stroke: 1.0pt)
  // 曲线 2：相变临界（端点约 0.14 与 0.86）
  let crit = range(0, 51).map(i => {
    let t = i / 50
    let q = 0.5 + 0.36 * calc.tanh(2.6 * (t - 0.5))
    P(ox + t * W, oy - q * H)
  })
  draw.line(..crit, stroke: 1.0pt)
  // 曲线 3：低温（端点 0 与 1）
  let steep = range(0, 51).map(i => {
    let t = i / 50
    let q = 0.5 + 0.50 * calc.tanh(4.8 * (t - 0.5))
    P(ox + t * W, oy - q * H)
  })
  draw.line(..steep, stroke: 1.0pt)

  // 高温标注与向下箭头（两行文字分行放置，避免重叠）
  draw.content(P(635, 90), anchor: "center", text(size: 12.5pt)[高温])
  draw.line(P(640, 142), P(640, 250), stroke: 1.0pt, mark: (end: "stealth", fill: black, scale: 0.6))

  // 低温标注与斜向上箭头
  draw.content(P(840, 450), anchor: "center", text(size: 12.5pt)[低温])
  draw.line(P(795, 410), P(730, 360), stroke: 1.0pt, mark: (end: "stealth", fill: black, scale: 0.6))

  // 左侧说明
  draw.content(P(15, 205), anchor: "north-west", text(size: 12.5pt, {
    set par(leading: 1.0em)
    [根为 1 的概率 \
    $q(p)$ 随 $p$ 的变化]
  }))

  // 右侧说明
  draw.content(P(1035, 200), anchor: "north-west", text(size: 12.5pt, {
    set par(leading: 1.0em)
    [在相变点处，\
    $q(p)$ 的斜率在 \
    $p = 1\/2$ 时等于 1]
  }))
  draw.line(P(1025, 268), P(830, 218), stroke: 1.0pt, mark: (end: "stealth", fill: black, scale: 0.6))

  // 底部轴标签
  draw.content(P(760, 590), anchor: "center", text(size: 13.5pt)[叶节点为 1 的概率 $p$])
})
