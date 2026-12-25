// =====================================================================
// 图 13.31 —— Alpha 默认反转开关对运行时间的影响（多组小提琴图）
// 原图：figures/13.31.png（747×892）
// 两列：关 / 开；行对应不同基准/配置；黄色小提琴与黑须线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink

#let W = 747
#let H = 892
#let wcm = 12.6
#let K = kit(W, H, wcm)
#let (P, L, line, rect, txt, bg, st) = (K.P, K.L, K.line, K.rect, K.txt, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(23), lang: "zh", region: "cn")

#context canvas({
  bg()
  let yel = rgb("#f4e020")
  let hdr = rgb("#f0c080")
  let grp = rgb("#d0e8b0")
  let rows = 7
  let cols = 2
  let x0 = 180
  let y0 = 50
  let cw = 230
  let rh = 108
  for c in range(cols) {
    rect(x0 + c * cw, y0 - 44, x0 + c * cw + cw - 10, y0 - 8, fill: grp, c: ink, w: 2.0)
    txt(x0 + c * cw + cw / 2 - 5, y0 - 26, if c == 0 { [关] } else { [开] }, px: 26)
    for r in range(rows) {
      let yy = y0 + r * rh
      if r == 0 or r == 3 or r == 5 {
        rect(x0 + c * cw, yy, x0 + c * cw + cw - 10, yy + rh, fill: rgb("#f8f8f8"), c: ink, w: 1.6)
      }
      // 两条小提琴（对应 -O 与默认）
      for k in range(2) {
        let cx = x0 + c * cw + 60 + k * 100
        let cy = yy + rh / 2 + (k - 0.5) * 12
        let pts = ((cx, cy - 30), (cx - 14, cy - 14), (cx - 8, cy - 4), (cx - 20, cy + 5), (cx - 8, cy + 16), (cx, cy + 30), (cx + 8, cy + 16), (cx + 20, cy + 5), (cx + 8, cy - 4), (cx + 14, cy - 14))
        line(pts, close: true, fill: yel, c: ink, w: 1.8)
        draw.line(P(cx, cy - 30), P(cx, cy - 12), stroke: st(c: ink, w: 1.8))
        draw.line(P(cx, cy + 12), P(cx, cy + 30), stroke: st(c: ink, w: 1.8))
        draw.line(P(cx - 6, cy), P(cx + 6, cy), stroke: st(c: ink, w: 1.8))
      }
      // 左侧刻度值
      txt(x0 - 14, yy + 22, str(180 - r * 25), px: 19, anchor: "east")
      txt(x0 - 14, yy + 82, str(180 - r * 25 - 2), px: 19, anchor: "east")
    }
  }
  draw.line(P(x0 - 150, 760), P(x0 - 150, 60), stroke: st(c: ink, w: 2.6))
  draw.content(P(50, 300), rotate(-90deg, text(font: ("Times New Roman", "Noto Serif SC"), size: L(26), [运行时间（秒）])))
  txt(430, 880, [Alpha 默认反转], px: 27)
  txt(430, 850, [链接顺序], px: 24)
})
