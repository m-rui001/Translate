// =====================================================================
// 图 5.22 —— 面向 PBF-LB/P 技术的支架拓扑优化——体积缩减
// 原图：figures/fig5.22.jpg（677×505）
// 结构：左侧蓝色原始支架（体积 150,700 cm³），箭头指向右侧三幅
//       灰色优化结果（体积 25.82 / 21.31 / 18.66 cm³，压降 82.87% /
//       85.86% / 87.62%），每幅上有红色约束点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 677
#let H = 505
#let kit = kit(W, H, wcm: 12.5)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 12.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let blue = rgb("#3a6ab0")
#let blue2 = rgb("#2a4a80")
#let blue3 = rgb("#5a8ad0")
#let grey = rgb("#9a9a9a")
#let grey2 = rgb("#6a6a6a")
#let grey3 = rgb("#b8b8b8")
#let red = rgb("#d83a2a")
#let ell_s(cx, cy, rx, ry, fillc) = {
  let pts = ()
  for i in range(16) {
    let a = i * 22.5deg
    pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  pl(pts, close: true, fill: fillc, stroke: 0.4pt + blue2)
}


#let ellipse_pt(cx, cy, rx, ry, fillc) = {
  let pts = ()
  for i in range(16) {
    let a = i * 22.5deg
    pts.push((cx + rx * calc.cos(a), cy + ry * calc.sin(a)))
  }
  pl(pts, close: true, fill: fillc, stroke: 0.5pt + grey2)
}


// 红色约束点（带圆环）
#let constraint(cx, cy) = {
  circle(cx, cy, 7, fill: rgb("#f0f0f0"), stroke: 1.8pt + red)
  circle(cx, cy, 2.5, fill: red, stroke: none)
}

// 优化支架轮廓（灰色有机体 + 三个脚 + 顶部大孔）
#let optbracket(cx, cy, sc: 1.0) = {
  // 主体（上大下分叉）
  let body = (
    (cx - 34, cy - 34), (cx - 20, cy - 56), (cx + 2, cy - 62), (cx + 24, cy - 52),
    (cx + 36, cy - 32), (cx + 42, cy - 6), (cx + 30, cy + 12), (cx + 16, cy + 6),
    (cx + 6, cy + 24), (cx + 14, cy + 50), (cx + 24, cy + 66), (cx + 8, cy + 74),
    (cx - 6, cy + 66), (cx - 12, cy + 40), (cx - 20, cy + 18), (cx - 30, cy + 34),
    (cx - 40, cy + 60), (cx - 54, cy + 58), (cx - 44, cy + 30), (cx - 46, cy + 2),
    (cx - 40, cy - 16),
  )
  pl(body, close: true, fill: grey, stroke: 0.8pt + grey2)
  // 亮面
  pl(((cx - 34, cy - 34), (cx - 20, cy - 56), (cx + 2, cy - 62), (cx + 24, cy - 52), (cx + 10, cy - 38), (cx - 14, cy - 40)), close: true, fill: grey3, stroke: 0.6pt + grey2)
  // 顶部大孔
  circle(cx + 2, cy - 56, 12, fill: rgb("#e8e8e8"), stroke: 0.8pt + red)
  circle(cx + 2, cy - 56, 8, fill: white, stroke: 0.5pt + grey2)
  // 三个脚（圆柱衬套）
  for (fx, fy) in ((cx - 44, cy + 66), (cx + 2, cy + 74), (cx + 26, cy + 66)) {
    draw.rect(P(fx - 11, fy - 10), P(fx + 11, fy + 8), fill: grey, stroke: 0.7pt + grey2)
    ellipse_pt(fx, fy - 10, 11, 6, grey3)
    ellipse_pt(fx, fy + 8, 11, 6, grey2)
  }
  // 红色约束点
  constraint(cx - 44, cy + 68)
  constraint(cx + 2, cy + 76)
  constraint(cx + 26, cy + 68)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：原始蓝色支架（照片式渲染，矢量示意）=================
  // 阴影背景
  draw.rect(P(14, 180), P(190, 344), fill: rgb("#d8d8d8"), stroke: none)
  // 底板（蓝色，平行四边形）
  pl(((24, 316), (150, 352), (188, 322), (72, 288)), close: true, fill: blue, stroke: 0.8pt + blue2)
  pl(((24, 316), (150, 352), (150, 368), (24, 332)), close: true, fill: blue2, stroke: 0.8pt + blue2)
  pl(((150, 352), (188, 322), (188, 338), (150, 368)), close: true, fill: rgb("#243a66"), stroke: 0.8pt + blue2)
  // 主体（蓝色三角支架）
  pl(((64, 196), (114, 188), (150, 252), (152, 330), (52, 302), (44, 256)), close: true, fill: blue, stroke: 0.8pt + blue2)
  // 顶部圆筒（蓝色）
  draw.rect(P(76, 176), P(108, 204), fill: blue3, stroke: 0.7pt + blue2)
  ell_s(94, 176, 16, 9, blue3)
  ell_s(94, 176, 9, 5, blue2)
  // 侧面圆孔
  ell_s(74, 300, 9, 6, blue2)
  ell_s(126, 300, 9, 6, blue2)
  // 文字
  txt(104, 392, [原始支架体积 150,700 cm³], size: 10pt, fill: black)

  // 蓝色右向箭头
  pl(((200, 244), (252, 244), (252, 232), (272, 254), (252, 276), (252, 264), (200, 264)), close: true, fill: rgb("#4a8ac0"), stroke: 0.8pt + blue2)

  // ================= 右侧三幅优化结果 =================
  optbracket(388, 86)
  optbracket(388, 226)
  optbracket(388, 376)
  // 文字标注
  txt(478, 62, [体积 25.82 cm³], size: 11.5pt, fill: black, anchor: "west")
  txt(478, 86, [体积减少 82.87%], size: 11.5pt, fill: black, anchor: "west")
  txt(478, 200, [体积 21.31 cm³], size: 11.5pt, fill: black, anchor: "west")
  txt(478, 224, [体积减少 85.86%], size: 11.5pt, fill: black, anchor: "west")
  txt(478, 354, [体积 18.66 cm³], size: 11.5pt, fill: black, anchor: "west")
  txt(478, 378, [体积减少 87.62%], size: 11.5pt, fill: black, anchor: "west")
  // 小坐标轴（每幅左下角）
  for cy in (120, 290, 448) {
    draw.line(P(300, cy), P(324, cy), stroke: st(rgb("#d83a2a"), 1.4pt))
    draw.line(P(300, cy), P(300, cy - 20), stroke: st(rgb("#3a9a3a"), 1.4pt))
    draw.line(P(300, cy), P(286, cy + 10), stroke: st(rgb("#3a5ac8"), 1.4pt))
  }
})

