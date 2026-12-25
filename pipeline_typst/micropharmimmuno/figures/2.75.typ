// =====================================================================
// 图 2.75 —— 噬菌体的溶原性周期与裂解周期切换
// 原图：2.75.jpg（936×516）
// 布局：上排 4 个阶段（感染 → 整合 → 细胞分裂传递 → 胁迫下切出）；
//       下排（自右向左）3 个阶段（DNA 复制与蛋白合成 → 组装 → 裂解释放）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 936
#let H = 516
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.2pt, lang: "zh")

#let cellf = rgb("#d4eaf0")
#let cellb = rgb("#a88ab0")
#let dna = rgb("#d0286a")
#let teal = rgb("#2a8a90")
#let gray = rgb("#7a7a7a")
#let phagec = rgb("#d8d2e8")

// 细菌细胞
#let bact(cx, cy, rx: 68, ry: 44) = {
  let pts = range(40).map(i => {
    let t = i / 40 * 2 * calc.pi
    (cx + rx * calc.cos(t), cy + ry * calc.sin(t))
  })
  curve(pts, fill: cellf, stroke: st(cellb, 2.2pt), close: true)
}
// 宿主染色体（品红波浪环）
#let chrom(cx, cy, w: 96, h: 36, phase: 0.0) = {
  let pts = range(44).map(i => {
    let t = i / 43
    let x = cx - w / 2 + t * w
    let y = cy + h * 0.42 * calc.sin(t * 3.6 * calc.pi + phase) + 6 * calc.sin(t * 1.6 * calc.pi)
    (x, y)
  })
  curve(pts, stroke: st(dna, 3.4pt))
}
// 噬菌体颗粒（小）
#let phage(x, y, s: 1.0, ang: 0deg) = {
  let a = ang / 1rad
  let rp(px, py) = (x + px * calc.cos(a) - py * calc.sin(a), y + px * calc.sin(a) + py * calc.cos(a))
  // 头部六边形
  let hd = range(6).map(i => rp(10 * s * calc.cos(i * 60deg + 30deg), -16 * s + 10 * s * calc.sin(i * 60deg + 30deg)))
  curve(hd, fill: phagec, stroke: st(rgb("#6a6a8a"), 1.6pt), close: true)
  // 尾管
  draw.line(P(rp(0, -6 * s).at(0), rp(0, -6 * s).at(1)), P(rp(0, 8 * s).at(0), rp(0, 8 * s).at(1)),
            stroke: st(rgb("#7a8aa8"), 2.6pt))
  // 尾丝
  for dx in (-8, -4, 4, 8) {
    let p1 = rp(0, 8 * s)
    let p2 = rp(dx * s, 16 * s)
    draw.line(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), stroke: st(rgb("#5a6a88"), 1.4pt))
  }
}
#let garr(a, b, w: 5pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(gray, w),
    mark: (end: "triangle", fill: gray, scale: 1.9))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上排 =================
  // 1. 感染
  bact(85, 70, rx: 70, ry: 46)
  chrom(90, 78, w: 94, h: 32)
  phage(32, 20, s: 0.95)
  draw.line(P(30, 38), P(38, 58), stroke: st(teal, 3pt))
  txt(0, 148, [噬菌体感染], size: 8.4pt, anchor: "west")
  txt(0, 166, [一个细胞。], size: 8.4pt, anchor: "west")
  garr((160, 70), (206, 70))

  // 2. 整合为前噬菌体
  bact(296, 62, rx: 70, ry: 46)
  chrom(300, 68, w: 94, h: 34)
  // 整合的噬菌体 DNA（青绿色小段，嵌在染色体中）
  curve(((262, 74), (280, 56), (300, 64), (322, 58)), stroke: st(teal, 3.4pt))
  txt(205, 148, [噬菌体 DNA], size: 8.4pt, anchor: "west")
  txt(205, 166, [整合], size: 8.4pt, anchor: "west")
  txt(205, 184, [进入宿主基因组。], size: 8.4pt, anchor: "west")
  garr((392, 62), (438, 62))

  // 3. 细胞分裂，前噬菌体传给子代
  bact(482, 40, rx: 52, ry: 32)
  chrom(480, 44, w: 62, h: 20)
  curve(((458, 46), (470, 36), (484, 42), (498, 38)), stroke: st(teal, 2.8pt))
  bact(482, 104, rx: 52, ry: 32)
  chrom(480, 108, w: 62, h: 20)
  curve(((458, 110), (470, 100), (484, 106), (498, 102)), stroke: st(teal, 2.8pt))
  txt(438, 148, [细胞分裂，], size: 8.4pt, anchor: "west")
  txt(438, 166, [和前噬菌体 DNA], size: 8.4pt, anchor: "west")
  txt(438, 184, [传递给], size: 8.4pt, anchor: "west")
  txt(438, 202, [子细胞。], size: 8.4pt, anchor: "west")
  garr((592, 62), (640, 62))

  // 4. 胁迫切出，进入裂解周期
  bact(760, 62, rx: 72, ry: 46)
  chrom(766, 68, w: 94, h: 34)
  // 切出的噬菌体 DNA（青绿色环，游离于胞质）
  draw.circle(P(724, 44), radius: 6 * k.u, stroke: st(teal, 2.4pt), fill: none)
  txt(650, 148, [在应激条件下，], size: 8.2pt, anchor: "west")
  txt(650, 166, [前噬菌体 DNA 被切离], size: 8.2pt, anchor: "west")
  txt(650, 184, [来自细菌染色体], size: 8.2pt, anchor: "west")
  txt(650, 202, [并进入裂解周期。], size: 8.2pt, anchor: "west")
  // 向下箭头
  garr((760, 216), (760, 256))

  // ================= 下排（自右向左）=================
  // 7. phage DNA 复制、蛋白合成
  bact(760, 320, rx: 72, ry: 44)
  // 胞内：大量短青绿色 DNA 片段 + 小噬菌体部件
  for i in range(16) {
    let x = 706 + calc.rem(i * 17, 108)
    let y = 296 + calc.rem(i * 13, 50)
    curve(((x, y), (x + 8, y + 5), (x + 20, y - 1)), stroke: st(teal, 2.8pt))
  }
  for i in range(10) {
    let a = i * 1.9
    let x = 760 + 40 * calc.cos(a) + 8 * calc.sin(i * 2.3)
    let y = 320 + 22 * calc.sin(a) + 6 * calc.cos(i * 1.7)
    circle(x, y, 5, fill: phagec, stroke: st(rgb("#6a6a8a"), 1.4pt))
  }
  txt(744, 382, [噬菌体 DNA 复制并], size: 8.4pt, anchor: "west")
  txt(744, 400, [噬菌体蛋白被合成。], size: 8.4pt, anchor: "west")
  garr((680, 320), (630, 320))

  // 6. 组装
  bact(470, 320, rx: 82, ry: 44)
  // 胞内：许多完整噬菌体颗粒
  for i in range(18) {
    let x = 408 + calc.rem(i * 31, 130)
    let y = 292 + calc.rem(i * 19, 52)
    phage(x, y, s: 0.55, ang: -25deg + 50deg * calc.rem(i * 0.37, 1.0))
  }
  txt(428, 382, [新噬菌体颗粒], size: 8.4pt, anchor: "west")
  txt(428, 400, [被组装。], size: 8.4pt, anchor: "west")
  garr((380, 320), (338, 320))

  // 5. 细胞裂解，释放新噬菌体
  // 破裂的细胞（轮廓带缺口）
  let lysed = ((214, 292), (256, 270), (312, 272), (354, 290), (368, 320), (350, 348), (310, 362),
               (262, 360), (224, 344), (208, 320))
  curve(lysed, fill: cellf, stroke: st(cellb, 2.2pt), close: true)
  // 释放出来的噬菌体
  for (x, y, a) in ((214, 258, -20), (250, 246, 10), (300, 244, -10), (342, 256, 25), (372, 276, 40),
                    (196, 288, -40), (384, 304, 70), (380, 340, 100), (352, 368, 30), (304, 380, 0),
                    (252, 380, -20), (212, 368, -45)) {
    phage(x, y, s: 0.72, ang: a * 1deg)
  }
  txt(196, 392, [细胞裂解，释放], size: 8.4pt, anchor: "west")
  txt(196, 410, [新形成的噬菌体。], size: 8.4pt, anchor: "west")
})
