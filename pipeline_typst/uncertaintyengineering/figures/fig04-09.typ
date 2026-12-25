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
  // 斜孔：上口中心 559，下口中心 552（向左倾斜）
  let top-l = 534
  let top-r = 583
  let bot-l = 528
  let bot-r = 576
  // 白色孔区域
  draw.line(..((top-l, y0), (top-r, y0), (bot-r, by), (bot-l, by)).map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: none)
  // 剖面线（整体块减去孔区域，分左/右/底三块近似）
  // 左侧区域：x0..(孔左边界)，按三角形斜边裁剪
  let c = x0 + y0
  while c <= x1 + y1 {
    let xa = calc.max(x0, c - y1)
    let xb = calc.min(x1, c - y0)
    if xb > xa {
      // 采样线段与孔区域的交，若中点在孔内则跳过
      let xm = (xa + xb) / 2
      let ym = c - xm
      // 孔内判定：按深度线性插值的左右边界
      let f = calc.max(0, calc.min(1, (ym - y0) / (by - y0)))
      let l = top-l + (bot-l - top-l) * f
      let r = top-r + (bot-r - top-r) * f
      let in-hole = ym >= y0 and ym <= by and xm > l and xm < r
      if not in-hole {
        // 将线段裁剪到孔外（简单绘制整段并用两个白色多边形覆盖孔，下面统一覆盖）
        draw.line(P(xa, ym), P(xb, c - xb), stroke: 1.0pt + c-ink)
      }
    }
    c += 11
  }
  // 重画白色孔区域覆盖孔内剖面线，再画孔壁
  draw.line(..((top-l, y0), (top-r, y0), (bot-r, by), (bot-l, by)).map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: none)
  draw.line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), close: true, stroke: 1.1pt + c-ink, fill: none)
  draw.line(P(top-l, y0), P(bot-l, by), stroke: 1.1pt + c-ink)
  draw.line(P(top-r, y0), P(bot-r, by), stroke: 1.1pt + c-ink)
  draw.line(P(bot-l, by), P(bot-r, by), stroke: 1.1pt + c-ink)
  // 主轴与倾斜中心线
  spindle(c3)
  centerline-seg(c3, 74, 552, 318)
  title2(c3, "预钻斜率", "孔")

  // ============ (c-1) 跳动误差 ============
  let c4 = 770
  spindle(c4, tx: c4 + 9)
  workpiece(c4)
  centerline(c4, 74, 318)
  title2(770, "跳动", "误差")

  // ============ (c-2) 同步误差 ============
  let c5 = 978
  spindle(c5)
  workpiece(c5)
  centerline(c5, 74, 318)
  // 回转误差：围绕刀具的椭圆弧箭头
  let erx = 38
  let ery = 22
  let pts = range(72).map(i => {
    let a = 360deg * i / 72
    (c5 + erx * calc.cos(a), 162 + ery * calc.sin(a))
  })
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, stroke: 1.2pt + c-darkgray)
  // 两个箭头头部（底部左右两侧）
  let arrow-head(ax, ay, dx, dy) = {
    draw.line(P(ax, ay), P(ax - dx * 8 + dy * 5, ay - dy * 8 - dx * 5), P(ax - dx * 8 - dy * 5, ay - dy * 8 + dx * 5), close: true, fill: c-darkgray, stroke: none)
  }
  arrow-head(c5 + erx * calc.cos(60deg), 162 + ery * calc.sin(60deg), 1, 1)
  arrow-head(c5 - erx * calc.cos(60deg), 162 + ery * calc.sin(60deg), -1, 1)
  // 轴向同步误差：刀具下端向下的粗箭头
  draw.line(P(c5, 190), P(c5, 206), stroke: 2.2pt + c-darkgray)
  draw.line(P(c5, 218), P(c5 - 8, 204), P(c5 + 8, 204), close: true, fill: c-darkgray, stroke: none)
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
