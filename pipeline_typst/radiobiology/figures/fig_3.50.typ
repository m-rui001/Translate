// =====================================================================
// 图 3.50 —— 外泌体（exosome）的生物发生与细胞间转运
// 原图：pipeline_typst/radiobiology/figures/fig_3.50.png（1248×581 px）
// 左侧细胞：膜受体 → 早期内体 (1) → 晚期内体/多泡体 (2，含 ILV) →
// 胞吐 (3) 释放外泌体 → 右侧受体细胞摄取；胞内标注 DNA/RNA/蛋白与细胞器。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1248
#set page(width: W * 1cm, height: 581 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)

#let c-mem = rgb(55, 125, 185)
#let c-red = rgb(200, 55, 55)

// 细胞膜（蓝色粗椭圆）
#let cell(cx, cy, rx, ry) = {
  draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: rgb(248, 252, 255), stroke: 5pt + c-mem)
}
// 线粒体（灰椭圆 + 内部嵴折线）
#let mito(cx, cy, rx: 45, ry: 22) = {
  draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: rgb(238, 238, 238), stroke: rgb(170, 170, 170) + 1pt)
  let cr = ()
  for i in range(11) {
    let t = i / 10
    cr.push(P(cx - rx * 0.8 + t * rx * 1.6, cy + 10 * calc.sin(t * 5 * calc.pi)))
  }
  draw.line(..cr, stroke: 1pt + rgb(160, 160, 160))
}
// 细胞核（紫色椭圆 + 内部染色质网络 + 核仁）
#let nucleus(cx, cy, rx: 62, ry: 40) = {
  draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: rgb(242, 236, 248), stroke: rgb(115, 60, 140) + 2pt)
  for i in range(7) {
    let pts = ()
    for k in range(9) {
      let t = k / 8
      pts.push(P(cx - rx * 0.65 + t * rx * 1.3 + 8 * calc.sin(t * 5 * calc.pi + i * 1.1),
        cy - ry * 0.6 + i * 6.5 + 7 * calc.cos(t * 4 * calc.pi + i)))
    }
    draw.line(..pts, stroke: 1.2pt + rgb(120, 70, 150))
  }
  draw.circle(P(cx - 18, cy - 4), radius: 13 * u, fill: rgb(115, 60, 140), stroke: none)
}
// 内质网（蓝色弯曲囊 + 小点）
#let er(cx, cy, w: 150, n: 4) = {
  for i in range(n) {
    let pts = ()
    for k in range(9) {
      let t = k / 8
      pts.push(P(cx - w / 2 + t * w, cy - 22 + i * 12 + 6 * calc.sin(t * 4 * calc.pi + i * 0.8)))
    }
    draw.line(..pts, stroke: 1.6pt + rgb(120, 160, 200))
  }
  for i in range(16) {
    draw.circle(P(cx - w / 2 + calc.rem(i * 31, w), cy - 18 + calc.rem(i * 17, 34)), radius: 2.2 * u, fill: rgb(120, 160, 200), stroke: none)
  }
}
// 膜受体（红色小柱）
#let receptor(x, y, ang: 0deg) = {
  draw.rect(P(x - 4, y - 12), P(x + 4, y + 12), fill: c-red, stroke: none, radius: 2pt)
}
// 外泌体（蓝圈 + 红色小柱/点）
#let exosome(cx, cy, r: 14, detail: true) = {
  draw.circle(P(cx, cy), radius: r * u, fill: rgb(215, 232, 245), stroke: c-mem + 1.5pt)
  if detail {
    draw.rect(P(cx - 3, cy - 5), P(cx + 3, cy + 5), fill: c-red, stroke: none)
    draw.circle(P(cx + 5, cy - 3), radius: 2.2 * u, fill: rgb(150, 90, 60), stroke: none)
  }
}
// 黑色弧形箭头
#let curved-arrow(pts, w: 2.2pt) = {
  let ps = ()
  for p in pts { ps.push(P(p.at(0), p.at(1))) }
  draw.line(..ps, stroke: w + black)
  let n = pts.len()
  let p1 = pts.at(n - 2)
  let p2 = pts.at(n - 1)
  let ang = calc.atan2(p2.at(1) - p1.at(1), p2.at(0) - p1.at(0))
  for da in (150deg, -150deg) {
    let a = ang + da
    draw.line(P(p2.at(0), p2.at(1)), P(p2.at(0) + 12 * calc.cos(a), p2.at(1) + 12 * calc.sin(a)), stroke: w + black)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1248, 581), fill: white, stroke: none)

  // ================= 左侧供体细胞 =================
  cell(280, 300, 268, 262)
  // 膜内陷与“Receptors”
  draw.content(P(62, 150), text(size: 11pt)[受体], anchor: "center")
  // 内陷的膜泡（左缘）
  draw.circle(P(128, 218), radius: 26 * u, fill: rgb(248, 252, 255), stroke: 4pt + c-mem)
  draw.line(P(118, 192), P(118, 160), stroke: 1pt + black)
  draw.line(P(140, 205), P(168, 175), stroke: 1pt + black)
  for (x, y) in ((118, 196), (110, 192), (100, 208), (70, 240), (45, 310), (100, 440), (200, 560), (500, 572)) {
    receptor(x, y)
  }

  // 早期内体 (1)
  draw.circle(P(228, 302), radius: 46 * u, fill: rgb(245, 250, 255), stroke: 4pt + c-mem)
  receptor(212, 268)
  receptor(212, 336)
  curved-arrow(((118, 250), (140, 285), (180, 300)))
  draw.content(P(150, 275), text(size: 11pt)[1], anchor: "center")
  draw.content(P(190, 360), text(size: 10.5pt)[早期], anchor: "center")
  draw.content(P(190, 380), text(size: 10.5pt)[内体], anchor: "center")

  // 晚期内体 / MVB (2)
  draw.circle(P(475, 258), radius: 64 * u, fill: rgb(245, 250, 255), stroke: 4pt + c-mem)
  // 内部 ILVs（小囊泡）
  for (dx, dy, r) in ((-22, -8, 15), (20, 6, 16), (0, 28, 13), (22, -24, 12), (-16, 32, 11)) {
    exosome(475 + dx, 258 + dy, r: r)
  }
  curved-arrow(((280, 315), (330, 290), (400, 272)))
  draw.content(P(345, 250), text(size: 11pt)[2], anchor: "center")
  draw.content(P(392, 222), text(size: 10.5pt)[晚期], anchor: "center")
  draw.content(P(392, 240), text(size: 10.5pt)[内体/], anchor: "center")
  draw.content(P(392, 266), text(size: 10.5pt)[MVB], anchor: "center")
  // ILVs 引线
  draw.content(P(562, 196), text(size: 11pt)[ILVs], anchor: "center")
  draw.line(P(545, 210), P(510, 235), stroke: 1pt + black)
  draw.line(P(510, 235), P(520, 230), stroke: 1pt + black)
  draw.line(P(510, 235), P(514, 224), stroke: 1pt + black)

  // 胞吐 (3)
  draw.circle(P(520, 92), radius: 34 * u, fill: rgb(248, 252, 255), stroke: 4pt + c-mem)
  curved-arrow(((500, 200), (512, 160), (520, 130)))
  draw.content(P(530, 160), text(size: 11pt)[3], anchor: "center")
  draw.content(P(420, 128), text(size: 10.5pt)[胞吐], anchor: "center")

  // 释放的外泌体
  draw.content(P(505, 32), text(size: 11pt)[外泌体], anchor: "center")
  exosome(510, 55, r: 15)
  for (x, y, r) in ((560, 65, 14), (600, 85, 14), (650, 105, 14), (700, 105, 13), (745, 90, 14)) {
    exosome(x, y, r: r)
  }
  curved-arrow(((620, 150), (680, 140), (760, 128)))
  draw.content(P(795, 130), text(size: 11pt)[受体], anchor: "center")
  draw.content(P(795, 152), text(size: 11pt)[细胞], anchor: "center")

  // 内容物（RNA、DNA 和蛋白质）与图标
  draw.circle(P(555, 365), radius: 16 * u, fill: rgb(235, 235, 235), stroke: rgb(160, 160, 160) + 1pt)
  // 图标：DNA 双螺旋、RNA 波浪线、蛋白小圆点
  for ph in (0deg, 180deg) {
    let pts = ()
    for i in range(17) {
      let t = i / 16
      pts.push(P(590 + t * 55, 350 + 7 * calc.sin(t * 4 * calc.pi * 1deg + ph)))
    }
    draw.line(..pts, stroke: 1.4pt + rgb(60, 130, 190))
  }
  let rna = ()
  for i in range(17) {
    let t = i / 16
    rna.push(P(590 + t * 55, 378 + 7 * calc.sin(t * 4 * calc.pi * 1deg)))
  }
  draw.line(..rna, stroke: 1.4pt + rgb(200, 80, 80))
  for (x, y) in ((590, 398), (605, 402), (620, 398)) {
    draw.circle(P(x, y), radius: 5 * u, fill: rgb(160, 100, 60), stroke: none)
  }
  draw.content(P(612, 425), text(size: 10pt)[RNA、DNA 与], anchor: "center")
  draw.content(P(612, 442), text(size: 10pt)[蛋白质], anchor: "center")
  // 箭头：内容物 → MVB
  draw.line(P(545, 350), P(525, 310), stroke: 1.5pt + black)
  draw.line(P(525, 310), P(531, 322), stroke: 1.5pt + black)
  draw.line(P(525, 310), P(536, 318), stroke: 1.5pt + black)

  // 胞内细胞器：线粒体、内质网、细胞核、溶酶体
  mito(150, 205)
  mito(150, 510)
  mito(530, 525, rx: 36, ry: 18)
  er(370, 462, w: 150, n: 5)
  nucleus(375, 478)
  draw.circle(P(548, 345), radius: 16 * u, fill: rgb(238, 238, 238), stroke: rgb(170, 170, 170) + 1pt)
  for i in range(8) {
    draw.circle(P(540 + calc.rem(i * 7, 18), 340 + calc.rem(i * 5, 14)), radius: 2 * u, fill: rgb(120, 120, 120), stroke: none)
  }

  // ================= 右侧受体细胞 =================
  cell(1000, 290, 190, 262)
  // 受体细胞摄取的外泌体
  exosome(790, 165, r: 15)
  exosome(830, 200, r: 14)
  exosome(880, 240, r: 15)
  exosome(920, 200, r: 14)
  exosome(975, 290, r: 14)
  // 细胞膜受体
  for (x, y) in ((830, 250), (880, 520), (1000, 32)) {
    receptor(x, y)
  }
  // 胞内细胞器
  mito(1000, 105, rx: 50, ry: 24)
  mito(1000, 500, rx: 45, ry: 22)
  er(1010, 385, w: 160, n: 5)
  nucleus(1010, 398)
  // 溶酶体/多泡体
  draw.circle(P(1080, 380), radius: 22 * u, fill: rgb(238, 238, 238), stroke: rgb(170, 170, 170) + 1pt)
  for i in range(8) {
    draw.circle(P(1072 + calc.rem(i * 7, 18), 374 + calc.rem(i * 5, 14)), radius: 2 * u, fill: rgb(120, 120, 120), stroke: none)
  }
})
