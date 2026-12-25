// =====================================================================
// 图 1.35 —— 辅助性 T 细胞的激活：抗原呈递细胞（MHC II）与 TCR/CD4 相互作用，
//             以及克隆增殖与分化为 TH1、TH2 和记忆 T 细胞
// 原图：1.35.jpg（670×582）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 670
#let H = 582
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt, rect) = (k.P, k.circle, k.curve, k.pl, k.txt, k.rect)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt, lang: "zh")

#let lg = rgb("#cfe0a0")
#let lg-d = rgb("#8aa850")
#let nuc = rgb("#8a6ab0")
#let nuc-d = rgb("#5a4080")
#let apc = rgb("#f0c870")
#let apc-d = rgb("#c09030")
#let gray = rgb("#6e6e6e")
#let red = rgb("#e87070")
#let red-d = rgb("#a83a3a")

// 淋巴细胞（绿胞体 + 紫核 + 表面受体小条）
#let lymph(cx, cy, r: 28, fill: lg, edge: lg-d) = {
  circle(cx, cy, r, fill: fill, stroke: st(edge, 1.8pt))
  // 核（不规则）
  let pts = range(20).map(i => {
    let t = i / 20 * 2 * calc.pi
    let rr = 1 + 0.10 * calc.sin(3 * t + 0.5)
    (cx + r * 0.52 * rr * calc.cos(t), cy + r * 0.5 * rr * calc.sin(t))
  })
  curve(pts, fill: nuc, stroke: st(nuc-d, 1.2pt), close: true)
  for i in range(4) {
    let a = i * 1.4
    curve(((cx + r * 0.2 * calc.cos(a), cy + r * 0.2 * calc.sin(a)),
           (cx + r * 0.36 * calc.cos(a + 0.5), cy + r * 0.36 * calc.sin(a + 0.5))),
          stroke: st(rgb("#b49ad0"), 1.2pt))
  }
}
// 受体（两根短棒，红+橙）
#let receptor(x, y, rot: 0deg, len: 16) = {
  let a = rot / 1rad
  let rp(px, py) = (x + px * calc.cos(a) - py * calc.sin(a), y + px * calc.sin(a) + py * calc.cos(a))
  for (ox, col) in ((-3, rgb("#e87070")), (3, rgb("#f0b060"))) {
    let p1 = rp(ox, 0)
    let p2 = rp(ox, -len)
    draw.line(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), stroke: (paint: col, thickness: 2.6pt, cap: "round"))
  }
}
// 粗灰箭头
#let big-arrow(a, b) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(gray, 5.6pt),
    mark: (end: "triangle", fill: gray, scale: 2.0))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部：初始辅助性 T 细胞 =================
  txt(360, 14, [初始辅助性 T 细胞], size: 8.8pt)
  lymph(388, 62, r: 30)
  receptor(364, 62, rot: 180deg, len: 14)
  // 向下箭头
  big-arrow((388, 100), (388, 148))

  // ================= 中部放大框 =================
  rect(230, 152, 562, 344, fill: white, stroke: st(gray, 1.4pt))

  // --- 抗原呈递细胞（橙色长条，自框左侧伸入）---
  curve(((240, 214), (300, 208), (360, 216), (372, 240), (372, 272), (360, 296), (300, 304), (240, 298)),
        fill: apc, stroke: st(apc-d, 1.8pt), close: true)
  // 高光
  curve(((244, 224), (298, 218), (352, 226)), stroke: st(rgb("#f8e0a0"), 4pt))
  txt(304, 258, [MHC II 类], size: 8.2pt)
  // MHC II 凹槽（两条小短线形成夹口）
  draw.line(P(372, 244), P(398, 244), stroke: st(apc-d, 4pt))
  draw.line(P(372, 266), P(398, 266), stroke: st(apc-d, 4pt))
  // 呈现的抗原小圆
  circle(392, 255, 4, fill: red, stroke: st(red-d, 1pt))

  // --- 活化的辅助性 T 细胞（右侧，绿色）---
  lymph(482, 252, r: 44, fill: rgb("#d8e8a8"), edge: rgb("#9ab85a"))
  // 表面受体（指向左侧 MHC II）
  receptor(438, 248, rot: 90deg, len: 16)
  // CD4 共受体（紫色短棒，位于 TCR 下方）
  draw.line(P(430, 264), P(396, 264), stroke: (paint: nuc, thickness: 3.4pt, cap: "round"))
  txt(492, 172, [活化的辅助性], size: 8.4pt)
  txt(492, 190, [T 细胞], size: 8.4pt)
  // 框内标注
  txt(332, 172, [T 细胞受体], size: 8.2pt)
  draw.line(P(356, 182), P(438, 236), stroke: st(ink, 1.1pt))
  txt(288, 200, [CD4], size: 8.2pt)
  draw.line(P(310, 208), P(396, 258), stroke: st(ink, 1.1pt))
  txt(398, 310, [提取的抗原], size: 8.2pt)
  txt(398, 326, [来自病原体], size: 8.2pt)
  draw.line(P(410, 304), P(398, 270), stroke: st(ink, 1.1pt))

  // --- 左侧：树突状细胞（抗原呈递细胞）及入框箭头 ---
  let dc = range(36).map(i => {
    let t = i / 36 * 2 * calc.pi
    let r = 1 + 0.45 * calc.abs(calc.sin(4 * t + 0.2))
    (88 + 42 * r * calc.cos(t), 280 + 38 * r * calc.sin(t))
  })
  curve(dc, fill: rgb("#f2d080"), stroke: st(apc-d, 1.6pt), close: true)
  circle(88, 282, 15, fill: apc, stroke: st(apc-d, 1.4pt))
  circle(90, 280, 7, fill: nuc, stroke: none)
  txt(72, 186, [抗原呈递细胞], size: 8.2pt)
  txt(72, 204, [（树突状细胞）], size: 8.2pt)
  draw.line(P(88, 212), P(88, 240), stroke: st(ink, 1.1pt))
  // 小方框放大提示
  rect(136, 254, 154, 282, fill: white, stroke: st(gray, 1.2pt))
  circle(145, 268, 4, fill: lg, stroke: st(lg-d, 1pt))
  // 粗弯箭头：小框 → 大框
  curve(((146, 290), (176, 306), (196, 318), (214, 318)), stroke: st(gray, 6pt))
  pl(((226, 318), (210, 308), (210, 328)), fill: gray, stroke: none, close: true)

  // ================= 底部：克隆增殖与分化 =================
  big-arrow((396, 344), (232, 388))
  big-arrow((396, 344), (396, 392))
  big-arrow((396, 344), (540, 388))
  txt(512, 366, [克隆增殖], size: 8.4pt, anchor: "west")
  txt(512, 384, [和分化], size: 8.4pt, anchor: "west")

  // 三个子代细胞
  lymph(210, 448, r: 30)
  receptor(238, 440, rot: -50deg, len: 14)
  txt(210, 492, [T#sub[H] 1 cell], size: 8.6pt)

  lymph(386, 448, r: 30)
  receptor(362, 440, rot: 230deg, len: 14)
  txt(386, 492, [T#sub[H] 2 cell], size: 8.6pt)

  lymph(560, 448, r: 30)
  receptor(590, 444, rot: -20deg, len: 14)
  txt(560, 492, [记忆辅助性 T 细胞], size: 8.6pt)
})
