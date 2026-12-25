// =====================================================================
// 图 1.15 —— 卷柏植物细胞的透射电镜照片（非活性 vs 活性核糖体）
// 原图：figures/fig_1.15.jpeg（842×510）
// 左：干燥细胞，游离的小核糖体亚基（散在小黑点）；
// 右：水合细胞，核糖体组装到多聚核糖体上（成簇深色颗粒）。
// 说明：两张电镜照片以灰阶纹理 + 确定性点画示意近似，箭头/比例尺/标题保留。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 842
#let H = 510
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 4.69pt, lang: "zh", region: "cn")

#let rnd(i) = {
  let v = calc.sin(i * 12.9898 + 4.1) * 43758.5453
  v - calc.floor(v)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 标题两行
  txt(420, 34, [非活性之间的区别], size: 7.81pt, weight: "bold")
  txt(420, 72, [和活性核糖体……], size: 7.81pt, weight: "bold")

  // ================= 左：非活性（游离亚基） =================
  rect(10, 96, 402, 500, fill: rgb("#a9a9a9"), stroke: st(rgb("#444444"), 0.8pt))
  // 背景纹理（浅灰斑驳）
  for i in range(350) {
    circle(14 + rnd(i + 1) * 384, 100 + rnd(i + 201) * 396,
      2 + rnd(i + 5) * 4, fill: rgb("#b9b9b9"))
  }
  // 左下叶绿体基粒（层叠膜）
  for j in range(9) {
    draw.rect(P(16, 330 + j * 13), P(120 - j * 3, 344 + j * 13),
      radius: 6 * u, fill: rgb("#3a3a3a"), stroke: st(rgb("#222222"), 0.8pt))
  }
  // 右上深色团块（细胞器/致密区）
  draw.rect(P(290, 108), P(396, 210), radius: 30 * u, fill: rgb("#4a4a4a"), stroke: st(rgb("#2a2a2a"), 1pt))
  // 游离小核糖体亚基（散在小黑点）
  for i in range(160) {
    let x = 30 + rnd(i + 300) * 350
    let y = 120 + rnd(i + 400) * 350
    // 避开叶绿体与深色团块
    if not (x < 125 and y > 320) and not (x > 285 and y < 215) {
      circle(x, y, 1.5 + rnd(i + 9) * 1.2, fill: rgb("#1b1b1b"))
    }
  }
  // 两支白色箭头指向游离颗粒
  arr((300, 246), (188, 300), col: white, t: 2pt, scale: 0.5)
  arr((320, 360), (212, 414), col: white, t: 2pt, scale: 0.5)
  // 比例尺 0.5 µm
  ln((22, 476), (98, 476), stroke: st(white, 2.6pt))
  txt(60, 462, [0.5 µm], size: 4.43pt, weight: "bold", fill: white)

  // ================= 右：活性（多聚核糖体簇） =================
  rect(430, 96, 836, 500, fill: rgb("#9f9f9f"), stroke: st(rgb("#444444"), 0.8pt))
  for i in range(350) {
    circle(434 + rnd(i + 500) * 398, 100 + rnd(i + 600) * 396,
      2 + rnd(i + 11) * 4, fill: rgb("#b2b2b2"))
  }
  // 左上叶绿体/质体膜与基粒
  for j in range(6) {
    draw.rect(P(440, 112 + j * 14), P(590 - j * 5, 126 + j * 14),
      radius: 6 * u, fill: rgb("#3c3c3c"), stroke: st(rgb("#222222"), 0.8pt))
  }
  // 中部/右部成簇的深色核糖体（多聚核糖体）
  for j in range(7) {
    let q = ()
    for t in range(18) {
      let x = 470 + t * 19 + 8 * calc.sin(j * 1.3 + t * 0.6)
      let y = 250 + j * 26 + 12 * calc.sin(t * 0.5 + j)
      circle(x, y, 2.2 + rnd(j * 30 + t) * 1.5, fill: rgb("#161616"))
      q.push((x, y))
    }
    poly(q, stroke: st(rgb("#2e2e2e"), 0.7pt))
  }
  // 散在细颗粒
  for i in range(60) {
    let x = 445 + rnd(i + 700) * 375
    let y = 160 + rnd(i + 800) * 320
    circle(x, y, 1.4, fill: rgb("#222222"))
  }
  // 右下角致密核糖体簇（多聚核糖体聚集区，深色团块）
  let cluster = ((600, 330), (660, 305), (730, 320), (790, 360), (800, 430),
                 (760, 480), (690, 490), (630, 460), (600, 405))
  poly(cluster, close: true, fill: rgb("#3a3a3a"), stroke: st(rgb("#222222"), 1pt))
  for i in range(150) {
    let a = rnd(i) * 360 * 1deg
    let rr = calc.sqrt(rnd(i + 17)) * 88
    let x = 698 + rr * calc.cos(a) * 1.05
    let y = 398 + rr * calc.sin(a) * 0.92
    circle(x, y, 3.6 + rnd(i + 5) * 2.6, fill: rgb("#101010"))
  }
  // 三支白色箭头指向核糖体簇
  arr((600, 320), (690, 348), col: white, t: 2pt, scale: 0.5)
  arr((640, 396), (730, 420), col: white, t: 2pt, scale: 0.5)
  arr((620, 270), (706, 286), col: white, t: 2pt, scale: 0.5)
})
