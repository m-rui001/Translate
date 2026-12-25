// 深层 Leabra 网络示意：Gestalt/GestaltD、Encode/EncodeD、Decode、Input/InputP、Role/Filler 网格
#set page(width: 14cm, height: 15.24cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(771, 839, wcm: 14.0)
#let (P, txt, rect, ln, rectg) = (K.P, K.txt, K.rect, K.ln, K.rect)
// 小网格+3D 柱（柱色由 vals 决定）
#let grid(ox, oy, cols, rows, w, h, seed, title) = {
  for r in range(rows) {
    for c in range(cols) {
      let v = calc.abs(calc.sin((r * 7 + c * 13 + seed) * 1.31))
      let col = if v > 0.78 { rgb("#f0c030") } else if v > 0.6 { rgb("#d08040") } else if v > 0.45 { rgb("#c06060") } else { rgb("#e8e8e8") }
      let x0 = ox + c * w
      let y0 = oy + r * h
      // 顶面与柱体
      rect(x0, y0, x0 + w * 0.8, y0 + h * 0.8, fill: col, stroke: st(rgb("#888888"), 0.4pt))
      if v > 0.45 {
        let bh = 4 + v * 14
        draw.line(P(x0, y0), P(x0 + w * 0.8, y0), P(x0 + w * 0.8, y0 - bh), P(x0, y0 - bh), close: true, fill: col.darken(10%), stroke: st(rgb("#777777"), 0.4pt))
      }
    }
  }
  txt(ox + cols * w / 2, oy + rows * h + 22, title, size: 8pt)
}
#context canvas({
  draw.rect(P(0,0), P(771,839), fill: white, stroke: none)
  // 顶部 Gestalt / GestaltD
  grid(60, 40, 10, 6, 13, 13, 1.0, [格式塔])
  grid(260, 40, 10, 6, 13, 13, 2.0, [格式塔D])
  // 中部 Encode / EncodeD / Decode
  grid(40, 210, 12, 12, 12, 12, 3.0, [编码])
  grid(240, 210, 12, 12, 12, 12, 4.0, [编码D])
  grid(440, 210, 12, 12, 12, 12, 5.0, [解码])
  // 底部 Input / InputP / Role / Filler
  grid(40, 520, 8, 14, 10, 10, 6.0, [输入])
  grid(160, 520, 8, 14, 10, 10, 7.0, [输入P])
  grid(300, 520, 4, 16, 10, 10, 8.0, [角色])
  grid(420, 520, 4, 16, 10, 10, 9.0, [填充词])
})
