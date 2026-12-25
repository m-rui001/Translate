// =====================================================================
// 图 6.23 —— 巴贝虫(Babesia)血涂片显微照片示意：
//   吉姆萨染色红细胞内的环状/成对梨形体（巴贝虫寄生）
// 原图：6.23.jpg（612×352）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 612
#let H = 352
#let k = kit(W, H, wcm: 12.6)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 12.6cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9.2pt, lang: "zh")

#let rbc = rgb("#c4bcc4")
#let rbc-d = rgb("#a09aa4")
#let rbc-l = rgb("#d8d2d6")
#let cream = rgb("#f8f1e2")
#let par = rgb("#6a4a9a")
#let par-d = rgb("#46306a")

// 红细胞（灰紫色圆盘，不规则）
#let eryth(cx, cy, rx, ry, rot: 0deg) = {
  let pts = ()
  for i in range(24) {
    let a = i * 15deg + rot
    let wob = 1 + 0.04 * calc.sin(i * 1.9 + cx * 0.1)
    pts.push((cx + rx * wob * calc.cos(a), cy + ry * wob * calc.sin(a)))
  }
  curve(pts, fill: rbc, stroke: st(rbc-d, 1.2pt), close: true)
  // 中央淡染区（近环形）
  let inner = ()
  for i in range(20) {
    let a = i * 18deg + rot
    inner.push((cx + rx * 0.42 * calc.cos(a), cy + ry * 0.42 * calc.sin(a)))
  }
  curve(inner, fill: rgb("#d4ced4"), stroke: st(rgb("#e4e0e4"), 1pt), close: true)
}

// 巴贝虫环形体（小环/成对梨形，紫色）
#let ring(cx, cy, r: 6, pair: false) = {
  if pair {
    // 成对梨形体（两小滴相邻，呈“八”字）
    curve(((cx - 8, cy - 4), (cx - 4, cy - 9), (cx + 0, cy - 4), (cx - 2, cy + 1), (cx - 7, cy + 1)),
          fill: par, stroke: st(par-d, 1.2pt), close: true)
    curve(((cx + 8, cy - 4), (cx + 4, cy - 9), (cx + 0, cy - 4), (cx + 2, cy + 1), (cx + 7, cy + 1)),
          fill: par, stroke: st(par-d, 1.2pt), close: true)
    circle(cx - 4.5, cy - 5, 1.8, fill: rgb("#f0ece4"), stroke: none)
    circle(cx + 4.5, cy - 5, 1.8, fill: rgb("#f0ece4"), stroke: none)
  } else {
    // 小环状体：紫色环 + 淡染中心
    circle(cx, cy, r, fill: par, stroke: st(par-d, 1pt))
    circle(cx + r * 0.1, cy, r * 0.55, fill: rgb("#e4d4ec"), stroke: none)
  }
}

// 细长的虫体（巴贝虫小棒/马耳他十字样）
#let rod(cx, cy, len: 10, ang: 30deg) = {
  draw.line(P(cx, cy), P(cx + len * calc.cos(ang), cy + len * calc.sin(ang)),
            stroke: st(par, 3.2pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 显微照片底板 =================
  draw.rect(P(114, 6), P(492, 338), fill: cream, stroke: st(rgb("#8a8a8a"), 1.4pt))
  // 背景血浆中的细碎血小板/碎片（淡粉紫小点）
  for (dx, dy) in ((150, 60), (230, 106), (270, 132), (330, 100), (388, 92), (410, 148),
                       (360, 178), (300, 186), (338, 300), (392, 268), (440, 256), (250, 300),
                       (204, 298), (158, 314), (456, 88), (474, 168), (398, 236), (220, 162)) {
    circle(dx, dy, 1.6 + calc.rem(dx, 3) * 0.5, fill: rgb("#e8cccc"), stroke: none)
  }

  // ================= 红细胞（大小/位置参照原图）=================
  // 左上大红细胞
  eryth(150, 46, 30, 32, rot: 10deg)
  // 上部中部（含虫）
  eryth(268, 82, 34, 32, rot: 20deg)
  // 右上边缘（部分被裁）
  eryth(478, 72, 30, 34, rot: 0deg)
  // 中左（中央淡染明显）
  eryth(190, 146, 38, 36, rot: 15deg)
  // 中上（扁平大红细胞）
  eryth(316, 152, 42, 30, rot: -10deg)
  // 右中（含成对梨形体）
  eryth(446, 196, 36, 36, rot: 5deg)
  // 中央偏左（含虫）
  eryth(244, 222, 38, 36, rot: 25deg)
  // 中央（含小环）
  eryth(346, 226, 36, 34, rot: -5deg)
  // 中央偏下（小、含弯曲虫体）
  eryth(292, 212, 22, 22, rot: 0deg)
  // 左下（含成对/多虫）
  eryth(198, 280, 36, 26, rot: 15deg)
  // 下中（空）
  eryth(300, 300, 34, 30, rot: 10deg)
  // 右下（空）
  eryth(380, 282, 34, 36, rot: -15deg)
  // 右下角（含虫）
  eryth(424, 322, 30, 30, rot: 0deg)
  // 右边缘（部分）
  eryth(478, 250, 22, 28, rot: 0deg)

  // ================= 巴贝虫（紫色）=================
  // 左上 RBC 内：细长形
  ring(150, 44, pair: true)
  // 上部 RBC 内：环状
  ring(264, 82, r: 7)
  // 中上 RBC 内：小环
  ring(308, 148, r: 5.5)
  // 右中 RBC 内：成对梨形体（典型）
  ring(440, 190, pair: true)
  // 左中 RBC 内：成对梨形
  ring(196, 146, pair: true)
  // 中央小 RBC 内：弯曲小体
  rod(288, 210, len: 9, ang: 50deg)
  ring(298, 214, r: 4.6)
  // 左下 RBC 内：成对 + 环
  ring(188, 278, r: 6.5)
  ring(212, 282, pair: true)
  // 中央偏右 RBC 内：小环
  ring(338, 224, r: 5)
  // 右下 RBC 内：小环
  ring(420, 320, r: 6.5)
  // 散在细胞外的游离虫体
  ring(360, 108, r: 4.2)
  ring(410, 152, r: 4.2)
  ring(334, 296, r: 4)
  ring(278, 256, r: 4)
  ring(462, 152, r: 4)

  // ================= 标注 =================
  // 左侧：erythrocytes（两条引线分别指向两个红细胞）
  txt(50, 226, [红细胞], size: 9.6pt)
  draw.line(P(98, 224), P(162, 146), stroke: st(ink, 1.3pt))
  draw.line(P(98, 232), P(270, 306), stroke: st(ink, 1.3pt))

  // 右侧：Babesia parasites（斜体，两条引线指向虫体）
  txt(556, 152, [#emph[巴贝斯虫]], size: 9.6pt)
  txt(556, 170, [#emph[寄生虫]], size: 9.6pt)
  draw.line(P(518, 158), P(274, 86), stroke: st(ink, 1.3pt))
  draw.line(P(518, 164), P(450, 192), stroke: st(ink, 1.3pt))
})
