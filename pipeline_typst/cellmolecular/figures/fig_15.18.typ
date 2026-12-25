// 图 15.18 自动测序色谱峰图（Sanger 测序）
#import "_kit.typ": *

#fig(1115, 477, (u, P) => {
  // 上半部黑色背景，下半部白色
  rect(P(0, 0), P(1115, 208), fill: rgb(0, 0, 0), color: rgb(0, 0, 0), lw: 0.1pt)
  rect(P(0, 208), P(1115, 477), fill: white, color: white, lw: 0.1pt)
  // 碱基序列（原图显示约 44 个碱基，A/G 绿色、T 红色、C 蓝色）
  let seq = "GATCCCCGTCATTTCCCTCCTTAAACCCATCAACACCA"
  let x0 = 18.0
  let dx = 24.2
  for (i, ch) in seq.clusters().enumerate() {
    let col = if ch == "T" { rgb(210, 30, 30) } else if ch == "C" { rgb(20, 40, 220) } else { rgb(20, 170, 60) }
    txt(P(x0 + i * dx, 203), ch, size: fpt(23, u), weight: "bold", fill: col)
  }
  // 色谱峰：每个碱基位置对应一个高斯峰，按碱基类型决定颜色与高度
  let base = 468.0
  let xmax = 1115
  let draw_trace(col, chs, hmax) = {
    let pts = ()
    for x in range(0, xmax, step: 2) {
      let y = base
      for (i, ch) in seq.clusters().enumerate() {
        if ch in chs {
          let cx = x0 + i * dx + 4
          let h = hmax * (0.55 + 0.45 * calc.abs(calc.sin((i * 37.3) * 1deg)))
          let d = (x - cx) / 7.5
          y -= h * calc.exp(-d * d)
        }
      }
      pts.push(P(x, y))
    }
    let q = ()
    for pt in pts { q.push(pt) }
    draw.line(..q, stroke: (paint: col, thickness: 0.7pt))
  }
  draw_trace(rgb(0, 0, 0), "G", 165)
  draw_trace(rgb(20, 40, 220), "C", 115)
  draw_trace(rgb(210, 30, 30), "T", 60)
  draw_trace(rgb(20, 170, 60), "A", 95)
})
