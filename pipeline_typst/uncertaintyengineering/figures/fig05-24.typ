// =====================================================================
// 图 5.24 —— 压密加载方式示意：(a) 平行加载，(b) 倾斜加载
// 原图：figures/fig05-24.png（661×320）
// 说明：黑 U 形阴模、灰色压头、灰色点阵压坯；双向箭头表示加载/位移方向。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 661
#let H = 320
#let wcm = 11.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7pt, anchor: "center", fill: black) = draw.content(
  P(x, y), text(size: size, fill: fill, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
#let arrow2(a, b, t: 1.6pt, paint: black) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint),
  mark: (start: "stealth", end: "stealth", fill: paint, scale: 0.5),
)
// 带点阵的压坯
#let compact(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb("#e2e2e2"), stroke: st(0.7pt, black))
  let nx = int((x1 - x0) / 22)
  let ny = int((y1 - y0) / 22)
  for i in range(nx) {
    for j in range(ny) {
      let px = x0 + 16 + i * (x1 - x0 - 24) / calc.max(1, nx - 1)
      let py = y0 + 16 + j * (y1 - y0 - 24) / calc.max(1, ny - 1)
      draw.circle(P(px, py), radius: 2.2 * u, fill: rgb("#9a9a9a"), stroke: none)
    }
  }
}
// 黑色 U 形阴模
#let die(x0, x1, ytop, ybot) = {
  // 左右竖壁 + 底
  draw.line(P(x0, ytop), P(x0 + 18, ytop), P(x0 + 18, ybot - 18), P(x1 - 18, ybot - 18),
    P(x1 - 18, ytop), P(x1, ytop), P(x1, ybot), P(x0, ybot), close: true,
    fill: rgb("#111111"), stroke: none)
}
// 三角形指示标
#let tri(cx, cy, dir) = {
  let d = dir
  draw.line(P(cx - 13 * d, cy - 16), P(cx + 13 * d, cy), P(cx - 13 * d, cy + 16), close: true,
    fill: white, stroke: st(1pt, black))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a) 平行加载 ============
  // 外框（细黑槽）
  draw.line(P(8, 22), P(8, 270), P(318, 270), P(318, 22), stroke: st(1.4pt, black))
  // 阴模
  die(34, 300, 150, 256)
  // 压坯
  compact(56, 158, 280, 238)
  // 灰色水平梁
  draw.rect(P(42, 34), P(292, 46), fill: rgb("#7a7a7a"), stroke: none)
  // 两端竖挡块
  draw.rect(P(30, 22), P(42, 62), fill: rgb("#7a7a7a"), stroke: none)
  draw.rect(P(292, 22), P(306, 62), fill: rgb("#7a7a7a"), stroke: none)
  // 压头
  draw.rect(P(160, 46), P(190, 116), fill: rgb("#7a7a7a"), stroke: none)
  draw.rect(P(96, 116), P(258, 142), fill: rgb("#7a7a7a"), stroke: none)
  // 中央双向箭头
  arrow2((164, 46), (164, 130), t: 1.4pt, paint: white)
  arrow2((164, 46), (164, 130), t: 1.6pt, paint: rgb("#555555"))
  // 标签 (a)
  txt(163, 300, [(a)], size: 11pt)

  // ============ (b) 倾斜加载 ============
  // 外框
  draw.line(P(338, 22), P(338, 270), P(648, 270), P(648, 22), stroke: st(1.4pt, black))
  // 阴模
  die(364, 630, 150, 256)
  // 压坯
  compact(386, 158, 610, 238)
  // 倾斜梁（绕左端支点逆时针抬起）
  // 左支点
  let lx = 366
  let ly = 88
  let rx = 616
  let ry = 42
  draw.line(P(lx, ly), P(rx, ry), stroke: st(12pt, rgb("#7a7a7a")))
  // 左端三角支承 + 竖向双向箭头
  tri(350, ly, 1)
  draw.circle(P(lx, ly), radius: 4 * u, fill: rgb("#333333"), stroke: none)
  arrow2((356, ly - 10), (356, ly + 46), t: 1.2pt)
  // 右端竖向双向箭头 + 三角
  tri(634, ry, -1)
  draw.circle(P(rx, ry), radius: 4 * u, fill: rgb("#333333"), stroke: none)
  arrow2((626, ry - 16), (626, ry + 50), t: 1.2pt)
  // 倾斜压头（与梁垂直的短柱 + 斜压板）
  // 压头柱
  draw.line(P(486, 66), P(506, 108), stroke: st(14pt, rgb("#7a7a7a")))
  // 斜压板（左侧下倾）
  draw.line(P(426, 112), P(560, 92), stroke: st(16pt, rgb("#7a7a7a")))
  // 标签 (b)
  txt(493, 300, [(b)], size: 11pt)
})
