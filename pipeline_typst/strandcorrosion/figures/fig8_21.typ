// 图 8.21 黏结退化对梁开裂的影响：(a) 轻度锈蚀梁；(b) 严重锈蚀梁（应变与中和轴演变示意）
#set page(width: 15.0cm, height: 10.0cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.4pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 10.0)
  let panel(x0, y0, tag, title, severe: false) = {
    // 三个并列小图：裂缝出现前 / 开裂后 / 新裂缝出现后
    let sub(xs, lab, stage) = {
      let Y = y0 + 0.55
      let H = 0.42
      let W = 1.7
      // 梁段
      rect((xs, Y), (xs + W, Y + H), fill: luma(246), stroke: 0.5pt + ink)
      line((xs, Y + H * 0.48), (xs + W, Y + H * 0.48), stroke: 1.0pt + ink)
      // 裂缝（红色）
      if stage >= 1 {
        let n = if stage == 1 { 1 } else { 2 }
        for k in range(n) {
          let cx = xs + W * (0.35 + k * 0.4)
          wavy((cx, Y + H), (cx + 0.03, Y + 0.08), amp: 0.015, n: 5, seed: k, th: 0.6pt, col: red)
        }
      }
      // 应变分布（下方红/蓝曲线）
      let sy = Y - 0.12
      line((xs, sy), (xs + W, sy), stroke: 0.35pt + luma(160))
      let pts_s = ()
      for k in range(17) {
        let x = xs + k * W / 16
        let yy = sy - 0.28 * (1 - calc.exp(-(k) / (if severe { 3 } else { 7 }))) * (if stage == 0 { 0.5 } else if stage == 1 { 0.8 } else { 1.0 })
        pts_s.push((x, yy))
      }
      line(..pts_s, stroke: (paint: red, thickness: 0.7pt))
      // 中和轴
      let ny = sy - 0.3
      line((xs, ny), (xs + W, ny), stroke: (paint: blue, thickness: 0.5pt, dash: "dashed"))
      // 文字
      lbl(xs + W / 2, Y + H + 0.62, lab, size: 5.4pt)
      // 裂缝底部标注
      if stage >= 1 {
        lbl(xs + W / 2, Y - 0.55, [钢绞线应变], size: 5.0pt, fill: red)
      } else {
        lbl(xs + W / 2, Y - 0.55, [钢绞线与混凝土应变], size: 5.0pt)
      }
    }
    sub(x0, [钢绞线与混凝土应变], 0)
    sub(x0 + 2.0, [新裂缝出现后的应变], 1)
    sub(x0 + 4.0, [中和轴位置], 2)
    // 上部左右示意：裂缝位置与中和轴
    lbl(x0 + 2.85, y0 + 2.95, [($tag$) #title], size: 7.0pt)
    lbl(x0 + 2.85, y0 + 2.72, if severe { [严重锈蚀：黏结退化、裂缝集中、中和轴上移] } else { [轻度锈蚀：黏结良好、裂缝分布均匀] }, size: 5.6pt)
    // 小梁示意（上部）
    let Y = y0 + 2.1
    let H = 0.42
    rect((x0 + 0.4, Y), (x0 + 5.3, Y + H), fill: luma(246), stroke: 0.5pt + ink)
    line((x0 + 0.4, Y + H * 0.48), (x0 + 5.3, Y + H * 0.48), stroke: 1.0pt + ink)
    for k in range(if severe { 2 } else { 4 }) {
      let cx = x0 + 0.9 + k * (if severe { 2.2 } else { 1.25 })
      wavy((cx, Y + H), (cx + 0.02, Y + 0.06), amp: 0.012, n: 4, seed: k, th: 0.6pt, col: red)
    }
    // 中和轴虚线
    line((x0 + 0.4, Y + H * 0.55), (x0 + 5.3, Y + H * 0.55), stroke: (paint: blue, thickness: 0.5pt, dash: "dashed"))
    lbl(x0 + 2.85, Y - 0.18, if severe { [中和轴上移] } else { [中和轴] }, size: 5.4pt, fill: blue)
  }
  panel(0.6, 5.6, "a", [轻度锈蚀梁], severe: false)
  panel(0.6, 1.0, "b", [严重锈蚀梁], severe: true)
  // 右侧图例
  line((10.2, 8.8), (10.7, 8.8), stroke: 0.7pt + red)
  content((10.8, 8.8), anchor: "west", text(size: 6.2pt, [钢绞线应变]))
  line((10.2, 8.4), (10.7, 8.4), stroke: 0.7pt + blue)
  content((10.8, 8.4), anchor: "west", text(size: 6.2pt, [混凝土应变 / 中和轴]))
  wavy((10.2, 7.85), (10.7, 7.85), amp: 0.03, n: 3, seed: 1, th: 0.6pt, col: red)
  content((10.8, 7.85), anchor: "west", text(size: 6.2pt, [裂缝]))
})
