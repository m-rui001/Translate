// =====================================================================
// 图 1.38 —— B 细胞受体（膜型免疫球蛋白）结构：两条重链（紫）+ 两条轻链（绿），
//             可变区/恒定区、二硫键、B 细胞质膜
// 原图：1.38.jpg（500×458）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 500
#let H = 458
#let k = kit(W, H, wcm: 11.0)
#let (P, circle, curve, pl, txt, rect) = (k.P, k.circle, k.curve, k.pl, k.txt, k.rect)
#set page(width: 11.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.6pt, lang: "zh")

#let hv = rgb("#d8c8e8")   // 重链可变区（浅紫）
#let hv-d = rgb("#8a76a0")
#let hc = rgb("#7a5aa8")   // 重链恒定区（深紫）
#let hc-d = rgb("#4e3870")
#let lv = rgb("#d8e8b0")   // 轻链可变区（浅绿）
#let lv-d = rgb("#8aa060")
#let lc = rgb("#7a9a3a")   // 轻链恒定区（深绿）
#let lc-d = rgb("#4e6820")
#let memb = rgb("#f0e0a8")
#let memb-d = rgb("#c0a850")
#let link = rgb("#e89090")
#let link-d = rgb("#a04a4a")

// 旋转矩形（两臂和轻链）
#let rrect(cx, cy, w, h, ang, fill, edge) = {
  let a = ang / 1rad
  let rp(x, y) = (cx + x * calc.cos(a) - y * calc.sin(a), cy + x * calc.sin(a) + y * calc.cos(a))
  let pts = ((-w / 2, -h / 2), (w / 2, -h / 2), (w / 2, h / 2), (-w / 2, h / 2)).map(p => rp(p.at(0), p.at(1)))
  pl(pts, fill: fill, stroke: st(edge, 1.4pt), close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- B 细胞质膜（底部黄色横带）----
  rect(110, 375, 500, 448, fill: memb, stroke: st(memb-d, 1.4pt))
  txt(320, 396, [B 细胞质膜], size: 9pt)
  txt(320, 416, [膜], size: 9pt)

  // ---- 重链（紫色）：Fc 两条竖柱 + 两臂 ----
  // 左臂（自铰链向左上倾斜约 -33°）
  rrect(175, 96, 30, 98, -33deg, hv, hv-d)
  rrect(205, 158, 30, 98, -33deg, hc, hc-d)
  // 右臂（镜像）
  rrect(313, 96, 30, 98, 33deg, hv, hv-d)
  rrect(283, 158, 30, 98, 33deg, hc, hc-d)
  // 两条 Fc 柱（竖直，贯穿质膜）
  rect(217, 200, 247, 458, fill: hc, stroke: st(hc-d, 1.4pt))
  rect(253, 200, 283, 458, fill: hc, stroke: st(hc-d, 1.4pt))

  // ---- 轻链（绿色）：每臂外侧 上可变 / 下恒定 ----
  rrect(123, 122, 28, 96, -33deg, lv, lv-d)
  rrect(155, 184, 28, 96, -33deg, lc, lc-d)
  rrect(365, 122, 28, 96, 33deg, lv, lv-d)
  rrect(333, 184, 28, 96, 33deg, lc, lc-d)

  // ---- 二硫键（粉红横桥）----
  // 左右臂：重链-轻链之间
  rrect(168, 165, 54, 12, -12deg, link, link-d)
  rrect(322, 165, 54, 12, 12deg, link, link-d)
  // 两重链之间（Fc 上部铰链区）
  rect(244, 311, 256, 323, fill: link, stroke: st(link-d, 1.2pt))

  // ---- 标注 ----
  // 顶部 antigen-binding sites
  txt(300, 10, [抗原结合位点], size: 9pt)
  draw.line(P(238, 30), P(160, 62), stroke: st(ink, 1.6pt))
  draw.line(P(352, 30), P(430, 62), stroke: st(ink, 1.6pt))

  // 左侧：variable region / constant region 括号
  draw.line(P(55, 62), P(36, 62), P(36, 206), P(55, 206), stroke: st(ink, 1.5pt))
  txt(2, 112, [可变], size: 8.6pt)
  txt(2, 132, [区], size: 8.6pt)
  draw.line(P(55, 212), P(36, 212), P(36, 456), P(55, 456), stroke: st(ink, 1.5pt))
  txt(2, 300, [恒定], size: 8.6pt)
  txt(2, 320, [区], size: 8.6pt)

  // 右侧标注
  txt(412, 158, [二硫键], size: 8.6pt)
  txt(412, 176, [桥], size: 8.6pt)
  draw.line(P(406, 168), P(330, 172), stroke: st(ink, 1.3pt))
  txt(414, 236, [轻链], size: 8.6pt)
  draw.line(P(408, 238), P(344, 218), stroke: st(ink, 1.3pt))
  txt(410, 336, [重链], size: 8.6pt)
  draw.line(P(404, 336), P(286, 336), stroke: st(ink, 1.3pt))
})
