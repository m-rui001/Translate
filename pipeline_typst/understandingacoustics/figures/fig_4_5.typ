// =====================================================================
// 图 4.5 —— 剪切变形与主伸长/主缩短（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_5.png（873×439 px）
//
// 左：固定墙上受剪力 M 作用的方形单元发生剪切（虚线为原方形轮廓），
// 标出剪切角 θ、竖向位移 Δy、高 h、长 l 及主方向 D_long、D_short；
// 右：旋转 45° 的菱形单元，各边受法向压力 √2 F，标出 D_long。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 873
#let H = 439
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.6pt)
#let thin = stroke(paint: ink, thickness: 1.0pt)
#let dash = (paint: ink, thickness: 1.2pt, dash: (5pt, 4pt))
#let arrow = (end: "stealth", scale: 0.8)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左图 =================
  // 固定墙（斜线阴影）
  draw.line(P(65, 0), P(65, 439), stroke: thin)
  for i in range(0, 22) {
    let y = 10 + i * 20
    draw.line(P(65, y), P(8, y - 18), stroke: thin)
  }
  // 原方形（虚线）
  draw.line(P(65, 68), P(420, 68), P(420, 295), P(65, 295), stroke: dash)
  // 剪切后的平行四边形（实线）
  draw.line(P(65, 68), P(420, 128), P(420, 370), P(65, 300), close: true, stroke: stroke(paint: ink, thickness: 2.2pt))
  // 主方向对角线（灰色细线）
  draw.line(P(65, 68), P(420, 368), stroke: thin)
  draw.line(P(65, 295), P(420, 128), stroke: thin)
  draw.content(P(148, 148), text(size: 11pt, fill: ink, style: "italic", $D_(text("long"))$), anchor: "center")
  draw.content(P(262, 186), text(size: 11pt, fill: ink, style: "italic", $D_(text("short"))$), anchor: "center")

  // 剪切角 θ
  let arc = ()
  for i in range(0, 15) {
    let a = (0 - 23 * i / 14) * 1deg
    arc.push(P(350 + 42 * calc.cos(a), 68 + 42 * calc.sin(a)))
  }
  // 以右上角附近为顶点的角弧
  let arcp = ()
  for i in range(0, 15) {
    let t = i / 14
    let a1 = (68 + (128 - 68) * 0.0)
    // 从水平线到斜线（斜率 60/355）
    let ang = calc.atan2(60, 355)
    arcp.push(P(420 - 55 + 55 * t, 68 + 60 * t - 16 * t * (1 - t)))
  }
  draw.line(..arcp, stroke: thin)
  draw.content(P(316, 76), text(size: 11pt, fill: ink, $theta$), anchor: "center")

  // 长度 l（顶部）
  draw.line(P(65, 10), P(65, 42), stroke: thin)
  draw.line(P(420, 10), P(420, 42), stroke: thin)
  draw.line(P(70, 24), P(212, 24), stroke: thin, mark: (start: "stealth", scale: 0.75))
  draw.line(P(272, 24), P(415, 24), stroke: thin, mark: (end: "stealth", scale: 0.75))
  draw.content(P(242, 24), text(size: 12pt, fill: ink, style: "italic", $l$), anchor: "center")

  // Δy 与 h
  draw.line(P(335, 68), P(565, 68), stroke: thin)
  draw.line(P(300, 128), P(565, 128), stroke: thin)
  draw.line(P(430, 30), P(430, 64), stroke: thin, mark: arrow)
  draw.line(P(430, 122), P(430, 84), stroke: thin, mark: arrow)
  draw.content(P(378, 104), text(size: 11pt, fill: ink, $Delta y$), anchor: "center")
  draw.line(P(520, 70), P(520, 293), stroke: thin, mark: (start: "stealth", end: "stealth", scale: 0.85))
  draw.content(P(486, 184), text(size: 12pt, fill: ink, style: "italic", $h$), anchor: "center")

  // 底部 ΔD 与变形量
  draw.line(P(150, 350), P(190, 398), stroke: thin, mark: arrow)
  draw.line(P(240, 415), P(190, 398), stroke: thin, mark: arrow)
  draw.content(P(192, 384), text(size: 11pt, fill: ink, $Delta D$), anchor: "center")
  draw.line(P(305, 300), P(305, 425), stroke: thin)
  draw.line(P(300, 318), P(270, 355), stroke: thin, mark: arrow)
  // 右侧竖边上的刻度短线（表示叠加）
  for i in range(0, 11) {
    draw.line(P(414, 136 + i * 21), P(426, 136 + i * 21), stroke: thin)
  }

  // 重物 M
  draw.line(P(420, 370), P(420, 395), stroke: st)
  let mblock = ((392, 395), (445, 395), (436, 437), (401, 437))
  draw.line(..mblock.map(p => P(p.at(0), p.at(1))), close: true, stroke: st, fill: white)
  draw.content(P(419, 418), text(size: 12pt, fill: ink, font: ("Arial",))[M], anchor: "center")

  // ================= 右图：旋转 45° 的方形 =================
  let cx = 700
  let cy = 205
  let R = 145
  let top = (cx, cy - R)
  let right = (cx + R, cy)
  let bottom = (cx, cy + R)
  let left = (cx - R, cy)
  // 外菱形（实线）
  draw.line(P(..top), P(..right), P(..bottom), P(..left), close: true, stroke: stroke(paint: ink, thickness: 1.8pt))
  // 内正方形（虚线）
  let s = 90
  draw.line(P(cx - s, cy - s), P(cx + s, cy - s), P(cx + s, cy + s), P(cx - s, cy + s), close: true, stroke: dash)
  draw.content(P(cx + 6, cy + 28), text(size: 11pt, fill: ink, style: "italic", $D_(text("long"))$), anchor: "center")
  // 两条灰色辅助线
  draw.line(P(cx - 65, cy - 40), P(cx - 98, cy + 32), stroke: thin)
  draw.line(P(cx + 30, cy - 118), P(cx + 80, cy - 92), stroke: thin)

  // 四条边上的法向压力箭头（每边 4 个）
  let edges = (
    (top, left, (-0.707, -0.707)),    // 左上边，法向向左上
    (top, right, (0.707, -0.707)),    // 右上边，法向向右上
    (left, bottom, (-0.707, 0.707)),  // 左下边，法向向左下
    (right, bottom, (0.707, 0.707)),  // 右下边，法向向右下
  )
  for (e, d) in edges {
    let (ax, ay) = e.at(0)
    let (bx, by) = e.at(1)
    for t in (0.16, 0.38, 0.62, 0.84) {
      let px = ax + (bx - ax) * t
      let py = ay + (by - ay) * t
      // 箭头起点在边上，指向外侧（法向）
      draw.line(P(px, py), P(px + d.at(0) * 46, py + d.at(1) * 46), stroke: stroke(paint: ink, thickness: 2.2pt), mark: (end: "stealth", scale: 0.9))
    }
  }
  // 四个 √2 F 标签
  draw.content(P(576, 100), text(size: 10pt, fill: ink, $sqrt(2) F$), anchor: "center")
  draw.content(P(818, 100), text(size: 10pt, fill: ink, $sqrt(2) F$), anchor: "center")
  draw.content(P(576, 338), text(size: 10pt, fill: ink, $sqrt(2) F$), anchor: "center")
  draw.content(P(818, 338), text(size: 10pt, fill: ink, $sqrt(2) F$), anchor: "center")
})
