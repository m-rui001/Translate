// 图 3.8 —— 五个领域中的时长分布与预测曲线（原图 1038×666）
// Life Spans / Movie Run Times / Movie Grosses / Poems / Representatives。
#import "_kit.typ": *
#let W = 1038
#let H = 666
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle, pl) = (K.rect, K.txt, K.ln, K.circle, K.pl)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    let red = rgb("#e02020")
    let titles = ([寿命], [电影运行次数], [电影总收入], [诗], [代表])
    let xmaxs = (120, 200, 600, 1000, 60)
    let peaks = (0.62, 0.52, 0.06, 0.03, 0.12)
    let x0s = (116, 314, 516, 705, 888)
    let w = 126
    for p in range(5) {
      let x0 = x0s.at(p); let xm = xmaxs.at(p)
      // 上：直方图 + 红线
      rect(x0, 76, x0 + w, 176, fill: white, stroke: st(ink, 1.0pt))
      txt(x0 + w / 2, 62, titles.at(p), size: 8pt)
      // 灰色柱
      for i in range(30) {
        let pos = (i + 0.5) / 30
        let d = calc.abs(pos - peaks.at(p))
        let hh = if pos < 0.06 { 0.35 } else { calc.max(0, 1 - d * 4.5) * 0.85 }
        if hh > 0.08 { rect(x0 + pos * w - w / 60, 176 - hh * 92, x0 + pos * w + w / 60, 176, fill: rgb("#999999"), stroke: st(rgb("#444444"), 0.4pt)) }
      }
      // 红色曲线
      let pts = range(1, 40).map(i => {
        let pos = i / 40
        let d = calc.abs(pos - peaks.at(p))
        (x0 + pos * w, 176 - calc.max(0, 1 - d * 3.8) * 85)
      })
      draw.line(..pts.map(q => (K.P)(q.at(0), q.at(1))), stroke: st(red, 1.1pt))
      txt(x0 + w / 2, 190, [$t_"total"$], size: 7pt)
      txt(x0 + w / 2, 202, str(xm), size: 6pt)
      // 下：预测曲线
      let y0 = 350; let y1 = 560
      rect(x0, y0, x0 + w, y1, fill: white, stroke: st(ink, 1.0pt))
      for t in (0, xm / 2, xm) {
        let xx = x0 + t / xm * w
        ln((xx, y1), (xx, y1 - 4), stroke: st(ink, 0.6pt)); txt(xx, y1 + 10, str(t), size: 6pt)
      }
      if p == 0 { txt(60, 455, [预测的 $t_"total"$], size: 7pt, angle: -90deg) }
      txt(x0 + w / 2, y1 + 28, [$t$], size: 7pt)
      // 点线 y=x
      let pts = ((x0, y1), (x0 + w * 0.94, y0 + 20))
      draw.line(..pts.map(q => (K.P)(q.at(0), q.at(1))), stroke: (paint: ink, thickness: 0.7pt, dash: (1pt, 3pt)))
      // 预测（红色）与经验数据（黑色）
      let pred = if p == 0 {
        ((x0, 460), (x0 + w * 0.25, 458), (x0 + w * 0.55, 448), (x0 + w * 0.8, 428), (x0 + w, 400))
      } else if p == 1 {
        ((x0, 445), (x0 + w * 0.35, 442), (x0 + w * 0.6, 438), (x0 + w * 0.78, 420), (x0 + w, 395))
      } else if p == 2 {
        ((x0, 555), (x0 + w * 0.3, 512), (x0 + w * 0.6, 470), (x0 + w, 405))
      } else if p == 3 {
        ((x0, 555), (x0 + w * 0.25, 528), (x0 + w * 0.5, 498), (x0 + w * 0.75, 462), (x0 + w, 418))
      } else {
        ((x0, 555), (x0 + w * 0.25, 532), (x0 + w * 0.5, 500), (x0 + w * 0.75, 465), (x0 + w, 430))
      }
      draw.line(..pred.map((q) => (K.P)(q.at(0), q.at(1))), stroke: st(red, 1.3pt))
      // 经验折线（黑）与散点
      let emp = pred.enumerate().map(((i, q)) => (q.at(0) + (if i > 0 and i < pred.len() - 1 { 4 } else { 0 }), q.at(1) + (if i > 0 and i < pred.len() - 1 { 6 } else { 0 })))
      draw.line(..emp.map((q) => (K.P)(q.at(0), q.at(1))), stroke: st(ink, 1.1pt))
      for q in pred.slice(1, pred.len() - 1) {
        circle(q.at(0), q.at(1) + 5, 2.2, fill: ink, stroke: none)
        ln((q.at(0), q.at(1) + 2), (q.at(0), q.at(1) + 9), stroke: st(ink, 0.6pt))
      }
    }
  })
}
