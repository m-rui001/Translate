// 图 12.15 仿生机器海豚实验：(A) 机器海豚外形与声学发射/接收布置；(B) 目标面积（cm²）随距离（m）的测量值与预测值，颜色表示脉间间隔（ICI）
#set page(width: 12.452cm, height: 8.611cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 956
#let H = 650
#let u = 12 / W
#let P(x, y) = ((x + 18) * u, -(y + 18) * u)
#let ink = luma(20)
#let blue = rgb("#2a5aa8")
#let red = rgb("#c03020")
#let orange = rgb("#e08a20")
#let green = rgb("#4a9a30")

// 机器海豚侧视
#let robot(cx, cy, s: 1.0) = {
  // 身体
  let body = ()
  for i in range(0, 33) {
    let a = i * 11.25deg
    let x = cx + calc.cos(a) * 170 * s
    let y = cy + calc.sin(a) * 52 * s * (if calc.cos(a) > 0 { 1.0 - 0.28 * calc.cos(a) } else { 1.0 })
    body.push(P(x, y))
  }
  draw.line(..body, close: true, fill: rgb("#b8c8d8"), stroke: 1.2pt + ink)
  // 吻（细长）
  draw.line(..(P(cx + 150 * s, cy - 16 * s), P(cx + 250 * s, cy - 2 * s), P(cx + 250 * s, cy + 8 * s), P(cx + 150 * s, cy + 18 * s)), close: true, fill: rgb("#b8c8d8"), stroke: 1.1pt + ink)
  // 背鳍
  draw.line(..(P(cx - 30 * s, cy - 44 * s), P(cx - 4 * s, cy - 92 * s), P(cx + 34 * s, cy - 40 * s)), close: true, fill: rgb("#a8b8c8"), stroke: 1.0pt + ink)
  // 胸鳍
  draw.line(..(P(cx + 26 * s, cy + 28 * s), P(cx - 8 * s, cy + 96 * s), P(cx + 54 * s, cy + 40 * s)), close: true, fill: rgb("#a8b8c8"), stroke: 1.0pt + ink)
  // 尾鳍
  draw.line(..(P(cx - 160 * s, cy), P(cx - 214 * s, cy - 38 * s), P(cx - 190 * s, cy), P(cx - 214 * s, cy + 38 * s)), close: true, fill: rgb("#a8b8c8"), stroke: 1.0pt + ink)
  // 换能器
  draw.circle(P(cx + 212 * s, cy - 14 * s), radius: 12 * s * u, fill: white, stroke: 1.4pt + ink)
  draw.circle(P(cx + 120 * s, cy - 30 * s), radius: 10 * s * u, fill: white, stroke: 1.4pt + ink)
  // 眼
  draw.circle(P(cx + 110 * s, cy - 4 * s), radius: 4 * s * u, fill: ink, stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(14, 22), anchor: "west", text(size: 10pt, weight: "bold", fill: ink)[(A)])
  // 目标圆
  draw.circle(P(760, 190), radius: 38 * u, fill: luma(200), stroke: 1.2pt + ink)
  draw.content(P(760, 190), anchor: "center", text(size: 7pt, fill: ink)[目标])
  // 机器海豚
  robot(280, 200, s: 1.0)
  // 声线（发射→目标→回波）
  draw.line(P(492, 164), P(724, 186), stroke: 1.2pt + blue)
  draw.line(P(724, 200), P(380, 226), stroke: 1.0pt + red)
  draw.content(P(560, 140), anchor: "center", text(size: 7.6pt, fill: blue)[发射])
  draw.content(P(560, 246), anchor: "center", text(size: 7.6pt, fill: red)[回声])
  // 距离标注
  draw.line(P(492, 130), P(724, 130), stroke: 0.8pt + ink)
  draw.line(..(P(500, 125), P(492, 130), P(500, 135)), stroke: 0.8pt + ink)
  draw.line(..(P(716, 125), P(724, 130), P(716, 135)), stroke: 0.8pt + ink)
  draw.content(P(608, 118), anchor: "center", text(size: 8pt, fill: ink)[距离])

  // ===== (B) 面积-距离 =====
  draw.line(P(140, 540), P(860, 540), stroke: 1.0pt + ink)
  draw.line(P(140, 330), P(140, 540), stroke: 1.0pt + ink)
  let fx(r) = 140 + (r - 0.5) / 5.5 * (860 - 140)
  let fy(a) = 540 - a / 9000 * (540 - 330)
  for a in (0, 2000, 4000, 6000, 8000) {
    draw.line(P(140, fy(a)), P(860, fy(a)), stroke: 0.3pt + luma(215))
    draw.line(P(140 - 5, fy(a)), P(140, fy(a)), stroke: 0.7pt + ink)
    draw.content(P(140 - 9, fy(a)), anchor: "east", text(size: 7.4pt, fill: ink)[#a])
  }
  for r in (1, 2, 3, 4, 5, 6) {
    draw.line(P(fx(r), 540), P(fx(r), 540 + 5), stroke: 0.7pt + ink)
    draw.content(P(fx(r), 540 + 16), anchor: "center", text(size: 7.4pt, fill: ink)[#r])
  }
  draw.content(P(500, 590), anchor: "center", text(size: 9pt, fill: ink)[距离（m）])
  draw.content(P(62, 435), anchor: "center", text(size: 9pt, fill: ink, rotate(-90deg, reflow: true)[面积（cm²）]))
  draw.content(P(150, 320), anchor: "west", text(size: 9pt, weight: "bold", fill: ink)[(B)])
  // 预测线（随距离二次增长；按 ICI 系列，颜色表示 ICI）
  let series = (
    (blue, "ICI = 40 ms", 32, ((1.0, 420), (2.0, 1650), (3.0, 3600), (4.0, 6500), (5.0, 10000))),
    (orange, "ICI = 25 ms", 30, ((1.0, 380), (2.0, 1500), (3.0, 3300), (4.0, 5800))),
    (red, "ICI = 15 ms", 30, ((1.0, 340), (2.0, 1350), (3.0, 3000))),
    (green, "ICI = 8 ms", 30, ((0.8, 300), (1.6, 1100), (2.4, 2500))),
  )
  for (col, lab, rv, pts) in series {
    // 预测曲线：a = k r^2 拟合
    let k = pts.last().at(1) / (pts.last().at(0) * pts.last().at(0))
    let cp = ()
    for i in range(0, 61) {
      let r = 0.6 + i / 60 * (calc.min(5.4, 3.0) - 0.6)
      cp.push(P(fx(r), fy(calc.min(8800, k * r * r))))
    }
    draw.line(..cp, stroke: 1.6pt + col)
    // 测量点
    for (r, a) in pts { draw.circle(P(fx(r), fy(a)), radius: 4.5 * u, fill: col, stroke: 0.8pt + ink) }
    let _ = rv
  }
  // 图例
  for (i, (col, lab, _, _)) in series.enumerate() {
    let lx = 640
    let ly = 330 + i * 22
    draw.line(P(lx, ly), P(lx + 34, ly), stroke: 1.8pt + col)
    draw.circle(P(lx + 17, ly), radius: 4 * u, fill: col, stroke: 0.8pt + ink)
    draw.content(P(lx + 42, ly), anchor: "west", text(size: 7.6pt, fill: ink)[#lab])
  }
  draw.line(P(640, 426), P(674, 426), stroke: (paint: ink, thickness: 1.2pt, dash: (4pt, 3pt)))
  draw.content(P(682, 426), anchor: "west", text(size: 7.6pt, fill: ink)[预测])
  draw.content(P(682, 448), anchor: "west", text(size: 7.6pt, fill: ink)[实测（点）])
})
