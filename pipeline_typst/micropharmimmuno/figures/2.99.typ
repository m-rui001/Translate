// 图 2.99 —— 流感病毒的抗原漂变与抗原转变（中文重绘）
// (a) 抗原漂变：基因突变导致表面蛋白小变化；(b) 抗原转变：共感染导致基因重配
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1050
#let H = 540
#let wcm = 15
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#263845")
#let slate = rgb("#6f8494")
#let env = rgb("#f5e5b4")
#let env-d = rgb("#b3934b")
#let env-l = rgb("#fcf3d5")
#let rna-blue = rgb("#4a6ab0")
#let rna-purp = rgb("#8a5aa8")
#let rna-orange = rgb("#d9793a")
#let rna-deep = rgb("#c8503a")
#let orange = rgb("#e9a33c")
#let orange-d = rgb("#a5661c")
#let purple = rgb("#8c63b8")
#let purple-d = rgb("#5a397f")
#let green = rgb("#7fbf6a")
#let green-d = rgb("#3f7a31")
#let blue = rgb("#5aa6d6")
#let blue-d = rgb("#2f6f99")
#let teal = rgb("#45b3a6")
#let teal-d = rgb("#23776d")
#let gray = rgb("#8a97a1")
#let host-fill = rgb("#f7e3dc")
#let host-d = rgb("#c48d7c")

#let smooth(pts, close: false, fill: none, stroke: none) = {
  draw.catmull(..pts.map(p => P(p.at(0), p.at(1))), close: close, fill: fill, stroke: stroke)
}
#let lbl(x, y, s, anchor: "center", size: 9.6pt, fill: ink, weight: "bold") = {
  draw.content(P(x, y), anchor: anchor, text(size: size, weight: weight, fill: fill)[#s])
}
#let leader(x1, y1, x2, y2) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: slate.transparentize(15%), thickness: 0.9pt))
}
#let arrow(x1, y1, x2, y2, col: gray, th: 7pt) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: col, thickness: th),
    mark: (end: "stealth", scale: 0.75, fill: col))
}

// 单个刺突：kind = h（圆头血凝素）、n（方形神经氨酸酶）、tri（三角/变异血凝素）
#let spike(cx, cy, a, kind, col, dcol, r) = {
  let ca = calc.cos(a)
  let sa = calc.sin(a)
  let bx = cx + (r + 2) * ca
  let by = cy + (r + 2) * sa
  let hx = cx + (r + 19) * ca
  let hy = cy + (r + 19) * sa
  draw.line(P(bx, by), P(cx + (r + 12) * ca, cy + (r + 12) * sa),
    stroke: (paint: dcol, thickness: 2.6pt, cap: "round"))
  if kind == "h" {
    draw.circle(P(hx, hy), radius: 7.2 * u, fill: col, stroke: (paint: dcol, thickness: 1.2pt))
  } else if kind == "n" {
    draw.rect(P(hx - 6.2, hy - 6.2), P(hx + 6.2, hy + 6.2), radius: 0.06,
      fill: col, stroke: (paint: dcol, thickness: 1.2pt))
  } else {
    let px = -sa
    let py = ca
    let tip = (hx + 7 * ca, hy + 7 * sa)
    let b1 = (hx - 5 * ca + 6.5 * px, hy - 5 * sa + 6.5 * py)
    let b2 = (hx - 5 * ca - 6.5 * px, hy - 5 * sa - 6.5 * py)
    draw.line(P(tip.at(0), tip.at(1)), P(b1.at(0), b1.at(1)), P(b2.at(0), b2.at(1)),
      close: true, fill: col, stroke: (paint: dcol, thickness: 1.2pt))
  }
}

// 病毒颗粒：spike-fn(i, n) 返回 (kind, col, dcol)；rna 为各行颜色列表
#let virion(cx, cy, r, spike-fn, rna) = {
  draw.circle(P(cx, cy), radius: r * u, fill: env, stroke: (paint: env-d, thickness: 2.2pt))
  draw.circle(P(cx, cy), radius: (r - 7) * u, fill: env-l, stroke: (paint: env-d.transparentize(35%), thickness: 1pt))
  let n = 16
  for i in range(n) {
    let (kind, col, dcol) = spike-fn(i, n)
    spike(cx, cy, i / n * 2 * calc.pi, kind, col, dcol, r)
  }
  // 内部 RNA 片段
  let rows = 7
  let amp = r * 0.12
  for row in range(rows) {
    let yy = cy - (rows - 1) / 2 * (r * 0.115) + row * (r * 0.115)
    let half = r * (0.44 - calc.abs(row - (rows - 1) / 2) * 0.035)
    let col = rna.at(calc.rem(row, rna.len()))
    let pts = range(17).map(j => {
      let t = j / 16
      (cx - half + 2 * half * t, yy + amp * calc.sin(t * 5 * calc.pi + row * 0.5))
    })
    smooth(pts, stroke: (paint: col, thickness: 2.1pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 抗原漂变 =================
  lbl(245, 38, [(a) 抗原漂变], size: 13pt)
  draw.content(P(245, 62), anchor: "center", text(size: 9.2pt, fill: slate)[基因突变导致表面蛋白小变化])

  let hA = (0, orange, orange-d)
  let nA = (1, purple, purple-d)
  let mH = (2, green, green-d)
  // 病毒 A：橙色圆头 H + 紫色方形 N
  virion(135, 245, 66, (i, n) => { if calc.rem(i, 4) == 1 { nA } else { hA } },
    (rna-blue, rna-blue, rna-purp, rna-blue, rna-purp, rna-blue, rna-blue))
  lbl(118, 360, [病毒 A])

  // 突变株：部分 H 变为绿色三角形
  let mut-i = (2, 7, 12)
  virion(370, 245, 66, (i, n) => {
    if calc.rem(i, 4) == 1 { nA } else if i in mut-i { mH } else { hA }
  }, (rna-blue, rna-blue, rna-purp, rna-blue, rna-purp, rna-blue, rna-blue))
  lbl(392, 360, [病毒 A′（漂变株）])

  arrow(220, 245, 286, 245, col: rgb("#7c8b95"), th: 7pt)
  lbl(252, 218, [点突变], size: 9pt, fill: slate)

  // 标注
  lbl(78, 104, [神经氨酸酶（N）])
  leader(96, 116, 165, 186)
  lbl(252, 104, [血凝素（H）])
  leader(196, 116, 148, 180)
  lbl(405, 104, [突变血凝素])
  leader(392, 116, 386, 182)

  // 分隔线
  draw.line(P(486, 34), P(486, 500), stroke: (paint: rgb("#dde6ec"), thickness: 1.2pt))

  // ================= (b) 抗原转变 =================
  lbl(770, 38, [(b) 抗原转变], size: 13pt)
  draw.content(P(770, 62), anchor: "center", text(size: 9.2pt, fill: slate)[两种病毒共感染导致基因重配])

  let hB = (2, blue, blue-d)
  let nB = (1, teal, teal-d)

  // 病毒 A（上）：橙色 H + 紫色 N
  virion(585, 158, 50, (i, n) => { if calc.rem(i, 4) == 1 { nA } else { hA } },
    (rna-orange, rna-orange, rna-deep, rna-orange, rna-deep, rna-orange, rna-orange))
  lbl(548, 90, [病毒 A])
  leader(552, 100, 562, 118)

  // 病毒 B（下）：蓝色 H + 青绿色 N
  virion(585, 382, 50, (i, n) => { if calc.rem(i, 4) == 1 { nB } else { hB } },
    (rna-blue, rna-blue, rna-purp, rna-blue, rna-blue, rna-purp, rna-blue))
  lbl(548, 462, [病毒 B])
  leader(552, 450, 562, 430)

  // 宿主细胞（共感染）
  smooth(((706, 270), (712, 242), (738, 222), (768, 222), (792, 242), (798, 270),
          (792, 298), (768, 318), (738, 318), (712, 298)),
    close: true, fill: host-fill, stroke: (paint: host-d, thickness: 2pt))
  draw.circle(P(756, 270), radius: 25 * u, fill: rgb("#eed0c5"), stroke: (paint: host-d.transparentize(45%), thickness: 1.2pt))
  lbl(752, 265, [宿主细胞], size: 9.2pt)
  lbl(752, 284, [（共感染）], size: 8.2pt, weight: "regular")

  arrow(638, 185, 700, 236, col: rgb("#7c8b95"), th: 6.5pt)
  arrow(638, 355, 700, 304, col: rgb("#7c8b95"), th: 6.5pt)
  arrow(804, 270, 850, 270, col: rgb("#7c8b95"), th: 6.5pt)

  // 病毒 C（重配株）：蓝色 H（来自 B）+ 紫色 N（来自 A）
  virion(920, 270, 60, (i, n) => { if calc.rem(i, 4) == 1 { nA } else { hB } },
    (rna-orange, rna-blue, rna-orange, rna-blue, rna-orange, rna-blue, rna-orange))
  lbl(920, 362, [病毒 C（重配株）])

  // 标注
  lbl(982, 138, [H 来自病毒 B], anchor: "east", size: 9.2pt)
  leader(930, 150, 938, 194)
  lbl(982, 404, [N 来自病毒 A], anchor: "east", size: 9.2pt)
  leader(930, 392, 952, 336)
})
