// =====================================================================
// 图 11.104 —— 纹饰母题（Scene 1–9）印模类型图版（按母题与出土件分组）
// 原图：figures/fig_11.104.jpg（628×495）
// 说明：左列为五个独立框：Scene 5/6/7/8/9: 1 件；其余四栏为
//       Scene 4: 7 件、Scene 3: 5 件、Scene 2: 4 件、Scene 1: 6 件。
//       每栏顶部为线描母题复原图（reconstruction of motif …），其下为该母题的
//       印章印痕照片（灰色不规则印痕，内含线刻图案），
//       照片下方为极小的图版引证书目（原图分辨率下不可辨，以字母 a.–g. 与灰色短划示意）。
//       印痕与母题以灰阶/浅灰线条简化示意重绘；分组、数量、标题与排布照原图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 628
#let H = 495
#let u = 13.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 5.6pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let motc = rgb("#9a9a9a")
#let motc2 = rgb("#b4b4b4")

// 极小的引证书目（字母 + 灰色短划，示意原图不可辨的小字）
#let cap(x, y, letter) = {
  draw.content(P(x, y), text(size: 4.6pt, style: "italic")[#letter.], anchor: "east")
  for i in range(5) {
    let yy = y - 1.2 + calc.rem(i, 2) * 1.4
    let xa = x + 2 + i * 5.4
    draw.line(P(xa, yy), P(xa + 3.4 + calc.rem(i * 3 + int(y), 3), yy), stroke: (paint: rgb("#777"), thickness: 0.45pt))
  }
}
// 印章印痕（不规则灰块 + 内部深色线刻 + 斑点）
#let stamp(cx, cy, w, h, seed, rows: 3) = {
  let pts = ()
  let n = 14
  for i in range(n) {
    let a = i * 360deg / n
    let wob = 1 + 0.10 * calc.sin(3 * a + seed * 1deg) + 0.06 * calc.sin(5 * a + seed * 2deg)
    pts.push(P(cx + (w / 2) * wob * calc.cos(a), cy + (h / 2) * wob * calc.sin(a)))
  }
  // 投影（右下深边）
  let shadow = ()
  for i in range(n) {
    let a = i * 360deg / n
    let wob = 1 + 0.10 * calc.sin(3 * a + seed * 1deg) + 0.06 * calc.sin(5 * a + seed * 2deg)
    shadow.push(P(cx + 3 + (w / 2) * wob * calc.cos(a), cy + 3 + (h / 2) * wob * calc.sin(a)))
  }
  draw.line(close: true, ..shadow, fill: rgb("#5a5a5a"), stroke: none)
  draw.line(close: true, ..pts, fill: rgb("#c9c9c9"), stroke: (paint: ink, thickness: 0.7pt))
  // 内部斑点与线刻（用条纹/弧线/圆环示意）
  let st = 19 + seed * 131
  for k in range(40) {
    st = calc.rem(st * 1103515 + 12345, 2147483)
    let fx = st / 2147483
    st = calc.rem(st * 1103515 + 12345, 2147483)
    let fy = st / 2147483
    let px = cx + (fx - 0.5) * w * 0.78
    let py = cy + (fy - 0.5) * h * 0.78
    draw.circle(P(px, py), radius: 0.8 * L, fill: rgb("#3f3f3f"), stroke: none)
  }
  // 中央线刻母题（弧、环、折线）
  for r in range(rows) {
    let yy = cy - h * 0.28 + r * h * 0.28
    let pts2 = ()
    for i in range(9) {
      let t = i / 8
      let xx = cx - w * 0.32 + t * w * 0.64
      let yo = h * 0.10 * calc.sin(t * 6.28 + r + seed)
      pts2.push(P(xx, yy + yo))
    }
    draw.line(..pts2, stroke: (paint: rgb("#2e2e2e"), thickness: 0.9pt))
  }
  draw.circle(P(cx + w * 0.10, cy - h * 0.08), radius: calc.min(w, h) * 0.12 * L, fill: none, stroke: (paint: rgb("#3a3a3a"), thickness: 0.7pt))
  draw.circle(P(cx - w * 0.14, cy + h * 0.12), radius: calc.min(w, h) * 0.08 * L, fill: none, stroke: (paint: rgb("#3a3a3a"), thickness: 0.7pt))
}
// 浅灰线描母题（复原图/印章背后的底纹）
#let motif(cx, cy, w, h, seed, col: motc, th: 0.55pt, rect: false) = {
  if rect {
    draw.rect(P(cx - w / 2, cy - h / 2), P(cx + w / 2, cy + h / 2), fill: none,
      stroke: (paint: rgb("#c0c0c0"), thickness: 0.45pt))
  }
  let st = 31 + seed * 173
  for k in range(7) {
    st = calc.rem(st * 1103515 + 12345, 2147483)
    let fx = st / 2147483
    st = calc.rem(st * 1103515 + 12345, 2147483)
    let fy = st / 2147483
    let px = cx + (fx - 0.5) * w * 0.72
    let py = cy + (fy - 0.5) * h * 0.62
    let kind = calc.rem(k + seed, 5)
    if kind == 0 {
      // 小圆环（眼/花）
      draw.circle(P(px, py), radius: 4.2 * L, fill: none, stroke: (paint: col, thickness: th))
      draw.circle(P(px, py), radius: 1.2 * L, fill: col, stroke: none)
    } else if kind == 1 {
      // 折线（枝/角）
      draw.line(P(px - 8, py + 3), P(px - 3, py - 4), P(px + 2, py + 2), P(px + 8, py - 3),
        stroke: (paint: col, thickness: th))
    } else if kind == 2 {
      // 拱弧（兽背）
      draw.line(P(px - 9, py + 4), P(px - 4, py - 5), P(px + 4, py - 5), P(px + 9, py + 4),
        stroke: (paint: col, thickness: th))
      draw.line(P(px - 6, py + 4), P(px - 7, py + 9), stroke: (paint: col, thickness: th))
      draw.line(P(px + 6, py + 4), P(px + 7, py + 9), stroke: (paint: col, thickness: th))
    } else if kind == 3 {
      // 花萼/星状（放射短线）
      for j in range(6) {
        let a = j * 60deg
        draw.line(P(px, py), P(px + 6 * calc.cos(a), py + 6 * calc.sin(a)), stroke: (paint: col, thickness: th))
      }
    } else {
      // 小叶/菱形
      draw.line(close: true, P(px, py - 5), P(px + 5, py), P(px, py + 5), P(px - 5, py),
        stroke: (paint: col, thickness: th))
    }
  }
}
// 分栏标题
#let header(x0, x1, y0, y1, s) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: none, stroke: (paint: ink, thickness: 0.9pt))
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: 5.8pt, style: "italic")[#s], anchor: "center")
}
// 小标注（reconstruction）
#let smallcap(x, y, s) = {
  draw.content(P(x, y), text(size: 4.6pt, style: "italic")[#s], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 左列：Scene 5–9 五个独立框 ====================
  let boxes = ((6, 100, "场景 5: 1 件", 2, 64), (100, 195, "场景 6: 1 件", 5, 68),
    (195, 290, "场景 7: 1 件", 8, 64), (290, 385, "场景 8: 1 件", 11, 66),
    (385, 490, "场景 9: 1 件", 14, 64))
  for (y0, y1, hd, seed, w) in boxes {
    draw.rect(P(6, y0), P(126, y1), fill: none, stroke: (paint: ink, thickness: 0.9pt))
    draw.content(P(66, y0 + 12), text(size: 5.6pt, style: "italic")[#hd], anchor: "center")
    let cyy = (y0 + y1) / 2 + 4
    motif(66, cyy, w + 16, 54, seed + 30, col: motc2, rect: false)
    stamp(66, cyy, w, 44, seed, rows: 4)
    cap(28, y1 - 8, "a")
  }

  // ==================== 第 2 栏：Scene 4: 7 件 ====================
  header(128, 250, 8, 36, [场景 4: 7 件])
  draw.line(P(128, 36), P(128, 490), stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(250, 8), P(250, 490), stroke: (paint: ink, thickness: 0.9pt))
  // 顶部复原线描（点线框内）
  draw.line(P(134, 40), P(246, 40), stroke: (paint: rgb("#777"), thickness: 0.6pt, dash: (1.5pt, 2pt)))
  draw.line(P(134, 96), P(246, 96), stroke: (paint: rgb("#777"), thickness: 0.6pt, dash: (1.5pt, 2pt)))
  motif(190, 68, 108, 50, 2, col: motc, th: 0.6pt)
  smallcap(190, 103, [复原母题 d])
  // 印章 a–e 及底部 f, g
  let col2 = ((189, 145, 54, 54, 3, 5), (190, 213, 44, 42, 6, 4), (190, 278, 40, 40, 9, 4), (190, 348, 42, 54, 12, 5), (190, 405, 46, 36, 15, 4))
  motif(190, 348, 96, 62, 40, col: motc2)
  for (i, (cx, cy, w, h, seed, rw)) in col2.enumerate() {
    stamp(cx, cy, w, h, seed, rows: rw)
    cap(cx - 26, cy + h / 2 + 8, ("a", "b", "c", "d", "e").at(i))
  }
  // 底部两枚（f, g）
  motif(190, 448, 98, 44, 44, col: motc2)
  stamp(166, 448, 36, 30, 18, rows: 3)
  stamp(214, 448, 38, 28, 21, rows: 3)
  cap(142, 477, "f")
  cap(232, 477, "g")

  // ==================== 第 3 栏：Scene 3: 5 件 ====================
  header(250, 376, 8, 36, [场景 3: 5 件])
  draw.line(P(376, 8), P(376, 490), stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(254, 42), P(372, 42), stroke: (paint: rgb("#777"), thickness: 0.6pt))
  motif(313, 80, 112, 68, 5, col: motc, th: 0.6pt)
  smallcap(313, 121, [复原 的 场景 3])
  let col3 = ((313, 170, 62, 54, 24, 5), (313, 240, 64, 56, 27, 5), (313, 330, 78, 70, 30, 6))
  for (i, (cx, cy, w, h, seed, rw)) in col3.enumerate() {
    stamp(cx, cy, w, h, seed, rows: rw)
    cap(cx - 30, cy + h / 2 + 9, ("a", "b", "c").at(i))
  }
  // 底部两枚（d, e）
  motif(313, 448, 104, 60, 48, col: motc2)
  stamp(292, 450, 42, 44, 33, rows: 4)
  stamp(336, 450, 38, 40, 36, rows: 4)
  cap(262, 478, "d")
  cap(362, 480, "e")

  // ==================== 第 4 栏：Scene 2: 4 件 ====================
  header(376, 504, 8, 36, [场景 2: 4 件])
  draw.line(P(504, 8), P(504, 490), stroke: (paint: ink, thickness: 0.9pt))
  motif(440, 88, 114, 88, 8, col: motc, th: 0.6pt)
  smallcap(440, 138, [复原 的 场景 2])
  let col4 = ((440, 185, 60, 62, 39, 5), (440, 268, 62, 58, 42, 5), (440, 356, 64, 74, 45, 6), (440, 445, 64, 58, 48, 5))
  for (i, (cx, cy, w, h, seed, rw)) in col4.enumerate() {
    motif(cx + 10, cy + 8, 44, 44, 60 + i, col: motc2, th: 0.5pt)
    stamp(cx, cy, w, h, seed, rows: rw)
    cap(cx - 28, cy + h / 2 + 9, ("a", "b", "c", "d").at(i))
  }

  // ==================== 第 5 栏：Scene 1: 6 件 ====================
  header(504, 624, 8, 36, [场景 1: 6 件])
  draw.line(P(624, 8), P(624, 490), stroke: (paint: ink, thickness: 0.9pt))
  // 复原线描：群兽（长条带）
  motif(564, 76, 114, 58, 11, col: motc, th: 0.6pt)
  smallcap(564, 117, [复原 的 场景 1])
  let col5 = ((564, 156, 56, 44, 51, 4), (566, 216, 54, 36, 54, 3), (566, 288, 56, 52, 57, 5), (562, 358, 42, 40, 60, 4), (564, 418, 40, 40, 63, 4), (562, 464, 52, 34, 66, 3))
  for (i, (cx, cy, w, h, seed, rw)) in col5.enumerate() {
    // 背景母题横带
    draw.rect(P(506, cy - 14), P(622, cy + 14), fill: none, stroke: (paint: rgb("#c6c6c6"), thickness: 0.4pt))
    motif(cx, cy, 112, 26, 70 + i, col: motc2, th: 0.45pt)
    stamp(cx, cy, w, h, seed, rows: rw)
    cap(cx - 26, cy + h / 2 + 8, ("a", "b", "c", "d", "e", "f").at(i))
  }
})
