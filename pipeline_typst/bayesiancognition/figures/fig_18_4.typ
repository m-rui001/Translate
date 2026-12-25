// 图 18.4 —— 四种遮挡/线索条件下的反事实眼跳试次（原图 708×612）
#import "_kit.typ": *
#let W = 708
#let H = 612
#let K = kit(W, H, wcm: 12.0)
#let (rect, txt, ln, circle, ellipse) = (K.rect, K.txt, K.ln, K.circle, K.ellipse)
#set page(width: 12.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    for p in range(4) {
      let c = calc.rem(p, 2); let r = calc.quo(p, 2)
      let x0 = 44 + c * 340; let y0 = 40 + r * 270; let w = 290; let h = 210
      txt(x0, y0 - 14, [(] + ("一只","b","c","d").at(p) + ")", size: 9.5pt)
      rect(x0 + 8, y0 + 4, x0 + w, y0 + h, fill: white, stroke: st(ink, 2.4pt))
      // 红/橙节点
      let n(x, y, s, col) = { circle(x, y, 14, fill: col, stroke: st(ink, 0.8pt)); txt(x, y, s, size: 8pt) }
      n(x0 + 40, y0 + 90, [B], rgb("#e89080")); n(x0 + 40, y0 + 132, [B], rgb("#e89080"))
      n(x0 + 210, y0 + 100, [B], rgb("#e89080")); n(x0 + 210, y0 + 64, [一只], rgb("#d0d0d0"))
      n(x0 + 264, y0 + 48, [一只], rgb("#d0d0d0")); n(x0 + 264, y0 + 132, [B], rgb("#e89080"))
      ln((x0 + 40, y0 + 90), (x0 + 96, y0 + 184), stroke: st(ink, 0.9pt), mark: (end: "stealth", scale: 0.4))
      ln((x0 + 96, y0 + 184), (x0 + 200, y0 + 78), stroke: st(ink, 0.9pt))
      ln((x0 + 250, y0 + 52), (x0 + 220, y0 + 60), stroke: st(ink, 0.9pt), mark: (end: "stealth", scale: 0.4))
      ln((x0 + 250, y0 + 122), (x0 + 222, y0 + 104), stroke: st(ink, 0.9pt), mark: (end: "stealth", scale: 0.4))
      ln((x0 + 198, y0 + 72), (x0 + 60, y0 + 86), stroke: (paint: ink, thickness: 0.8pt, dash: (2pt, 3pt)))
      // 遮挡物
      if p == 0 { rect(x0 + 130, y0 + 76, x0 + 150, y0 + 126, fill: rgb("#8a6a3a"), stroke: st(ink, 0.8pt)) }
      if p == 1 { rect(x0 + 140, y0 + 28, x0 + 160, y0 + 76, fill: rgb("#8a6a3a"), stroke: st(ink, 0.8pt)) }
      if p == 2 { (K.polygon)(((x0 + 110, y0 + 108), (x0 + 148, y0 + 88), (x0 + 164, y0 + 116), (x0 + 126, y0 + 136)), fill: rgb("#e0d060"), stroke: st(ink, 0.8pt)) }
      if p == 3 { (K.polygon)(((x0 + 110, y0 + 110), (x0 + 146, y0 + 92), (x0 + 156, y0 + 118), (x0 + 120, y0 + 136)), fill: rgb("#e0d060"), stroke: st(ink, 0.8pt)); ln((x0 + 112, y0 + 112), (x0 + 154, y0 + 118), stroke: st(rgb("#d02020"), 1.2pt)) }
      rect(x0 + 10, y0 + 84, x0 + 16, y0 + 142, fill: rgb("#f0a0b0"), stroke: none)
    }
  })
}
