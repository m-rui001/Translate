// =====================================================================
// 图 1.3 —— 大肠杆菌、HIV 与几种巨型病毒的透射电镜照片（矢量示意重绘）
// 原图：figures/fig_1.3.png（1201×296）
// 说明：原图为 TEM 伪彩照片，本图以蓝灰色调 + 确定性点画纹理作示意近似；
//       各生物体的相对大小、位置、比例尺与全部标题/标签与原图一致。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1201
#let H = 296
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, poly, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.54pt, lang: "zh", region: "cn")

// 确定性伪随机（避免每次编译纹理不同）
#let rnd(i) = {
  let v = calc.sin(i * 12.9898 + 4.1) * 43758.5453
  v - calc.floor(v)
}

// 蓝灰底照片框
#let panel(x0, y0, x1, y1) = rect(x0, y0, x1, y1, fill: rgb("#b9c6d2"), stroke: st(rgb("#2a3440"), 0.7pt))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 标题 ----------------
  txt(600, 30, [#emph[大肠杆菌] and the #emph[HIV] AIDS Virus], size: 7.81pt, weight: "bold")
  // 第二行末尾内嵌比例尺：( ——500 nm—— )
  txt(560, 68, [Compared to Some #emph[巨型病毒] at Scale (],
    size: 7.81pt, weight: "bold")
  ln((1092, 63), (1172, 63), stroke: st(ink, 1.4pt))
  txt(1132, 82, [500 nm], size: 4.56pt, weight: "bold")
  txt(1188, 68, [)], size: 7.81pt, weight: "bold")

  // ---------------- 1) 大肠杆菌（左，长杆状） ----------------
  // 外层细胞壁：深色细点画（用横向密线模拟外膜）
  for i in range(26) {
    let yy = 146 + i * 3.2
    ln((30 + 8 * calc.abs(calc.sin(i * 0.7)), yy), (425 - 6 * calc.abs(calc.sin(i * 0.9)), yy),
      stroke: st(rgb("#24303a"), 0.8pt))
  }
  // 菌体轮廓（圆头长杆）
  draw.rect(P(40, 146), P(424, 244), radius: 45 * u, fill: none, stroke: st(rgb("#1c2630"), 1.4pt))
  // 内部浅色胞质与深色类核丝
  draw.rect(P(50, 156), P(414, 234), radius: 35 * u, fill: rgb("#aebccb"), stroke: none)
  for j in range(9) {
    let pts = ()
    for t in range(24) {
      let x = 70 + t * 14
      let y = 176 + j * 6 + 10 * calc.sin(t * 0.9 + j * 1.7) + 5 * calc.sin(t * 2.3 + j)
      pts.push((x, y))
    }
    poly(pts, stroke: st(rgb("#2a3644"), 1.1pt))
  }
  // 表面颗粒感
  for i in range(120) {
    let x = 32 + rnd(i) * 398
    let y = 140 + rnd(i + 17) * 104
    circle(x, y, 0.9, fill: rgb("#3a4654"))
  }
  txt(210, 272, [大肠杆菌], size: 5.54pt, weight: "bold", style: "italic")

  // ---------------- 2) HIV（中左，极小圆粒） ----------------
  circle(500, 192, 16, fill: rgb("#8496a8"), stroke: st(rgb("#1b232c"), 2.2pt))
  circle(500, 192, 9, fill: rgb("#3a4654"))
  for i in range(10) {
    let a = i * 36 * 1deg
    ln((500 + 9 * calc.cos(a), 192 + 9 * calc.sin(a)), (500 + 12 * calc.cos(a), 192 + 12 * calc.sin(a)),
      stroke: st(ink, 1pt))
  }
  txt(500, 238, [HIV], size: 5.54pt, weight: "bold", style: "italic")

  // ---------------- 3) 拟菌病毒 Mimivirus（中右，二十面体大颗粒） ----------------
  // 外层纤毛晕圈
  for i in range(44) {
    let a = i * 360 / 44 * 1deg
    let r0 = 36
    let r1 = 43 + 2.5 * calc.sin(i * 2.1)
    ln((675 + r0 * calc.cos(a), 206 + r0 * calc.sin(a)),
       (675 + r1 * calc.cos(a), 206 + r1 * calc.sin(a)), stroke: st(rgb("#42506a"), 1.1pt))
  }
  // 二十面体衣壳：六边形
  let hex = ()
  for i in range(6) {
    let a = (i * 60 + 30) * 1deg
    hex.push((675 + 35 * calc.cos(a), 206 + 35 * calc.sin(a)))
  }
  poly(hex, close: true, fill: rgb("#3c4a72"), stroke: st(rgb("#131a2c"), 1.4pt))
  // 内部浅色核心
  circle(675, 206, 15, fill: rgb("#8b9ab8"), stroke: st(rgb("#1b2338"), 1pt))
  circle(674, 205, 6, fill: rgb("#2b3654"))
  txt(675, 281, [Mimivirus], size: 5.54pt, weight: "bold", style: "italic")

  // ---------------- 4) Megaklothvirus horridgei（右，长管状巨型病毒） ----------------
  // 长管状衣壳（略弯，右端钝圆）
  let body = ((560, 150), (620, 142), (720, 138), (840, 140), (940, 148),
              (1000, 156), (1015, 172), (1000, 188), (940, 196), (840, 200),
              (720, 198), (620, 190), (560, 178))
  poly(body, close: true, fill: rgb("#3e4d66"), stroke: st(rgb("#121a26"), 1.6pt))
  // 内部纵向细丝与颗粒
  for j in range(6) {
    let q = ()
    for t in range(26) {
      let x = 565 + t * 17
      let y = 158 + j * 5 + 4 * calc.sin(t * 0.6 + j * 1.3)
      q.push((x, y))
    }
    poly(q, stroke: st(rgb("#8d9db4"), 1pt))
  }
  for i in range(140) {
    let x = 552 + rnd(i + 50) * 458
    let y = 146 + rnd(i + 91) * 50
    if y > 148 and y < 193 {
      circle(x, y, 1.1, fill: rgb("#c3cedc"))
    }
  }
  // 端部突出的小头
  circle(1018, 172, 7, fill: rgb("#2c3a52"), stroke: st(rgb("#121a26"), 1pt))
  txt(960, 280, [Megaklothvirus horridgei], size: 5.54pt, weight: "bold", style: "italic")
})
