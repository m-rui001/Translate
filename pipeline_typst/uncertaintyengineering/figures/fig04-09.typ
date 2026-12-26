// =====================================================================
// 图 4.9 —— 预钻孔的五种几何/误差示意
// 原图：pipeline_typst/uncertaintyengineering/figures/fig04-09.png（1134×424 px）
// (a) 预钻几何（理想同心）与轴线偏移（主轴相对孔轴线偏移）；
// (b) 预钻斜率孔（孔轴线倾斜）；
// (c) 跳动误差（刀具相对主轴偏心）与同步误差（回转+轴向进给偏差）。
// 剖面线、主轴、刀具、孔与点划中心线均按原图像素位置绘制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 14 / 1134
#set page(width: 14cm, height: 424 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#111111")
#let c-gray = rgb("#c8c8c8")
#let c-darkgray = rgb("#8a8a8a")

// 斜剖面线（屏幕坐标下自左下向右上，y = c − x），裁剪到矩形 [x0,x1]×[y0,y1]
#let hatch(x0, x1, y0, y1, step: 11) = {
  let c = x0 + y0
  while c <= x1 + y1 {
    let xa = calc.max(x0, c - y1)
    let xb = calc.min(x1, c - y0)
    if xb > xa {
      draw.line(P(xa, c - xa), P(xb, c - xb), stroke: 1.0pt + c-ink)
    }
    c += step
  }
}

// 多边形内斜剖面线：对每条 y = c − x 求与多边形边的交点，取内部区间
#let hatch-poly(pts, step: 11) = {
  let n = pts.len()
  let ys = pts.map(p => p.at(1))
  let xs = pts.map(p => p.at(0))
  let cmin = calc.min(..xs) + calc.min(..ys)
  let cmax = calc.max(..xs) + calc.max(..ys)
  let c = cmin + 6
  while c <= cmax {
    let ts = ()
    for i in range(n) {
      let (x1, y1) = pts.at(i)
      let (x2, y2) = pts.at(calc.rem(i + 1, n))
      let r1 = x1 + y1 - c
      let r2 = x2 + y2 - c
      if (r1 <= 0 and r2 > 0) or (r1 > 0 and r2 <= 0) {
        let t = r1 / (r1 - r2)
        ts.push((x1 + t * (x2 - x1), y1 + t * (y2 - y1)))
      }
    }
    ts = ts.sorted(key: p => p.at(0))
    let k = 0
    while k + 1 < ts.len() {
      let a = ts.at(k)
      let b = ts.at(k + 1)
      if b.at(0) - a.at(0) > 0.5 {
        draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1.0pt + c-ink)
      }
      k += 2
    }
    c += step
  }
}

// 点划中心线
#let centerline(x, y0, y1) = {
  draw.line(
    P(x, y0), P(x, y1),
    stroke: (paint: c-ink, thickness: 0.9pt, dash: (14pt, 4pt, 2pt, 4pt)),
  )
}

// 斜向点划线（从 (xa,ya) 到 (xb,yb)）
#let centerline-seg(xa, ya, xb, yb) = {
  draw.line(
    P(xa, ya), P(xb, yb),
    stroke: (paint: c-ink, thickness: 0.9pt, dash: (14pt, 4pt, 2pt, 4pt)),
  )
}

// 主轴方块 + 刀具（竖直）
#let spindle(cx, tx: none, ty-top: 76) = {
  let tx = if tx == none { cx } else { tx }
  // 刀具（窄矩形）
  draw.rect(P(tx - 22, 134), P(tx + 22, 184), fill: white, stroke: 1.0pt + c-ink)
  // 主轴头（宽矩形，压在刀具上方）
  draw.rect(P(cx - 37, 76), P(cx + 37, 134), fill: white, stroke: 1.0pt + c-ink)
}

// 标准竖直工件块 + 竖直孔
#let workpiece(cx) = {
  let x0 = cx - 54
  let x1 = cx + 55
  let y0 = 230
  let y1 = 308
  let bx0 = cx - 24
  let bx1 = cx + 24
  let by = 288
  // 孔（白色）
  draw.rect(P(bx0, y0), P(bx1, by), fill: white, stroke: none)
  // 左右及底部剖面
  hatch(x0, bx0, y0, y1)
  hatch(bx1, x1, y0, y1)
  // 孔底以下整块区域
  let c = x0 + by
  while c <= x1 + y1 {
    let xa = calc.max(x0, c - y1)
    let xb = calc.min(x1, c - by)
    if xb > xa {
      draw.line(P(xa, c - xa), P(xb, c - xb), stroke: 1.0pt + c-ink)
    }
    c += 11
  }
  // 外框与孔壁
  draw.line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), close: true, stroke: 1.1pt + c-ink, fill: none)
  draw.line(P(bx0, y0), P(bx0, by), P(bx1, by), P(bx1, y0), stroke: 1.1pt + c-ink)
}

// 标题两行（居中于 cx）
#let title2(cx, l1, l2) = {
  draw.content(P(cx, 28), text(size: 10.5pt)[#l1], anchor: "center")
  draw.content(P(cx, 56), text(size: 10.5pt)[#l2], anchor: "center")
}

#canvas({
  draw.rect(P(0, 0), P(1134, 424), fill: white, stroke: none)

  // ============ (a-1) 预钻几何 ============
  spindle(146)
  workpiece(146)
  centerline(146, 74, 318)
  title2(146, "预钻", "几何")

  // ============ (a-2) 轴线偏移 ============
  let c2 = 354
  let sp2 = c2 + 20
  spindle(sp2)
  workpiece(c2)
  centerline(sp2, 74, 184)
  centerline-seg(sp2, 184, c2, 204)
  centerline(c2, 200, 318)
  title2(373, "轴线", "偏移")

  // ============ (b) 预钻斜率孔 ============
  let c3 = 561
  let x0 = c3 - 54
  let x1 = c3 + 55
  let y0 = 230
  let y1 = 308
  let by = 288
  // 斜孔：上口 538.5..586，下口 527.5..574（向左倾斜，按原图量取）
  let top-l = 539
  let top-r = 586
  let bot-l = 528
  let bot-r = 574
  // 孔洞区域留白
  draw.line(..((top-l, y0), (top-r, y0), (bot-r, by), (bot-l, by)).map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: none)
  // 剖面线：孔左侧、右侧与孔底以下三块，按多边形裁剪
  hatch-poly(((x0, y0), (top-l, y0), (bot-l, by), (x0, by)))
  hatch-poly(((top-r, y0), (x1, y0), (x1, by), (bot-r, by)))
  hatch-poly(((x0, by), (x1, by), (x1, y1), (x0, y1)))
  // 外框与孔壁
  draw.line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), close: true, stroke: 1.1pt + c-ink, fill: none)
  draw.line(P(top-l, y0), P(bot-l, by), P(bot-r, by), P(top-r, y0), stroke: 1.1pt + c-ink)
  // 主轴与倾斜中心线
  spindle(c3)
  centerline-seg(c3, 74, 552, 318)
  title2(c3, "预钻斜率", "孔")

  // ============ (c-1) 跳动误差 ============
  let c4 = 770
  spindle(c4, tx: c4 + 9)
  workpiece(c4)
  centerline(c4, 74, 318)
  // 偏置刀具的灰色点划轴线
  draw.line(
    P(c4 + 9, 112), P(c4 + 9, 214),
    stroke: (paint: c-darkgray, thickness: 0.9pt, dash: (10pt, 4pt, 2pt, 4pt)),
  )
  title2(770, "跳动", "误差")

  // ============ (c-2) 同步误差 ============
  let c5 = 978
  spindle(c5)
  workpiece(c5)
  centerline(c5, 74, 318)
  // 回转误差：围绕刀具下端的大椭圆弧（底部开口，右端带切向箭头）
  let ecy = 180
  let erx = 78.5
  let ery = 17
  let a-end = 76deg
  let a-start = 124deg
  let pts = range(49).map(i => {
    let a = a-start + (360deg + a-end - a-start) * i / 48
    (c5 + 0.5 + erx * calc.cos(a), ecy + ery * calc.sin(a))
  })
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.1pt + c-darkgray)
  // 弧末端切向箭头（指向左）
  let ax = c5 + 0.5 + erx * calc.cos(a-end)
  let ay = ecy + ery * calc.sin(a-end)
  draw.line(
    P(ax - 13, ay + 2), P(ax + 2, ay - 5), P(ax + 2, ay + 6),
    close: true, fill: c-darkgray, stroke: none,
  )
  // 轴向同步误差：刀具下端向下的灰色箭头
  draw.line(P(c5 + 0.5, 190), P(c5 + 0.5, 209), stroke: 1.4pt + c-darkgray)
  draw.line(P(c5 + 0.5, 221), P(c5 - 5.5, 207), P(c5 + 6.5, 207), close: true, fill: c-darkgray, stroke: none)
  title2(978, "同步", "误差")

  // ======================= 底部归组标记 =======================
  // (a)
  draw.content(P(146, 360), text(size: 11pt)[(a)], anchor: "center")
  // (b) 横括线：x 299..618
  draw.line(P(299, 336), P(618, 336), stroke: 0.9pt + c-ink)
  draw.line(P(299, 336), P(299, 328), stroke: 0.9pt + c-ink)
  draw.line(P(618, 336), P(618, 328), stroke: 0.9pt + c-ink)
  draw.line(P(458, 336), P(458, 348), stroke: 0.9pt + c-ink)
  draw.content(P(458, 360), text(size: 11pt)[(b)], anchor: "center")
  // (c) 横括线：x 716..1032
  draw.line(P(716, 336), P(1032, 336), stroke: 0.9pt + c-ink)
  draw.line(P(716, 336), P(716, 328), stroke: 0.9pt + c-ink)
  draw.line(P(1032, 336), P(1032, 328), stroke: 0.9pt + c-ink)
  draw.line(P(874, 336), P(874, 348), stroke: 0.9pt + c-ink)
  draw.content(P(874, 360), text(size: 11pt)[(c)], anchor: "center")
})
