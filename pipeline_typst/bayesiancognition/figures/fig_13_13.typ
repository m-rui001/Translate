// 图 13.13 —— 三种方差条件下的搜索树与“第二次点击”比例（原图 1038×660）
#import "_kit.typ": *
#let W = 1038
#let H = 720
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle) = (K.rect, K.txt, K.ln, K.circle)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let titles = ([减少方差], [恒定方差], [增加方差])
    // 上排三棵搜索树（节点为灰圆，标数值）
    for p in range(3) {
      let cx = 170 + p * 340
      txt(cx + 40, 34, titles.at(p), size: 10pt)
      let grid = ((cx - 60, 96), (cx, 96), (cx + 60, 96), (cx - 60, 150), (cx, 150), (cx + 60, 150), (cx - 60, 210), (cx, 210), (cx + 60, 210), (cx - 60, 270), (cx, 270), (cx + 60, 270), (cx - 60, 326), (cx, 326), (cx + 60, 326))
      for (i, (x, y)) in grid.enumerate() {
        circle(x, y, 13, fill: rgb("#c8c8c8"), stroke: none)
        if i != 7 { txt(x, y, if calc.rem(i + p, 3) == 0 { "1" } else if calc.rem(i + p, 3) == 1 { "-1" } else { "10" }, size: 6.5pt) }
      }
      // 中心蜘蛛
      circle(cx, 210, 8, fill: ink)
      // 箭头连线
      for i in range(14) { if calc.rem(i, 7) != 3 { ln((grid.at(i).at(0), grid.at(i).at(1) + 13), (grid.at(i + 1).at(0), grid.at(i + 1).at(1) - 13), stroke: st(ink, 0.7pt)) } }
    }
    // 下排三个折线图
    for p in range(3) {
      let x0 = 80 + p * 340; let y0 = 420; let w = 250; let h = 200
      ln((x0, y0 + h), (x0 + w, y0 + h), stroke: st(ink, 0.9pt))
      ln((x0, y0), (x0, y0 + h), stroke: st(ink, 0.9pt))
      for t in (0, 0.5, 1) { let yy = y0 + h - t * h; ln((x0, yy), (x0 - 4, yy), stroke: st(ink, 0.6pt)); txt(x0 - 8, yy, str(t), size: 7pt, anchor: "east") }
      // 五条线
      for c in range(5) {
        let col = if c == 0 { rgb("#5a4a8a") } else if c == 1 { rgb("#e08a20") } else if c == 2 { rgb("#2a9a3a") } else if c == 3 { rgb("#2a7ab8") } else { ink }
        let pts = range(0, 21).map(i => {
          let t = i / 20.0
          let v = if c == 4 { if p == 0 { 0.05 + 0.12 * t } else if p == 1 { 0.2 + 0.45 * t } else { 0.78 + 0.12 * t } } else if c == 0 { 0.25 + 0.5 * t * (if p == 0 { 0.2 } else if p == 1 { 0.3 } else { 0.5 }) } else if c == 3 { 0.55 + 0.4 * t } else { 0.3 + 0.2 * t }
          (x0 + 8 + t * (w - 16), y0 + h - calc.min(1, v) * (h - 20))
        })
        draw.line(..pts.map(q => (K.P)(q.at(0), q.at(1))), stroke: st(col, 1.1pt))
      }
      txt(x0 + w / 2, y0 + h + 24, [第一揭示的价值], size: 7.5pt)
      txt(x0 - 44, y0 + h / 2, [比例的第二点击], size: 7.5pt, angle: -90deg)
    }
    // 图例
    let ly = 700
    let names = ([深度优先], [广度优先], [最佳优先], [最优], [人类])
    let cols = (rgb("#5a4a8a"), rgb("#e08a20"), rgb("#2a9a3a"), rgb("#2a7ab8"), ink)
    for (i, s) in names.enumerate() {
      circle(84 + i * 110, ly, 4, fill: cols.at(i)); txt(94 + i * 110, ly, s, size: 7pt, anchor: "west")
    }
  })
}
