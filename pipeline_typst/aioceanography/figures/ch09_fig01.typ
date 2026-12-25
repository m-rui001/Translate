// =====================================================================
// 图 ch09_fig01 —— 南极及南大洋观测数据数量空间分布（极射投影）
// 原图 925×902：圆形极区地图、经纬网、南极大陆（灰）、数据量填色（白→紫 0~1000），
// 底部色标 观测数据编号 与 Data Min/Max 注释
// 注：空间分布以规则格点按示意函数近似重绘，海岸线简化
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 925
#let H = 902
#let wcm = 13.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

// 紫色色阶：t ∈ [0,1]（白→深紫）
#let pcol(t) = {
  let tt = calc.max(0.0, calc.min(1.0, t))
  rgb((100 - 40 * tt) * 1%, (100 - 78 * tt) * 1%, (100 - 20 * tt) * 1%)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 极区圆
  let cx = 462
  let cy = 360
  let R = 355
  circ(cx, cy, R, fill: rgb("#f4f4f8"), stroke: 1.2pt)
  // 用裁剪近似画格点填色：在圆内按扇形/环带分辨率画数据块
  let nang = 72
  let nrad = 18
  for ri in range(nrad) {
    for ai in range(nang) {
      let r0 = R * ri / nrad
      let r1 = R * (ri + 1) / nrad
      let a0 = ai * 360deg / nang
      let a1 = (ai + 1) * 360deg / nang
      // 伪随机图案：科考航线呈放射/环状条带（用确定性函数）
      let n = calc.rem(ri * 37 + ai * 53 + calc.rem(ai * ri, 17) * 11, 29)
      let v = 0.0
      // 环状航线（南纬约 60~67 度附近）高值带
      if ri >= 7 and ri <= 12 {
        if calc.rem(ai, 3) == 0 { v = 0.45 + 0.08 * calc.rem(ai + ri, 5) }
      }
      // 放射状高值条带
      if calc.rem(ai, 9) == 0 or calc.rem(ai, 13) == 4 {
        if ri >= 5 { v = 0.7 + 0.3 * calc.rem(ri, 3) / 3 }
      }
      if n > 23 { v = 0.85 + 0.1 * calc.rem(n, 3) / 3 }
      if n < 5 and ri < 13 { v = 0.12 * n + 0.3 }
      if v > 0.02 {
        let pts = ()
        for da in range(4) {
          let ang = a0 + da * (a1 - a0) / 3
          pts.push((cx + r0 * calc.cos(ang), cy + r0 * calc.sin(ang)))
        }
        for da in range(4) {
          let ang = a1 - da * (a1 - a0) / 3
          pts.push((cx + r1 * calc.cos(ang), cy + r1 * calc.sin(ang)))
        }
        poly(pts, fill: pcol(v), stroke: none)
      }
    }
  }

  // 南极大陆（灰色不规则多边形，含南极半岛）
  let cont = (
    (392, 300), (420, 270), (462, 258), (508, 262), (536, 280), (546, 316),
    (566, 340), (562, 372), (580, 400), (558, 430), (542, 436), (520, 460),
    (490, 470), (466, 490), (438, 486), (418, 462), (402, 446), (386, 428),
    (352, 420), (330, 404), (346, 384), (368, 376), (360, 352), (356, 332),
    (374, 316),
  )
  poly(cont, fill: rgb("#b8b8b8"), stroke: rgb("#555555"))
  // 南极半岛（向西北伸出的细长条）
  poly(((386, 428), (370, 392), (330, 356), (286, 322), (262, 310), (274, 332), (308, 364), (350, 402), (372, 446)), fill: rgb("#b8b8b8"), stroke: rgb("#555555"))

  // 经纬网：同心圆（纬度）+ 放射线（经度）
  for i in range(1, 5) {
    circ(cx, cy, R * i / 5, fill: none, stroke: (paint: rgb("#777777"), thickness: 0.6pt))
  }
  for i in range(12) {
    let ang = i * 30deg
    ln(((cx, cy), (cx + R * calc.cos(ang), cy + R * calc.sin(ang))), stroke: (paint: rgb("#777777"), thickness: 0.6pt))
  }
  // 中心极点黑点
  circ(cx, cy, 4, fill: black, stroke: none)
  // 外圈边框加粗
  circ(cx, cy, R, fill: none, stroke: (paint: black, thickness: 1.4pt))

  // 底部色标
  let cbx0 = 78
  let cbx1 = 870
  let cby0 = 776
  let cby1 = 812
  // 左右三角延伸
  poly(((cbx0 - 46, cby0), (cbx0 + 6, (cby0 + cby1) / 2), (cbx0 - 46, cby1)), fill: white, stroke: 0.8pt)
  poly(((cbx1 + 46, cby0), (cbx1 - 6, (cby0 + cby1) / 2), (cbx1 + 46, cby1)), fill: pcol(1), stroke: 0.8pt)
  for i in range(50) {
    let t = i / 49
    rect(cbx0 + t * (cbx1 - cbx0), cby0, cbx0 + (i + 1) / 50 * (cbx1 - cbx0) + 1, cby1, fill: pcol(t), stroke: none)
  }
  rect(cbx0, cby0, cbx1, cby1, fill: none, stroke: 0.8pt)
  txt(cbx0, 752, [观测数据编号], size: 13pt)
  for v in (0, 200, 400, 600, 800, 1000) {
    let x = cbx0 + v / 1000 * (cbx1 - cbx0)
    ln(((x, cby1), (x, cby1 + 6)), stroke: 0.7pt)
    txt(x, cby1 + 22, if v == 0 { "0.0" } else if v == 1000 { "1000.0" } else { str(v) + ".0" }, size: 11pt)
  }
  txt((cbx0 + cbx1) / 2, 872, [数据最小值 = 1.0，最大值 = 315693.0], size: 9pt)
})
