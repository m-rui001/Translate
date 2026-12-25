// =====================================================================
// 图 9.51 —— 动物形小雕像线描（上）与实物照片（下）四组
// 原图：figures/fig_9.51.jpg（1095×441）
// 说明：上排白底线描（侧视 + 端视），下排黑底照片（对应实物，浅黄褐石/泥）。
//   四组藏品号：TUSB L114 NO.9、TUSB L114 NO.10、TUSB L120 NO.47、
//   TUSB L109 NO.4（下排写作 Tush L114 / L120 / L109 等）。
//   每组图下/旁附黑白阶梯状比例尺（上下两排交错黑块）。无其他文字。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1095
#let H = 441
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.5pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let tl = (paint: rgb("#3a3a3a"), thickness: 0.7pt)
#let tl2 = (paint: rgb("#6e6e6e"), thickness: 0.45pt)

// 阶梯比例尺（黑/白交错；2 上 3 下 或 2 上 2 下）
#let stepScale(x, y, n: 5, cell: 12, col: rgb("#111111"), onDark: false) = {
  // 下排 n 块，上排 n-1 块（错半格）
  for k in range(n) {
    draw.rect(P(x + k * cell, y + cell), P(x + (k + 1) * cell, y + cell * 2), fill: col, stroke: none)
  }
  for k in range(n - 1) {
    draw.rect(P(x + cell * 0.5 + k * cell, y), P(x + cell * 1.5 + k * cell, y + cell), fill: col, stroke: none)
  }
  if onDark {
    // 反白（白色块）
    for k in range(n) {
      draw.rect(P(x + k * cell, y + cell), P(x + (k + 1) * cell, y + cell * 2), fill: rgb("#f4f4f0"), stroke: none)
    }
    for k in range(n - 1) {
      draw.rect(P(x + cell * 0.5 + k * cell, y), P(x + cell * 1.5 + k * cell, y + cell), fill: rgb("#f4f4f0"), stroke: none)
    }
  }
}
// 藏品文字（三行）
#let label3(x, y, l1, l2, l3, col: rgb("#1a1a1a")) = {
  draw.content(P(x, y), text(size: 7.5pt, fill: col)[#l1], anchor: "west")
  draw.content(P(x, y + 13), text(size: 7.5pt, fill: col)[#l2], anchor: "west")
  draw.content(P(x, y + 26), text(size: 7.5pt, fill: col)[#l3], anchor: "west")
}
// 动物形小像（侧视/端视）——用途 kind: "side" / "end"，recumbent 动物轮廓 + 体表排线
#let figurine(cx, cy, w, h, kind: "侧", tone: rgb("#e6e2d8"), line: tl, hatch: true, rim: false) = {
  if kind == "侧" {
    // 侧视：头在左，身体横卧（背隆起、腹平、四足残）
    let x0 = cx - w / 2
    let x1 = cx + w / 2
    let y0 = cy - h / 2
    let y1 = cy + h / 2
    let pts = (
      (x0 + w * 0.02, y0 + h * 0.42), (x0 + w * 0.06, y0 + h * 0.18), (x0 + w * 0.18, y0 + h * 0.06),
      (x0 + w * 0.34, y0 + h * 0.02), (x0 + w * 0.50, y0 + h * 0.06), (x0 + w * 0.66, y0 + h * 0.02),
      (x0 + w * 0.82, y0 + h * 0.08), (x0 + w * 0.94, y0 + h * 0.22), (x0 + w * 0.98, y0 + h * 0.42),
      (x0 + w * 0.94, y0 + h * 0.60), (x0 + w * 0.86, y0 + h * 0.72), (x0 + w * 0.78, y0 + h * 0.66),
      (x0 + w * 0.72, y0 + h * 0.86), (x0 + w * 0.62, y0 + h * 0.96), (x0 + w * 0.54, y0 + h * 0.78),
      (x0 + w * 0.46, y0 + h * 0.90), (x0 + w * 0.38, y0 + h * 0.96), (x0 + w * 0.30, y0 + h * 0.80),
      (x0 + w * 0.22, y0 + h * 0.94), (x0 + w * 0.14, y0 + h * 0.90), (x0 + w * 0.08, y0 + h * 0.74),
      (x0 + w * 0.02, y0 + h * 0.60),
    )
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: tone, stroke: line)
    if hatch {
      // 体表排线（背部纵纹与腹部短纹）
      for k in range(7) {
        let t = k / 6
        draw.hobby(P(x0 + w * (0.14 + t * 0.6), y0 + h * (0.22 + 0.06 * calc.sin(t * 3))),
          P(x0 + w * (0.2 + t * 0.6), y0 + h * 0.38), P(x0 + w * (0.16 + t * 0.6), y0 + h * 0.54),
          stroke: tl2)
      }
      for k in range(4) {
        draw.line(P(x0 + w * (0.2 + k * 0.16), y0 + h * 0.62), P(x0 + w * (0.24 + k * 0.16), y0 + h * 0.82), stroke: tl2)
      }
    }
    // 眼/鼻点
    draw.circle(P(x0 + w * 0.06, y0 + h * 0.34), radius: 2 * u, fill: line.paint, stroke: none)
    draw.line(P(x0 + w * 0.02, y0 + h * 0.46), P(x0 + w * 0.1, y0 + h * 0.5), stroke: (paint: line.paint, thickness: 0.5pt))
  } else {
    // 端视：窄高形，顶圆、底分足
    let pts = (
      (cx, cy - h / 2), (cx + w * 0.36, cy - h * 0.36), (cx + w * 0.5, cy - h * 0.1),
      (cx + w * 0.42, cy + h * 0.2), (cx + w * 0.44, cy + h * 0.46), (cx + w * 0.2, cy + h * 0.5),
      (cx + w * 0.1, cy + h * 0.34), (cx, cy + h * 0.38), (cx - w * 0.1, cy + h * 0.34),
      (cx - w * 0.2, cy + h * 0.5), (cx - w * 0.44, cy + h * 0.46), (cx - w * 0.42, cy + h * 0.2),
      (cx - w * 0.5, cy - h * 0.1), (cx - w * 0.36, cy - h * 0.36),
    )
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: tone, stroke: line)
    if hatch {
      for k in range(4) {
        draw.hobby(P(cx - w * 0.2 + k * w * 0.13, cy - h * 0.3), P(cx - w * 0.1 + k * w * 0.1, cy), P(cx - w * 0.16 + k * w * 0.12, cy + h * 0.3),
          stroke: tl2)
      }
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上排：线描四组 =================
  // 组 1：TUSB L114 NO.9
  figurine(102, 68, 150, 86, kind: "侧")
  figurine(218, 68, 44, 86, kind: "端")
  label3(58, 156, "TUSB", "L114", "NO.9")
  stepScale(126, 148, n: 5, cell: 12)

  // 组 2：TUSB L114 NO.10
  figurine(360, 62, 56, 88, kind: "端")
  figurine(470, 68, 134, 84, kind: "侧")
  label3(340, 156, "TUSB", "L114", "NO.10")
  stepScale(404, 148, n: 5, cell: 12)

  // 组 3：TUSB L120 NO.47
  figurine(636, 68, 130, 82, kind: "侧")
  figurine(740, 66, 44, 84, kind: "端")
  label3(600, 156, "TUSB", "L120", "NO.47")
  stepScale(664, 148, n: 5, cell: 12)

  // 组 4：TUSB L109 NO.4
  figurine(926, 68, 140, 82, kind: "侧")
  figurine(1030, 66, 46, 84, kind: "端")
  label3(890, 156, "TUSB", "L109", "NO.4")
  stepScale(954, 148, n: 5, cell: 12)

  // ================= 下排：黑底照片四组 =================
  draw.rect(P(2, 212), P(1092, 438), fill: rgb("#0c0c0b"), stroke: none)
  let tan = rgb("#c8a878")
  let tand = rgb("#8a6a3c")
  let tanl = rgb("#e2caa0")

  // 照片 1（两视图）
  figurine(95, 280, 180, 100, kind: "侧", tone: tan, line: (paint: tand, thickness: 0.8pt), hatch: false)
  figurine(250, 288, 52, 110, kind: "端", tone: rgb("#d8bc90"), line: (paint: tand, thickness: 0.8pt), hatch: false)
  draw.circle(P(50, 262), radius: 8 * u, fill: tanl, stroke: none)
  draw.circle(P(150, 300), radius: 12 * u, fill: rgb("#b8966a"), stroke: none)
  label3(42, 350, "Tush", "L114", "NO.9", col: rgb("#f0f0ea"))
  stepScale(118, 348, n: 5, cell: 12, col: rgb("#f4f4f0"), onDark: true)

  // 照片 2（两视图）
  figurine(372, 278, 68, 96, kind: "端", tone: rgb("#9a9484"), line: (paint: rgb("#5a5448"), thickness: 0.8pt), hatch: false)
  figurine(478, 282, 150, 96, kind: "侧", tone: rgb("#cfbd98"), line: (paint: tand, thickness: 0.8pt), hatch: false)
  draw.circle(P(440, 292), radius: 9 * u, fill: rgb("#b8a888"), stroke: none)
  draw.circle(P(520, 300), radius: 10 * u, fill: rgb("#b89a6a"), stroke: none)
  label3(336, 350, "Tush", "L114", "NO.10", col: rgb("#f0f0ea"))
  stepScale(410, 348, n: 5, cell: 12, col: rgb("#f4f4f0"), onDark: true)

  // 照片 3（两视图）
  figurine(650, 280, 170, 96, kind: "侧", tone: rgb("#b87a3c"), line: (paint: rgb("#7a4a1c"), thickness: 0.8pt), hatch: false)
  figurine(786, 280, 56, 96, kind: "端", tone: rgb("#c89050"), line: (paint: rgb("#7a4a1c"), thickness: 0.8pt), hatch: false)
  draw.circle(P(610, 264), radius: 8 * u, fill: rgb("#e0b070"), stroke: none)
  draw.circle(P(700, 300), radius: 11 * u, fill: rgb("#a8682c"), stroke: none)
  label3(600, 350, "Tush", "L120", "NO.47", col: rgb("#f0f0ea"))
  stepScale(676, 348, n: 5, cell: 12, col: rgb("#f4f4f0"), onDark: true)

  // 照片 4（两视图）
  figurine(916, 278, 160, 96, kind: "侧", tone: rgb("#c09860"), line: (paint: rgb("#7a5a2c"), thickness: 0.8pt), hatch: false)
  figurine(1046, 278, 62, 100, kind: "端", tone: rgb("#b09a6c"), line: (paint: rgb("#6a5630"), thickness: 0.8pt), hatch: false)
  draw.circle(P(872, 260), radius: 8 * u, fill: rgb("#e2c898"), stroke: none)
  draw.circle(P(1000, 300), radius: 10 * u, fill: rgb("#a88a50"), stroke: none)
  label3(884, 350, "Tush", "L109", "NO.4", col: rgb("#f0f0ea"))
  stepScale(962, 348, n: 5, cell: 12, col: rgb("#f4f4f0"), onDark: true)

  // 底部小字（左下角：1 cm 标注）
  draw.content(P(20, 372), text(size: 5pt, fill: rgb("#d8d8d0"))[1 cm], anchor: "west")
})
