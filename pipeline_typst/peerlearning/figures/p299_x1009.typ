// 原图 p299_x1009.jpeg：在线实验室“垂直温度梯度”视图（房屋剖面 + 温度-时间曲线）
#set page(width: 15.5cm, height: 15.5 * 354 / 679 * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt, fill: luma(40))
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 679
#let H = 354
#let u = 15.5 / W
#let P(x, y) = (x * u, -y * u)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: rgb("#eaf6f6"), stroke: none)

  // 左侧实验室画面
  draw.rect(P(0, 0), P(326, H), fill: rgb("#3b3b8f"), stroke: none)
  // 地面
  draw.rect(P(0, 276), P(326, H), fill: rgb("#9a9a8a"), stroke: none)
  for i in range(0, 14) {
    for j in range(0, 3) {
      draw.rect(P(i * 24 + calc.rem(j, 2) * 12, 280 + j * 24), P(i * 24 + 20 + calc.rem(j, 2) * 12, 280 + j * 24 + 20), fill: luma(150), stroke: 0.4pt + luma(120))
    }
  }
  draw.content(P(154, 306), text(size: 7pt, fill: luma(40), "地面"), anchor: "center")

  // 房屋轮廓（灰砖三角形屋顶与墙体剖面）
  draw.line(P(44, 166), P(158, 68), P(286, 166), close: true, fill: luma(155), stroke: 1pt + luma(100))
  // 砖纹
  for i in range(0, 5) {
    draw.line(P(70 + i * 6, 150 - i * 15), P(190 + i * 14, 150 - i * 15), stroke: 0.4pt + luma(110))
  }
  draw.rect(P(44, 166), P(60, 276), fill: luma(150), stroke: 0.8pt + luma(100))
  draw.rect(P(270, 166), P(286, 276), fill: luma(150), stroke: 0.8pt + luma(100))
  // 天花板
  draw.rect(P(60, 166), P(270, 184), fill: rgb("#2fa84f"), stroke: 0.6pt + luma(80))
  draw.content(P(165, 175), text(size: 7pt, fill: white, "天花板"), anchor: "center")

  // 房间内部热梯度（蓝-白-红-黄渐变色块示意）
  draw.rect(P(60, 184), P(270, 276), fill: rgb("#3a56b8"), stroke: none)
  draw.rect(P(60, 184), P(270, 200), fill: rgb("#7ea6d8"), stroke: none)
  draw.rect(P(60, 190), P(270, 210), fill: rgb("#cfe6ef"), stroke: none)
  // 中央白色上升热羽流与两侧红黄涡旋
  draw.rect(P(148, 188), P(176, 276), fill: rgb("#f8f4e8"), stroke: none)
  draw.rect(P(120, 204), P(152, 270), fill: rgb("#e8402a"), stroke: none)
  draw.rect(P(176, 204), P(208, 270), fill: rgb("#e8402a"), stroke: none)
  draw.rect(P(100, 214), P(122, 266), fill: rgb("#1f4fa0"), stroke: none)
  draw.rect(P(206, 214), P(232, 266), fill: rgb("#1f4fa0"), stroke: none)
  draw.rect(P(124, 210), P(148, 242), fill: rgb("#f6d24a"), stroke: none)
  draw.rect(P(180, 210), P(202, 242), fill: rgb("#f6d24a"), stroke: none)

  // 加热器
  draw.circle(P(164, 262), radius: 17 * u, fill: rgb("#8fc9e8"), stroke: 1pt + luma(80))
  draw.content(P(164, 262), text(size: 5.6pt, fill: luma(30), "加热器"), anchor: "center")

  // 标签：Window / Wall
  draw.rect(P(40, 196), P(58, 246), fill: white, stroke: 0.6pt + luma(100))
  draw.content(P(30, 220), text(size: 6.6pt, fill: white, rotate(-90deg, reflow: true)[窗户]), anchor: "center")
  draw.content(P(294, 226), text(size: 6.6pt, fill: white, rotate(90deg, reflow: true)[墙壁]), anchor: "center")

  // 温度探针 T1/T2/T3
  let probes = (("T1", 212, rgb("#c0392b")), ("T2", 226, rgb("#e67e22")), ("T3", 246, rgb("#8e44ad")))
  for (t, y, c) in probes {
    draw.rect(P(256, y), P(266, y + 8), radius: 1.5 * u, fill: white, stroke: 0.5pt + luma(90))
    draw.content(P(270, y + 4), text(size: 6pt, fill: white, t), anchor: "west")
    draw.content(P(288, y + 18), text(size: 5.4pt, fill: white, ""), anchor: "west")
  }
  draw.content(P(280, 218), text(size: 5.4pt, fill: white, "0.0 °C"), anchor: "west")
  draw.content(P(280, 248), text(size: 5.4pt, fill: white, "2.0 °C"), anchor: "west")
  draw.content(P(280, 264), text(size: 5.4pt, fill: white, "1.8 °C"), anchor: "west")

  // 右侧图表区域
  draw.rect(P(326, 0), P(W, H), fill: rgb("#eaf6f6"), stroke: none)
  draw.content(P(512, 16), text(size: 8.4pt, fill: luma(30), "温度探头：T1、T2 和 T3"), anchor: "center")
  // 绘图区
  let gx0 = 378
  let gx1 = 650
  let gy0 = 38
  let gy1 = 316
  draw.rect(P(gx0, gy0), P(gx1, gy1), fill: rgb("#e6f3f3"), stroke: 0.6pt + luma(150))
  for i in range(0, 11) {
    let y = gy1 - i / 10 * (gy1 - gy0)
    draw.line(P(gx0, y), P(gx1, y), stroke: 0.3pt + luma(200))
    let val = i * 2 - 2
    draw.content(P(gx0 - 8, y), text(size: 6pt, fill: luma(50), str(val)), anchor: "east")
  }
  for i in range(0, 7) {
    let x = gx0 + i / 6 * (gx1 - gx0)
    draw.line(P(x, gy0), P(x, gy1), stroke: 0.3pt + luma(200))
  }
  draw.content(P(364, 180), text(size: 7pt, fill: luma(30), rotate(-90deg, reflow: true)[温度（°C）]), anchor: "center")
  draw.content(P(514, 340), text(size: 7pt, fill: luma(30), "时间（s）"), anchor: "center")
  for (i, t) in ("0.0", "1.0k", "2.0k", "3.0k").enumerate() {
    draw.content(P(gx0 + 12 + i * 84, gy1 + 14), text(size: 6pt, fill: luma(50), t), anchor: "center")
  }
  // 轴刻度
  draw.line(P(gx0, gy1), P(gx1, gy1), stroke: 0.8pt + luma(60))
  draw.line(P(gx0, gy0), P(gx0, gy1), stroke: 0.8pt + luma(60))

  // 三条温度曲线：T1 红、T2 绿、T3 紫
  let xmap(t) = gx0 + t / 3.3 * (gx1 - gx0)
  let ymap(v) = gy1 - (v + 2) / 22 * (gy1 - gy0)
  let t1 = ((0, -2), (0.55, -2), (0.75, 3.8), (1.0, 5.2), (2.0, 9.8), (3.0, 12.8))
  let t2 = ((0, -2), (0.55, -2), (0.75, 3.3), (1.0, 4.2), (2.0, 5.4), (3.0, 6.0))
  let t3 = ((0, -2), (0.55, -2), (0.75, 0.8), (1.0, 1.7), (2.0, 2.7), (3.0, 3.2))
  let curve(pts, c) = {
    let sp = pts.map(p => P(xmap(p.at(0)), ymap(p.at(1))))
    draw.line(..sp, stroke: 1.4pt + c, line-cap: "round")
  }
  curve(t1, rgb("#c0392b"))
  curve(t2, rgb("#2e9e44"))
  curve(t3, rgb("#5b3fa8"))

  // 图例与右上角菜单图标
  draw.rect(P(598, 34), P(666, 96), fill: rgb("#f7f7f7"), stroke: 0.6pt + luma(150))
  for (i, (t, c)) in (("T1", rgb("#c0392b")), ("T2", rgb("#2e9e44")), ("T3", rgb("#5b3fa8"))).enumerate() {
    let y = 50 + i * 17
    draw.line(P(606, y), P(624, y), stroke: 2pt + c)
    draw.content(P(632, y), text(size: 6.4pt, fill: luma(30), t), anchor: "west")
  }
  // 右上角蓝色列表图标
  for i in range(0, 4) {
    draw.rect(P(652, 10 + i * 5), P(666, 12 + i * 5), fill: rgb("#2f7fd4"), stroke: none)
  }
})
