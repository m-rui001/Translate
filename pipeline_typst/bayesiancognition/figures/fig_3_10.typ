// 图 3.10 —— 五类分布变化下的散点数据与判断（原图 1039×978）
// 左三列为不同分布样本 A–L，右侧两列为人类数据与贝叶斯模型均值。
#import "_kit.typ": *
#let W = 1039
#let H = 978
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle, pl) = (K.rect, K.txt, K.ln, K.circle, K.pl)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    txt(38, 48, [变化在…], size: 8.5pt)
    txt(596, 48, [人类数据], size: 8.5pt); txt(810, 48, [贝叶斯模型], size: 8.5pt)
    let rows = ([数量], [比例], [位置], [Spread], [(均匀)])
    let panels = (
      ((("一只", 1), ("B", 1), ("C", 2)), (5.6, 6.2, 7.1), (5.0, 5.8, 7.0)),
      ((("D", 1), ("B", 1), ("E", 1)), (5.6, 6.2, 6.7), (5.4, 5.8, 6.0)),
      ((("G", 5), ("F", 3), ("B", 1)), (5.9, 5.8, 6.2), (5.6, 5.7, 5.8)),
      ((("H", 1), ("B", 1), ("I", 1)), (5.1, 6.2, 5.6), (5.2, 5.8, 5.7)),
      ((("J", 0), ("K", 0), ("L", 0)), (3.3, 3.2, 3.4), (3.8, 3.2, 3.5))
    )
    // 画散点图（带簇中心）
    let scat(x0, y0, label, kind) = {
      rect(x0, y0, x0 + 132, y0 + 108, fill: white, stroke: st(ink, 0.8pt))
      txt(x0 - 8, y0 + 14, label, size: 9pt)
      // 用确定性伪随机生成点
      for i in range(70) {
        let u1 = calc.rem(i * 137 + 17, 101) / 101.0
        let u2 = calc.rem(i * 73 + 31, 107) / 107.0
        let x = 0.12 + 0.76 * u1
        let y = 0.12 + 0.76 * u2
        if kind > 0 {
          // 向簇中心收缩
          let cx = if kind == 1 { 0.78 } else if kind == 2 { 0.88 } else { 0.50 }
          let cy = if kind == 1 { 0.12 } else if kind == 2 { 0.80 } else if kind == 3 { 0.50 } else { 0.55 }
          let r = if kind == 3 { 0.22 } else { 0.30 }
          let ang = u1 * 6.28; let rad = u2 * r
          x = cx + rad * calc.cos(ang); y = cy + rad * calc.sin(ang)
        }
        // 一部分离群点
        if calc.rem(i * 19 + 5, 97) < 8 { x = 0.1 + u1 * 0.8; y = 0.1 + u2 * 0.8 }
        if x > 0.04 and x < 0.96 and y > 0.04 and y < 0.96 { circle(x0 + x * 132, y0 + y * 108, 1.5, fill: ink, stroke: none) }
      }
    }
    let bars(x0, y0, vals, ymin, ymax) = {
      // 轴
      ln((x0, y0 + 108), (x0 + 124, y0 + 108), stroke: st(ink, 0.8pt))
      ln((x0, y0 + 108), (x0, y0 + 12), stroke: st(ink, 0.8pt))
      for (i, v) in vals.enumerate() {
        let bx = x0 + 16 + i * 36
        let h = (v - ymin) / (ymax - ymin) * 88
        rect(bx, y0 + 108 - h, bx + 24, y0 + 108, fill: rgb("#222222"), stroke: none)
        ln((bx + 12, y0 + 108 - h - 4), (bx + 12, y0 + 108 - h), stroke: st(ink, 0.6pt))
      }
      for t in (4, 6, 8) {
        let yy = y0 + 108 - (t - ymin) / (ymax - ymin) * 88
        txt(x0 - 6, yy, str(t), size: 6.5pt, anchor: "east")
      }
    }
    for r in range(5) {
      let y0 = 66 + r * 166
      let (ps, hum, bay) = panels.at(r)
      txt(42, y0 + 62, rows.at(r), size: 8.5pt, anchor: "east")
      for c in range(3) {
        let (lab, kind) = ps.at(c)
        scat(146 + c * 198, y0, lab, kind)
      }
      bars(628, y0, hum, 3.0, 8.0)
      bars(840, y0, bay, 3.0, 8.0)
    }
  })
}
