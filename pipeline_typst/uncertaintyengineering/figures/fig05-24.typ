// =====================================================================
// 图 5.24 —— 压密加载方式示意：(a) 平行加载，(b) 倾斜加载
// 原图：figures/fig05-24.png（661×320）
// 说明：黑 U 形阴模、灰色压头/梁（含连接柱）、点阵压坯、
//       空心双向箭头表示加载/位移方向；坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 661
#let H = 320
#let wcm = 11.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let grey = rgb("#777777")
#let light = rgb("#e1e1e1")
#let dotcol = rgb("#999999")
#let arrowfill = rgb("#d6d6d6")

// 多边形填充
#let poly(pts, fill: none, stroke: none) = {
  let p = ()
  for (x, y) in pts { p.push(P(x, y)) }
  draw.line(..p, close: true, fill: fill, stroke: stroke)
}
// 带点阵的压坯（点阵按原图 17 列 × 7 行实测排布）
#let compact(x0, y0, x1, y1, dx0) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: light, stroke: st(0.55pt, black))
  for i in range(17) {
    for j in range(7) {
      draw.circle(P(dx0 + i * 11.72, 169.5 + j * 11.75), radius: 1.9 * u, fill: dotcol, stroke: none)
    }
  }
}
// 黑色 U 形阴模（左右壁厚 18px、底厚 18px，上口敞开）
#let die(x0, x1, ytop, ybot) = {
  poly(((x0, ytop), (x0 + 18, ytop), (x0 + 18, ybot - 18), (x1 - 18, ybot - 18),
        (x1 - 18, ytop), (x1, ytop), (x1, ybot), (x0, ybot)), fill: rgb("#111111"))
}
// 竖直空心双向箭头（浅灰填充 + 黑描边）
#let vdouble(cx, y0, y1, hl: 11, hw: 18, sw: 7) = {
  let (a, b) = (y0 + hl, y1 - hl)
  poly(((cx, y0), (cx + hw / 2, a), (cx + sw / 2, a), (cx + sw / 2, b), (cx + hw / 2, b),
        (cx, y1), (cx - hw / 2, b), (cx - sw / 2, b), (cx - sw / 2, a), (cx - hw / 2, a)),
       fill: arrowfill, stroke: st(0.8pt, black))
}
// 旋转矩形（屏幕坐标：ang 为相对 +x 逆时针角度，y 向下）
#let rrect(cx, cy, hl, hw, ang, fill: grey) = {
  let a = ang * 1deg
  let ca = calc.cos(a)
  let sa = calc.sin(a)
  let pts = ()
  for (s1, s2) in ((-1, -1), (1, -1), (1, 1), (-1, 1)) {
    pts.push((cx + s1 * hl * ca - s2 * hw * sa, cy - s1 * hl * sa - s2 * hw * ca))
  }
  poly(pts, fill: fill)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ (a) 平行加载 ============
  // 外框（左右竖线 + 底线，上口敞开）
  draw.line(P(10.5, 27), P(10.5, 267), P(308.5, 267), P(308.5, 27), stroke: st(0.95pt, black))
  // 阴模与压坯
  die(44, 275, 156, 260)
  compact(63, 159, 257, 242, 66.5)
  // 水平加载梁及两端竖挡块
  draw.rect(P(19, 60), P(301, 77), fill: grey, stroke: none)
  draw.rect(P(19, 43), P(28, 93), fill: grey, stroke: none)
  draw.rect(P(292, 43), P(301, 93), fill: grey, stroke: none)
  // 连接柱与压头板
  draw.rect(P(141, 77), P(178, 110), fill: grey, stroke: none)
  draw.rect(P(65, 110), P(254, 142), fill: grey, stroke: none)
  // 中央空心双向箭头
  vdouble(159.5, 34, 101)
  // 标签 (a)
  draw.content(P(160, 297), text(size: 12.5pt, weight: "bold")[(a)], anchor: "center", padding: 0pt)

  // ============ (b) 倾斜加载 ============
  // 外框
  draw.line(P(350.5, 27), P(350.5, 267), P(648.5, 267), P(648.5, 27), stroke: st(0.95pt, black))
  // 阴模与压坯
  die(384, 615, 154, 260)
  compact(403, 159, 597, 242, 406.5)
  // 倾斜压头组件：压头板、连接柱、倾斜梁（整体抬起约 11°）
  rrect(502, 124.5, 93, 16, 10.8)
  rrect(497, 88, 21, 20.5, 100.6)
  rrect(498, 67.85, 130.4, 8.5, 11.03)
  // 左端支承三角 + 支点 + 竖向双向箭头
  poly(((352, 90.5), (372, 73), (372, 108)), fill: white, stroke: st(0.9pt, black))
  draw.circle(P(380, 90.5), radius: 5.6 * u, fill: black, stroke: none)
  vdouble(380, 52, 131)
  // 右端支承三角 + 支点 + 竖向双向箭头
  poly(((641, 44), (623, 30), (623, 58)), fill: white, stroke: st(0.9pt, black))
  draw.circle(P(617.5, 44), radius: 5.6 * u, fill: black, stroke: none)
  vdouble(628.5, 12, 78)
  // 标签 (b)
  draw.content(P(500, 297), text(size: 12.5pt, weight: "bold")[(b)], anchor: "center", padding: 0pt)
})
