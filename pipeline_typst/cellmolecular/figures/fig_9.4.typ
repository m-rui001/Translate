// =====================================================================
// 图 9.4 -- 真核生物复制子与复制(Replicon Growth & Replication in
//          Eukaryotes)
// 原图:figures/fig_9.4.png(994×361)
// 双链 DNA 水平线为模板,红色为半保留复制的新生子链;
// 两个不同步的复制泡(replicon),箭头标注各自的两个复制叉 RF。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 994
#let H = 361
#let U = 0.03 * 1cm
#let P(x, y) = (x * U, -y * U)
#let redc = rgb("#e02000")

#canvas({
  draw.rect((0, 0), (W * U, -H * U), fill: white, stroke: none)

  // 顶部标题
  draw.content(P(497, 38), text(size: 38pt, weight: "bold", fill: black)[
    Replicon Growth & Replication in Eukaryotes
  ])

  // 中间:水平双链模板 DNA
  let y0 = 190
  draw.line(P(10, y0), P(980, y0), stroke: (paint: black, thickness: 3pt))
  draw.line(P(10, y0 + 12), P(980, y0 + 12), stroke: (paint: black, thickness: 3pt))

  // 左侧大复制泡(replicon 1):上方黑色弧 + 下方黑色弧,红色新生链内嵌
  let bubble(cx, w, h, y) = {
    // 上链黑色外弧
    for i in range(60) {
      let t = i / 59
      let a = calc.pi * t
      let x = cx - w / 2 * calc.cos(a)
      let yy = y - h * calc.sin(a)
      if i == 0 { } // 起点
      if i > 0 {
        let p0 = (cx - w / 2 * calc.cos(calc.pi * (i - 1) / 59), y - h * calc.sin(calc.pi * (i - 1) / 59))
        draw.line(P(p0.at(0), p0.at(1)), P(x, yy), stroke: (paint: black, thickness: 3pt))
      }
    }
    // 下链外弧
    for i in range(1, 60) {
      let p0 = (cx - w / 2 * calc.cos(calc.pi * (i - 1) / 59), y + 10 + h * calc.sin(calc.pi * (i - 1) / 59))
      let p1 = (cx - w / 2 * calc.cos(calc.pi * i / 59), y + 10 + h * calc.sin(calc.pi * i / 59))
      draw.line(P(p0.at(0), p0.at(1)), P(p1.at(0), p1.at(1)), stroke: (paint: black, thickness: 3pt))
    }
    // 红色新生链(略缩进)
    for i in range(1, 60) {
      let p0 = (cx - w * 0.45 * calc.cos(calc.pi * (i - 1) / 59), y - (h - 8) * calc.sin(calc.pi * (i - 1) / 59))
      let p1 = (cx - w * 0.45 * calc.cos(calc.pi * i / 59), y - (h - 8) * calc.sin(calc.pi * i / 59))
      draw.line(P(p0.at(0), p0.at(1)), P(p1.at(0), p1.at(1)), stroke: (paint: redc, thickness: 2.5pt))
    }
    for i in range(1, 60) {
      let p0 = (cx - w * 0.45 * calc.cos(calc.pi * (i - 1) / 59), y + 10 + (h - 8) * calc.sin(calc.pi * (i - 1) / 59))
      let p1 = (cx - w * 0.45 * calc.cos(calc.pi * i / 59), y + 10 + (h - 8) * calc.sin(calc.pi * i / 59))
      draw.line(P(p0.at(0), p0.at(1)), P(p1.at(0), p1.at(1)), stroke: (paint: redc, thickness: 2.5pt))
    }
  }
  bubble(230, 245, 40, y0)
  bubble(650, 60, 30, y0)

  // 复制叉 RF 标签
  let rf(x, y) = draw.content(P(x, y), text(size: 16pt, style: "italic", fill: black)[#emph[RF]])
  rf(88, 174)
  rf(388, 174)
  rf(630, 174)
  rf(720, 174)

  // "复制子" 文字与两条指示箭头
  draw.content(P(475, 108), text(size: 26pt, fill: black)[复制子])
  draw.line(P(490, 128), P(310, 172), stroke: (paint: black, thickness: 2.5pt),
    mark: (end: "straight", scale: 0.7))
  draw.line(P(490, 128), P(650, 168), stroke: (paint: black, thickness: 2.5pt),
    mark: (end: "straight", scale: 0.7))

  // 底部说明文字 3 行
  draw.content(P(15, 252), anchor: "north-west", text(size: 21pt, weight: "bold", fill: black)[
    Newly replicated daughter strands from semiconservative replication are
  ])
  draw.content(P(15, 285), anchor: "north-west", text(size: 21pt, weight: "bold", fill: black)[
    in red. Multiple origins of replication form many unsynchronized replicons,
  ])
  draw.content(P(15, 318), anchor: "north-west", text(size: 21pt, weight: "bold", fill: black)[
    ensuring on-time completion of replication in the S phase of the cell cycle.
  ])
})
