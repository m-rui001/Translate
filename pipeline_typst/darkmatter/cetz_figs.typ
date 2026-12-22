// CeTZ 重绘的关键示意图（中文标注，版式对照原书对应图）
#import "@preview/cetz:0.5.2": canvas, draw

// 生成椭圆/旋转椭圆轮廓点列，供 CeTZ 折线近似
#let ell-pts(cx, cy, rx, ry, ang: 0deg, n: 48) = range(n).map(i => {
  let t = 2 * calc.pi * i / n
  let x = rx * calc.cos(t)
  let y = ry * calc.sin(t)
  (cx + x * calc.cos(ang) - y * calc.sin(ang), cy + x * calc.sin(ang) + y * calc.cos(ang))
})

// ---------- 图 3.1：引力透镜几何 ----------
// 原图：点状透镜 L 使光源 S 发出的光线偏折后到达观测者 O，
// 观测者沿反向延长线看到像 I；标注偏折角 gamma、角 alpha 与 beta、冲击参数 h。
#let fig31-lens() = canvas(length: 0.95cm, {
  import draw: *
  let ink = rgb("#17233d")
  let blue = rgb("#1f4e79")
  let red = rgb("#b23a48")
  let dash = (paint: luma(90), thickness: 0.55pt, dash: "dashed")

  // 光源、透镜、观测者与像
  let S = (1.1, 1.8)
  let L = (4.7, 0.55)
  let O = (9.2, 1.8)
  let P = (4.7, 3.6)      // 透镜平面上的偏折点
  let I = (2.25, 4.62)     // 反向延长线所成的像
  let B = (4.7, 1.8)       // 视线与透镜平面的交点

  // 透镜平面与基准轴
  line((4.7, 0.15), (4.7, 4.25), stroke: dash)
  line(S, O, stroke: dash)

  // 偏折光线 S -> P -> O 与反向延长线 P -> I
  line(S, P, stroke: 1.0pt + blue, mark: (end: (symbol: ">", fill: blue)))
  line(P, O, stroke: 1.0pt + blue, mark: (end: (symbol: ">", fill: blue)))
  line(P, I, stroke: (paint: blue, thickness: 0.8pt, dash: "dashed"))

  // 点标记
  circle(S, radius: 0.11, fill: ink, stroke: none)
  circle(L, radius: 0.11, fill: ink, stroke: none)
  circle(O, radius: 0.11, fill: ink, stroke: none)
  circle(I, radius: 0.11, fill: ink, stroke: none)

  // 冲击参数 h 与辅助线
  line(B, P, stroke: (paint: red, thickness: 0.65pt, dash: "dashed"))
  content((1.0, 1.25), text(size: 11pt, weight: "bold", "S"))
  content((4.95, 0.30), text(size: 11pt, weight: "bold", "L"))
  content((9.35, 1.55), text(size: 11pt, weight: "bold", "O"))
  content((2.0, 4.85), text(size: 11pt, weight: "bold", "I"))

  // 角度与几何标注
  content((4.95, 2.65), text(size: 9pt, {$h$}))
  content((2.65, 2.85), text(size: 9pt, fill: red, {$gamma$}))
  content((6.4, 1.55), text(size: 9pt, fill: red, {$beta$}))
  content((5.2, 1.45), text(size: 9pt, fill: red, {$theta$}))
  content((3.9, 1.9), text(size: 9pt, fill: red, {$alpha$}))
  // 小角弧示意
  line((2.35, 1.8), (2.9, 2.2), stroke: 0.5pt + red)
  line((5.35, 1.8), (5.8, 1.55), stroke: 0.5pt + red)
})

// ---------- 图 5.10：地球—太阳合成运动 ----------
// 原图：蓝灰色银道面内，太阳位于中心，地球沿倾斜椭圆轨道运行；
// 暗物质风从左侧吹来（指向天鹅座），6 月与 12 月速度方向近似相反。
#let fig510-motion() = canvas(length: 0.78cm, {
  import draw: *
  let ink = rgb("#17233d")
  let blue = rgb("#2b5f8a")
  let lightblue = rgb("#a9c6da")
  let yellow = rgb("#f0c75e")
  let wind = rgb("#5d6470")

  // 银道面椭圆
  line(..ell-pts(5.2, 2.6, 4.9, 1.65), close: true, fill: lightblue, stroke: 0.6pt + luma(150))

  // 太阳与地球轨道
  circle((5.2, 2.6), radius: 0.34, fill: yellow, stroke: 0.6pt + rgb("#c99b2e"))
  line(..ell-pts(5.2, 2.6, 2.65, 0.68, ang: -24deg), close: true, stroke: (paint: white, thickness: 1.0pt, dash: "dashed"))
  line(..ell-pts(5.2, 2.6, 2.75, 0.78, ang: -24deg), close: true, stroke: (paint: luma(230), thickness: 0.5pt, dash: "dotted"))

  // 6 月与 12 月地球位置
  let jun = (7.15, 3.2)
  let dec = (3.25, 2.0)
  circle(jun, radius: 0.15, fill: blue, stroke: white)
  circle(dec, radius: 0.15, fill: blue, stroke: white)
  line(jun, (7.75, 3.05), stroke: 0.9pt + blue, mark: (end: (symbol: ">", fill: blue)))
  line(dec, (2.65, 2.15), stroke: 0.9pt + blue, mark: (end: (symbol: ">", fill: blue)))
  content((7.45, 3.55), text(size: 8.5pt, weight: "bold", "6 月"))
  content((2.55, 1.6), text(size: 8.5pt, weight: "bold", "12 月"))

  // 暗物质风（自左向右）
  for y in (3.25, 3.65, 4.05) {
    line((0.35, y), (2.15, y), stroke: 1.15pt + wind, mark: (end: (symbol: ">", fill: wind)))
  }
  content((1.35, 4.45), text(size: 8.6pt, weight: "bold", fill: ink, "暗物质风"))
  content((1.3, 2.9), text(size: 8.3pt, fill: ink, $v approx 220\u{2009}"km/s"$))

  // 方向轴说明
  line((0.5, 1.0), (2.1, 1.0), stroke: 0.8pt + ink, mark: (start: (symbol: ">", fill: ink)))
  content((1.25, 0.55), text(size: 8.5pt, "天鹅座"))
  line((7.6, 1.0), (9.9, 1.0), stroke: 0.8pt + ink)
  content((8.85, 0.55), text(size: 8.5pt, "银道面"))
})

// ---------- 图 6.1：轴子晕镜原理 ----------
// 原图：强磁场中的微波谐振腔把轴子共振转化为光子；
// 腔内提取的微弱功率经前置放大器与 FFT 后，在 $m_a$ 对应频率处出现窄峰。
#let fig61-haloscope() = canvas(length: 0.82cm, {
  import draw: *
  let ink = rgb("#17233d")
  let purple = rgb("#8f7fc4")
  let purple2 = rgb("#6e5fa8")
  let cyan = rgb("#bfe3f2")
  let red = rgb("#c0392b")

  // 两侧磁体
  rect((0.2, 0.35), (1.05, 3.0), fill: purple, stroke: 0.6pt + purple2)
  rect((7.05, 0.35), (7.9, 3.0), fill: purple, stroke: 0.6pt + purple2)
  content((0.625, 1.67), text(size: 9pt, fill: white, weight: "bold", "磁体"), angle: 90deg)
  content((7.475, 1.67), text(size: 9pt, fill: white, weight: "bold", "磁体"), angle: 90deg)

  // 谐振腔（圆柱示意）
  rect((1.45, 0.45), (6.85, 2.75), fill: cyan, stroke: 0.7pt + rgb("#6b9eb5"), radius: 0.08)
  line(..ell-pts(4.15, 2.72, 2.7, 0.28), close: true, fill: rgb("#d9eff8"), stroke: 0.7pt + rgb("#6b9eb5"))
  content((4.15, 2.0), text(size: 9pt, weight: "bold", fill: ink, "谐振腔"))
  // 腔内轴子 -> 光子
  line((2.35, 1.15), (3.3, 1.15), stroke: (paint: red, thickness: 0.9pt, dash: "dashed"), mark: (end: (symbol: ">", fill: red)))
  content((2.72, 1.45), text(size: 9pt, fill: red, {$a$}))
  line((4.15, 1.15), (5.1, 1.15), stroke: 0.9pt + rgb("#2f6f8f"), mark: (end: (symbol: ">", fill: rgb("#2f6f8f"))))
  content((4.62, 1.4), text(size: 9pt, fill: rgb("#2f6f8f"), {$gamma$}))

  // 信号链路：前置放大器 -> 乘法器 -> FFT
  line((4.15, 3.0), (4.15, 3.75), stroke: 0.8pt + ink)
  line((4.15, 3.75), (4.82, 3.75), stroke: 0.8pt + ink)
  content((4.0, 4.15), text(size: 8.3pt, "前置放大器"))
  line((4.05, 3.75), (4.05, 4.35), stroke: 0.8pt + ink, mark: (end: (symbol: ">", fill: ink)))

  // 乘法器（圆内 ×）
  circle((5.1, 3.75), radius: 0.28, fill: luma(235), stroke: 0.7pt + ink)
  line((4.95, 3.90), (5.25, 3.60), stroke: 0.7pt + ink)
  line((4.95, 3.60), (5.25, 3.90), stroke: 0.7pt + ink)
  line((5.38, 3.75), (5.72, 3.75), stroke: 0.8pt + ink)
  rect((5.72, 3.48), (6.62, 4.02), fill: rgb("#6f9fbf"), stroke: 0.6pt + ink)
  content((6.17, 3.75), text(size: 8pt, fill: white, weight: "bold", "FFT"))

  // 混频本振
  line((5.1, 3.47), (5.1, 2.85), stroke: 0.7pt + ink)
  circle((5.1, 2.58), radius: 0.22, fill: luma(235), stroke: 0.7pt + ink)
  line((4.95, 2.58), (5.25, 2.58), stroke: 0.7pt + ink)
  line((4.98, 2.5), (5.22, 2.66), stroke: 0.7pt + ink)

  // 功率谱小图
  line((8.3, 0.65), (10.4, 0.65), stroke: 0.7pt + ink, mark: (end: (symbol: ">", fill: ink)))
  line((8.3, 0.65), (8.3, 2.3), stroke: 0.7pt + ink, mark: (end: (symbol: ">", fill: ink)))
  let N = 40
  let sp = range(N).map(i => {
    let x = 8.45 + 1.75 * i / (N - 1)
    let y = 0.78 + 0.12 * calc.sin(i * 1.7) + 0.04 * calc.cos(i * 2.9)
    let d = (i - 25) / 2.3
    y += 0.95 * calc.exp(-d * d)
    (x, y)
  })
  line(..sp, stroke: 0.8pt + red)
  content((9.35, 2.52), text(size: 7.8pt, "功率"))
  content((10.0, 0.28), text(size: 7.8pt, "频率"))
  content((8.95, 1.95), text(size: 8pt, fill: red, {$m_a$}))
})

// ---------- 图 6.6：穿墙光实验 ----------
// 原图：左侧激光在产生腔内、强磁场中转化为轴子；轴子穿过墙，
// 在右侧再生腔的磁场中重新转化为光子并被探测器记录。
#let fig66-lsw() = canvas(length: 0.9cm, {
  import draw: *
  let ink = rgb("#17233d")
  let purple = rgb("#8f7fc4")
  let purple2 = rgb("#6e5fa8")
  let orange = rgb("#f39c12")
  let green = rgb("#2e9e5b")
  let red = rgb("#c0392b")
  let blue = rgb("#5b8db8")

  // 磁场磁体条（上、下两排）
  for x in (1.6, 2.35, 3.1, 7.7, 8.45, 9.2) {
    rect((x, 2.55), (x + 0.58, 3.1), fill: purple, stroke: 0.5pt + purple2)
    rect((x, 0.45), (x + 0.58, 1.0), fill: purple, stroke: 0.5pt + purple2)
  }
  content((2.65, 3.45), text(size: 8.2pt, fill: purple2, "磁铁"))
  content((8.55, 3.45), text(size: 8.2pt, fill: purple2, "磁铁"))

  // 两端反射镜与腔体轮廓
  line((1.25, 1.15), (1.25, 2.4), stroke: 1.2pt + rgb("#4c78a8"))
  line((4.5, 1.15), (4.5, 2.4), stroke: 1.2pt + rgb("#4c78a8"))
  line((5.9, 1.15), (5.9, 2.4), stroke: 1.2pt + rgb("#4c78a8"))
  line((9.5, 1.15), (9.5, 2.4), stroke: 1.2pt + rgb("#4c78a8"))

  // 激光器
  rect((0.15, 1.25), (1.0, 2.3), fill: rgb("#b0b7c0"), stroke: 0.6pt + ink)
  content((0.56, 1.78), text(size: 8pt, fill: white, weight: "bold", "激光"))
  // 激光光子束（产生腔中）
  line((0.95, 1.78), (4.25, 1.78), stroke: 1.5pt + orange, mark: (end: (symbol: ">", fill: orange)))
  content((2.6, 1.25), text(size: 8pt, fill: orange, weight: "bold", $gamma$))

  // 光学墙
  rect((4.9, 0.75), (5.35, 2.85), fill: rgb("#404852"), stroke: 0.6pt + ink)
  content((5.12, 0.25), text(size: 8.2pt, weight: "bold", "墙"))

  // 轴子穿墙（虚线）
  line((3.9, 2.15), (6.25, 2.15), stroke: (paint: red, thickness: 0.9pt, dash: "dashed"), mark: (end: (symbol: ">", fill: red)))
  content((4.65, 2.35), text(size: 9pt, fill: red, {$a$}))

  // 再生光子束
  line((5.95, 1.75), (9.25, 1.75), stroke: 1.4pt + green, mark: (end: (symbol: ">", fill: green)))
  content((7.25, 1.22), text(size: 8pt, fill: green, weight: "bold", $gamma$))

  // 探测器
  rect((9.55, 1.18), (10.55, 2.38), fill: blue, stroke: 0.6pt + ink)
  content((10.05, 1.78), text(size: 7.8pt, fill: white, weight: "bold", "探测器"))

  // 区域标注
  content((2.65, 0.22), text(size: 8.5pt, weight: "bold", "产生腔"))
  content((7.5, 0.22), text(size: 8.5pt, weight: "bold", "再生腔"))
})
