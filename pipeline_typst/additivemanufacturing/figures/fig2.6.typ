// =====================================================================
// 图 2.6 —— STL 模型（球铰支座的三角网格表示）
// 原图：figures/fig2.6.jpg（380×443）
// 结构：与图 2.3 同一球铰支座，以紫灰色三角面片网格渲染：球头、锥台
//       立柱、矩形底板与两侧圆柱销；表面布满三角网格线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 380
#let H = 443
#let kit = kit(W, H, wcm: 9.5)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 9.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let pfill = rgb("#b8b8d8")
#let pfill2 = rgb("#9a9ac0")
#let pfill3 = rgb("#c8c8e4")
#let pline = rgb("#5a5a9a")
#let meshc = rgb("#6a6aa8")

// 在三角形区域内画网格线（简化：三条分边线）
#let triband(a, b, c, fillc) = {
  pl((a, b, c), close: true, fill: fillc, stroke: st(pline, 0.7pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 底板 =================
  pl(((24, 304), (178, 272), (348, 320), (198, 364)), close: true, fill: pfill, stroke: 0.7pt + pline)
  pl(((24, 304), (198, 364), (198, 396), (24, 334)), close: true, fill: pfill2, stroke: 0.7pt + pline)
  pl(((198, 364), (348, 320), (348, 354), (198, 396)), close: true, fill: pfill3, stroke: 0.7pt + pline)
  // 网格线（底板）
  for k in range(1, 8) {
    let t = k / 8
    ln((24 + t * 174, 304 - t * 32 / 1.0 * 0 + t * 0), (198 + t * 150, 364 - t * 44), stroke: st(meshc, 0.5pt))
  }
  for k in range(1, 6) {
    let t = k / 6
    ln((24 + t * 174, 304 + t * 60), (348, 320 + t * 0), stroke: st(meshc, 0.5pt))
  }
  // 底板空心框
  pl(((34, 334), (142, 364), (142, 394), (34, 364)), close: true, fill: pfill3, stroke: 0.6pt + pline)
  pl(((56, 344), (112, 358), (112, 376), (56, 362)), close: true, fill: white, stroke: 0.5pt + pline)
  pl(((232, 362), (330, 338), (330, 364), (232, 390)), close: true, fill: pfill3, stroke: 0.6pt + pline)
  // 底板中部上表面空框
  pl(((152, 314), (222, 302), (282, 318), (212, 338)), close: true, fill: pfill3, stroke: 0.6pt + pline)

  // ================= 圆柱销 =================
  draw.rect(P(36, 260), P(52, 290), fill: pfill3, stroke: 0.6pt + pline)
  draw.circle(P(52, 275), radius: 12 * u, fill: pfill3, stroke: 0.6pt + pline)
  draw.circle(P(52, 275), radius: 7 * u, fill: pfill2, stroke: 0.5pt + pline)
  draw.rect(P(292, 276), P(332, 294), fill: pfill3, stroke: 0.6pt + pline)
  draw.circle(P(332, 285), radius: 9 * u, fill: pfill3, stroke: 0.6pt + pline)
  draw.circle(P(332, 285), radius: 5 * u, fill: pfill2, stroke: 0.5pt + pline)

  // ================= 锥台立柱 =================
  pl(((124, 214), (238, 188), (266, 294), (172, 338)), close: true, fill: pfill2, stroke: 0.7pt + pline)
  pl(((124, 214), (150, 206), (196, 292), (172, 338)), close: true, fill: pfill3, stroke: 0.5pt + pline)
  // 锥台网格
  for k in range(1, 6) {
    let t = k / 6
    ln((134 + t * 110, 216 + t * 70), (206 + t * 62, 288 + t * 48), stroke: st(meshc, 0.5pt))
  }
  for k in range(1, 4) {
    let t = k / 4
    ln((124 + t * 44, 214 - t * 4), (238 + t * 28, 188 + t * 106), stroke: st(meshc, 0.5pt))
  }
  // 底部圆角过渡
  draw.circle(P(206, 300), radius: 0, fill: none, stroke: none)
  ell(206, 302, 62, 30, fill: pfill, stroke: 0.7pt + pline)

  // ================= 球头 =================
  ell(178, 128, 114, 110, fill: pfill2, stroke: 0.8pt + pline)
  // 球体三角网格（用经纬网 + 随机斜线近似）
  for k in range(1, 10) {
    let t = k / 10
    ell(178, 128 - 40 * t, 112 * calc.sqrt(1 - (0.6 * (t - 0.5)) * (0.6 * (t - 0.5))), 18, stroke: st(meshc, 0.5pt))
  }
  for k in range(0, 12) {
    let a = k * 30deg
    ln((178 + 112 * calc.cos(a), 128 + 108 * calc.sin(a)), (178 - 112 * calc.cos(a), 128 - 108 * calc.sin(a)), stroke: st(meshc, 0.45pt))
  }
  // 孔口外环
  ell(208, 110, 96, 88, fill: rgb("#a8a8cc"), stroke: 0.8pt + pline)
  // 孔内壁
  ell(214, 114, 84, 78, fill: rgb("#9a9ac0"), stroke: 0.7pt + pline)
  ell(224, 122, 70, 66, fill: rgb("#b8b8d8"), stroke: 0.6pt + pline)
  // 孔内网格
  for k in range(4) {
    ell(214 + k * 4, 114 + k * 4, 84 - k * 10, 78 - k * 9, stroke: st(meshc, 0.5pt))
  }
  ell(244, 142, 46, 42, fill: pfill3, stroke: 0.6pt + pline)
  // 球底环
  ell(178, 208, 72, 20, fill: pfill2, stroke: 0.6pt + pline)
})
