// =====================================================================
// 图 8.8 —— 小头畸形(microcephaly)：(a) 脊髓灰质炎病毒颗粒透射电镜
//   显微照片示意；(b) 小头畸形婴儿与正常婴儿头围对比（虚线示正常头围）
// 原图：8.8.jpg（800×352）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 800
#let H = 352
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt, lang: "zh")

// ================= (a) 电镜照片配色 =================
#let mbg = rgb("#bca6cc")
#let mem1 = rgb("#dcccea")
#let mem2 = rgb("#a888c0")
#let memd = rgb("#6e4a8c")
#let virc = rgb("#d85a38")
#let vird = rgb("#8a2e1a")
#let virl = rgb("#f49878")

// 病毒颗粒（二十面体样，橙红色带亮斑）
#let virion(cx, cy, r: 11) = {
  circle(cx, cy, r, fill: virc, stroke: st(vird, 1.2pt))
  // 表面颗粒/凹凸（细小暗点）
  for (dx, dy, rr) in ((0.3, -0.2, 0.28), (-0.3, -0.25, 0.24), (-0.25, 0.3, 0.26), (0.32, 0.28, 0.24), (0.0, 0.0, 0.3)) {
    circle(cx + dx * r, cy + dy * r, rr * r, fill: rgb("#e88a60"), stroke: st(rgb("#b84828"), 0.7pt))
  }
  circle(cx - r * 0.3, cy - r * 0.34, r * 0.22, fill: virl, stroke: none)
}

// 不规则封闭膜泡（模拟电镜下的网状膜结构）
#let blob(cx, cy, r, fill: mem1, stroke-c: memd, t: 1.4pt) = {
  let pts = ()
  let n = 12
  for i in range(n) {
    let a = i * 360 / n * 1deg
    let rr = r * (0.78 + 0.24 * calc.sin(i * 2.1 + cx * 0.05) + 0.14 * calc.cos(i * 1.7 + cy * 0.07))
    pts.push((cx + rr * calc.cos(a), cy + rr * 0.86 * calc.sin(a)))
  }
  curve(pts, fill: fill, stroke: st(stroke-c, t), close: true)
}

// ================= (b) 婴儿侧面轮廓 =================
#let sk = rgb("#f6d8c4")
#let skd = rgb("#d8a890")
#let skl = rgb("#fce8da")
#let hair = rgb("#3a2a20")
#let haird = rgb("#22160e")

#let infant(cx, cy, s: 1, mouth_open: false) = {
  // ---- 头部与面部（面朝左）----
  let hd = ((cx - 48 * s, cy - 20 * s), (cx - 40 * s, cy - 46 * s), (cx - 18 * s, cy - 62 * s),
            (cx + 14 * s, cy - 62 * s), (cx + 44 * s, cy - 46 * s), (cx + 60 * s, cy - 14 * s),
            (cx + 62 * s, cy + 20 * s), (cx + 50 * s, cy + 48 * s), (cx + 24 * s, cy + 66 * s),
            (cx - 10 * s, cy + 70 * s), (cx - 38 * s, cy + 58 * s), (cx - 52 * s, cy + 40 * s),
            (cx - 60 * s, cy + 26 * s), (cx - 66 * s, cy + 16 * s), (cx - 58 * s, cy + 10 * s),
            (cx - 56 * s, cy - 2 * s))
  curve(hd, fill: sk, stroke: st(skd, 1.4pt), close: true)
  // 脸颊高光
  curve(((cx - 44 * s, cy + 18 * s), (cx - 28 * s, cy + 34 * s), (cx - 22 * s, cy + 50 * s)),
        stroke: st(skl, 5 * s))
  // 下巴/颈部阴影
  curve(((cx - 36 * s, cy + 58 * s), (cx - 8 * s, cy + 68 * s), (cx + 18 * s, cy + 64 * s)),
        stroke: st(skd, 1.6pt))
  // ---- 头发（细软胎发，覆盖头顶与后脑）----
  let hr = ((cx - 44 * s, cy - 24 * s), (cx - 36 * s, cy - 50 * s), (cx - 14 * s, cy - 66 * s),
            (cx + 16 * s, cy - 66 * s), (cx + 46 * s, cy - 50 * s), (cx + 64 * s, cy - 16 * s),
            (cx + 68 * s, cy + 22 * s), (cx + 60 * s, cy + 36 * s), (cx + 58 * s, cy + 8 * s),
            (cx + 44 * s, cy - 16 * s), (cx + 22 * s, cy - 34 * s), (cx - 6 * s, cy - 42 * s),
            (cx - 28 * s, cy - 40 * s), (cx - 42 * s, cy - 30 * s))
  curve(hr, fill: hair, stroke: st(haird, 1.4pt), close: true)
  // 发丝（细线）
  for i in range(7) {
    let t = i / 6
    curve(((cx - 34 * s + t * 8 * s, cy - 48 * s + t * 4 * s),
           (cx - 4 * s + t * 10 * s, cy - 60 * s + t * 10 * s),
           (cx + 30 * s + t * 6 * s, cy - 44 * s + t * 12 * s),
           (cx + 54 * s + t * 2 * s, cy - 8 * s + t * 14 * s)),
          stroke: st(rgb("#5a4436"), 1.1pt))
  }
  // 鬓角/耳后发
  curve(((cx + 22 * s, cy - 32 * s), (cx + 36 * s, cy - 16 * s), (cx + 40 * s, cy + 4 * s),
         (cx + 34 * s, cy - 4 * s), (cx + 28 * s, cy - 18 * s)),
        stroke: st(hair, 3 * s))
  // ---- 耳朵 ----
  curve(((cx + 16 * s, cy - 4 * s), (cx + 26 * s, cy - 10 * s), (cx + 34 * s, cy + 2 * s),
         (cx + 32 * s, cy + 18 * s), (cx + 24 * s, cy + 26 * s), (cx + 16 * s, cy + 18 * s)),
        fill: sk, stroke: st(skd, 1.6pt), close: true)
  curve(((cx + 21 * s, cy + 2 * s), (cx + 27 * s, cy + 4 * s), (cx + 26 * s, cy + 16 * s)),
        stroke: st(skd, 1.3pt))
  // ---- 闭眼 ----
  curve(((cx - 42 * s, cy + 2 * s), (cx - 34 * s, cy + 5 * s), (cx - 25 * s, cy + 3 * s)),
        stroke: st(rgb("#3a2a20"), 1.8pt))
  // 眉毛（淡）
  curve(((cx - 43 * s, cy - 8 * s), (cx - 34 * s, cy - 11 * s), (cx - 24 * s, cy - 9 * s)),
        stroke: st(rgb("#8a6a50"), 1.8 * s))
  // 鼻（小翘鼻 + 鼻孔）
  circle(cx - 56 * s, cy + 16 * s, 2.2 * s, fill: rgb("#b88870"), stroke: none)
  draw.line(P(cx - 52 * s, cy + 14 * s), P(cx - 48 * s, cy + 16 * s), stroke: st(skd, 1.2pt))
  // ---- 嘴 ----
  if mouth_open {
    curve(((cx - 54 * s, cy + 36 * s), (cx - 48 * s, cy + 32 * s), (cx - 42 * s, cy + 36 * s),
           (cx - 46 * s, cy + 41 * s), (cx - 52 * s, cy + 40 * s)),
          fill: rgb("#a8604a"), stroke: st(rgb("#7a3a2a"), 1.2pt), close: true)
  } else {
    curve(((cx - 52 * s, cy + 37 * s), (cx - 47 * s, cy + 35 * s), (cx - 42 * s, cy + 37 * s)),
          stroke: st(rgb("#b05040"), 1.8pt))
  }
  // 下唇/颏唇沟
  curve(((cx - 48 * s, cy + 44 * s), (cx - 42 * s, cy + 48 * s), (cx - 36 * s, cy + 45 * s)),
        stroke: st(skd, 1.4pt))
  // ---- 颈与肩（白色包裹/衣服）----
  curve(((cx - 24 * s, cy + 68 * s), (cx - 30 * s, cy + 86 * s), (cx - 56 * s, cy + 104 * s),
         (cx - 86 * s, cy + 124 * s), (cx - 96 * s, cy + 150 * s), (cx - 96 * s, cy + 166 * s),
         (cx + 84 * s, cy + 166 * s), (cx + 80 * s, cy + 140 * s), (cx + 66 * s, cy + 114 * s),
         (cx + 62 * s, cy + 88 * s), (cx + 40 * s, cy + 66 * s)),
        fill: rgb("#fbf8f4"), stroke: st(rgb("#dcd4c8"), 1.4pt), close: true)
  // 颈部皮肤
  curve(((cx - 22 * s, cy + 66 * s), (cx + 6 * s, cy + 72 * s), (cx + 36 * s, cy + 66 * s),
         (cx + 44 * s, cy + 96 * s), (cx - 44 * s, cy + 96 * s)),
        fill: sk, stroke: st(skd, 1.4pt), close: true)
  // 肩上白布
  curve(((cx - 70 * s, cy + 100 * s), (cx - 20 * s, cy + 96 * s), (cx + 40 * s, cy + 100 * s),
         (cx + 72 * s, cy + 118 * s), (cx + 84 * s, cy + 166 * s), (cx - 96 * s, cy + 166 * s),
         (cx - 92 * s, cy + 126 * s)),
        fill: rgb("#fbf8f4"), stroke: st(rgb("#dcd4c8"), 1.4pt), close: true)
  // 白布褶皱
  for i in range(3) {
    curve(((cx - 72 * s + i * 14 * s, cy + 112 * s), (cx - 60 * s + i * 14 * s, cy + 136 * s),
           (cx - 64 * s + i * 14 * s, cy + 160 * s)), stroke: st(rgb("#e8e0d4"), 1.6pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 电镜照片示意 =================
  draw.rect(P(4, 6), P(258, 336), fill: mbg, stroke: st(rgb("#8a8a8a"), 1.2pt))
  // 背景噪声（浅色小点与细膜）
  for (bx, by, r) in ((30, 30, 22), (70, 16, 18), (220, 18, 20), (238, 90, 22), (60, 300, 24),
                      (110, 322, 19), (200, 310, 18), (30, 270, 16), (140, 60, 16)) {
    blob(bx, by, r, fill: rgb("#c8b4d8"), stroke-c: rgb("#9a80b4"), t: 1.2pt)
  }
  // 主要膜性囊泡结构
  for (bx, by, r) in ((60, 70, 26), (110, 100, 30), (168, 76, 24), (210, 130, 30), (40, 150, 26),
                      (96, 164, 28), (156, 160, 30), (206, 188, 26), (52, 230, 28), (114, 240, 30),
                      (180, 244, 26), (224, 270, 24), (96, 292, 24), (160, 298, 22), (32, 196, 20)) {
    blob(bx, by, r, fill: mem1, stroke-c: memd, t: 1.8pt)
  }
  // 内腔（更浅的膜中膜）
  for (bx, by, r) in ((110, 100, 14), (156, 160, 15), (52, 230, 14), (114, 240, 14), (206, 130, 14)) {
    blob(bx, by, r, fill: rgb("#eadff2"), stroke-c: mem2, t: 1.4pt)
  }
  // 病毒颗粒（橙红）散在分布
  for (vx, vy, r) in ((132, 28, 10), (10, 96, 10), (86, 138, 11), (118, 126, 11), (142, 122, 10),
                      (70, 182, 11), (86, 196, 9), (42, 238, 11), (14, 216, 9), (88, 240, 10),
                      (232, 220, 10), (252, 140, 10), (224, 292, 10), (136, 312, 10), (112, 302, 9),
                      (176, 44, 9)) {
    virion(vx, vy, r: r)
  }
  // 比例尺：100 nm
  draw.line(P(208, 312), P(244, 312), stroke: st(rgb("#2a2a2a"), 2pt))
  draw.line(P(208, 307), P(208, 317), stroke: st(rgb("#2a2a2a"), 2pt))
  draw.line(P(244, 307), P(244, 317), stroke: st(rgb("#2a2a2a"), 2pt))
  txt(196, 328, [100 nm], size: 8.2pt)
  txt(130, 350, [(a)], size: 8.8pt)

  // ================= (b) 婴儿对比示意 =================
  // 正常头围参考虚线弧（小头婴儿上方，自前额绕过头顶到后枕）
  // 以 (366, 150) 为圆心、半径 106 的前半圆弧
  let arc = ()
  for i in range(0, 22) {
    let a = 205deg - i * 11.5deg
    arc.push((366 + 106 * calc.cos(a), 150 + 100 * calc.sin(a)))
  }
  // 用短线段组合成虚线
  for i in range(0, 21, step: 2) {
    if i + 1 < arc.len() {
      draw.line(P(arc.at(i).at(0), arc.at(i).at(1)), P(arc.at(i + 1).at(0), arc.at(i + 1).at(1)),
                stroke: st(rgb("#6a6a6a"), 1.6pt))
    }
  }

  // 左：小头畸形婴儿（头明显偏小）
  infant(362, 122, s: 0.86, mouth_open: true)
  txt(366, 320, [伴小头畸形的婴儿], size: 9.2pt)

  // 右：正常婴儿（头围正常）
  infant(690, 122, s: 1.18, mouth_open: false)
  txt(690, 320, [正常婴儿], size: 9.2pt)

  txt(500, 350, [(b)], size: 8.8pt)
})
