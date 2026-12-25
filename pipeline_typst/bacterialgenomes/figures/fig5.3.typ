// =====================================================================
// 图 5.3 —— 阻遏与激活的四种机制（示意图）
// 原图：pipeline_typst/bacterialgenomes/figures/fig5.3.png（1571×937）
// (A) 阻遏：空间位阻阻挡 RNAP；DNA 成环阻挡 RNAP。
// (B) 激活：通过相互作用界面吸引 RNAP；通过改变 DNA 构象促进转录。
// 蛋白丝带结构以彩色曲线示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1571
#set page(width: W * 1cm, height: 937 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let mag = rgb("#c2185b")
#let steel = rgb("#5c6bc0")
#let green = rgb("#2e7d32")
#let orange = rgb("#ef6c00")

#let ribbon(cx, cy, rx, ry, cols, n) = {
  for k in range(n) {
    let col = cols.at(calc.rem(k, cols.len()))
    let yb = cy - ry + (k + 0.5) * (2 * ry / n)
    let amp = 5 + 4 * calc.sin(k * 1.7)
    let prev = none
    for i in range(0, 40) {
      let t = i / 39
      let xx = cx - rx + 2 * rx * t
      let yy = yb + amp * calc.sin((t * 1080 + k * 74.5) * 1deg)
      if prev != none { draw.line(P(..prev), P(xx, yy), stroke: 1.3pt + col) }
      prev = (xx, yy)
    }
  }
}

#let rnap(cx, cy, s: 1) = {
  draw.circle(P(cx, cy), radius: (150 * s * u * 1cm, 78 * s * u * 1cm), fill: rgb("#f4f6ff"), stroke: 1.2pt + rgb("#3949ab"))
  ribbon(cx - 40 * s, cy - 8 * s, 55 * s, 55 * s, (mag, rgb("#d81b60")), 9)
  ribbon(cx + 40 * s, cy, 75 * s, 50 * s, (steel, rgb("#3f51b5")), 12)
  draw.circle(P(cx - 205 * s, cy + 22 * s), radius: 20 * s * u * 1cm, stroke: 1pt + rgb("#3949ab"), fill: white)
  draw.circle(P(cx - 175 * s, cy + 50 * s), radius: 16 * s * u * 1cm, stroke: 1pt + rgb("#3949ab"), fill: white)
  ribbon(cx - 205 * s, cy + 22 * s, 11 * s, 10 * s, (mag, steel), 3)
  ribbon(cx - 175 * s, cy + 50 * s, 9 * s, 8 * s, (mag, steel), 2)
  draw.line(P(cx - 250 * s, cy - 52 * s), P(cx - 130 * s, cy - 10 * s), stroke: 1pt + rgb("#3949ab"))
}

#let dna(x0, y0, x1, y1, amp: 15, turns: 14) = {
  for off in (0, 14) {
    let prev = none
    for i in range(0, 101) {
      let t = i / 100
      let xx = x0 + (x1 - x0) * t
      let yy = y0 + (y1 - y0) * t + amp * calc.sin((t * turns * 360 + off * 0.42) * 1deg)
      if prev != none { draw.line(P(..prev), P(xx, yy), stroke: 1.5pt + green) }
      prev = (xx, yy)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1571, 937), fill: white, stroke: none)

  // ================= (A) =================
  draw.content(P(56, 22), text(size: 16pt, weight: "bold")[(A)], anchor: "north-west")
  // 左：空间位阻
  rnap(660, 130, s: 0.72)
  draw.line(P(650, 218), P(650, 320), stroke: 1.2pt)
  draw.line(P(650, 320), P(642, 306), stroke: 1.2pt)
  draw.line(P(650, 320), P(658, 306), stroke: 1.2pt)
  // 红色叉号
  draw.circle(P(650, 270), radius: 29pt, fill: rgb("#e57373"), stroke: 1.5pt + rgb("#c62828"))
  draw.line(P(636, 256), P(664, 284), stroke: 3pt + white)
  draw.line(P(664, 256), P(636, 284), stroke: 3pt + white)
  dna(50, 370, 650, 330, amp: 13, turns: 10)
  // 启动子盒
  draw.rect(P(420, 336), P(520, 372), radius: 6pt, fill: rgb(100, 181, 246, 50%), stroke: 1pt + rgb("#42a5f5"))
  draw.rect(P(530, 332), P(640, 368), radius: 6pt, fill: rgb(100, 181, 246, 50%), stroke: 1pt + rgb("#42a5f5"))
  // 红框三角形阻遏蛋白
  draw.line(P(492, 300), P(590, 300), P(590, 378), close: true, stroke: 2pt + rgb("#b71c1c"))
  ribbon(540, 330, 30, 26, (mag, steel, rgb("#d81b60")), 5)
  draw.content(P(330, 422), text(size: 11pt)[阻遏蛋白通过空间位阻阻断 RNAP], anchor: "center")

  // 右：DNA 成环
  rnap(1150, 130, s: 0.72)
  draw.line(P(1140, 218), P(1140, 320), stroke: 1.2pt)
  draw.line(P(1140, 320), P(1132, 306), stroke: 1.2pt)
  draw.line(P(1140, 320), P(1148, 306), stroke: 1.2pt)
  draw.circle(P(1140, 270), radius: 29pt, fill: rgb("#e57373"), stroke: 1.5pt + rgb("#c62828"))
  draw.line(P(1126, 256), P(1154, 284), stroke: 3pt + white)
  draw.line(P(1154, 256), P(1126, 284), stroke: 3pt + white)
  // DNA 环
  let prev = none
  for i in range(0, 121) {
    let t = i / 120
    let ang = t * 2 * 3.14159
    let xx = 1150 + 170 * calc.sin(ang) + 30 * calc.sin(4 * ang)
    let yy = 470 - 90 * calc.cos(ang) + 24 * calc.sin(3 * ang)
    if prev != none { draw.line(P(..prev), P(xx, yy), stroke: 1.5pt + green) }
    prev = (xx, yy)
  }
  // 第二股
  let prev2 = none
  for i in range(0, 121) {
    let t = i / 120
    let ang = t * 2 * 3.14159
    let xx = 1150 + 170 * calc.sin(ang) + 30 * calc.sin(4 * ang) + 12 * calc.cos(ang * 11)
    let yy = 470 - 90 * calc.cos(ang) + 24 * calc.sin(3 * ang)
    if prev2 != none { draw.line(P(..prev2), P(xx, yy), stroke: 1.3pt + rgb("#66bb6a")) }
    prev2 = (xx, yy)
  }
  // 红框菱形阻遏蛋白
  draw.line(P(1110, 390), P(1180, 390), P(1180, 470), P(1110, 470), close: true, stroke: 2pt + rgb("#b71c1c"))
  ribbon(1145, 430, 28, 26, (mag, steel), 4)
  draw.rect(P(940, 490), P(1060, 526), radius: 6pt, fill: rgb(100, 181, 246, 50%), stroke: 1pt + rgb("#42a5f5"))
  draw.content(P(1330, 394), text(size: 10.5pt)[阻遏蛋白阻断 RNAP], anchor: "center")
  draw.content(P(1330, 430), text(size: 10.5pt)[通过 DNA 成环], anchor: "center")

  // ================= (B) =================
  draw.content(P(56, 540), text(size: 16pt, weight: "bold")[(B)], anchor: "north-west")
  // 左：吸引 RNAP
  rnap(650, 650, s: 0.72)
  dna(40, 790, 760, 720, amp: 13, turns: 12)
  draw.rect(P(420, 726), P(520, 762), radius: 6pt, fill: rgb(100, 181, 246, 50%), stroke: 1pt + rgb("#42a5f5"))
  draw.rect(P(530, 722), P(640, 758), radius: 6pt, fill: rgb(100, 181, 246, 50%), stroke: 1pt + rgb("#42a5f5"))
  // 绿框三角形激活蛋白 + 接触界面
  draw.line(P(130, 700), P(205, 690), P(180, 770), close: true, stroke: 2pt + rgb("#2e7d32"))
  ribbon(165, 722, 28, 24, (orange, steel), 5)
  draw.line(P(205, 718), P(470, 705), stroke: 1pt + rgb("#666666"))
  draw.line(P(205, 722), P(470, 710), stroke: 1pt + rgb("#666666"))
  draw.content(P(370, 842), text(size: 9.5pt)[激活蛋白通过以下方式启动转录：], anchor: "center")
  draw.content(P(370, 874), text(size: 9.5pt)[与多个界面之一互作以招募 RNAP], anchor: "center")
  

  // 右：改变 DNA 构象
  rnap(1180, 650, s: 0.72)
  dna(800, 700, 1290, 770, amp: 12, turns: 7)
  draw.rect(P(1080, 746), P(1180, 782), radius: 6pt, fill: rgb(100, 181, 246, 50%), stroke: 1pt + rgb("#42a5f5"))
  draw.rect(P(1190, 742), P(1290, 778), radius: 6pt, fill: rgb(100, 181, 246, 50%), stroke: 1pt + rgb("#42a5f5"))
  draw.line(P(990, 720), P(1060, 760), P(1000, 806), close: true, stroke: 2pt + rgb("#2e7d32"))
  ribbon(1015, 752, 28, 24, (orange, steel), 5)
  draw.line(P(800, 760), P(1290, 760), stroke: 1pt + rgb("#555555"))
  draw.content(P(1310, 842), text(size: 9.5pt)[激活蛋白通过以下方式启动转录：], anchor: "center")
  draw.content(P(1310, 874), text(size: 9.5pt)[或改变 DNA 构象], anchor: "center")
})
