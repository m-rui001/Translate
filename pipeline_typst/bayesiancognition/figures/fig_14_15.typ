// 图 14.15 —— 逆规划中的三种模型（人类、逆规划、视觉线索）随帧的变化（原图 958×671）
#import "_kit.typ": *
#let W = 958
#let H = 671
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle) = (K.rect, K.txt, K.ln, K.circle)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let rows = ([人], [逆向规划 \ (探测点)], [视觉线索])
    let leftNames = ([花], [树], [帮助], [阻碍])
    let cols = (rgb("#2a2a8a"), rgb("#3aa8c8"), rgb("#f0c020"), rgb("#8a1a1a"))
    for r in range(3) {
      txt(20, 80 + r * 214, [(] + ("一只","b","c").at(r) + ")", size: 9.5pt)
      for p in range(2) {
        let x0 = 130 + p * 310; let y0 = 60 + r * 214; let w = 230; let h = 150
        if p == 0 { txt(x0 + w / 2, y0 - 22, rows.at(r), size: 9pt) } else { txt(x0 + w / 2, y0 - 22, rows.at(r), size: 9pt) }
        ln((x0, y0 + h), (x0 + w, y0 + h), stroke: st(ink, 0.9pt)); ln((x0, y0), (x0, y0 + h), stroke: st(ink, 0.9pt))
        for t in (0, 0.5, 1) { let yy = y0 + h - t * h; ln((x0, yy), (x0 - 4, yy), stroke: st(ink, 0.6pt)); txt(x0 - 8, yy, str(t), size: 7pt, anchor: "east") }
        for f in (2, 4, 6, 8, 10, 12, 14, 16) { txt(x0 + f / 17 * w, y0 + h + 12, str(f), size: 6.5pt) }
        for c in range(4) {
          let pts = range(0, 9).map(i => {
            let f = 1 + i * 2.0
            let v = 0
            if r == 0 { v = if p == 0 { if c == 0 { if f < 8 { 0.8 } else { 0.05 } } else if c == 3 { if f >= 8 { 1.0 } else { 0.1 } } else { 0.15 } } else { if c == 2 { if f >= 4 { 1.0 } else { 0.2 } } else { 0.1 } } }
            else if r == 1 { v = if p == 0 { if c == 0 { if f < 8 { 0.7 } else { 0.05 } } else if c == 3 { if f >= 8 { 1.0 } else { 0.1 } } else { 0.1 } } else { if c == 2 { if f >= 4 { 1.0 } else { 0.15 } } else { 0.1 } } }
            else { v = 0.3 + 0.2 * calc.sin(f * 0.7 + c * 1.3 + p) }
            (x0 + (f - 1) / 16 * w, y0 + h - calc.min(1, calc.max(0, v)) * h)
          })
          draw.line(..pts.map(q => (K.P)(q.at(0), q.at(1))), stroke: (paint: cols.at(c), thickness: 1.1pt, dash: if c == 1 { (4pt, 3pt) } else { none }))
        }
      }
    }
    // 图例
    rect(780, 40, 948, 150, fill: white, stroke: st(ink, 0.8pt))
    for (i, s) in leftNames.enumerate() {
      draw.line((K.P)(792, 62 + i * 24), (K.P)(850, 62 + i * 24), stroke: (paint: cols.at(i), thickness: 1.2pt, dash: if i == 1 { (4pt, 3pt) } else { none }))
      txt(860, 62 + i * 24, s, size: 8pt, anchor: "west")
    }
    txt(500, 660, [帧], size: 9pt)
    txt(40, 130, [平均评分], size: 9pt, angle: -90deg)
    txt(40, 340, [$P("goal" | "trial")$], size: 9pt, angle: -90deg)
  })
}
