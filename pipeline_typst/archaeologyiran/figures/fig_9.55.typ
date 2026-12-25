// =====================================================================
// 图 9.55 —— 竖穴墓剖面 A–B
// 原图：figures/fig_9.55.jpg（696×559）
// 上部为地表（A–B），中央竖井式墓室，左侧为堆筑封土/填土（斜线），
// 右侧为墓道/竖井（水平纹理），底部右侧有陶器与器座，左下有骨骼；
// 标注 120 cm、158 cm、22 cm、100 cm、0–50 cm 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 696
#let H = 559
#let u = 13.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 13.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.0pt, lang: "zh", region: "cn")

#let ink = rgb("#111111")
#let thin = (paint: ink, thickness: 0.55pt)
#let lw = (paint: ink, thickness: 0.95pt)

// 斜线填充（裁剪近似：在给定多边形包围盒内画平行线）
#let hatch(pts, gap: 5, ang: 45deg, th: 0.5) = {
  let xs = pts.map(p => p.at(0)); let ys = pts.map(p => p.at(1))
  let x1 = calc.min(..xs); let x2 = calc.max(..xs)
  let y1 = calc.min(..ys); let y2 = calc.max(..ys)
  let n = int((x2 - x1 + y2 - y1) / gap)
  for i in range(n) {
    let xa = x1 + i * gap
    draw.line(P(xa, y1), P(xa - (y2 - y1), y2), stroke: (paint: rgb("#555555"), thickness: th))
  }
}
// 水平短纹理
#let texture(x1, y1, x2, y2, n: 10, seed: 1) = {
  let st = seed
  for j in range(n) {
    st = calc.rem(st * 1103515245 + 12345, 2147483648)
    let fx = calc.rem(st, 1000) / 1000
    let yy = y1 + j * (y2 - y1) / n
    let xx = x1 + fx * (x2 - x1) * 0.45
    let len = 18 + fx * 40
    draw.line(P(xx, yy), P(xx + len, yy + 1), stroke: (paint: ink, thickness: 0.55pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 地表 A–B =================
  draw.line(P(8, 26), P(400, 26), P(400, 36), P(670, 36), stroke: lw)
  draw.content(P(14, 16), text(size: 9.0pt)[A], anchor: "center")
  draw.content(P(662, 18), text(size: 9.0pt)[B], anchor: "center")
  // 地表斜线层
  for i in range(0, 35) { draw.line(P(10 + i * 19, 26), P(14 + i * 19, 36), stroke: thin) }
  for i in range(0, 14) { draw.line(P(402 + i * 19, 36), P(406 + i * 19, 46), stroke: thin) }

  // ================= 左侧封土/堆筑 =================
  // 外轮廓
  let leftpts = ((90, 480), (122, 392), (150, 330), (206, 260), (272, 212), (332, 200), (332, 268), (332, 500), (90, 500))
  draw.line(..leftpts.map(((x, y)) => P(x, y)), close: true, fill: rgb("#f5f5f5"), stroke: lw)
  // 斜线带（堆土边界）
  draw.line(P(90, 480), P(122, 392), P(150, 330), P(206, 260), P(272, 212), P(332, 200), stroke: (paint: ink, thickness: 8pt))
  for i in range(0, 26) {
    let t = i / 25
    draw.line(P(92 + t * 238, 482 - t * 280), P(98 + t * 238, 490 - t * 280), stroke: (paint: rgb("#dddddd"), thickness: 0.5pt))
  }
  // 填土内部水平纹理
  texture(130, 300, 330, 480, n: 9, seed: 5)
  // 中轴竖井壁（粗斜线带）
  draw.line(P(332, 200), P(360, 250), P(360, 460), P(350, 510), stroke: (paint: ink, thickness: 6pt))
  // 墓室北部填土/石块
  draw.line(P(332, 260), P(360, 300), P(360, 420), P(350, 500), stroke: lw)
  for (x, y) in ((342, 300), (350, 330), (346, 360), (352, 390), (348, 430)) { draw.line(P(x - 6, y), P(x + 6, y), stroke: thin) }

  // ================= 右侧竖井 =================
  // 竖井轮廓
  let shaft = ((360, 216), (500, 216), (500, 440), (360, 440))
  draw.line(..shaft.map(((x, y)) => P(x, y)), close: true, fill: rgb("#fdfdfd"), stroke: lw)
  // 井壁粗斜线
  draw.line(P(360, 216), P(360, 440), stroke: (paint: ink, thickness: 8pt))
  draw.line(P(500, 216), P(508, 226), P(508, 440), P(500, 440), stroke: (paint: ink, thickness: 7pt))
  // 井内水平纹理
  texture(372, 230, 500, 430, n: 13, seed: 21)
  // 竖井底部右侧深色层
  draw.line(P(420, 440), P(500, 440), P(508, 470), P(410, 470), close: true, fill: rgb("#d8d8d8"), stroke: thin)
  for i in range(0, 8) { draw.line(P(424 + i * 10, 442), P(428 + i * 10, 468), stroke: (paint: rgb("#555555"), thickness: 0.5pt)) }
  // 右侧深色边沟
  draw.line(P(500, 300), P(536, 300), P(536, 500), P(500, 500), close: true, fill: rgb("#bdbdbd"), stroke: thin)
  for i in range(0, 12) { draw.line(P(506 + i * 2.5, 500 - i * 16), P(530 + i * 2, 502 - i * 16), stroke: thin) }

  // ================= 底部基岩 =================
  draw.line(P(90, 500), P(560, 500), P(560, 536), P(90, 536), close: true, fill: rgb("#666666"), stroke: lw)
  for i in range(0, 22) { draw.line(P(94 + i * 21, 536), P(100 + i * 21, 500), stroke: (paint: rgb("#bbbbbb"), thickness: 0.5pt)) }

  // ================= 骨骼与陶器 =================
  // 左下骨骼（三个弧形）
  for (x, y, r) in ((140, 486, 22), (248, 476, 18), (280, 486, 13)) {
    draw.line(P(x - r, y), P(x - r * 0.7, y - r * 0.8), P(x, y - r), P(x + r * 0.7, y - r * 0.8), P(x + r, y), stroke: lw)
    draw.line(P(x - r * 0.4, y - r * 0.2), P(x + r * 0.4, y - r * 0.2), stroke: thin)
  }
  // 右下陶器与器座
  draw.rect(P(405, 470), P(446, 480), stroke: lw, fill: rgb("#f4f4f4"))
  draw.line(P(416, 470), P(416, 448), stroke: lw); draw.line(P(436, 470), P(436, 448), stroke: lw)
  // 罐
  draw.line(P(448, 448), P(438, 438), P(442, 424), P(452, 420), P(456, 408), P(464, 404), P(472, 408), P(476, 420), P(486, 424), P(490, 438), P(480, 448), close: true, fill: rgb("#fafafa"), stroke: lw)
  draw.line(P(452, 420), P(476, 420), stroke: thin)
  // 小罐/双耳瓶
  draw.line(P(498, 448), P(492, 438), P(494, 422), P(504, 418), P(504, 404), P(512, 402), P(518, 406), P(518, 418), P(526, 422), P(526, 438), P(518, 448), close: true, fill: rgb("#fafafa"), stroke: lw)

  // ================= 尺寸标注 =================
  // 120 cm（墓室高）
  draw.line(P(292, 268), P(292, 486), stroke: thin)
  draw.line(P(286, 268), P(298, 268), stroke: thin); draw.line(P(286, 486), P(298, 486), stroke: thin)
  draw.content(P(282, 380), rotate(-90deg, reflow: true, text(size: 6.8pt)[120 cm]), anchor: "center")
  // 158 cm（竖井总深）
  draw.line(P(548, 218), P(548, 498), stroke: thin)
  draw.line(P(542, 218), P(554, 218), stroke: thin); draw.line(P(542, 498), P(554, 498), stroke: thin)
  draw.content(P(560, 350), rotate(-90deg, reflow: true, text(size: 6.8pt)[158 cm]), anchor: "center")
  // 22 cm（基岩厚度）
  draw.line(P(548, 500), P(548, 536), stroke: thin)
  draw.content(P(560, 518), text(size: 6.8pt)[22 cm], anchor: "center")
  // 100 cm 水平
  draw.line(P(92, 508), P(350, 508), stroke: thin)
  draw.line(P(92, 502), P(92, 514), stroke: thin); draw.line(P(350, 502), P(350, 514), stroke: thin)
  draw.content(P(220, 522), text(size: 6.8pt)[100 cm], anchor: "center")
  // 比例尺 0–50 cm
  for i in range(0, 5) {
    draw.rect(P(400 + i * 20, 542), P(420 + i * 20, 547), fill: if calc.even(i) { ink } else { white }, stroke: thin)
  }
  draw.content(P(400, 534), text(size: 6.4pt)[0], anchor: "center")
  draw.content(P(502, 534), text(size: 6.4pt)[50 cm], anchor: "center")
})