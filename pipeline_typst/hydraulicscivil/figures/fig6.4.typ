// =====================================================================
// 图 6.4 —— 阀门/喷嘴流道的速度场云图 <U>（CFD 结果，定性示意重绘）
// 原图：figures/fig6.4.png（600×423）
// 左侧色标 0…2.5；蓝底表示低速回流区，橙色为高速射流区，白色为固体边界与结构。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 600
#let H = 423
#let k = kit(W, H, wcm: 11.5)
#let (P, txt, u) = (k.P, k.txt, k.u)

#set page(width: 11.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let cb = rgb("#6c84c8")      // 主流蓝色背景
#let cjet = rgb("#e4aa86")    // 高速橙色
#let cjet2 = rgb("#efc4a2")
#let clight = rgb("#93a8da")
#let cdark = rgb("#4d66b6")

// 填充多边形
#let poly(pts, fill: none, stroke: none, close: true) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), fill: fill, stroke: stroke, close: close)
}
#let ell(cx, cy, rx, ry, fill: none, stroke: none) = {
  draw.line(..range(33).map(i => {
    let a = i * 360deg / 32
    P(cx + rx * calc.cos(a), cy + ry * calc.sin(a))
  }), close: true, fill: fill, stroke: stroke)
}
// 圆角斜条（桨叶/喷口）
#let bar(ax, ay, bx, by, w: 18, fill: white, stroke: st(ink, 1.2pt)) = {
  let dx = bx - ax
  let dy = by - ay
  let L = calc.sqrt(dx * dx + dy * dy)
  let nx = -dy / L * w / 2
  let ny = dx / L * w / 2
  poly(((ax + nx, ay + ny), (bx + nx, by + ny), (bx - nx, by - ny), (ax - nx, ay - ny)),
    fill: fill, stroke: stroke)
  draw.circle(P(ax, ay), radius: w / 2 * u, fill: fill, stroke: stroke)
  draw.circle(P(bx, by), radius: w / 2 * u, fill: fill, stroke: stroke)
}
// 颜色插值（蓝→白→橙→红）
#let cmap(t) = {
  if t < 0.5 {
    let s = t * 2
    rgb(
      int(calc.round(109 * (1 - s) + 255 * s)),
      int(calc.round(132 * (1 - s) + 255 * s)),
      int(calc.round(200 * (1 - s) + 255 * s)),
    )
  } else if t < 0.9 {
    let s = (t - 0.5) / 0.4
    rgb(
      255,
      int(calc.round(255 * (1 - s) + 173 * s)),
      int(calc.round(255 * (1 - s) + 133 * s)),
    )
  } else {
    let s = (t - 0.9) / 0.1
    rgb(
      int(calc.round(235 * (1 - s) + 217 * s)),
      int(calc.round(173 * (1 - s) + 31 * s)),
      int(calc.round(133 * (1 - s) + 31 * s)),
    )
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 蓝色计算域 ============
  // 左侧主体 + 上下两臂（右端圆弧）
  poly(((36, 38), (300, 38), (300, 112), (430, 112), (430, 320), (36, 320)), fill: cb)
  ell(430, 155, 22, 43, fill: cb)
  ell(430, 272, 22, 46, fill: cb)
  // 局部浅蓝/深蓝涡区（定性）
  ell(330, 130, 45, 18, fill: clight)
  ell(400, 185, 24, 14, fill: clight)
  ell(340, 285, 40, 16, fill: clight)
  ell(90, 280, 55, 40, fill: cdark)

  // ============ 高速射流（橙色区域） ============
  poly(((200, 95), (280, 75), (330, 140), (420, 155), (440, 195), (330, 205),
    (310, 235), (420, 280), (415, 305), (320, 300), (250, 270), (200, 230),
    (180, 175)), fill: cjet)
  ell(215, 92, 16, 14, fill: cjet)
  ell(430, 178, 22, 16, fill: cjet)
  ell(425, 285, 20, 14, fill: cjet)
  // 过渡色块（浅橙，使渐变柔和）
  ell(260, 130, 30, 26, fill: cjet2)
  ell(300, 240, 30, 22, fill: cjet2)
  ell(390, 250, 24, 18, fill: cjet2)

  // ============ 白色结构/边界 ============
  // 上部喷口斜块与小圆头
  bar(240, 78, 295, 88, w: 34, fill: white, stroke: st(ink, 1.2pt))
  bar(268, 60, 302, 100, w: 30, fill: white, stroke: st(ink, 1.2pt))
  // 中部倾斜桨叶
  bar(190, 212, 232, 230, w: 22, fill: white, stroke: st(ink, 1.2pt))
  // 中部水平阀杆（胶囊）
  bar(282, 220, 440, 220, w: 36, fill: white, stroke: st(ink, 1.3pt))
  // 右侧白色竖壁/通道
  draw.rect(P(430, 112), P(470, 320), fill: white, stroke: st(ink, 1.2pt))
  draw.rect(P(470, 112), P(545, 320), fill: white, stroke: none)
  // 竖向细杆（测量/闸门杆）
  for x in (350, 378, 406) {
    draw.line(P(x, 112), P(x, 320), stroke: st(ink, 0.9pt))
  }
  // 上边界台阶线
  draw.line(P(300, 42), P(430, 42), stroke: st(ink, 1.2pt))
  draw.line(P(300, 42), P(330, 75), P(430, 112), stroke: st(ink, 1.2pt))
  draw.line(P(430, 75), P(490, 76), P(496, 70), P(502, 76), P(510, 76), P(516, 70),
    P(522, 76), P(600, 76), stroke: st(ink, 1.2pt))
  draw.line(P(430, 112), P(600, 112), stroke: st(ink, 1.2pt))
  // 下边界（台阶 + 斜线）
  draw.line(P(36, 320), P(128, 320), P(130, 332), P(136, 332), P(136, 348),
    P(140, 360), P(160, 360), P(164, 372), P(600, 372), stroke: st(ink, 1.2pt))
  draw.line(P(220, 320), P(240, 338), P(300, 362), P(430, 362), P(600, 362),
    stroke: st(ink, 1.2pt))
  draw.line(P(60, 325), P(60, 362), P(600, 362), stroke: st(ink, 1.2pt))

  // ============ 色标 ============
  // 竖直色带（y: 88..288，上红下蓝）
  for i in range(40) {
    let t = 1 - i / 39
    let y0 = 88 + i * 5
    draw.rect(P(58, y0), P(78, y0 + 5.2), fill: cmap(t), stroke: none)
  }
  draw.rect(P(58, 88), P(78, 288), stroke: st(ink, 0.7pt))
  txt(75, 58, [<U>], size: 9pt)
  for (val, yy) in (("2.5", 90), ("2", 132), ("1", 196), ("0", 280)) {
    txt(52, yy, val, size: 8pt, anchor: "east")
  }

  // 左下角坐标三轴（黄-绿-红）
  draw.line(P(95, 372), P(95, 352), stroke: st(rgb("#e6c419"), 1.2pt),
    mark: (end: "stealth", scale: 0.6, fill: rgb("#e6c419")))
  draw.line(P(95, 372), P(118, 372), stroke: st(rgb("#d02020"), 1.2pt),
    mark: (end: "stealth", scale: 0.6, fill: rgb("#d02020")))
  draw.circle(P(95, 372), radius: 3.2 * u, fill: rgb("#109020"))
})
