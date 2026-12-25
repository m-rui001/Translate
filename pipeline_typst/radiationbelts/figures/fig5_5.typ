// =====================================================================
// 图 5.5 —— Cluster 观测与三维射线追踪得到的合唱波概率分布函数（CeTZ 重绘）
// 原图：pipeline_typst/radiationbelts/figures/fig5_5.png（1061×440 px）
// 左：观测（离散色块）；右：三维射线追踪（平滑）；纵轴地磁纬度 λ[°] 0–30，
// 横轴波法向角 θ（0–90°）；右侧色条为 PDF value（0.00–0.03）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 1061
#let H = 440
#let u = 16 / W
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)

// 橙色热图色带：t=0 白 → t=1 深橙
#let heat(t) = rgb(255, int(255 - 115 * t), int(255 - 190 * t))

#canvas({
  bg(W, H, u)

  // ============ 左面板：观测（像素化） ============
  let lx0 = 55
  let lx1 = 385
  let ly0 = 45
  let ly1 = 345
  draw.rect(P(lx0, ly0, u), P(lx1, ly1, u), fill: white, stroke: (paint: ink, thickness: lw(1.0, u)))
  // 离散小格：靠近上边界（λ 小）且 θ 小处取值高
  for i in range(0, 22) {
    for j in range(0, 12) {
      let fx = (i + 0.5) / 22
      let fy = (j + 0.5) / 12   // 0 底部（λ=30）→ 1 顶部（λ=0）
      let lam = (1 - fy) * 30
      let t = calc.max(0, 1 - lam / 22) * calc.exp(-((fx - 0.18) / 0.28) * ((fx - 0.18) / 0.28))
      let vv = calc.min(1, t * (0.6 + 0.6 * calc.exp(-((fx - 0.5) / 0.25) * ((fx - 0.5) / 0.25))))
      let w = (lx1 - lx0) / 22
      let h = (ly1 - ly0) / 12
      draw.rect(P(lx0 + i * w + 1, ly0 + j * h + 1, u), P(lx0 + (i + 1) * w - 1, ly0 + (j + 1) * h - 1, u),
        fill: heat(vv * 0.8), stroke: none)
    }
  }
  // 左面板 y 轴刻度（原图左侧被裁切，保留 λ 标签）
  for lam in (0, 10, 20, 30) {
    let yy = ly0 + lam / 30 * (ly1 - ly0)
    draw.line(P(lx0, yy, u), P(lx0 + 6 * u, yy, u), stroke: (paint: ink, thickness: lw(0.8, u)))
    draw.content(P(lx0 + 26, yy, u), anchor: "center", text(font: pfont, size: 7pt)[#lam])
  }
  draw.content(P(lx0 - 10, (ly0 + ly1) / 2, u), anchor: "center", rotate(-90deg, reflow: true,
    text(font: pfont, size: 9pt)[$λ$ \[°\]]))
  draw.content(P(lx0 + 40, ly1 + 22, u), anchor: "center", text(font: pfont, size: 9pt)[Cluster 观测])

  // ============ 右面板：三维射线追踪（平滑） ============
  let rx0 = 470
  let rx1 = 800
  let ry0 = 45
  let ry1 = 345
  draw.rect(P(rx0, ry0, u), P(rx1, ry1, u), fill: white, stroke: (paint: ink, thickness: lw(1.0, u)))
  // 平滑热图：分层椭圆色斑叠在网格上（多层半透明近似）
  for k in range(0, 14) {
    let t = k / 14
    let col = heat(1 - t * 0.85)
    let cx = rx0 + 0.22 * (rx1 - rx0) + t * 0.10 * (rx1 - rx0)
    let cy = ry0 + (1 - t * 0.82) * (ry1 - ry0) * 0.75 + 6
    oval(cx, cy, (rx1 - rx0) * (0.45 - t * 0.28), (ry1 - ry0) * (0.52 - t * 0.36), u, fill: col, color: none, w: 0pt)
  }
  // 覆盖若干网格细线模拟填色块
  for lam in (0, 10, 20, 30) {
    let yy = ry0 + lam / 30 * (ry1 - ry0)
    draw.line(P(rx0, yy, u), P(rx1, yy, u), stroke: (paint: rgb("#d8c8b8"), thickness: lw(0.4, u)))
    draw.content(P(rx0 - 12, yy, u), anchor: "east", text(font: pfont, size: 8pt)[#lam])
  }
  draw.line(P(rx0, ry0, u), P(rx0, ry1, u), stroke: (paint: ink, thickness: lw(1.0, u)))
  draw.line(P(rx0, ry1, u), P(rx1, ry1, u), stroke: (paint: ink, thickness: lw(1.0, u)))
  draw.content(P(rx0 - 34, (ry0 + ry1) / 2, u), anchor: "center", rotate(-90deg, reflow: true,
    text(font: pfont, size: 8pt)[$λ$ \[°\]]))
  draw.content(P(rx0 + 50, ry1 + 22, u), anchor: "center", text(font: pfont, size: 9pt)[三维射线追踪])
  // 横轴刻度（θ 0–90）
  for th in (0, 30, 60, 90) {
    let xx = lx0 + th / 90 * (lx1 - lx0)
    draw.line(P(xx, ly1, u), P(xx, ly1 + 5 * u, u), stroke: (paint: ink, thickness: lw(0.8, u)))
    draw.content(P(xx, ly1 + 16, u), anchor: "center", text(font: pfont, size: 7pt)[#th])
  }
  draw.content(P((lx0 + lx1) / 2, ly1 + 34, u), anchor: "center", text(font: pfont, size: 9pt)[$θ$ \[°\]])

  // ============ 右侧色条 ============
  let cbx = 900
  let cby = 45
  let cbh = 290
  for k in range(0, 30) {
    let t = k / 30
    draw.rect(P(cbx, cby + k * cbh / 30, u), P(cbx + 26, cby + (k + 1) * cbh / 30, u),
      fill: heat(t), stroke: none)
  }
  draw.rect(P(cbx, cby, u), P(cbx + 26, cby + cbh, u), fill: none, stroke: (paint: ink, thickness: lw(0.8, u)))
  draw.content(P(cbx + 46, cby - 14, u), anchor: "west", text(font: pfont, size: 8pt)[PDF 值])
  for (v, lab) in ((0.03, "0.03"), (0.02, "0.02"), (0.01, "0.01"), (0.00, "0.00")) {
    let yy = cby + (0.03 - v) / 0.03 * cbh
    draw.line(P(cbx + 26, yy, u), P(cbx + 31, yy, u), stroke: (paint: ink, thickness: lw(0.8, u)))
    draw.content(P(cbx + 35, yy, u), anchor: "west", text(font: pfont, size: 8pt)[#lab])
  }
})
