// 图 10.13  标度 FFAG 中质子从 1.4 到 2.2 GeV 的蛇形加速（Phase–Energy 相平面，RF 势等值线 + 蓝色轨迹）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 14cm, height: 13.22cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.8pt)
#let W = 1063
#let H = 1004
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 155
  let x1 = 1022
  let y0 = 22
  let y1 = 884
  let X(d) = x0 + d / 360 * (x1 - x0)
  let Y(e) = y1 - (e - 100) / 1000 * (y1 - y0)
  draw.rect(P(x0, y0), P(x1, y1), stroke: (paint: black, thickness: 1pt), fill: none)
  // 网格（点线，每 25°/50 MeV）
  for k in range(0, 14) {
    let d = k * 25
    draw.line(P(X(d), y0), P(X(d), y1), stroke: (paint: black, thickness: 0.4pt, dash: "dotted"))
  }
  for k in range(1, 10) {
    draw.line(P(x0, Y(k * 100)), P(x1, Y(k * 100)), stroke: (paint: black, thickness: 0.4pt, dash: "dotted"))
  }
  // x 轴 Phase [deg]：0..350，步长 50
  for k in range(0, 8) {
    let d = k * 50
    draw.line(P(X(d), y1), P(X(d), y1 + 12), stroke: (paint: black, thickness: 1pt))
    draw.content(P(X(d), y1 + 32), anchor: "center", text(11pt)[#d])
  }
  draw.content(P(880, y1 + 72), anchor: "center", text(13pt)[相位 [deg]])
  // y 轴 Energy [MeV]：100..1100，步长 100
  for k in range(1, 11) {
    let e = k * 100
    draw.line(P(x0, Y(e)), P(x0 - 12, Y(e)), stroke: (paint: black, thickness: 1pt))
    draw.content(P(x0 - 18, Y(e)), anchor: "east", text(11pt)[#e])
  }
  draw.content(P(32, 450), anchor: "center", text(13pt, rotate(-90deg)[能量 [MeV]]))
  // ---- 黑色 RF 势等值线（周期桶状与侧桶）----
  // 中心闭合等值线（围绕稳定点 (180°, 790 MeV)）
  let black = rgb("#222")
  let circ(cx, cy, rx, ry, n: 80, th: 0.8pt) = {
    let pts = ()
    for k in range(0, n) {
      let t = k / n * 2 * calc.pi
      pts.push(P(X(cx + rx * calc.cos(t)), Y(cy + ry * calc.sin(t))))
    }
    draw.line(..pts, close: true, stroke: (paint: black, thickness: th))
  }
  circ(180, 790, 23, 46)
  circ(180, 790, 46, 105)
  circ(180, 790, 70, 160)
  circ(180, 790, 95, 230)
  circ(180, 790, 125, 300)
  circ(180, 790, 155, 360)
  // 分界线（X 形交叉的菱形，顶点约 (5,790)、(180,1065)、(355,790)、(180,350)）
  let sep = ()
  for k in range(0, 101) {
    let t = k / 100
    let d = 5 + 175 * t
    let e = 790 + 275 * calc.sin(t * calc.pi / 2) - 40 * t * (1 - t)
    sep.push(P(X(d), Y(e)))
  }
  for k in range(0, 101) {
    let t = k / 100
    let d = 180 + 175 * t
    let e = 1065 - 275 * (1 - calc.cos(t * calc.pi / 2))
    sep.push(P(X(d), Y(e)))
  }
  for k in range(0, 101) {
    let t = k / 100
    let d = 355 - 175 * t
    let e = 790 - 440 * calc.pow(t, 0.85)
    sep.push(P(X(d), Y(e)))
  }
  for k in range(0, 101) {
    let t = k / 100
    let d = 180 - 175 * t
    let e = 350 + 440 * calc.pow(1 - t, 0.85)
    sep.push(P(X(d), Y(e)))
  }
  draw.line(..sep, close: true, stroke: (paint: black, thickness: 1.1pt))
  // 中心小椭圆稳定岛
  circ(190, 790, 24, 48)
  // 侧桶与上下边界等值线（左/右侧稳定岛与底部弧线族）
  for (cx, cy, rx, ry) in ((25, 390, 65, 105), (25, 390, 95, 160), (335, 440, 55, 95), (335, 440, 90, 150), (120, 335, 40, 70)) {
    let pts = ()
    for k in range(0, 61) {
      let t = k / 60 * 2 * calc.pi
      pts.push(P(X(cx + rx * calc.cos(t)), Y(cy + ry * calc.sin(t))))
    }
    draw.line(..pts, close: true, stroke: (paint: black, thickness: 0.7pt))
  }
  // 底部 y≈200 与顶部 y≈1050 的波浪等值线
  for (ee, amp) in ((200, 14), (230, 18), (270, 20), (320, 18), (980, 12), (1040, 10), (1080, 8)) {
    let pts = ()
    for k in range(0, 101) {
      let d = k / 100 * 360
      let e = ee + amp * calc.sin((d - 20) / 180 * calc.pi) - 0.012 * amp * d
      pts.push(P(X(d), Y(e)))
    }
    draw.line(..pts, stroke: (paint: black, thickness: 0.55pt))
  }
  // 右上/左上局部倾斜等值线
  for (ee, amp, ph) in ((1080, 12, 0.2), (910, 8, 1.2), (660, 8, 2.2)) {
    for off in (0, 18, 40) {
      let pts = ()
      for k in range(0, 81) {
        let d = 220 + k / 80 * 140
        let e = ee + off + amp * calc.sin(d / 60 + ph) + 0.0005 * (d - 290) * (d - 290) * -0.4
        pts.push(P(X(d), Y(e)))
      }
      draw.line(..pts, stroke: (paint: black, thickness: 0.45pt))
    }
  }
  // ---- 蓝色蛇形加速轨迹 ----
  let blue = rgb("#2b4ec8")
  // 主轨迹：底部起点 (15,190) 沿左谷升至顶部 (165,1060)，沿右弧降至 (350,790)，再沿对角线回降
  let main = ()
  for k in range(0, 111) {
    let t = k / 110
    // 左支：d=15→165，e=190→1060（凸起）
    let d = 15 + 150 * t
    let e = 190 + 870 * calc.pow(t, 0.82)
    main.push(P(X(d), Y(e)))
  }
  for k in range(1, 81) {
    let t = k / 80
    let d = 165 + 190 * t
    let e = 1060 - 270 * calc.pow(t, 1.9) - 15 * calc.sin(t * calc.pi)
    main.push(P(X(d), Y(e)))
  }
  for k in range(1, 81) {
    let t = k / 80
    let d = 355 - 185 * t
    let e = 790 - 450 * t
    main.push(P(X(d), Y(e)))
  }
  for k in range(1, 51) {
    let t = k / 50
    let d = 170 - 155 * t
    let e = 340 - 150 * t
    main.push(P(X(d), Y(e)))
  }
  draw.line(..main, stroke: (paint: blue, thickness: 1.6pt))
  // 外侧深蓝轮廓线（分界线与轨道重合部分，加粗）
  let dark = rgb("#1a2a80")
  let outer = ()
  for k in range(0, 81) {
    let t = k / 80
    let d = 20 + 145 * t
    let e = 205 + 850 * calc.pow(t, 0.85) + 16 * calc.sin(t * calc.pi)
    outer.push(P(X(d), Y(e)))
  }
  draw.line(..outer, stroke: (paint: dark, thickness: 1.6pt))
  // 底部与顶部稀疏蓝色点
  let lcg(seed) = calc.rem(seed * 1103515245 + 12345, 2147483648)
  let rnd(seed) = lcg(seed) / 2147483648
  for i in range(160) {
    let d = rnd(101 + i * 3) * 360
    let e = 200 + 20 * calc.sin(d / 55) + 25 * (rnd(201 + i * 5) - 0.5)
    draw.circle(P(X(d), Y(e)), radius: 1.2 * u, fill: blue, stroke: none)
  }
  // ---- 红色束团（加速过程中不同相位处）----
  let red = rgb("#e03c3c")
  for (d, e, dd, de, n) in ((20, 200, 26, 6, 12), (46, 800, 8, 14, 7), (50, 705, 9, 12, 6), (72, 580, 8, 14, 6),
      (86, 925, 9, 14, 6), (128, 430, 10, 10, 6), (137, 330, 8, 12, 5), (165, 1048, 12, 8, 7)) {
    for k in range(n) {
      let dx = (rnd(301 + k * 3 + d) - 0.5) * dd
      let dy = (rnd(401 + k * 5 + e) - 0.5) * de
      // 倾斜为沿轨迹方向的小块
      draw.line(P(X(d + dx - dd * 0.35), Y(e + dy - de * 0.15)), P(X(d + dx + dd * 0.35), Y(e + dy + de * 0.15)),
        stroke: (paint: red, thickness: 2.2pt, cap: "round"))
    }
  }
})
