// 图 3.23 不同锈蚀率试件裂缝分布：a 试验裂缝形态（灰阶示意）；b 数值模拟损伤云图
#set page(width: 15cm, height: 9.78cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.6pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 9.78)

  // ---------- (a) 5 个试件的侧面裂缝照片（灰阶示意，按锈蚀率递增） ----------
  let tags = ("C-1", "C-2", "C-3", "C-4", "C-5")
  for i in range(5) {
    let x = 0.85 + i * 2.72
    let y = 5.4
    let w = 2.35
    let h = 3.3
    rect((x, y), (x + w, y + h), fill: luma(240), stroke: 0.45pt + lgray)
    // 混凝土梁侧面
    rect((x + 0.1, y + 0.35), (x + w - 0.1, y + h - 0.35), fill: luma(215), stroke: 0.5pt + mgray)
    // 底部钢绞线位置
    line((x + 0.15, y + 0.62), (x + w - 0.15, y + 0.62), stroke: 0.7pt + luma(80), dash: "dashed")
    // 裂缝（随试件编号增多）
    let nc = 3 + i * 2
    for j in range(nc) {
      let cx = x + 0.35 + j * (w - 0.7) / calc.max(1, nc - 1)
      wavy((cx, y + 0.62), (cx + 0.04, y + h - 0.42), amp: 0.03, n: 7, seed: i * 7 + j, th: 0.7pt)
    }
    lbl(x + w / 2, y + h + 0.16, tags.at(i), size: 7.4pt)
  }
  lbl(7.45, 9.5, [(a)], size: 9.5pt)

  // ---------- (b) 5 个数值模型的损伤云图（块体带彩色带） ----------
  let contours = (
    (((0.15, 0.3), (0.5, 0.45), (0.7, 0.5)), 0.9),
    (((0.1, 0.25), (0.4, 0.5), (0.75, 0.5)), 0.85),
    (((0.08, 0.22), (0.35, 0.5), (0.7, 0.5)), 0.8),
    (((0.05, 0.2), (0.35, 0.5), (0.65, 0.5)), 0.7),
    (((0.03, 0.15), (0.3, 0.5), (0.6, 0.5)), 0.55),
  )
  for i in range(5) {
    let x = 0.85 + i * 2.72
    let y = 1.15
    let w = 2.35
    let h = 3.0
    // 块体（三维斜二测：前面矩形 + 顶面/右侧面）
    let dx = 0.35
    let dy = 0.28
    // 损伤分布：沿跨中向下（底部钢绞线处色带更宽）
    // 以竖向分段色带近似云图（底部高损伤 → 顶部低损伤）
    for row in range(15) {
      let t = row / 14
      let v = if t < 0.35 { 0.95 - (0.35 - t) * 0.5 } else { 0.75 * (1 - (t - 0.35) / 0.65) }
      // 中段下凹的损伤带更明显
      rect((x, y + t * h), (x + w, y + (t + 1 / 14) * h), fill: jet(v), stroke: none)
    }
    // 侧面/顶面（浅灰白透明）
    poly(((x + w, y), (x + w + dx, y + dy), (x + w + dx, y + h + dy), (x + w, y + h)), fill: luma(248), col: ink, th: 0.4pt, close: true)
    poly(((x, y + h), (x + dx, y + h + dy), (x + w + dx, y + h + dy), (x + w, y + h)), fill: luma(252), col: ink, th: 0.4pt, close: true)
    rect((x, y), (x + w, y + h), stroke: 0.55pt + ink, fill: none)
    // 裂缝线
    let nc = 3 + i * 2
    for j in range(nc) {
      let cx = x + 0.35 + j * (w - 0.7) / calc.max(1, nc - 1)
      wavy((cx, y + 0.15), (cx + 0.03, y + h * 0.8), amp: 0.025, n: 6, seed: 50 + i * 7 + j, th: 0.55pt)
    }
    lbl(x + w / 2, y - 0.25, tags.at(i), size: 7.4pt)
  }
  // 色条（右端）
  colorbar(14.0, 1.15, 0.22, 3.0, 0, 1, title: [损伤变量], n: 30, ticks: (0, 0.25, 0.5, 0.75, 1.0), fs: 5.4pt)
  lbl(7.45, 5.1, [(b)], size: 9.5pt)
})
