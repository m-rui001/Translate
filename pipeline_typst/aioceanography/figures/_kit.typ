// =====================================================================
// aioceanography 插图 CeTZ 通用绘图工具
// 所有坐标沿用原图像素（左上原点、y 向下），由 P(x,y) 换算到 CeTZ 坐标；
// 画布必须先用满幅白底矩形固定包围盒，避免内容自适应裁切造成漂移。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let kit(w, h, wcm) = {
  let u = wcm / w
  // 像素 → CeTZ 坐标（y 轴翻转）
  let P(x, y) = (x * u, -y * u)
  // 矩形（左上角 x0,y0；右下角 x1,y1）
  let rect(x0, y0, x1, y1, fill: white, stroke: 0.6pt, radius: 0pt) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: stroke, radius: radius)
  }
  // 圆（圆心 + 像素半径）
  let circ(x, y, r, fill: white, stroke: 0.6pt) = {
    draw.circle(P(x, y), radius: r * u, fill: fill, stroke: stroke)
  }
  // 椭圆（圆心 + x/y 像素半轴）
  let ell(x, y, rx, ry, fill: white, stroke: 0.6pt) = {
    draw.circle(P(x, y), radius: (rx * u, ry * u), fill: fill, stroke: stroke)
  }
  // 文本（居中锚点可改 west/east/north/south 等）
  let txt(x, y, body, size: 8pt, anchor: "center", fill: black, weight: "regular", style: "normal") = {
    draw.content(P(x, y), anchor: anchor, text(size: size, fill: fill, weight: weight, style: style, body))
  }
  // 折线/多边形：pts 为 (x,y) 数组
  let ln(pts, stroke: 0.6pt, dash: none) = {
    let pp = ()
    for p in pts { pp.push(P(p.at(0), p.at(1))) }
    draw.line(..pp, stroke: stroke, dash: dash)
  }
  // 闭合多边形
  let poly(pts, fill: none, stroke: 0.6pt, close: true) = {
    let pp = ()
    for p in pts { pp.push(P(p.at(0), p.at(1))) }
    draw.line(..pp, stroke: stroke, fill: fill, close: close)
  }
  // 带箭头直线（a → b）
  let arr(a, b, fill: black, stroke: 0.6pt, scale: 0.55) = {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: (end: "stealth", fill: fill, scale: scale))
  }
  (P: P, rect: rect, circ: circ, ell: ell, txt: txt, ln: ln, poly: poly, arr: arr, u: u)
}
