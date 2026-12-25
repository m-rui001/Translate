// ============================================================
//  图：中心法则（FoN_OER_15-1_Central-Dogma，1281x688）
//  DNA 双螺旋 →（转录，细胞核）→ mRNA →（翻译，核糖体）→ 蛋白质。
//  右侧图例：胞嘧啶/鸟嘌呤/腺嘌呤/胸腺嘧啶/尿嘧啶与氨基酸。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 688 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
// 碱基配色
#let C_C = rgb("#a33fb5")   // Cytosine 紫
#let C_G = rgb("#e0a020")   // Guanine 橙黄
#let C_A = rgb("#2f6fc0")   // Adenosine 蓝
#let C_T = rgb("#e07a2a")   // Thymine 橙
#let C_U = rgb("#9a6a3a")   // Uracil 棕
// 碱基标签（彩色小竖条 + 白色字母）
#let base(x, y, ch, col) = {
  draw.rect(P(x - 9, y - 14), P(x + 9, y + 14), fill: col, stroke: 0.5pt + black, radius: 0.02)
  T(P(x, y), ch, size: 7pt, fill: white, weight: "bold")
}
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 688), fill: white, stroke: none)

  // ---------- DNA 双螺旋（上） ----------
  let x0 = 230
  let x1 = 660
  let cy = 120
  let amp = 50
  let n = 40
  let top = range(n + 1).map(i => P(x0 + (x1 - x0) * i / n, cy - amp * calc.sin(i / n * 4 * calc.pi)))
  let bot = range(n + 1).map(i => P(x0 + (x1 - x0) * i / n, cy + amp * calc.sin(i / n * 4 * calc.pi)))
  draw.line(..top, stroke: 2.4pt + black)
  draw.line(..bot, stroke: 2.4pt + black)
  // 碱基对（沿螺旋排列）
  let seq = ("C", "G", "A", "T", "G", "C", "T", "A", "C", "G", "A", "T", "G", "C", "A", "T", "C", "G", "T", "A")
  for i in range(20) {
    let t = (i + 0.5) / 20
    let x = x0 + (x1 - x0) * t
    let yy = amp * calc.sin(t * 4 * calc.pi)
    let ch1 = seq.at(i)
    let ch2 = if ch1 == "A" { "T" } else if ch1 == "T" { "A" } else if ch1 == "C" { "G" } else { "C" }
    let col1 = if ch1 == "A" { C_A } else if ch1 == "T" { C_T } else if ch1 == "C" { C_C } else { C_G }
    let col2 = if ch2 == "A" { C_A } else if ch2 == "T" { C_T } else if ch2 == "C" { C_C } else { C_G }
    base(x, cy - yy - 16, ch1, col1)
    base(x, cy + yy + 16, ch2, col2)
  }
  T(P(150, 120), [DNA], size: 12pt)

  // 转录箭头
  draw.line(P(445, 190), P(445, 310), stroke: 5pt + black)
  draw.line(..(P(415, 290), P(475, 290), P(445, 330)), close: true, fill: black, stroke: none)
  T(P(300, 255), [转录], size: 10.5pt, anchor: "end")
  T(P(560, 255), [（核）], size: 10.5pt, anchor: "start")

  // ---------- mRNA 单链（中） ----------
  draw.line(P(230, 385), P(660, 385), stroke: 2.4pt + black)
  let mrna = ("A", "U", "G", "A", "A", "C", "G", "G", "A", "A", "G", "C", "A", "G", "U")
  for i in range(15) {
    let x = 245 + i * 28
    let ch = mrna.at(i)
    let col = if ch == "A" { C_A } else if ch == "U" { C_U } else if ch == "C" { C_C } else { C_G }
    base(x, 412, ch, col)
  }
  T(P(150, 400), [mRNA], size: 12pt)

  // 翻译箭头
  draw.line(P(445, 455), P(445, 575), stroke: 5pt + black)
  draw.line(..(P(415, 555), P(475, 555), P(445, 595)), close: true, fill: black, stroke: none)
  T(P(300, 520), [翻译], size: 10.5pt, anchor: "end")
  T(P(560, 520), [（核糖体）], size: 10.5pt, anchor: "start")

  // ---------- 蛋白质（氨基酸链，下） ----------
  T(P(160, 630), [蛋白质], size: 12pt)
  let aa = ("Met", "Thr", "Arg", "Lys", "Gln")
  for i in range(5) {
    let cx = 290 + i * 78
    draw.circle(P(cx, 630), radius: 0.42, fill: rgb("#3fbfa8"), stroke: 1.2pt + rgb("#1f6e60"))
    T(P(cx, 630), aa.at(i), size: 9.5pt)
    if i < 4 {
      draw.line(P(cx + 26, 630), P(cx + 52, 630), stroke: 1.4pt + black)
    }
  }

  // ---------- 图例（右） ----------
  let lx = 760
  base(lx, 95, "C", C_C)
  T(P(lx + 24, 95), [胞嘧啶], size: 10pt, anchor: "start")
  base(lx, 140, "G", C_G)
  T(P(lx + 24, 140), [鸟嘌呤], size: 10pt, anchor: "start")
  base(lx, 190, "A", C_A)
  T(P(lx + 24, 190), [腺苷], size: 10pt, anchor: "start")
  base(lx, 240, "T", C_T)
  T(P(lx + 24, 240), [胸腺嘧啶], size: 10pt, anchor: "start")
  base(lx, 290, "U", C_U)
  T(P(lx + 24, 290), [尿嘧啶], size: 10pt, anchor: "start")
  draw.circle(P(lx, 350), radius: 0.28, fill: rgb("#3fbfa8"), stroke: 1pt + rgb("#1f6e60"))
  T(P(lx + 24, 350), [氨基酸], size: 10pt, anchor: "start")
})
