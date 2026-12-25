// =====================================================================
// 图 9.1 -- Cairns 电镜放射自显影中银迹的示意(Facsimile of Silver Tracks)
// 原图:figures/fig_9.1.png(688×594)
// 标题 3 行;中部为两个环形 DNA 示意:左为完整环,右为缠绕交叉的环;
// 蓝虚线为亲代链、红点线为新生链;底部蓝色说明文字 4 行。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 688
#let H = 594
#let U = 0.03 * 1cm
#let P(x, y) = (x * U, -y * U)
#let bluec = rgb("#0000cc")
#let redc = rgb("#cc2200")

#canvas({
  // 白色满幅底板,固定 bbox 为原图尺寸
  draw.rect((0, 0), (W * U, -H * U), fill: white, stroke: none)

  // 顶部标题 3 行
  draw.content(P(344, 25), text(size: 27.07pt, weight: "bold", fill: black)[
    Facsimile of Silver Tracks
  ])
  draw.content(P(344, 72), text(size: 27.07pt, weight: "bold", fill: black)[
    Seen by Cairns in His Electron
  ])
  draw.content(P(344, 120), text(size: 27.07pt, weight: "bold", fill: black)[
    Microscope Autoradiographs
  ])

  // 绘制由点/短线组成的环状轨迹
  let oval-trail(cx, cy, rx, ry, rot: 0deg, n: 46, len: 10, col: bluec, dashed: true, seed: 1) = {
    for i in range(n) {
      let a0 = i * 360deg / n + rot
      let a1 = a0 + (360deg / n) * (if dashed { 0.55 } else { 0.1 })
      let x0 = cx + rx * calc.cos(a0)
      let y0 = cy + ry * calc.sin(a0)
      let x1 = cx + rx * calc.cos(a1)
      let y1 = cy + ry * calc.sin(a1)
      if dashed {
        draw.line(P(x0, y0), P(x1, y1), stroke: (paint: col, thickness: 6pt, cap: "round"))
      } else {
        draw.circle(P(x0, y0), radius: 4.5pt, fill: col, stroke: none)
      }
    }
  }

  // 左侧环:外层蓝色虚线环
  oval-trail(160, 312, 105, 128, n: 46, col: bluec, dashed: true)
  // 左侧内层红色点线(部分与外环相切/内折)
  let left-red = (
    (60, 280), (78, 245), (105, 240), (140, 270), (180, 300), (215, 320),
    (250, 310), (285, 290), (280, 330), (245, 345), (200, 345), (160, 320),
    (120, 290), (85, 275),
  )
  for i in range(left-red.len()) {
    let p = left-red.at(i)
    draw.circle(P(p.at(0) + calc.rem(i, 3) * 3 - 3, p.at(1) + calc.rem(i * 7, 5) - 2), radius: 4.5pt, fill: redc, stroke: none)
  }

  // 右侧缠绕环:外蓝虚线与内红点线
  let pts-blue = (
    (520, 195), (560, 172), (590, 190), (575, 230), (540, 260), (505, 245),
    (530, 205), (575, 195), (595, 240), (575, 300), (535, 345), (495, 370),
    (470, 410), (485, 445), (445, 420), (420, 385), (445, 350), (485, 335),
    (525, 300), (545, 255), (535, 210), (500, 235), (495, 290), (465, 330),
    (430, 365), (455, 425), (420, 435), (430, 375), (470, 330), (510, 290),
    (555, 250), (580, 210), (545, 190),
  )
  for i in range(0, pts-blue.len() - 2, step: 2) {
    let a = pts-blue.at(i)
    let b = pts-blue.at(i + 1)
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: bluec, thickness: 6pt, cap: "round"))
  }
  let pts-red = (
    (590, 230), (615, 255), (625, 300), (615, 345), (585, 370), (550, 375),
    (525, 350), (545, 320), (575, 285), (590, 255), (615, 290), (610, 335),
    (575, 355), (540, 345), (505, 360), (470, 390), (455, 370), (490, 330),
    (525, 300), (560, 270), (585, 260),
  )
  for i in range(pts-red.len()) {
    let p = pts-red.at(i)
    draw.circle(P(p.at(0) + calc.rem(i * 5, 4) - 2, p.at(1) + calc.rem(i * 3, 4) - 2), radius: 4.5pt, fill: redc, stroke: none)
  }

  // 底部蓝色说明文字 4 行
  let lines = (
    [完整圆的周长（红点）],
    [或蓝色虚线）始终为1.36 nm，],
    [consistent with 4x10#super[6] nt (2x10#super[6] base pairs),],
    [并且每个细菌细胞含有0.0044 pg DNA。],
  )
  for (i, s) in lines.enumerate() {
    draw.content(P(344, 458 + i * 35), text(size: 18.56pt, weight: "bold", fill: bluec)[#s])
  }
})
