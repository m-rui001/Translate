// ============================================================
// 图 4-4：明暗交界线问题在实际渲染中的表现（2 排 × 4 列对比示意）
// 原图（渲染对比）未从源 PDF 正确提取，此处为保留版式与标签的矢量示意。
// ============================================================
#set page(width: 850pt, height: 352pt, margin: 0pt)
#set text(font: ("Noto Sans SC", "Arial"), lang: "zh", region: "cn", size: 15pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)

#let bg = rgb("#2c3138")
#let base = rgb("#6f7780")
#let mid = rgb("#9aa2aa")
#let lite = rgb("#d8dde1")
#let hi = rgb("#f4f6f7")

// 画一个受左上方光照的球；defect: true 时在明暗交界线处加锯齿状伪影
#let sphere(cx, cy, r, defect: false, glow: true) = {
  if glow {
    draw.circle(P(cx, cy), radius: r + 6, fill: rgb("#3c434c"), stroke: none)
  }
  draw.circle(P(cx, cy), radius: r, fill: base, stroke: none)
  draw.circle(P(cx - r * 0.10, cy - r * 0.10), radius: r * 0.86, fill: mid, stroke: none)
  draw.circle(P(cx - r * 0.24, cy - r * 0.24), radius: r * 0.56, fill: lite, stroke: none)
  draw.circle(P(cx - r * 0.34, cy - r * 0.36), radius: r * 0.24, fill: hi, stroke: none)
  if defect {
    // 灰度交界处的锯齿状伪影（沿球体右下缘的暗色锯齿）
    let pts = ()
    let n = 11
    for k in range(n + 1) {
      let a = (-12 + k * 9.4) * 1deg
      let rr = r * (if calc.even(k) { 0.90 } else { 0.99 })
      pts.push((cx + rr * calc.cos(a), cy + rr * calc.sin(a)))
    }
    for k in range(n) {
      let a0 = (-12 + k * 9.4) * 1deg
      let a1 = (-12 + (k + 1) * 9.4) * 1deg
      let rr = r * (if calc.even(k) { 0.92 } else { 1.00 })
      let p0 = (cx + rr * calc.cos(a0), cy + rr * calc.sin(a0))
      let p1 = (cx + rr * calc.cos(a1), cy + rr * calc.sin(a1))
      draw.line(P(p0.at(0), p0.at(1)), P(p1.at(0), p1.at(1)), stroke: 2.6pt + rgb("#121418"))
    }
  }
}

#let panel(x, y, w: 170, h: 120, label: "", defect: false, glow: true) = {
  draw.rect(P(x, y), P(x + w, y + h), fill: bg, stroke: none, radius: 2pt)
  sphere(x + w / 2, y + h / 2 + 2, 40, defect: defect, glow: glow)
  draw.content(P(x + w / 2, y + h + 20), anchor: "center", text(size: 14.5pt)[#label])
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(850, 352), fill: white, stroke: none)

  let xs = (35, 230, 425, 620)
  // 上排：无凹凸贴图。左两幅仅聚光灯直接光照（无修正），右两幅含全局光照与环境贴图（本文方法）
  for (c, x) in xs.enumerate() {
    let ours = c >= 2
    panel(x, 34, label: if ours { "本文方法" } else { "无修正" }, defect: not ours, glow: ours)
  }
  // 下排：应用凹凸贴图
  for (c, x) in xs.enumerate() {
    let ours = c >= 2
    panel(x, 200, label: if ours { "本文方法" } else { "无修正" }, defect: not ours, glow: ours)
  }
  draw.content(P(420, 18), anchor: "center", text(size: 14pt, fill: rgb("#444"))[上排：无凹凸贴图　下排：应用凹凸贴图])
})
