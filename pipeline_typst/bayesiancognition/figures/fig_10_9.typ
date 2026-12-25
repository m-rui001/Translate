// 图 10.9 —— d-MCMC 人脸相似性实验流程与特征脸（原图 1040×718）
#import "_kit.typ": *
#let W = 1040
#let H = 718
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle, ellipse) = (K.rect, K.txt, K.ln, K.circle, K.ellipse)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 画一个简笔灰度人脸（用于矩阵、图节点和实验屏幕）
    let face(x, y, w, h, shade: 0) = {
      let g = rgb("#c8c8c8").darken(shade * 8%)
      rect(x, y, x + w, y + h, fill: g, stroke: st(ink, 0.5pt))
      let cx = x + w / 2; let cy = y + h / 2
      (K.ellipse)(cx, cy, w * 0.36, h * 0.44, fill: rgb("#e0e0e0").darken(shade * 8%), stroke: none)
      // 眼、鼻、嘴
      (K.ellipse)(cx - w * 0.14, cy - h * 0.08, w * 0.07, h * 0.04, fill: rgb("#555555"))
      (K.ellipse)(cx + w * 0.14, cy - h * 0.08, w * 0.07, h * 0.04, fill: rgb("#555555"))
      (K.curve)(((cx - w * 0.04, cy - h * 0.02), (cx, cy + h * 0.10), (cx + w * 0.04, cy - h * 0.02)), stroke: st(rgb("#777777"), 0.7pt))
      (K.curve)(((cx - w * 0.16, cy + h * 0.18), (cx, cy + h * 0.26), (cx + w * 0.16, cy + h * 0.18)), stroke: st(rgb("#555555"), 1.0pt))
    }
    // (a) 数据库
    txt(20, 36, [(一只)], size: 9.5pt)
    for i in range(5) {
      face(54 + i * 22, 62 + i * 14, 48, 58, shade: i)
    }
    txt(132, 186, [组装], size: 9pt); txt(132, 202, [数据库的], size: 9pt); txt(132, 218, [项目], size: 9pt)
    // (b) 相似性矩阵 4x4
    txt(224, 36, [(b)], size: 9.5pt)
    let mx = 270; let my = 60; let cw = 50
    for i in range(4) { face(330 + i * 46, 40, 32, 40, shade: i); face(252, 112 + i * 46, 32, 40, shade: i) }
    let vals = ((1, 0.7, 0.5, 0.6), (0.7, 1, 0.6, 0.1), (0.5, 0.6, 1, 0.4), (0.6, 0.1, 0.4, 1))
    for r in range(4) { for c in range(4) {
      let x = 330 + c * 46; let y = 112 + r * 46
      rect(x, y, x + 46, y + 46, fill: white, stroke: st(ink, 0.8pt))
      txt(x + 14, y + 24, str(vals.at(r).at(c)), size: 7.5pt)
      // 行列分隔
    }}
    txt(330 + 2 * 46, 46, [⋯], size: 14pt)
    txt(400, 298, [量化], size: 9pt); txt(400, 314, [相似度], size: 9pt)
    txt(252, 330, [⋮], size: 12pt)
    // (c) 近邻图
    txt(520, 36, [(c)], size: 9.5pt)
    let nodes = ((552, 92), (688, 72), (556, 162), (644, 148), (714, 176), (588, 226), (680, 232), (760, 214), (698, 286), (762, 302))
    let edges = ((0,1),(0,2),(0,3),(1,2),(1,3),(1,4),(2,3),(2,5),(3,4),(3,5),(3,6),(4,6),(4,7),(5,6),(5,8),(6,7),(6,8),(6,9),(7,9),(8,9))
    for (a, b) in edges { ln(nodes.at(a), nodes.at(b), stroke: st(rgb("#777777"), 0.7pt)) }
    for (i, (x, y)) in nodes.enumerate() { face(x - 17, y - 21, 34, 42, shade: i) }
    // 两个虚线圆圈标注 Current / Proposal
    for (cx, cy, lab, col) in ((650, 262, [当前], rgb("#555555")), (708, 348, [提议], rgb("#d02020"))) {
      for a in range(0, 360, step: 24) {
        let a0 = a * 1deg; let a1 = (a + 12) * 1deg
        ln((cx + 34 * calc.cos(a0), cy + 30 * calc.sin(a0)), (cx + 34 * calc.cos(a1), cy + 30 * calc.sin(a1)), stroke: st(col, 1.0pt))
      }
    }
    txt(650, 300, [当前], size: 7.5pt, fill: rgb("#555555")); txt(708, 382, [提议], size: 7.5pt, fill: rgb("#d02020"))
    txt(736, 410, [运行 “B-], size: 8.5pt); txt(736, 426, [匹配” 至], size: 8.5pt)
    txt(736, 442, [获得图的], size: 8.5pt); txt(736, 458, [N 个邻居], size: 8.5pt)
    // (d) 实验屏幕
    txt(860, 36, [(d)], size: 9.5pt)
    rect(876, 52, 1032, 206, fill: white, stroke: st(ink, 1.0pt))
    face(892, 80, 58, 72, shade: 0); face(966, 80, 58, 72, shade: 2)
    txt(954, 68, [实验屏幕:], size: 8.5pt)
    txt(954, 190, [哪个面孔看起来更多高兴?], size: 7.8pt)
    txt(944, 240, [运行 d-MCMCP], size: 8.5pt); txt(944, 256, [实验], size: 8.5pt)
    // (e) 四个特征脸
    txt(20, 386, [(e)], size: 9.5pt)
    let titles = ([特征脸], [U6], [U16], [G6])
    for k in range(4) {
      let x0 = 88 + k * 238
      txt(x0 + 85, 392, titles.at(k), size: 9.5pt)
      // 灰度渐变特征脸（用多层椭圆淡影示意）
      rect(x0, 412, x0 + 172, 168, fill: rgb("#f0f0f0"), stroke: st(ink, 0.8pt))
      let shade = 0.0
      for j in range(6) {
        let g = rgb("#b8b8b8").lighten(j * 4%)
        (K.ellipse)(x0 + 86, 500, 62 - j * 6, 74 - j * 7, fill: g, stroke: none)
      }
      (K.ellipse)(x0 + 86, 500, 48, 68, fill: rgb("#c8c8c8"), stroke: none)
      // 五官
      (K.ellipse)(x0 + 62, 480, 20, 9, fill: rgb("#9a9a9a")); (K.ellipse)(x0 + 110, 480, 20, 9, fill: rgb("#9a9a9a"))
      (K.curve)(((x0 + 72, 540), (x0 + 86, 552), (x0 + 100, 540)), stroke: st(rgb("#888888"), 2.0pt))
      (K.ellipse)(x0 + 86, 512, 9, 16, fill: rgb("#a8a8a8"))
      if k >= 2 {
        (K.ellipse)(x0 + 62, 480, 8, 4, fill: rgb("#555555")); (K.ellipse)(x0 + 110, 480, 8, 4, fill: rgb("#555555"))
      }
    }
  })
}
