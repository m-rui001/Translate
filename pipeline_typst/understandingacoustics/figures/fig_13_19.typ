// 图 13.19：八边形腔体四种周向/径向模态的节线图（(1,1)、(2,1)、(3,1)、(4,1)）
#set page(width: 10.5cm, height: 12.13cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 13pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1107
#let H = 1279
#let u = 10.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(15)

// 八边形轮廓
#let oct(cx, cy, w, h, cut) = {
  let x0 = cx - w / 2
  let x1 = cx + w / 2
  let y0 = cy - h / 2
  let y1 = cy + h / 2
  let pts = ((x0, y0 + cut), (x0 + cut, y0), (x1 - cut, y0), (x1, y0 + cut), (x1, y1 - cut), (x1 - cut, y1), (x0 + cut, y1), (x0, y1 - cut))
  draw.line(..pts.map(((x, y)) => P(x, y)), close: true, stroke: 1.8pt + ink)
}

// 面板下方的小圆图标：按象限/扇区着色
#let icon(cx, cy, mode) = {
  let r = 34
  draw.circle(P(cx, cy), radius: r * u, stroke: 1.8pt + ink)
  if mode == "h" {
    // 水平分割，上半灰色
    let pts = range(0, 37).map(i => P(cx + r * calc.cos(calc.pi + i * calc.pi / 36), cy + r * calc.sin(calc.pi + i * calc.pi / 36)))
    draw.line(..pts, close: true, fill: luma(190), stroke: none)
    draw.line(P(cx - r, cy), P(cx + r, cy), stroke: 1.8pt + ink)
  } else if mode == "v" {
    let pts = range(0, 37).map(i => P(cx + r * calc.cos(i * calc.pi / 36), cy + r * calc.sin(i * calc.pi / 36)))
    draw.line(..pts, close: true, fill: luma(190), stroke: none)
    draw.line(P(cx, cy - r), P(cx, cy + r), stroke: 1.8pt + ink)
  } else if mode == "6" {
    for k in range(0, 3) {
      let pts = ((cx, cy),)
      let a0 = k * 120deg - 30deg
      for j in range(0, 13) {
        let a = a0 + j * 10deg
        pts.push((cx + r * calc.cos(a), cy + r * calc.sin(a)))
      }
      draw.line(..pts.map(((x, y)) => P(x, y)), close: true, fill: luma(190), stroke: none)
    }
    for k in range(0, 3) {
      let a = k * 120deg + 90deg
      draw.line(P(cx, cy), P(cx + r * calc.cos(a), cy + r * calc.sin(a)), stroke: 1.4pt + ink)
    }
  } else {
    for k in range(0, 4) {
      let pts = ((cx, cy),)
      let a0 = k * 90deg - 22.5deg
      for j in range(0, 10) {
        let a = a0 + j * 5deg
        pts.push((cx + r * calc.cos(a), cy + r * calc.sin(a)))
      }
      draw.line(..pts.map(((x, y)) => P(x, y)), close: true, fill: luma(190), stroke: none)
    }
    for k in range(0, 4) {
      let a = k * 90deg + 45deg
      draw.line(P(cx, cy), P(cx + r * calc.cos(a), cy + r * calc.sin(a)), stroke: 1.4pt + ink)
    }
  }
}

// 节线弧（自定义折线）
#let curve(pts, dash: none, sw: 1.6pt) = {
  let st = if dash == none { sw + ink } else { (paint: ink, thickness: 1.4pt, dash: dash) }
  draw.line(..pts.map(((x, y)) => P(x, y)), stroke: st)
}
#let arc(cx, cy, rx, ry, a0, a1, n: 30) = range(0, n + 1).map(i => {
  let a = a0 + (a1 - a0) * i / n
  (cx + rx * calc.cos(a), cy + ry * calc.sin(a))
})

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 上左：(1,1) =====
  oct(288, 235, 458, 460, 150)
  // 节线：三条水平方向的弯曲实线
  curve(arc(288, 330, 228, 155, calc.pi, 2 * calc.pi))
  curve(arc(288, 175, 228, 55, calc.pi, 2 * calc.pi))
  curve(arc(288, 330, 228, 160, 0, calc.pi))
  curve(arc(288, 470, 228, 130, calc.pi, 2 * calc.pi))
  draw.content(P(335, 100), anchor: "center", text(size: 13pt, fill: ink)[0.8])
  draw.content(P(365, 215), anchor: "center", text(size: 13pt, fill: ink)[0.0])
  draw.content(P(355, 315), anchor: "center", text(size: 13pt, fill: ink)[0.5])
  draw.content(P(305, 440), anchor: "center", text(size: 13pt, fill: ink)[1.0])
  icon(300, 535, "h")
  draw.content(P(300, 600), anchor: "center", text(size: 12pt, fill: ink)[(1,1)])
  draw.line(P(260, 478), P(260, 492), stroke: 1.4pt + ink)
  draw.line(P(266, 478), P(266, 492), stroke: 1.4pt + ink)
  draw.line(P(272, 478), P(272, 492), stroke: 1.4pt + ink)

  // ===== 上右：(2,1) =====
  oct(798, 235, 458, 460, 150)
  // 对角交叉线与弧形节线
  curve(((600, 120), (798, 250), (985, 120)))
  curve(((600, 210), (798, 250), (985, 210)))
  curve(arc(700, 265, 55, 105, 0, 2 * calc.pi))
  curve(arc(900, 265, 55, 105, 0, 2 * calc.pi))
  curve(((690, 400), (798, 320), (910, 400)), dash: (6pt, 4pt))
  draw.content(P(865, 110), anchor: "center", text(size: 13pt, fill: ink)[0.6])
  draw.content(P(735, 260), anchor: "center", text(size: 13pt, fill: ink)[0.5])
  draw.content(P(875, 260), anchor: "center", text(size: 13pt, fill: ink)[0])
  draw.content(P(985, 265), anchor: "center", text(size: 13pt, fill: ink)[0.5])
  draw.content(P(875, 390), anchor: "center", text(size: 13pt, fill: ink)[0.5])
  draw.content(P(860, 450), anchor: "center", text(size: 13pt, fill: ink)[1.0])
  draw.content(P(585, 295), anchor: "center", text(size: 13pt, fill: ink)[1])
  draw.content(P(1015, 295), anchor: "center", text(size: 13pt, fill: ink)[1])
  icon(860, 535, "v")
  draw.content(P(860, 600), anchor: "center", text(size: 12pt, fill: ink)[(2,1)])
  draw.line(P(822, 478), P(822, 492), stroke: 1.4pt + ink)
  draw.line(P(828, 478), P(828, 492), stroke: 1.4pt + ink)
  draw.line(P(834, 478), P(834, 492), stroke: 1.4pt + ink)

  // ===== 下左：(3,1) =====
  oct(288, 865, 458, 460, 150)
  // 四条对角斜线在中心相交 + 竖直线
  curve(((72, 730), (288, 935), (505, 730)))
  curve(((72, 860), (288, 950), (505, 860)))
  curve(((72, 990), (288, 935), (505, 990)))
  draw.line(P(288, 640), P(288, 1085), stroke: 1.8pt + ink)
  curve(arc(288, 690, 60, 55, 0, 2 * calc.pi), dash: (5pt, 4pt))
  curve(arc(500, 950, 55, 80, -90deg, 90deg), dash: (5pt, 4pt))
  curve(arc(75, 950, 55, 80, 90deg, 270deg), dash: (5pt, 4pt))
  curve(arc(288, 1140, 65, 55, calc.pi, 2 * calc.pi), dash: (5pt, 4pt))
  draw.content(P(285, 692), anchor: "center", text(size: 13pt, fill: ink)[0.5 0.0 0.5])
  draw.content(P(182, 705), anchor: "center", text(size: 13pt, fill: ink)[0.88])
  draw.content(P(418, 705), anchor: "center", text(size: 13pt, fill: ink)[0.88])
  draw.content(P(78, 760), anchor: "center", text(size: 13pt, fill: ink)[0.5])
  draw.content(P(32, 790), anchor: "center", text(size: 13pt, fill: ink)[0.0])
  draw.content(P(42, 848), anchor: "center", text(size: 13pt, fill: ink)[0.5])
  draw.content(P(498, 760), anchor: "center", text(size: 13pt, fill: ink)[0.5])
  draw.content(P(526, 790), anchor: "center", text(size: 13pt, fill: ink)[0.0])
  draw.content(P(514, 848), anchor: "center", text(size: 13pt, fill: ink)[0.5])
  draw.content(P(34, 950), anchor: "center", text(size: 13pt, fill: ink)[0.85])
  draw.content(P(510, 950), anchor: "center", text(size: 13pt, fill: ink)[0.85])
  draw.content(P(42, 1010), anchor: "center", text(size: 13pt, fill: ink)[0.0])
  draw.content(P(68, 1028), anchor: "center", text(size: 13pt, fill: ink)[0.5])
  draw.content(P(160, 1120), anchor: "center", text(size: 13pt, fill: ink)[1.0])
  draw.content(P(510, 1032), anchor: "center", text(size: 13pt, fill: ink)[0.0])
  draw.content(P(475, 1045), anchor: "center", text(size: 13pt, fill: ink)[0.5])
  draw.content(P(438, 1132), anchor: "center", text(size: 13pt, fill: ink)[1.0])
  draw.content(P(282, 1168), anchor: "center", text(size: 13pt, fill: ink)[0.5 0.0 0.5])
  icon(300, 1210, "6")
  draw.content(P(300, 1272), anchor: "center", text(size: 12pt, fill: ink)[(3,1)])

  // ===== 下右：(4,1) =====
  oct(798, 865, 458, 460, 150)
  draw.line(P(570, 865), P(1025, 865), stroke: 1.8pt + ink)
  draw.line(P(798, 640), P(798, 1085), stroke: 1.8pt + ink)
  curve(((585, 730), (798, 935), (1015, 730)))
  curve(((585, 990), (798, 935), (1015, 990)))
  curve(((620, 812), (798, 935), (975, 812)))
  curve(arc(798, 690, 55, 48, 0, 2 * calc.pi), dash: (5pt, 4pt))
  curve(arc(798, 690, 50, 42, 0, 2 * calc.pi), dash: (5pt, 4pt))
  curve(arc(1010, 800, 48, 62, -90deg, 90deg), dash: (5pt, 4pt))
  curve(arc(590, 800, 48, 62, 90deg, 270deg), dash: (5pt, 4pt))
  curve(arc(1010, 980, 48, 62, -90deg, 90deg), dash: (5pt, 4pt))
  curve(arc(590, 980, 48, 62, 90deg, 270deg), dash: (5pt, 4pt))
  curve(arc(798, 1140, 55, 48, calc.pi, 2 * calc.pi), dash: (5pt, 4pt))
  draw.content(P(980, 690), anchor: "center", text(size: 13pt, fill: ink)[0.75 0.5 0.0 0.75])
  draw.content(P(730, 712), anchor: "center", text(size: 13pt, fill: ink)[0.5])
  draw.content(P(1050, 712), anchor: "center", text(size: 13pt, fill: ink)[0.5])
  draw.content(P(600, 760), anchor: "center", text(size: 13pt, fill: ink)[0.0])
  draw.content(P(720, 795), anchor: "center", text(size: 13pt, fill: ink)[0.5])
  draw.content(P(560, 815), anchor: "center", text(size: 13pt, fill: ink)[0.5])
  draw.content(P(546, 860), anchor: "center", text(size: 13pt, fill: ink)[0.3])
  draw.content(P(1040, 760), anchor: "center", text(size: 13pt, fill: ink)[0.0])
  draw.content(P(1040, 800), anchor: "center", text(size: 13pt, fill: ink)[0.5])
  draw.content(P(1060, 850), anchor: "center", text(size: 13pt, fill: ink)[0.3])
  draw.content(P(560, 865), anchor: "center", text(size: 13pt, fill: ink)[0.5 0.0 0.5])
  draw.content(P(1030, 865), anchor: "center", text(size: 13pt, fill: ink)[0.5 0.0 0.5])
  draw.content(P(546, 990), anchor: "center", text(size: 13pt, fill: ink)[1.0])
  draw.content(P(1055, 990), anchor: "center", text(size: 13pt, fill: ink)[1.0])
  draw.content(P(612, 1025), anchor: "center", text(size: 13pt, fill: ink)[0.5])
  draw.content(P(640, 1045), anchor: "center", text(size: 13pt, fill: ink)[0.0])
  draw.content(P(700, 1100), anchor: "center", text(size: 13pt, fill: ink)[0.5])
  draw.content(P(985, 1025), anchor: "center", text(size: 13pt, fill: ink)[0.5])
  draw.content(P(960, 1045), anchor: "center", text(size: 13pt, fill: ink)[0.0])
  draw.content(P(900, 1100), anchor: "center", text(size: 13pt, fill: ink)[0.5])
  draw.content(P(790, 1168), anchor: "center", text(size: 13pt, fill: ink)[0.3 0.5 0.0 0.5 0.3])
  icon(855, 1210, "8")
  draw.content(P(855, 1272), anchor: "center", text(size: 12pt, fill: ink)[(4,1)])
})
