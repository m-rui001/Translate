// =====================================================================
// 图 4.14 —— 泵与阀磨损模拟及软测量示意
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-14.png（994×488 px）
// 上部黑色实线为主管路：泵（模拟磨损）→ 系统环境（例如阀，模拟磨损）→ 出口；
// 三个压力传感器 p、T 分别位于泵前、泵后、阀后；
// 每个虚线框内设旁路（带旁通阀），下部灰色为软测量管路（流量 Q_pump、Q_valve）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 994
#set page(width: 14cm, height: 488 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-gray = rgb("#b4b4b4")

// 压力传感器：圆 + 内部斜箭头 + 竖支管
#let pressure-sensor(x, ytop, ypipe, c: c-ink) = {
  draw.circle(P(x, ytop), radius: 22 * u, fill: white, stroke: 1.1pt + c)
  // 内部斜箭头（指向左上）
  draw.line(P(x + 9, ytop + 10), P(x - 8, ytop - 9), stroke: 1.1pt + c)
  draw.line(P(x - 8, ytop - 9), P(x - 1, ytop - 6), P(x - 5, ytop - 2), close: true, fill: c, stroke: none)
  draw.line(P(x, ytop + 22), P(x, ypipe), stroke: 1.1pt + c)
}

// 泵符号：圆 + 内接实心三角形（指向右）+ 顶部短轴
#let pump(x, y, r, c: c-ink, fill-tri: true) = {
  draw.circle(P(x, y), radius: r * u, fill: white, stroke: 1.2pt + c)
  let tri = ((x - r * 0.38, y - r * 0.42), (x - r * 0.38, y + r * 0.42), (x + r * 0.52, y))
  draw.line(..tri.map(p => P(p.at(0), p.at(1))), close: true, fill: (if fill-tri { c } else { c-gray }), stroke: none)
  draw.line(P(x, y - r), P(x, y - r - 18), stroke: 1.2pt + c)
}

// 阀符号：上下两条向中心收拢的弧（喉部在最窄处）+ 斜穿箭头
#let valve(x, y, c: c-ink) = {
  // 上弧：两端高于管轴，向中心下凹至管轴
  let top-pts = range(13).map(i => {
    let t = -1 + 2 * i / 12
    (x + 42 * t, y - 25 + 25 * (1 - t * t))
  })
  let bot-pts = range(13).map(i => {
    let t = -1 + 2 * i / 12
    (x + 42 * t, y + 26 - 26 * (1 - t * t))
  })
  draw.line(..top-pts.map(p => P(p.at(0), p.at(1))), stroke: 1.1pt + c)
  draw.line(..bot-pts.map(p => P(p.at(0), p.at(1))), stroke: 1.1pt + c)
  // 斜穿箭头（左下 → 右上）
  draw.line(P(x - 28, y + 18), P(x + 22, y - 18), stroke: 1.2pt + c)
  draw.line(P(x + 30, y - 24), P(x + 15, y - 22), P(x + 24, y - 8), close: true, fill: c, stroke: none)
}

// 旁通阀：蝴蝶结 + 上方小圆 P
#let bypass-valve(x, y, c: c-ink) = {
  let tri-l = ((x - 26, y - 15), (x - 26, y + 15), (x, y))
  let tri-r = ((x + 26, y - 15), (x + 26, y + 15), (x, y))
  draw.line(..tri-l.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: 1.2pt + c)
  draw.line(..tri-r.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: 1.2pt + c)
  draw.line(P(x, y - 15), P(x, y - 28), stroke: 1.1pt + c)
  draw.circle(P(x, y - 38), radius: 9 * u, fill: white, stroke: 1.1pt + c)
  draw.content(P(x, y - 38), text(size: 8pt, style: "italic")[P], anchor: "center")
}

// 竖直分支箭头（从 y0 向上到 y1）
#let up-arrow(x, y0, y1, c: c-ink) = {
  draw.line(P(x, y0), P(x, y1 + 10), stroke: 1.1pt + c)
  draw.line(P(x, y1), P(x - 6, y1 + 14), P(x + 6, y1 + 14), close: true, fill: c, stroke: none)
}

#canvas({
  draw.rect(P(0, 0), P(994, 488), fill: white, stroke: none)

  // ===================== 虚线框 =====================
  draw.rect(P(175, 105), P(398, 483), fill: none, stroke: (paint: c-ink, thickness: 0.9pt, dash: (6pt, 4pt)))
  draw.rect(P(647, 105), P(858, 483), fill: none, stroke: (paint: c-ink, thickness: 0.9pt, dash: (6pt, 4pt)))
  draw.content(P(215, 60), text(size: 10.5pt)[泵], anchor: "center")
  draw.content(P(215, 88), text(size: 10pt)[带软测量], anchor: "center")
  draw.content(P(685, 25), text(size: 10.5pt)[系统环境], anchor: "center")
  draw.content(P(685, 55), text(size: 10pt)[例如阀], anchor: "center")
  draw.content(P(685, 85), text(size: 10pt)[带软测量], anchor: "center")

  // ===================== 上部主管路 =====================
  draw.line(P(75, 205), P(960, 205), stroke: 1.4pt + c-ink)
  draw.line(P(972, 205), P(952, 198), P(952, 212), close: true, fill: c-ink, stroke: none)
  // 泵前、泵后、阀后三个压力传感器
  pressure-sensor(110, 140, 205)
  pressure-sensor(485, 140, 205)
  pressure-sensor(900, 140, 205)
  draw.content(P(485, 52), text(size: 10.5pt)[传感器], anchor: "center")
  draw.content(P(485, 82), text(size: 10.5pt)[$p$、$T$], anchor: "center")

  // 泵与阀（黑色）
  pump(300, 205, 45)
  draw.content(P(263, 152), text(size: 9.5pt, style: "italic")[$n$], anchor: "center")
  valve(748, 205)

  // ===================== 下部软测量管路（灰色） =====================
  draw.line(P(80, 420), P(958, 420), stroke: 1.6pt + c-gray)
  draw.line(P(972, 420), P(950, 413), P(950, 427), close: true, fill: c-gray, stroke: none)
  // 软测量标注
  draw.content(P(16, 408), text(size: 10.5pt)[软], anchor: "west")
  draw.line(P(4, 426), P(48, 426), stroke: 1.0pt + c-ink)
  draw.content(P(4, 448), text(size: 10pt)[传感器], anchor: "west")
  // 灰色泵与灰色阀
  pump(300, 420, 45, c: c-gray, fill-tri: false)
  valve(748, 420, c: c-gray)
  draw.content(P(300, 346), text(size: 8.5pt)[泵流量 $Q_"pump" = ?$], anchor: "center")
  draw.content(P(748, 346), text(size: 8.5pt)[阀流量 $Q_"valve" = ?$], anchor: "center")
})
