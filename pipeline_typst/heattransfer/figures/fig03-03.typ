// =====================================================================
// 图 3.3 —— 换热器类型示意：顺流/逆流、管壳式、交叉流
// 原图：figures/fig03-03.png（1590×2117 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let Hpx = 2117
#let u = W / 1590
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

// 箭头：从 p1 到 p2
#let arr(x1, y1, x2, y2, w: 1.8pt) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: w)
  let dx = x2 - x1
  let dy = y2 - y1
  let L = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / L
  let uy = dy / L
  draw.line(P(x2, y2), P(x2 - 16 * ux - 8 * uy, y2 - 16 * uy + 8 * ux), stroke: w)
  draw.line(P(x2, y2), P(x2 - 16 * ux + 8 * uy, y2 - 16 * uy - 8 * ux), stroke: w)
}

#context canvas({
  draw.rect(P(0, 0), P(1590, 2117), fill: white, stroke: none)

  // ================= a) 顺流与逆流 =================
  // 外管
  draw.rect(P(360, 160), P(1080, 240), fill: white, stroke: 2pt)
  // 内管
  draw.rect(P(420, 185), P(1020, 215), fill: white, stroke: 1.6pt)
  // 顺流：内管从左向右箭头
  arr(430, 200, 610, 200)
  // 逆流：内管从右向左箭头
  arr(1010, 200, 830, 200)
  // 壳程 Fluid B：左进（下方进入）
  draw.line(P(420, 120), P(420, 160), stroke: 1.8pt)
  draw.line(P(420, 120), P(412, 138), stroke: 1.8pt)
  draw.line(P(420, 120), P(428, 138), stroke: 1.8pt)
  draw.line(P(360, 120), P(420, 120), stroke: 1.8pt)
  draw.content(P(350, 105), text(size: fs(20))[流体 B], anchor: "east")
  // 壳程向右小箭头
  arr(560, 170, 650, 170)
  // 右端 Fluid B 出口（向下）
  draw.line(P(1000, 240), P(1000, 290), stroke: 1.8pt)
  draw.line(P(1000, 290), P(992, 272), stroke: 1.8pt)
  draw.line(P(1000, 290), P(1008, 272), stroke: 1.8pt)
  draw.line(P(1000, 290), P(1060, 290), stroke: 1.8pt)
  draw.content(P(1075, 290), text(size: fs(20))[流体 B], anchor: "west")

  // 左右流体 A 标注
  draw.content(P(330, 190), text(size: fs(20))[流体 A], anchor: "east")
  draw.content(P(330, 225), text(size: fs(20))[（顺流], anchor: "east")
  draw.content(P(330, 260), text(size: fs(20))[流动情形）], anchor: "east")
  draw.line(P(390, 235), P(460, 235), stroke: 1.4pt)
  draw.content(P(1110, 190), text(size: fs(20))[流体 A], anchor: "west")
  draw.content(P(1110, 225), text(size: fs(20))[（逆流], anchor: "west")
  draw.content(P(1110, 260), text(size: fs(20))[流动情形）], anchor: "west")
  draw.line(P(1080, 235), P(1035, 235), stroke: 1.4pt)

  draw.content(P(720, 400), text(size: fs(20))[a) 顺流与逆流换热器], anchor: "center")

  // ================= b) 管壳式 =================
  // 左：最简单 2 tube passes, 1 shell pass
  let bx = 280
  let by = 560
  let bw = 250
  let bh = 170
  draw.rect(P(bx, by), P(bx + bw, by + bh), stroke: 2pt)
  // 管程折返：两条水平管 + 右端 U 形
  draw.line(P(bx + 30, by + 40), P(bx + bw - 20, by + 40), stroke: 1.6pt)
  draw.line(P(bx + 30, by + 130), P(bx + bw - 20, by + 130), stroke: 1.6pt)
  draw.arc(P(bx + bw - 20, by + 85), radius: 45 * u * 1cm, start: 270deg, stop: 90deg, stroke: 1.6pt)
  // 折流板（竖直虚线）
  for i in range(4) {
    let x = bx + 60 + i * 45
    draw.line(P(x, by + 60), P(x, by + 105), stroke: 1.2pt)
  }
  // 箭头
  arr(bx + 30, by + 40, bx + 80, by + 40)
  arr(bx + bw - 30, by + 130, bx + 60, by + 130)
  // 流体进出口
  arr(bx - 40, by - 30, bx - 40, by + 10)
  draw.content(P(bx - 55, by - 40), text(size: fs(19))[流体 B], anchor: "east")
  arr(bx + bw + 40, by - 30, bx + bw + 40, by + 10)
  draw.content(P(bx + bw + 55, by - 40), text(size: fs(19))[流体 B], anchor: "west")
  draw.content(P(bx - 50, by + 85), text(size: fs(19))[流体 A], anchor: "east")
  arr(bx - 20, by + 85, bx + 10, by + 85)
  draw.content(P(bx + bw + 55, by + 85), text(size: fs(19))[流体 A], anchor: "west")
  arr(bx + bw + 10, by + 85, bx + bw + 45, by + 85)
  // Baffles 标注
  draw.line(P(440, 505), P(405, 565), stroke: 1.2pt)
  draw.content(P(455, 490), text(size: fs(19))[折流板], anchor: "west")
  draw.content(P(bx + bw / 2, by + bh + 40), text(size: fs(18))[最简形式：], anchor: "center")
  draw.content(P(bx + bw / 2, by + bh + 70), text(size: fs(18))[2 管程], anchor: "center")
  draw.content(P(bx + bw / 2, by + bh + 100), text(size: fs(18))[1 壳程], anchor: "center")

  // 右：4 tube passes, 2 shell passes
  let cx = 680
  let cy = 560
  draw.rect(P(cx, cy), P(cx + bw, cy + bh), stroke: 2pt)
  for i in range(4) {
    let y = cy + 30 + i * 36
    draw.line(P(cx + 30, y), P(cx + bw - 20, y), stroke: 1.4pt)
  }
  // 左端/右端 U 形连接
  draw.arc(P(cx + 30, cy + 48), radius: 18 * u * 1cm, start: 90deg, stop: 270deg, stroke: 1.4pt)
  draw.arc(P(cx + bw - 20, cy + 84), radius: 18 * u * 1cm, start: 270deg, stop: 90deg, stroke: 1.4pt)
  draw.arc(P(cx + 30, cy + 120), radius: 18 * u * 1cm, start: 90deg, stop: 270deg, stroke: 1.4pt)
  // 折流板（水平虚线）+ 壳程折返
  for i in range(4) {
    let y = cy + 50 + i * 28
    draw.line(P(cx + 70, y), P(cx + 120, y), stroke: 1.0pt)
  }
  // B 入口与出口
  arr(cx + 120, cy - 30, cx + 120, cy + 10)
  draw.content(P(cx + 100, cy - 40), text(size: fs(19))[流体 B], anchor: "east")
  arr(cx + bw + 40, cy + 90, cx + bw + 40, cy + 40)
  draw.content(P(cx + bw + 55, cy + 70), text(size: fs(19))[流体 B], anchor: "west")
  draw.content(P(cx + 100, cy - 95), text(size: fs(19))[流体 A], anchor: "west")
  arr(cx + 120, cy - 85, cx + 120, cy - 50)
  draw.content(P(cx + 100, cy + bh + 15), text(size: fs(19))[流体 A], anchor: "west")
  arr(cx + 80, cy + bh + 25, cx + 80, cy + bh - 5)
  draw.content(P(cx + bw / 2, cy + bh + 70), text(size: fs(18))[4 管程], anchor: "center")
  draw.content(P(cx + bw / 2, cy + bh + 100), text(size: fs(18))[2 壳程], anchor: "center")

  draw.content(P(720, 900), text(size: fs(20))[b) 两种管壳式换热器], anchor: "center")

  // ================= c) 交叉流 =================
  // 左：Stream A unmixed, Stream B mixed
  let lx0 = 230
  let lx1 = 620
  let ly0 = 1030
  let ly1 = 1270
  for i in range(5) {
    let y = ly0 + i * 52
    arr(lx0, y, lx1, y)
  }
  // 竖直流动箭头
  for i in range(6) {
    let x = lx0 + 30 + i * 65
    arr(x, ly0 - 40, x, ly1 + 40)
  }
  // 竖直板线（未混合通道）
  for i in range(7) {
    let x = lx0 + 20 + i * 62
    draw.line(P(x, ly0 - 20), P(x, ly1 + 20), stroke: 1.0pt)
  }
  draw.content(P(lx0 - 20, (ly0 + ly1) / 2), text(size: fs(19))[流体 A], anchor: "east")
  draw.content(P(lx0 + 130, ly0 - 75), text(size: fs(19))[流体 B], anchor: "center")
  draw.content(P(430, ly1 + 100), text(size: fs(18))[流体 A 不混合], anchor: "center")
  draw.content(P(430, ly1 + 130), text(size: fs(18))[流体 B 混合], anchor: "center")

  // 右：Stream A unmixed, Stream B unmixed
  let rx0 = 870
  let rx1 = 1260
  let ry0 = 1030
  let ry1 = 1270
  // 网格（交错板）
  for i in range(6) {
    let y = ry0 + i * 46
    draw.line(P(rx0, y), P(rx1, y), stroke: 1.4pt)
  }
  for i in range(8) {
    let x = rx0 + i * 55
    draw.line(P(x, ry0), P(x, ry1), stroke: 1.4pt)
  }
  // 水平箭头
  for i in range(5) {
    let y = ry0 + 20 + i * 46
    arr(rx1, y, rx1 + 55, y)
  }
  // 竖直箭头
  for i in range(6) {
    let x = rx0 + 25 + i * 55
    arr(x, ry1, x, ry1 + 55)
  }
  draw.content(P(rx0 - 20, (ry0 + ry1) / 2), text(size: fs(19))[流体 A], anchor: "east")
  draw.content(P(rx0 + 130, ry0 - 50), text(size: fs(19))[流体 B], anchor: "center")
  draw.content(P(rx0 + 90, ry0 - 95), text(size: fs(18))[折流板], anchor: "center")
  draw.content(P(1070, ry1 + 100), text(size: fs(18))[流体 A 不混合], anchor: "center")
  draw.content(P(1070, ry1 + 130), text(size: fs(18))[流体 B 不混合], anchor: "center")

  draw.content(P(740, 1540), text(size: fs(20))[c) 两种交叉流换热器], anchor: "center")
})
