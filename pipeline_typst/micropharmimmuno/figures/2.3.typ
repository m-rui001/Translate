// =====================================================================
// 图 2.3 —— 细菌基因转移的三种方式：(a) 转化、(b) 转导、(c) 接合
// 原图：2.3.jpg（788×370）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 788
#let H = 370
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.6pt, lang: "zh")

#let cell-bg = rgb("#fdf3de")
#let cell-bd = rgb("#d8bc84")
#let dna = rgb("#9ec8e8")
#let dna-d = rgb("#5a90b8")
#let mag = rgb("#b83a84")
#let mag-d = rgb("#7a1f54")
#let gold = rgb("#d8b040")
#let gold-d = rgb("#967a20")
#let gray = rgb("#8a8a8a")

// 波浪状染色体 DNA
#let chromosome(cx, cy, w: 110, h: 34, col: dna) = {
  let pts = range(30).map(i => {
    let t = i / 29
    let x = cx - w / 2 + t * w
    let y = cy + h * 0.45 * calc.sin(t * 4.2 * calc.pi + 0.6) * (0.6 + 0.4 * calc.sin(t * calc.pi))
    (x, y)
  })
  curve(pts, stroke: st(col, 3.4pt))
  // 右侧小回环
  curve(((cx + w / 2 - 6, cy - 8), (cx + w / 2 + 12, cy - 14), (cx + w / 2 + 10, cy + 10), (cx + w / 2 - 6, cy + 8)),
        stroke: st(col, 3.2pt))
}
// 椭圆形细菌细胞
#let oval-cell(cx, cy, rx: 104, ry: 60) = {
  let pts = range(44).map(i => {
    let t = i / 44 * 2 * calc.pi
    (cx + rx * calc.cos(t), cy + ry * calc.sin(t))
  })
  curve(pts, fill: cell-bg, stroke: st(cell-bd, 2pt), close: true)
}
#let down-arrow(x, y0, y1) = draw.line(P(x, y0), P(x, y1), stroke: st(gray, 6pt),
    mark: (end: "triangle", fill: gray, scale: 1.8))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) Transformation 转化 =================
  oval-cell(130, 90)
  chromosome(130, 92)
  oval-cell(130, 272)
  chromosome(130, 274)
  // 外源 DNA 片段（品红小环）
  circle(58, 28, 14, fill: white, stroke: st(mag, 4pt))
  // 进入细胞的弯曲黑箭头
  curve(((72, 44), (78, 74), (94, 98), (118, 114)), stroke: st(ink, 2pt))
  pl(((124, 118), (110, 112), (116, 100)), fill: ink, stroke: none, close: true)
  // 下方细胞内已整合的品红片段
  curve(((112, 266), (124, 280), (140, 280), (150, 270)), stroke: st(mag, 4pt))
  down-arrow(130, 172, 206)
  txt(130, 356, [（a）转化], size: 9pt)

  // ================= (b) Transduction 转导 =================
  oval-cell(392, 90)
  chromosome(392, 92)
  oval-cell(392, 272)
  chromosome(392, 274)
  // 噬菌体（紫色衣壳 + 粉色尾丝）
  let cap = ((378, 10), (392, 2), (406, 10), (406, 28), (392, 36), (378, 28))
  curve(cap, fill: rgb("#f4e6f4"), stroke: st(rgb("#8a3a94"), 2pt), close: true)
  draw.line(P(392, 36), P(392, 64), stroke: st(mag, 3pt))
  draw.line(P(392, 52), P(380, 66), stroke: st(mag, 2.4pt))
  draw.line(P(392, 52), P(404, 66), stroke: st(mag, 2.4pt))
  draw.line(P(392, 58), P(384, 72), stroke: st(mag, 2pt))
  draw.line(P(392, 58), P(400, 72), stroke: st(mag, 2pt))
  // 下方细胞内已整合的品红片段
  curve(((374, 266), (386, 280), (402, 280), (412, 270)), stroke: st(mag, 4pt))
  down-arrow(392, 172, 206)
  txt(392, 356, [（b）转导], size: 9pt)

  // ================= (c) Conjugation 接合 =================
  // 两个纵向胶囊形细胞
  for cx in (608, 730) {
    let cap = ()
    for i in range(10) {
      let t = -calc.pi / 2 + i / 9 * calc.pi
      cap.push((cx + 48 * calc.cos(t), 72 + 34 * calc.sin(t) * 0 + 48 * calc.sin(t) * 0 + 0))
    }
    // 用圆角矩形 + 上下半圆近似
    draw.rect(P(cx - 48, 64), P(cx + 48, 312), fill: cell-bg, stroke: st(gold, 3pt), radius: 46pt)
    // 表面凸起（短柄 + 小头，指向细胞外侧）
    for i in range(5) {
      let y = 84 + i * 48
      // 左侧
      if cx < 650 {
        draw.line(P(cx - 48, y), P(cx - 66, y), stroke: st(gold-d, 2.6pt))
        draw.line(P(cx - 66, y - 5), P(cx - 66, y + 5), stroke: st(gold, 3pt))
      } else {
        draw.line(P(cx + 48, y), P(cx + 66, y), stroke: st(gold-d, 2.6pt))
        draw.line(P(cx + 66, y - 5), P(cx + 66, y + 5), stroke: st(gold, 3pt))
      }
    }
    for i in range(4) {
      let x = cx - 34 + i * 22
      draw.line(P(x, 64), P(x, 46), stroke: st(gold-d, 2.6pt))
      draw.line(P(x - 5, 46), P(x + 5, 46), stroke: st(gold, 3pt))
      draw.line(P(x, 312), P(x, 330), stroke: st(gold-d, 2.6pt))
      draw.line(P(x - 5, 330), P(x + 5, 330), stroke: st(gold, 3pt))
    }
  }
  // 内部染色体（蓝色环）与质粒（品红环）
  draw.circle(P(608, 252), radius: 32 * k.u, fill: none, stroke: st(dna, 3.6pt))
  draw.circle(P(730, 252), radius: 32 * k.u, fill: none, stroke: st(dna, 3.6pt))
  draw.circle(P(580, 140), radius: 20 * k.u, fill: white, stroke: st(mag, 4pt))
  // 接合菌毛（品红线）从左侧细胞质粒伸向右侧细胞，带箭头
  draw.line(P(596, 156), P(712, 156), stroke: st(mag, 3.4pt))
  pl(((724, 156), (708, 149), (708, 163)), fill: ink, stroke: none, close: true)
  // 右侧细胞质粒（接收）
  draw.circle(P(730, 140), radius: 20 * k.u, fill: white, stroke: st(mag, 2.4pt))
  txt(646, 356, [（c）接合], size: 9pt)
})
