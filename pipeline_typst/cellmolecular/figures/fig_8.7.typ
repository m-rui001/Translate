// =====================================================================
// 图 8.7 —— DNA 复制的三种假说模型（Models of Replication）
// 原图：figures/fig_8.7.png（1018×358）
// 保守复制：亲代双链完整保留；半保留：每条子代含一条亲代链；
// 弥散：链断裂重接形成嵌合链。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 1018
#let H = 358
#let k = kit(W, H, wcm: 14.0)
#let (P, ln, txt, u) = (k.P, k.ln, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 2.4pt, lang: "zh", region: "cn")

#let redc = rgb("#e02020")
#let bluec = rgb("#1a2ad0")

// 竖直 DNA 梯：xL,xR 两条主链，y0..y1，链颜色；横档为灰色点线
#let ladder(xL, xR, y0, y1, colL: redc, colR: bluec) = {
  ln((xL, y0), (xL, y1), stroke: st(colL, 3.6pt))
  ln((xR, y0), (xR, y1), stroke: st(colR, 3.6pt))
  for i in range(10) {
    let y = y0 + 14 + i * 20
    ln((xL + 4, y), (xR - 4, y), stroke: st(rgb("#808080"), 1.5pt, dash: (1.5pt, 3pt)))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  txt(509, 32, [复制模型], size: 9.32pt, weight: "bold")

  // ---------------- 保守复制 ----------------
  ladder(68, 122, 95, 300, colL: redc, colR: redc)
  ladder(158, 212, 95, 300, colL: bluec, colR: bluec)
  draw.content(P(140, 310), anchor: "north", text(size: 7.81pt, weight: "bold")[
    Conservative
  ])
  draw.content(P(140, 342), anchor: "north", text(size: 5.71pt, weight: "bold")[
    parental dsDNA is \ conserved
  ])

  // ---------------- 半保留复制 ----------------
  ladder(420, 448, 95, 300, colL: bluec, colR: redc)
  ladder(512, 546, 95, 300, colL: redc, colR: bluec)
  draw.content(P(484, 310), anchor: "north", text(size: 7.81pt, weight: "bold")[
    Semi-Conservative
  ])
  draw.content(P(484, 342), anchor: "north", text(size: 5.71pt, weight: "bold")[
    one new and one \ parental strand
  ])

  // ---------------- 弥散复制 ----------------
  // 左梯：双链均为红/蓝嵌合
  let segsL = (redc, bluec, redc, bluec, bluec, redc, bluec, redc, redc, bluec)
  let segsR = (bluec, redc, bluec, redc, redc, bluec, redc, bluec, bluec, redc)
  for (xb, segs) in ((776, segsL), (864, segsR)) {
    let y0 = 95
    for (i, col) in segs.enumerate() {
      ln((xb, y0 + i * 20), (xb, y0 + (i + 1) * 20), stroke: st(col, 4pt))
    }
    ln((xb + 38, y0), (xb + 38, y0 + 200), stroke: st(bluec, 4pt))
    for i in range(10) {
      let y = y0 + 14 + i * 20
      ln((xb + 4, y), (xb + 34, y), stroke: st(rgb("#808080"), 1.5pt, dash: (1.5pt, 3pt)))
    }
  }
  draw.content(P(838, 310), anchor: "north", text(size: 7.81pt, weight: "bold")[
    Dispersive
  ])
  draw.content(P(838, 342), anchor: "north", text(size: 5.71pt, weight: "bold")[
    strand breakage & repair \ leads to mosaic strands
  ])
})
