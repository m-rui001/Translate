// 图 3.8 两种被动声学记录场景示意：上为远距离记录（低幅度），下为近距离记录（高幅度）
#set page(width: 13cm, height: 6.94cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.2pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 823
#let H = 439
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(35)
#let red = rgb("#e03020")
#let green = rgb("#3a9a3a")
#let olive = rgb("#8a8a3a")
#let brown = rgb("#7a5a3a")

// 记录仪（圆角外壳 + 黑色开口 + 底座）
#let recorder(cx, cy, s: 1.0) = {
  // 外壳（椭圆近似）
  let shell = ()
  for i in range(40) {
    let a = i * 9deg
    let rx = 70 * s
    let ry = 76 * s
    let x = cx + calc.cos(a) * rx
    let y = cy + calc.sin(a) * ry
    shell.push(P(x, y))
  }
  draw.line(..shell, close: true, fill: luma(245), stroke: 1.0pt + ink)
  // 前脸开口（黑色椭圆）
  let open = ()
  for i in range(32) {
    let a = i * 11.25deg
    open.push(P(cx + 14 * s + calc.cos(a) * 42 * s, cy + calc.sin(a) * 50 * s))
  }
  draw.line(..open, close: true, fill: luma(20), stroke: 1.0pt + ink)
  // 螺钉
  for (dx, dy) in ((-15, -66), (15, -66), (-25, 62), (15, 62)) {
    draw.circle(P(cx + dx * s, cy + dy * s), radius: 4 * s * u, fill: luma(230), stroke: 0.7pt + ink)
  }
  // 底座
  draw.line(..(P(cx - 50 * s, cy + 78 * s), P(cx + 40 * s, cy + 84 * s), P(cx + 48 * s, cy + 100 * s), P(cx - 52 * s, cy + 94 * s)), close: true, fill: luma(235), stroke: 1.0pt + ink)
  draw.line(P(cx - 40 * s, cy + 82 * s), P(cx + 34 * s, cy + 88 * s), stroke: 0.6pt + ink)
}

// 红色声信号包络：bursts 为 (中心 x, 宽, 幅度) 的列表；y0 为零线
#let redwave(x0, x1, y0, bursts) = {
  let n = 400
  for i in range(n) {
    let x = x0 + (x1 - x0) * i / n
    let a = 0
    for b in bursts {
      let d = calc.abs(x - b.at(0)) / b.at(1)
      if d < 1 { a = calc.max(a, b.at(2) * (1 - d * d)) }
    }
    if a > 0.05 {
      // 每个采样点向上下延伸红色竖线，形成密集波形
      draw.line(P(x, y0 - a), P(x, y0 + a), stroke: 0.5pt + red)
    }
  }
  draw.line(P(x0, y0), P(x1, y0), stroke: 0.35pt + red)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 上部：远处记录（小音量） =====
  recorder(390, 66, s: 0.95)
  redwave(452, 690, 68, ((480, 12, 22), (510, 8, 16), (545, 10, 22), (575, 8, 16), (610, 10, 22), (640, 8, 16), (665, 12, 22), (690, 8, 16)))

  // ===== 下部：近处记录（大音量） =====
  recorder(105, 305, s: 1.22)
  redwave(190, 470, 310, ((200, 7, 42), (225, 7, 42), (250, 7, 42), (278, 7, 42), (305, 7, 42), (332, 7, 42), (360, 7, 42), (388, 7, 42), (415, 7, 42), (442, 7, 42)))

  // ===== 右下：鸣叫的鸟 =====
  let bx = 660
  let by = 335
  // 身体（灰绿色渐变用两层色块近似）
  draw.line(..(P(bx - 15, by - 14), P(bx + 30, by - 28), P(bx + 70, by - 18), P(bx + 100, by + 4), P(bx + 92, by + 26), P(bx + 52, by + 38), P(bx + 10, by + 20)), close: true, fill: luma(215), stroke: 0.7pt + luma(90))
  // 翅膀（深灰褐）
  draw.line(..(P(bx + 38, by - 14), P(bx + 78, by - 22), P(bx + 104, by - 2), P(bx + 86, by + 12), P(bx + 52, by + 4)), close: true, fill: luma(120), stroke: 0.6pt + luma(70))
  // 腹部浅黄
  draw.line(..(P(bx + 8, by + 12), P(bx + 50, by + 24), P(bx + 54, by + 34), P(bx + 14, by + 24)), close: true, fill: rgb("#e6dcb0"), stroke: none)
  // 头（黑色顶冠）
  draw.line(..(P(bx - 26, by - 20), P(bx - 10, by - 34), P(bx + 10, by - 30), P(bx + 16, by - 16), P(bx - 8, by - 8)), close: true, fill: luma(40), stroke: 0.5pt + luma(20))
  // 眼/喙
  draw.circle(P(bx - 16, by - 22), radius: 2.4 * u, fill: luma(15), stroke: none)
  draw.line(..(P(bx - 26, by - 18), P(bx - 48, by - 28), P(bx - 46, by - 20), P(bx - 26, by - 13)), close: true, fill: luma(55), stroke: 0.5pt + ink)
  draw.line(P(bx - 44, by - 26), P(bx - 32, by - 20), stroke: 0.5pt + luma(160))
  // 尾羽
  draw.line(P(bx + 92, by + 14), P(bx + 126, by + 42), stroke: 2.4pt + luma(85))
  draw.line(P(bx + 94, by + 20), P(bx + 132, by + 52), stroke: 1.6pt + luma(110))
  // 腿与枝
  draw.line(P(bx + 26, by + 50), P(bx + 58, by + 66), stroke: 1.0pt + ink)
  draw.line(P(bx + 62, by + 50), P(bx + 40, by + 66), stroke: 1.0pt + ink)
  draw.line(P(bx + 18, by + 56), P(bx + 82, by + 62), stroke: 1.4pt + luma(130))
})
