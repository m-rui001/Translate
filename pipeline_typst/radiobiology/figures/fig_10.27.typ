// =====================================================================
// 图 10.27 —— 空间飞行相关条件（微重力等）对微生物致病性/毒力/
// 生物膜形成的影响：中央浅紫星形 + 内含三行标题，周围 8 个紫色
// 星形节点，各为物种（斜体）与表型/基因。
// 原图：fig_10.27.png（934×782 px）
// 纯 CeTZ：多角星形、连线、文字全部矢量绘制，逐条重现。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 934
#let H = 782
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Helvetica", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let T(x, y, s, size: 8pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let purple = rgb("#994c9a")
#let lpurple = rgb("#c69dc7")
#let linec = rgb("#8a6a9a")

// 多角星（n 个尖角，内径 = inner * r）
#let star(cx, cy, r, inner: 0.78, n: 14, fill: purple) = {
  let pts = ()
  for i in range(2 * n) {
    let a = (-90 + i * 180 / n) * 1deg
    let rr = if calc.rem(i, 2) == 0 { r } else { r * inner }
    pts.push(P(cx + rr * calc.cos(a), cy + rr * calc.sin(a)))
  }
  draw.line(..pts, close: true, fill: fill, stroke: none)
}

// 节点文字：rows 为 (文本, 是否斜体)
#let label(cx, cy, rows, size: 8.2pt) = {
  let n = rows.len()
  let lh = 24
  let y0 = cy - (n - 1) * lh / 2
  for i in range(n) {
    let (s, it) = rows.at(i)
    let st = if it { text(style: "italic", size: size)[#s] } else { text(style: "normal", size: size)[#s] }
    draw.content(P(cx, y0 + i * lh), st, anchor: "center")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 各节点中心（用于连线） =================
  let nodes = (
    (150, 135, 128),   // S. cerevisiae
    (450, 120, 135),   // C. albicans
    (790, 135, 125),   // Salmonella
    (130, 355, 118),   // B. cereus
    (800, 360, 118),   // P. aeruginosa
    (155, 585, 138),   // D. radiodurans
    (450, 660, 120),   // K. pneumonia
    (710, 600, 118),   // S. aureus
  )
  // 中央到各节点的辐射连线（先画线、后盖星形）
  for (nx, ny, nr) in nodes {
    draw.line(P(450, 370), P(nx, ny), stroke: (paint: linec, thickness: 1.4pt))
  }

  // ================= 中央星形与内圆 =================
  star(450, 368, 172, inner: 0.80, n: 14, fill: lpurple)
  draw.circle(P(450, 368), radius: 110 * u, fill: purple, stroke: none)
  T(450, 340, [致病性], size: 10.5pt, weight: "bold")
  T(450, 390, [毒力], size: 10.5pt, weight: "bold")
  T(450, 440, [生物膜形成], size: 10.5pt, weight: "bold")

  // ================= 8 个外围节点 =================
  for (nx, ny, nr) in nodes {
    star(nx, ny, nr, inner: 0.78, n: 14, fill: purple)
  }

  // --- 左上：S. cerevisiae ---
  label(150, 135, (
    ("S. cerevisiae", true),
    ("出芽异常", false),
    ("与细胞聚集", false),
    ("BUD5, BUD25, RAX", false),
    ("Dse", false),
  ))
  // --- 上中：C. albicans ---
  label(450, 120, (
    ("C. albicans", true),
    ("出芽异常与", false),
    ("细胞聚集", false),
    ("酵母壁蛋白", false),
    ("YWP1", false),
    ("菌丝特异性 HWP1", false),
    ("RAX, Dse", false),
  ), size: 8pt)
  // --- 右上：Salmonella ---
  label(790, 135, (
    ("Salmonella", true),
    ("生物膜产生", false),
    ("Fur, LysR, Hfq", false),
    ("wca/wza, ompA fimH,", false),
    ("运动基因", false),
  ))
  // --- 左中：B. cereus ---
  label(130, 355, (
    ("B. cereus", true),
    ("毒力增强", false),
    ("非溶血性", false),
    ("肠毒素 nhe", false),
  ))
  // --- 右中：P. aeruginosa ---
  label(800, 360, (
    ("P. aeruginosa", true),
    ("毒力因子：", false),
    ("凝集素 lecA/lecB", false),
    ("几丁质酶 chiC", false),
    ("鼠李糖脂", false),
    ("生成 rhlA", false),
  ), size: 8pt)
  // --- 左下：D. radiodurans ---
  label(155, 585, (
    ("D. radiodurans", true),
    ("积累生物膜相关", false),
    ("化合物硬脂酸", false),
  ))
  // --- 下中：K. pneumonia ---
  label(450, 660, (
    ("K. pneumonia", true),
    ("生物膜形成能力", false),
    ("增强", false),
  ))
  // --- 右下：S. aureus ---
  label(710, 600, (
    ("S. aureus", true),
    ("低剪切响应", false),
    ("Hfq 及其", false),
    ("调控基因", false),
  ))
})
