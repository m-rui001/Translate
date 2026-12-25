// =====================================================================
// 图 1-1 —— “gedichte”（Tomas Schmit，1979，版次 48/100）(CeTZ 手绘矢量重绘)
// 原图：figures/fig1-1.png（769×543 px）
// 画面：手绘的 3×5 共 15 个矩形框；每一格底部有绿色锯齿状“生长”色块，
// 从左到右、逐格向上增高，表现“诗行/语言有机生长”的概念艺术效果。
// 顶部手写标题 gedichte（德语“诗”），左下版次 48/100，右下作者签名与年份。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 769
#let H = 543
#let u = 14 / W
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "de")
#let P(x, y) = (x * u, -y * u)

#let BG = rgb("#fbfbf8")
#let INK = rgb("#2a2a2a")
#let GRN = rgb("#7d9a3c")

#let t(x, y, body, size: 9pt, fill: INK, anchor: "center", style: "normal") = {
  draw.content(P(x, y), anchor: anchor, text(font: ("Times New Roman", "Noto Serif SC"), size: size, fill: fill, style: style, body))
}

// 单格矩形框 + 绿色锯齿生长块
// 参数：(左上 x, 左上 y, 宽, 高, 生长高度比例 0–0.9, 齿数, 种子)
#let box-cell(x, y, w, h, frac, teeth, seed) = {
  // 手绘感：边框略不规整，用四条独立线
  draw.rect(P(x, y), P(x + w, y + h), fill: rgb("#fdfdfb"), stroke: (paint: INK, thickness: 1.6pt))
  // 绿色生长块：底部一条锯齿上缘 + 向下填充
  let hh = h * frac
  let y0 = y + h - hh
  let pts = ()
  pts.push((x + 2, y + h - 2))
  pts.push((x + 2, y0 + hh * 0.45))
  for i in range(teeth) {
    let x1 = x + 2 + (w - 4) * i / teeth
    let x2 = x + 2 + (w - 4) * (i + 0.5) / teeth
    let x3 = x + 2 + (w - 4) * (i + 1) / teeth
    let amp = hh * (0.55 + 0.28 * calc.sin(seed + i * 1.9))
    pts.push((x1, y0 + hh * 0.45 + amp * 0.3))
    pts.push((x2, y0 + hh * 0.45 - amp * 0.35))
    pts.push((x3, y0 + hh * 0.45 + amp * 0.25))
  }
  pts.push((x + w - 2, y + h - 2))
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), fill: GRN.transparentize(12%), stroke: (paint: GRN.darken(18%), thickness: 1pt), close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: BG, stroke: none)

  // ---------- 顶部手写标题 gedichte ----------
  t(330, 52, [gedichte], size: 27pt, style: "italic")

  // ---------- 3 行 × 5 列矩形框 ----------
  // 每格宽度约 124 px，间距约 16 px；左侧起点约 52 px
  let x0 = 52
  let y0 = 82
  let bw = 123
  let bh = 78
  let gp = 17
  let row-y = (0, 100, 200)
  let fracs = (
    (0.22, 0.30, 0.26, 0.38, 0.44),
    (0.34, 0.42, 0.40, 0.52, 0.58),
    (0.48, 0.56, 0.60, 0.68, 0.74),
  )
  for r in range(3) {
    for c in range(5) {
      let f = fracs.at(r).at(c)
      box-cell(x0 + c * (bw + gp), y0 + r * (bh + 22), bw, bh, f, 9, r * 5 + c)
    }
  }
  // 第三行下方一条手绘横线（原图纸面底边线）
  draw.line(P(52, 352), P(696, 350), stroke: (paint: INK, thickness: 1.2pt))

  // ---------- 底部版次与签名 ----------
  t(60, 500, [48/100], size: 13pt, anchor: "west")
  t(690, 505, [tomas schmit 1979], size: 11pt, anchor: "east", style: "italic")
})
