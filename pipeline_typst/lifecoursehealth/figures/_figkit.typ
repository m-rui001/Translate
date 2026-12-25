// ============================================================
//  CeTZ 矢量重绘公用工具（生命历程健康发育手册）
//  说明：
//   - 所有坐标沿用原图像素坐标（左上原点、y 向下），
//     由 make-kit 按画布宽度换算为厘米并翻转 y 轴。
//   - 每张图先画满幅白色底板，固定 canvas 包围盒，避免自动裁切。
//   - 文字一律用 text(...) 包裹后交给 draw.content，
//     因为 CeTZ 0.5.x 的 draw.content 顶层样式参数不作用于文字。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let c-ink = rgb("#222222")
#let c-gray = rgb("#666666")
#let c-mid = rgb("#999999")
#let c-light = rgb("#d9d9d9")
#let c-pale = rgb("#f2f2f2")
#let c-blue = rgb("#1f5c8b")
#let c-navy = rgb("#1b2f5c")
#let c-lblue = rgb("#9dc3e6")
#let c-red = rgb("#c0392b")
#let c-green = rgb("#2e7d4f")
#let c-orange = rgb("#d9822b")

// 线型 / 描边字典
#let st(ink, t, dash: none) = {
  if dash == none { (paint: ink, thickness: t) } else { (paint: ink, thickness: t, dash: dash) }
}

// 画布页面：宽度 wcm，高按原图宽高比；字体中英混排
#let figpage(wpx, hpx, wcm, body) = {
  set page(width: wcm * 1cm, height: wcm * hpx / wpx * 1cm, margin: 0pt)
  set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn", size: 8pt)
  body
}

// 生成一组以像素坐标工作的绘图函数
// u：每像素对应的厘米数（= 画布宽 cm / 原图宽 px）
#let make-kit(u) = {
  // 像素坐标 -> CeTZ 厘米坐标（y 轴翻转）
  let P(x, y) = (x * u, -y * u)

  // 文本高度（原图像素）折算为 pt，用于字号参考
  let fspx(px) = px * u * 28.35

  // 矩形（坐标可为任意对角）
  let rect(x0, y0, x1, y1, fill: none, stroke: none, radius: 0pt) = {
    draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: stroke, radius: radius)
  }

  // 圆 / 椭圆（rx、ry 为像素半径）
  let circle(x, y, r, fill: none, stroke: none) = {
    draw.circle(P(x, y), radius: r * u, fill: fill, stroke: stroke)
  }
  let ellipse(x, y, rx, ry, fill: none, stroke: none) = {
    draw.circle(P(x, y), radius: (rx * u, ry * u), fill: fill, stroke: stroke)
  }

  // 两点线段 / 带箭头线段
  let ln(a, b, stroke: auto, mark: none) = {
    if stroke == auto { stroke = st(c-ink, 0.6pt) }
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: stroke, mark: mark)
  }
  let arr(a, b, ink: c-ink, t: 0.8pt, scale: 0.5) = {
    draw.line(
      P(a.at(0), a.at(1)), P(b.at(0), b.at(1)),
      stroke: st(ink, t),
      mark: (end: "stealth", fill: ink, scale: scale),
    )
  }

  // 折线 / 闭合多边形（pts 为 (x, y) 数组）
  let pl(pts, stroke: auto, fill: none, close: false) = {
    if stroke == auto { stroke = st(c-ink, 0.6pt) }
    draw.line(
      ..pts.map(p => P(p.at(0), p.at(1))),
      stroke: stroke, fill: fill, close: close,
    )
  }

  // 光滑曲线（Catmull-Rom 样条经过给定点）
  let curve(pts, stroke: auto, fill: none, close: false) = {
    if stroke == auto { stroke = st(c-ink, 0.8pt) }
    draw.catmull(
      ..pts.map(p => P(p.at(0), p.at(1))),
      stroke: stroke, fill: fill, close: close,
    )
  }

  // 三次贝塞尔曲线
  let bez(p0, p1, p2, p3, stroke: auto) = {
    if stroke == auto { stroke = st(c-ink, 0.8pt) }
    draw.bezier(
      P(p0.at(0), p0.at(1)), P(p1.at(0), p1.at(1)),
      P(p2.at(0), p2.at(1)), P(p3.at(0), p3.at(1)),
      stroke: stroke,
    )
  }

  // 文本：anchor 取 center / west / east / north / south 等
  let txt(x, y, body, size: 7pt, fill: c-ink, anchor: "center",
          weight: "regular", style: "normal", angle: 0deg) = {
    let c = text(size: size, fill: fill, weight: weight, style: style, body)
    if angle != 0deg {
      c = rotate(angle, reflow: true, c)
    }
    draw.content(P(x, y), anchor: anchor, c)
  }

  // 多行文本：各行独立居中绘制，行距 dy（像素）
  let mtext(x, y, rows, dy: 30, size: 7pt, fill: c-ink, anchor: "center",
            weight: "regular", style: "normal") = {
    for (i, row) in rows.enumerate() {
      txt(x, y + i * dy, row, size: size, fill: fill, anchor: anchor, weight: weight, style: style)
    }
  }

  // 刻度线：从 (x, y) 向某方向绘制长度 len
  let tick(x, y, len: 6, dir: "down", stroke: auto) = {
    if stroke == auto { stroke = st(c-ink, 0.6pt) }
    let (dx, dy) = if dir == "down" { (0, len) } else if dir == "up" { (0, -len) } else if dir == "left" { (-len, 0) } else { (len, 0) }
    ln((x, y), (x + dx, y + dy), stroke: stroke)
  }

  // 带虚线边框的圆角标签框
  let tagbox(x0, y0, x1, y1, fill: white, stroke: auto, radius: 2pt) = {
    if stroke == auto { stroke = st(c-ink, 0.6pt) }
    rect(x0, y0, x1, y1, fill: fill, stroke: stroke, radius: radius)
  }

  (
    p: P, fs: fspx,
    rect: rect, circle: circle, ellipse: ellipse,
    ln: ln, arr: arr, pl: pl, curve: curve, bez: bez,
    txt: txt, mtext: mtext, tick: tick, tagbox: tagbox,
  )
}
