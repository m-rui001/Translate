// =====================================================================
// 图 5.11  寄生蠕虫形态学四联图（a–d）
// 原图 1670 x 1154 px；坐标沿用原图像素（左上原点，y 向下）。
// 面板 a：具辐射状小钩/嵴的吸盘样固着器横切面（外围粉褐色辐射带）；
// 面板 b：具放射状棘刺冠的幼虫/头节横切面；
// 面板 c：长叶状虫体，中央列卵，后端附球囊；
// 面板 d：具吻突（proboscis）的棘头虫样虫体纵形。
// 全部为手写 CeTZ 矢量，无位图引用。
// =====================================================================
#set page(width: 16cm, height: 11.0575cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 13pt, lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1670
#let H = 1154
#let u = 16cm / W
#let P(x, y) = (x * u, -(y * u))
#let T(x, y, body, size: 14pt, fill: black, anchor: "center", ang: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, rotate(ang, reflow: true, body)), anchor: anchor)
// 圆/椭圆
#let circ(cx, cy, r, fill: none, stroke: none, sw: 1.2pt) = draw.circle(
  P(cx, cy), radius: r * u,
  fill: fill,
  stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke })
#let ell(cx, cy, rx, ry, fill: none, stroke: none, sw: 1pt, ang: 0deg) = draw.circle(
  P(cx, cy), radius: (rx * u, ry * u), angle: ang,
  fill: fill,
  stroke: if stroke == none { none } else if type(stroke) == color { sw + stroke } else { stroke })
// Catmull-Rom 闭合/开放平滑曲线采样（让虫体轮廓圆润自然）
#let smooth(pts, closed: true, n: 10) = {
  let m = pts.len()
  let idx(i) = if closed { calc.rem(i + m, m) } else { calc.max(0, calc.min(m - 1, i)) }
  let out = ()
  for i in (if closed { range(m) } else { range(m - 1) }) {
    let p0 = pts.at(idx(i - 1))
    let p1 = pts.at(idx(i))
    let p2 = pts.at(idx(i + 1))
    let p3 = pts.at(idx(i + 2))
    for k in range(n) {
      let t = k / n
      let t2 = t * t
      let t3 = t2 * t
      let a0 = -0.5 * t3 + t2 - 0.5 * t
      let a1 = 1.5 * t3 - 2.5 * t2 + 1
      let a2 = -1.5 * t3 + 2 * t2 + 0.5 * t
      let a3 = 0.5 * t3 - 0.5 * t2
      out.push((
        a0 * p0.at(0) + a1 * p1.at(0) + a2 * p2.at(0) + a3 * p3.at(0),
        a0 * p0.at(1) + a1 * p1.at(1) + a2 * p2.at(1) + a3 * p3.at(1),
      ))
    }
  }
  if not closed { out.push(pts.at(m - 1)) }
  out
}
// 以像素点数组绘制闭合平滑形
#let blob(pts, fill: none, stroke: none, sw: 1.2pt, n: 10) = {
  let s = smooth(pts, closed: true, n: n)
  draw.line(..s.map(p => P(p.at(0), p.at(1))), close: true, fill: fill,
            stroke: if stroke == none { none } else { sw + stroke })
}
// 以像素点数组绘制开放平滑曲线
#let curve(pts, stroke: 1.2pt, n: 10) = {
  let s = smooth(pts, closed: false, n: n)
  draw.line(..s.map(p => P(p.at(0), p.at(1))), stroke: stroke)
}

#context canvas({
  // 白色满幅底板，固定 bbox
  draw.rect((0pt, 0pt), (W * u, -H * u), fill: white, stroke: none)

  // ------------------------------------------------------------------
  // 面板 a：辐射状吸附器横切面（圆心 295,690，半径 292）
  // ------------------------------------------------------------------
  let ax = 295
  let ay = 690
  let aR = 292
  // 外缘深色轮廓
  circ(ax, ay, aR, fill: rgb("#c98f7e"), stroke: rgb("#7a4a3e"), sw: 3pt)
  // 外围辐射带：一圈梯形嵴（交替深浅，形成 64 条辐射肋）
  let nRib = 64
  for i in range(nRib) {
    let t0 = i * 2 * calc.pi / nRib
    let t1 = (i + 0.72) * 2 * calc.pi / nRib
    let r1 = aR - 48
    let r2 = aR - 4
    let pts = (
      (ax + r1 * calc.cos(t0), ay + r1 * calc.sin(t0)),
      (ax + r2 * calc.cos(t0 + 0.02), ay + r2 * calc.sin(t0 + 0.02)),
      (ax + r2 * calc.cos(t1 - 0.02), ay + r2 * calc.sin(t1 - 0.02)),
      (ax + r1 * calc.cos(t1), ay + r1 * calc.sin(t1)),
    )
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true,
      fill: if calc.rem(i, 2) == 0 { rgb("#b27664") } else { rgb("#d7a08f") },
      stroke: (paint: rgb("#8a5447"), thickness: 0.7pt))
  }
  // 外带内缘环（浅色分隔环）
  circ(ax, ay, aR - 50, fill: rgb("#ecd6c4"), stroke: rgb("#8a5447"), sw: 1.5pt)
  // 内盘（粉红色）
  circ(ax, ay, aR - 64, fill: rgb("#e9c4bd"), stroke: rgb("#9a5f55"), sw: 2pt)
  // 内盘中圈（略浅的同心带）
  circ(ax, ay, 150, fill: rgb("#f2d9d3"), stroke: none)
  // 内盘外圈：16 个黄色卵圆形小体
  for i in range(16) {
    let t = i * 2 * calc.pi / 16 + 0.15
    let x = ax + 182 * calc.cos(t)
    let y = ay + 182 * calc.sin(t)
    ell(x, y, 17, 25, fill: rgb("#e6d27a"), stroke: rgb("#a38a3c"), sw: 1.1pt, ang: -(t * 180deg / calc.pi) + 90deg)
    ell(x, y, 6, 10, fill: rgb("#b05a4a"), stroke: none)
  }
  // 内盘内侧零星深色小点与蓝灰斑
  for i in range(12) {
    let t = i * 2 * calc.pi / 12 + 0.5
    ell(ax + 112 * calc.cos(t), ay + 112 * calc.sin(t), 7, 12, fill: rgb("#6a7f8c"), stroke: none, ang: -(t * 180deg / calc.pi))
  }
  // 顶端一对弯曲的深蓝灰色钩
  draw.line(P(ax - 20, ay - 118), P(ax - 62, ay - 150), P(ax - 80, ay - 202), P(ax - 118, ay - 214),
    stroke: (paint: rgb("#2e3e52"), thickness: 7pt), fill: none, line-cap: "round")
  draw.line(P(ax + 14, ay - 126), P(ax + 44, ay - 164), P(ax + 40, ay - 214), P(ax + 70, ay - 238),
    stroke: (paint: rgb("#2e3e52"), thickness: 7pt), fill: none, line-cap: "round")
  draw.line(P(ax - 118, ay - 214), P(ax - 146, ay - 190), stroke: (paint: rgb("#2e3e52"), thickness: 5pt), line-cap: "round")
  draw.line(P(ax + 70, ay - 238), P(ax + 92, ay - 216), stroke: (paint: rgb("#2e3e52"), thickness: 5pt), line-cap: "round")
  // 中心淡区小环
  circ(ax, ay + 6, 34, fill: none, stroke: rgb("#c79a90"), sw: 1.5pt)

  // ------------------------------------------------------------------
  // 面板 b：具放射棘刺冠的头节横切面（圆心 845,690）
  // ------------------------------------------------------------------
  let bx = 845
  let by = 690
  // 放射状黑色棘刺（约 68 根，略弯，长度约 80px）
  for i in range(68) {
    let t = i * 2 * calc.pi / 68
    let r0 = 190
    let r1 = 262 + 14 * calc.sin(i * 1.7)
    let x0 = bx + r0 * calc.cos(t)
    let y0 = by + r0 * calc.sin(t)
    let x1 = bx + r1 * calc.cos(t + 0.035)
    let y1 = by + r1 * calc.sin(t + 0.035)
    draw.line(P(x0, y0), P((x0 + x1) / 2 + 5 * calc.sin(t), (y0 + y1) / 2), P(x1, y1),
      stroke: (paint: rgb("#2e2a28"), thickness: 2.4pt), line-cap: "round")
  }
  // 主体圆盘（米褐色）
  circ(bx, by, 196, fill: rgb("#b9a78b"), stroke: rgb("#5f5242"), sw: 3pt)
  circ(bx, by, 180, fill: rgb("#d8cbb4"), stroke: rgb("#8b7c63"), sw: 1.2pt)
  // 外圈 18 个浅黄绿色卵圆小体 + 黑色核
  for i in range(18) {
    let t = i * 2 * calc.pi / 18 + 0.12
    let x = bx + 132 * calc.cos(t)
    let y = by + 132 * calc.sin(t)
    ell(x, y, 30, 20, fill: rgb("#cfd4a4"), stroke: rgb("#8e9468"), sw: 1pt, ang: -(t * 180deg / calc.pi) + 90deg)
    circ(x, y, 6.5, fill: rgb("#25272a"), stroke: none)
    // 每个小体边缘的深色短弧点
    circ(bx + 168 * calc.cos(t + 0.16), by + 168 * calc.sin(t + 0.16), 3.2, fill: rgb("#3a3a3c"), stroke: none)
    circ(bx + 168 * calc.cos(t - 0.16), by + 168 * calc.sin(t - 0.16), 3.2, fill: rgb("#3a3a3c"), stroke: none)
  }
  // 内圆（浅粉白）
  circ(bx, by, 84, fill: rgb("#f0e3da"), stroke: rgb("#9a8672"), sw: 1.4pt)
  circ(bx, by, 50, fill: rgb("#f7efe9"), stroke: rgb("#bca996"), sw: 1pt)
  // 中央下方 4 枚深蓝灰色弯钩
  for k in range(4) {
    let ox = bx - 33 + k * 22
    let oy = by + 26
    draw.line(P(ox, oy + 34), P(ox - 6, oy + 8), P(ox - 4, oy - 16), P(ox + 8, oy - 26),
      stroke: (paint: rgb("#2e3e52"), thickness: 4.6pt), line-cap: "round")
    draw.line(P(ox + 8, oy - 26), P(ox + 20, oy - 20), stroke: (paint: rgb("#2e3e52"), thickness: 3.4pt), line-cap: "round")
  }
  // 内圈零星小黑点
  for k in range(8) {
    let t = k * 2 * calc.pi / 8 + 0.4
    circ(bx + 64 * calc.cos(t), by + 64 * calc.sin(t), 3.4, fill: rgb("#35312e"), stroke: none)
  }

  // ------------------------------------------------------------------
  // 面板 c：长叶状虫体（中央卵列 + 后端球囊）
  // ------------------------------------------------------------------
  // 后端球囊（布满粉红小球的囊）
  circ(1248, 1076, 54, fill: rgb("#e3a9b0"), stroke: rgb("#8f4f58"), sw: 2pt)
  for k in range(24) {
    let t = k * 2 * calc.pi / 24
    let rr = 10 + 28 * calc.rem(k * 7, 10) / 10
    circ(1248 + rr * calc.cos(t), 1076 + rr * calc.sin(t), 9, fill: rgb("#d97e8c"), stroke: rgb("#9c4b58"), sw: 0.6pt)
  }
  // 连接颈
  draw.line(P(1235, 1018), P(1248, 1048), stroke: (paint: rgb("#9b6e63"), thickness: 8pt), line-cap: "round")
  // 虫体轮廓（自头部向下渐宽、再收窄）
  let bodyC = (
    (1188, 206), (1204, 246), (1216, 330), (1228, 450), (1248, 560), (1272, 660),
    (1284, 760), (1282, 850), (1268, 930), (1248, 996), (1216, 1012), (1194, 976),
    (1198, 900), (1188, 800), (1176, 690), (1174, 580), (1178, 470), (1176, 360),
    (1170, 280), (1180, 230),
  )
  blob(bodyC, fill: rgb("#e6c0b4"), stroke: rgb("#8a5a4a"), sw: 2.6pt, n: 12)
  // 体表纵向浅色带
  curve(((1196, 250), (1206, 500), (1206, 760), (1214, 970)), stroke: (paint: rgb("#f3ddd2"), thickness: 14pt))
  curve(((1254, 320), (1270, 600), (1278, 880)), stroke: (paint: rgb("#d5a698"), thickness: 10pt))
  // 头端小钩/乳突
  for k in range(3) {
    draw.line(P(1176 + k * 14, 224), P(1160 + k * 14, 196), P(1164 + k * 14, 178),
      stroke: (paint: rgb("#6c4a3e"), thickness: 3pt), line-cap: "round")
  }
  // 中央卵列（约 13 个浅绿卵，含深色核），沿中轴略呈 S 形排布
  let eggPos = ((1228, 300), (1242, 355), (1250, 412), (1256, 470), (1262, 528), (1266, 588),
                (1268, 646), (1268, 706), (1262, 764), (1256, 820), (1248, 872), (1242, 922))
  for p in eggPos {
    ell(p.at(0), p.at(1), 22, 19, fill: rgb("#a9b783"), stroke: rgb("#5c6b3d"), sw: 1.2pt)
    ell(p.at(0) - 2, p.at(1), 8, 6, fill: rgb("#43502c"), stroke: none)
    ell(p.at(0) - 7, p.at(1) - 6, 5, 3, fill: rgb("#d9e2bc"), stroke: none)
  }
  // 两侧小细胞/腺体点列
  for i in range(12) {
    let y = 320 + i * 54
    let xl = 1200 + 4 * calc.sin(i * 0.8)
    let xr = 1288 + 3 * calc.sin(i * 0.7)
    circ(xl, y, 6, fill: rgb("#d59e8f"), stroke: rgb("#9a6253"), sw: 0.7pt)
    circ(xr, y + 14, 6, fill: rgb("#d59e8f"), stroke: rgb("#9a6253"), sw: 0.7pt)
  }
  // 侧缘深蓝灰色排泄/神经斑
  for i in range(7) {
    let y = 350 + i * 82
    circ(1188 + 2 * i, y, 6, fill: rgb("#5c6c7a"), stroke: none)
    circ(1282, y + 20, 6, fill: rgb("#5c6c7a"), stroke: none)
  }

  // ------------------------------------------------------------------
  // 面板 d：具吻突的棘头虫样纵形虫体（近右缘）
  // ------------------------------------------------------------------
  let dx = 1558
  // 吻突（深褐色椭圆，带小钩）
  ell(dx, 52, 34, 44, fill: rgb("#8a5a3c"), stroke: rgb("#4d2f1c"), sw: 2pt)
  for i in range(6) {
    let y = 20 + i * 12
    for s in (-1, 1) {
      draw.line(P(dx + s * 18, y), P(dx + s * 32, y + 6), stroke: (paint: rgb("#3e2416"), thickness: 2.4pt), line-cap: "round")
    }
  }
  // 颈部
  draw.line(P(dx, 96), P(dx - 2, 130), stroke: (paint: rgb("#b98f6d"), thickness: 22pt), line-cap: "round")
  // 躯干（长圆柱，微弯，底部圆钝）
  let trunk = (
    (dx - 22, 120), (dx - 32, 230), (dx - 40, 400), (dx - 44, 600), (dx - 46, 800),
    (dx - 44, 980), (dx - 34, 1070), (dx - 10, 1108), (dx + 16, 1100), (dx + 34, 1050),
    (dx + 40, 940), (dx + 42, 760), (dx + 42, 560), (dx + 38, 380), (dx + 30, 240), (dx + 22, 130),
  )
  blob(trunk, fill: rgb("#dccfb4"), stroke: rgb("#6f5c40"), sw: 2.6pt, n: 10)
  // 内侧两条浅绿纵带（侧管）
  curve(((dx - 28, 180), (dx - 40, 520), (dx - 42, 900), (dx - 30, 1050)), stroke: (paint: rgb("#b9c79a"), thickness: 12pt))
  curve(((dx + 26, 180), (dx + 36, 520), (dx + 38, 900), (dx + 28, 1040)), stroke: (paint: rgb("#b9c79a"), thickness: 12pt))
  // 中央管（淡粉）
  curve(((dx - 1, 150), (dx - 2, 520), (dx, 900), (dx - 2, 1060)), stroke: (paint: rgb("#e7b7ae"), thickness: 14pt))
  // 中段体壁环纹
  for i in range(26) {
    let y = 190 + i * 33
    let w = 26 + 18 * calc.sin(calc.pi * calc.min(1.0, (y - 120) / 900))
    draw.line(P(dx - w, y), P(dx + w, y + 2), stroke: (paint: rgb("#a68e68"), thickness: 1pt))
  }
  // 上半部成列的小卵圆体
  for i in range(8) {
    let y = 250 + i * 58
    circ(dx - 16, y, 7, fill: rgb("#8e9a6c"), stroke: none)
    circ(dx + 18, y + 18, 7, fill: rgb("#8e9a6c"), stroke: none)
    circ(dx, y + 36, 5, fill: rgb("#a5766a"), stroke: none)
  }
  // 后端深色小孔
  circ(dx - 1, 1086, 7, fill: rgb("#6f5c40"), stroke: none)

  // ------------------------------------------------------------------
  // 面板字母
  // ------------------------------------------------------------------
  T(16, 22, [a], size: 15pt, anchor: "west")
  T(608, 22, [b], size: 15pt, anchor: "west")
  T(1082, 22, [c], size: 15pt, anchor: "west")
  T(1456, 22, [d], size: 15pt, anchor: "west")
})
