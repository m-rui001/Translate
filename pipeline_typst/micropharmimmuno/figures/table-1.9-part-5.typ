// 表 1.9 第 5 部分 —— 单体 IgG：两条重链（紫）+ 两条轻链（绿），Y 形
// 原图：table-1.9-part-5.jpeg（149×173）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 149
#let H = 173
#let k = kit(W, H, wcm: 4.4)
#let (P, circle, pl) = (k.P, k.circle, k.pl)
#set page(width: 4.4cm, height: H * k.u * 1cm, margin: 0pt)

#let purple = rgb("#7b62ae")
#let green = rgb("#83b33c")
#let sw = 5.6pt
#let wkx = 5.2pt
#let cxm = 74.5

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 两条重链：竖直的 Fc 段 + 向外斜伸的 Fab 段 ----
  for s in (-1, 1) {
    let x = cxm + s * 7
    // Fc 竖直段（分两节，中间有铰链间隙）
    draw.line(P(x, 163), P(x, 122), stroke: st(purple, sw))
    draw.line(P(x, 112), P(x, 96), stroke: st(purple, sw))
    // 臂：从铰链区斜向外上方
    draw.line(P(x, 96), P(x + s * 40, 22), stroke: st(purple, sw))
    // ---- 轻链（绿色）：与臂平行但位于外侧下方 ----
    draw.line(P(x + s * 14, 86), P(x + s * 52, 24), stroke: st(green, wkx))
  }
  // ---- 铰链区二硫键（黑色小连接）----
  draw.line(P(cxm - 10, 101), P(cxm - 2, 96), stroke: st(ink, 2pt))
  draw.line(P(cxm + 10, 101), P(cxm + 2, 96), stroke: st(ink, 2pt))
})
