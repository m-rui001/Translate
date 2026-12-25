// =====================================================================
// 图 3.15 —— 桁架结构减重与执行器性能权衡
// 原图：pipeline_typst/uncertaintyengineering/figures/fig03-15.png（928×907 px）
// 画面：(a) 完整桁架结构（N=0）；(b) 移除部分杆件并加装执行器；(c) 3D 散点：
//   体积 V/V0 对执行器性能（以阻塞力度量）与罚参数，标有 N=0…4、1、0.93 等。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 928
#set page(width: 14cm, height: 907 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let g1 = rgb("#555555")

// 箭头线
#let arr(x0, y0, x1, y1) = {
  draw.line(P(x0, y0), P(x1, y1), stroke: 1.0pt + ink)
  let dx = x1 - x0
  let dy = y1 - y0
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x1, y1), P(x1 - 10 * ux + 4.5 * uy, y1 - 10 * uy - 4.5 * ux),
            P(x1 - 10 * ux - 4.5 * uy, y1 - 10 * uy + 4.5 * ux),
            close: true, fill: ink, stroke: none)
}

// 画一组桁架杆件（点列表为三角形单元）
#let truss(cells) = {
  for cell in cells {
    let a = cell.at(0)
    let b = cell.at(1)
    let c = cell.at(2)
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1.0pt + ink)
    draw.line(P(b.at(0), b.at(1)), P(c.at(0), c.at(1)), stroke: 1.0pt + ink)
    draw.line(P(c.at(0), c.at(1)), P(a.at(0), a.at(1)), stroke: 1.0pt + ink)
  }
}

#canvas({
  draw.rect(P(0, 0), P(928, 907), fill: white, stroke: none)

  // ============ (a) 完整桁架 ============
  let A = (70, 70)
  let B = (260, 70)
  let C = (70, 130)
  let D = (260, 130)
  let E = (170, 10)
  let F = (360, 10)
  let G = (360, 130)
  let H = (460, 70)
  let I = (460, 130)
  // 上弦、下弦与斜杆
  draw.line(P(70, 70), P(460, 70), stroke: 1.2pt + ink)
  draw.line(P(70, 130), P(460, 130), stroke: 1.2pt + ink)
  draw.line(P(70, 70), P(70, 130), stroke: 1.2pt + ink)
  draw.line(P(460, 70), P(460, 130), stroke: 1.2pt + ink)
  for x in (170, 260, 360) {
    draw.line(P(x, 70), P(x, 130), stroke: 1.0pt + ink)
  }
  for x in (70, 170, 260, 360) {
    draw.line(P(x, 130), P(x + 95, 70), stroke: 1.0pt + ink)
  }
  // 三角形腹杆
  draw.line(P(170, 10), P(70, 70), P(260, 70), P(170, 10), stroke: 0.9pt + ink)
  draw.line(P(170, 10), P(170, 70), stroke: 0.9pt + ink)
  draw.line(P(360, 10), P(260, 70), P(460, 70), P(360, 10), stroke: 0.9pt + ink)
  draw.line(P(360, 10), P(360, 70), stroke: 0.9pt + ink)
  // 支座
  draw.line(P(70, 130), P(45, 160), stroke: 1.1pt + ink)
  draw.line(P(460, 130), P(485, 160), stroke: 1.1pt + ink)
  draw.line(P(40, 162), P(80, 162), stroke: 1.0pt + ink)
  draw.line(P(455, 162), P(495, 162), stroke: 1.0pt + ink)
  draw.content(P(280, 210), text(size: 11pt)[(a) $N = 0$], anchor: "center")

  // ============ (b) 移除部分杆件 + 执行器 ============
  draw.line(P(70, 70), P(460, 70), stroke: 1.2pt + ink)
  draw.line(P(70, 130), P(460, 130), stroke: 1.2pt + ink)
  draw.line(P(70, 70), P(70, 130), stroke: 1.2pt + ink)
  draw.line(P(460, 70), P(460, 130), stroke: 1.2pt + ink)
  for x in (170, 260, 360) {
    draw.line(P(x, 70), P(x, 130), stroke: 0.9pt + ink)
  }
  // 部分斜杆
  draw.line(P(70, 130), P(170, 70), stroke: 0.9pt + ink)
  draw.line(P(260, 130), P(360, 70), stroke: 0.9pt + ink)
  // 执行器（粗线框）
  draw.rect(P(280, 85), P(350, 115), fill: white, stroke: 1.4pt + ink)
  draw.line(P(260, 100), P(280, 100), stroke: 1.2pt + ink)
  draw.line(P(350, 100), P(380, 100), stroke: 1.2pt + ink)
  draw.line(P(70, 130), P(45, 160), stroke: 1.1pt + ink)
  draw.line(P(460, 130), P(485, 160), stroke: 1.1pt + ink)
  draw.content(P(280, 210), text(size: 11pt)[(b)], anchor: "center")

  // ============ (c) 3D 散点 ============
  // 坐标轴
  arr(220, 700, 820, 700)
  arr(220, 700, 220, 320)
  arr(220, 700, 120, 790)
  draw.content(P(820, 728), text(size: 8.5pt)[执行器性能], anchor: "center")
  draw.content(P(820, 754), text(size: 8.5pt)[（以阻塞力度量）], anchor: "center")
  draw.content(P(200, 300), text(size: 8.5pt)[$V \/ V_0$], anchor: "center")
  draw.content(P(95, 815), text(size: 8.5pt)[罚参数], anchor: "center")
  for (i, t) in ("0", "25", "50", "75", "100").enumerate() {
    draw.content(P(250 + i * 130, 728), text(size: 7pt)[#t], anchor: "center")
  }
  for (i, t) in ("1", "0.97", "0.93").enumerate() {
    draw.content(P(190, 680 - i * 120), text(size: 7pt)[#t], anchor: "center")
  }
  // 散点簇（各 N 的 Pareto 点）
  let clusters = (
    (280, 620, "0"), (380, 580, "1"), (490, 530, "2"), (610, 480, "3"), (740, 430, "4"),
  )
  for (cx, cy, lab) in clusters {
    for k in range(0, 7) {
      let xx = cx + k * 7 + 18 * calc.sin(k * 1.3 + cx)
      let yy = cy - k * 6 + 14 * calc.cos(k * 1.7 + cy)
      draw.circle(P(xx, yy), radius: 3.5 * u, fill: g1, stroke: none)
    }
    draw.content(P(cx + 22, cy - 32), text(size: 8pt)[$N = #lab$], anchor: "center")
  }
  draw.line(P(280, 620), P(760, 430), stroke: (paint: ink, thickness: 0.9pt, dash: "dashed"))
  draw.content(P(500, 245), text(size: 11pt)[(c)], anchor: "center")
  // 刻度文字 1 与 0.93
  draw.content(P(195, 420), text(size: 7pt)[0.93], anchor: "center")
})
