// =====================================================================
// 图 1.5 —— Z 环微丝（Z Ring Filaments）
// 原图：figures/fig_1.5.jpeg（1108×463）
// 左：荧光显微照片（蓝底绿色 FtsZ 环，示意近似）；
// 中：细胞分裂处两个相邻细胞与横跨分裂面的虚线紫色 Z 环；
// 右：横截面示意，紫色微丝沿细胞膜内侧围成一圈。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1108
#let H = 463
#let k = kit(W, H, wcm: 12.5)
#let (P, rect, circle, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 12.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.19pt, lang: "zh", region: "cn")

#let rnd(i) = {
  let v = calc.sin(i * 12.9898 + 4.1) * 43758.5453
  v - calc.floor(v)
}
#let zpurple = rgb("#6a2fa0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 标题 ----------------
  txt(580, 32, [Z环丝状物], size: 6.98pt, weight: "bold", fill: zpurple)
  // 绿色引线：标题指向左侧荧光照片
  ln((338, 148), (580, 60), stroke: st(rgb("#2aa02a"), 2.2pt))
  // 黑色引线：分支指向中央细胞与右侧横截面
  ln((580, 60), (580, 186), stroke: st(ink, 2pt))
  ln((580, 60), (868, 206), stroke: st(ink, 2pt))

  // ---------------- 左：荧光显微照片（示意） ----------------
  rect(0, 158, 250, 455, fill: rgb("#0b1e5a"), stroke: st(rgb("#050a24"), 1pt))
  // 深蓝背景里弥散的菌体与绿色环
  for i in range(16) {
    let cx = 20 + rnd(i + 3) * 215
    let cy = 180 + rnd(i + 9) * 260
    circle(cx, cy, 16 + rnd(i + 20) * 18, fill: rgb("#15328c"))
  }
  // 一条横卧的细胞，其中部有绿色 Z 环信号
  circle(108, 302, 58, fill: rgb("#1b44b0"))
  circle(160, 320, 62, fill: rgb("#1b44b0"))
  // 绿色环带（多条短弧拼成模糊环）
  for i in range(40) {
    let a = i * 9 * 1deg
    let cx = 118 + 6 * calc.sin(i * 0.7)
    let cy = 304 + 4 * calc.cos(i * 0.9)
    let r = 34 + 8 * calc.sin(i * 0.5)
    circle(cx + r * calc.cos(a), cy + r * calc.sin(a), 7.5, fill: rgb("#3fd05a"))
  }
  // 光晕
  for i in range(14) {
    let a = i * 24 * 1deg
    circle(118 + 40 * calc.cos(a), 304 + 40 * calc.sin(a), 6, fill: rgb("#a8f0b6"))
  }
  // 白色指示箭头（照片内）
  arr((252, 182), (118, 266), col: white, t: 3pt, scale: 0.7)

  // ---------------- 中：正在分裂的细胞 ----------------
  draw.rect(P(315, 198), P(540, 410), radius: 26 * u, fill: rgb("#d6d6d6"), stroke: st(rgb("#4a4a4a"), 2pt))
  draw.rect(P(528, 202), P(765, 410), radius: 26 * u, fill: rgb("#d6d6d6"), stroke: st(rgb("#4a4a4a"), 2pt))
  // 紫色虚线环：横跨分裂面（虚线椭圆）
  let ring = ()
  for i in range(49) {
    let a = i * 360 / 48 * 1deg
    ring.push((540 + 25 * calc.cos(a), 305 + 77 * calc.sin(a)))
  }
  let ringp = ()
  for p in ring { ringp.push(P(p.at(0), p.at(1))) }
  draw.line(..ringp, stroke: st(zpurple, 2pt, dash: (4pt, 3pt)), close: true)
  // 环的引线
  ln((580, 186), (548, 228), stroke: st(ink, 1.6pt))

  // ---------------- 右：横截面 ----------------
  circle(992, 290, 100, fill: rgb("#d0d0d0"), stroke: st(rgb("#555555"), 2pt))
  circle(992, 290, 88, fill: rgb("#f2f2f2"), stroke: st(rgb("#555555"), 2pt))
  // 沿内壁排列的紫色 Z 环微丝（断续波浪段）
  for i in range(24) {
    let a0 = i * 15 * 1deg
    let a1 = (i * 15 + 11) * 1deg
    let pts = ()
    for t in range(7) {
      let a = a0 + (a1 - a0) * t / 6
      let r = 75 + 3.5 * calc.sin(t * 1.9 + i)
      pts.push((992 + r * calc.cos(a), 290 + r * calc.sin(a)))
    }
    let mp = ()
    for p in pts { mp.push(P(p.at(0), p.at(1))) }
    poly(mp, stroke: st(zpurple, 3.2pt))
  }
  // 少数向内侧伸出的微丝
  for (a, l) in ((70, 16), (100, 13), (250, 15), (280, 12)) {
    let aa = a * 1deg
    ln((992 + 73 * calc.cos(aa), 290 + 73 * calc.sin(aa)),
       (992 + (73 - l) * calc.cos(aa), 290 + (73 - l) * calc.sin(aa)), stroke: st(zpurple, 3pt))
  }
})
