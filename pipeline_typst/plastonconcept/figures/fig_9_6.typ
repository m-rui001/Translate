// =====================================================================
// 图 9.6 —— 粗晶与细晶中位错滑移/塞积示意图
// 原图：figures/fig_9_6.png（886×455）
// 左：Coarse Grain（大六边形内平行滑移线 + 位错 ⊥ 与红色滑移箭头）
// 右：Fine Grain（细晶六边形拼成的多晶粒 + 晶界附近位错与红色箭头）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_p2r2.typ": p2-kit

#let W = 886
#let H = 455
#let wcm = 13.5
#let (u, P, ln, rect, circ, ell, txt, arrow, marker, err) = p2-kit(W, H, wcm: wcm, font: "Times New Roman")

#let red = rgb("#e02020")

// 位错符号 ⊥
#let dislocation(x, y, s: 10) = {
  draw.line(P(x, y - s * 0.9), P(x, y + s * 0.9), stroke: black + 1.6pt)
  draw.line(P(x - s * 0.7, y + s * 0.9), P(x + s * 0.7, y + s * 0.9), stroke: black + 1.6pt)
}

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Times New Roman", size: 14pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 左：Coarse Grain =====================
  txt(230, 38, [粗晶], size: 18pt)

  // 大六边形晶粒
  let hex1 = ((90, 90), (311, 90), (392, 252), (311, 415), (90, 415), (10, 252))
  ln(hex1, close: true, stroke: black + 1.4pt)

  // 晶内平行滑移线（端点裁到六边形晶界内）
  let slips = (
    ((61, 150), (319, 106)), ((42, 188), (335, 139)), ((24, 226), (351, 171)),
    ((18, 266), (367, 203)), ((35, 302), (383, 233)), ((52, 338), (384, 268)),
    ((70, 375), (365, 307)), ((89, 412), (345, 347)), ((126, 415), (329, 379)),
    ((160, 415), (319, 400)),
  )
  for seg in slips {
    ln(seg, stroke: black + 1.1pt)
  }
  // 位错与长红色滑移箭头
  dislocation(82, 294, s: 10)
  arrow((116, 285), (333, 231), stroke: red + 1.6pt, fill: red, head: 14, wing: 5.5)

  // ===================== 右：Fine Grain =====================
  txt(625, 38, [细晶], size: 18pt)

  // 细晶六边形网格（flat-top：左右尖、上下平）
  let r = 35
  let hh = r * 0.866
  let dx = r * 1.5
  let dy = 2 * hh
  let centers = (
    (673, 96),
    (620, 157), (726, 157),
    (567, 218), (673, 218), (779, 218),
    (514, 279), (620, 279), (726, 279), (832, 279),
    (514, 340), (620, 340), (726, 340), (832, 340),
    (567, 401), (673, 401), (779, 401),
  )
  for (cx, cy) in centers {
    let pts = ((cx + r, cy), (cx + r * 0.5, cy + hh), (cx - r * 0.5, cy + hh), (cx - r, cy), (cx - r * 0.5, cy - hh), (cx + r * 0.5, cy - hh))
    ln(pts, close: true, stroke: black + 1.1pt)
  }

  // 晶界附近的位错符号与红色滑移箭头（斜向上，长度与原图一致）
  let disl = ((530, 296, 544, 284), (620, 334, 638, 318), (698, 382, 720, 364), (748, 329, 770, 312), (814, 356, 844, 334))
  for (x0, y0, x1, y1) in disl {
    dislocation(x0, y0, s: 10)
    let dx = x1 - x0
    let dy = y1 - y0
    arrow((x0 + 16, y0 - 6), (x0 + 16 + dx * 1.2, y0 - 6 + dy * 1.2), stroke: red + 1.6pt, fill: red, head: 12, wing: 5)
  }
})
