// =====================================================================
// 图 4.112 —— 总空隙面积与总油接触面积的示意（CeTZ 手工重绘）
// 原图：pipeline_typst/multiphaseprocesses/figures/fig_4_112.png（801×410 px）
//
// 画面：左右两个方形面板
//   (左) total void area：油相/水滴界面上的 4 个灰色圆（空隙）；
//   (右) total oil contact area：同样的圆，凡落在油相中的部分画斜线阴影，
//        并用箭头指出各圆与油相的接触区域。
// 坐标沿用原图像素值（左上原点，y 向下），由 P(x, y) 统一换算。
// =====================================================================
#import "@preview/cetz:0.5.0": canvas, draw

#let W = 18cm
#let u = W / 801
#set page(width: W, height: 410 * u, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 原图像素坐标 → 画布坐标（cm，y 轴向上）
#let P(x, y) = (x * u, -y * u)

// ---------------------------------------------------------------------
// 调色板（取自原图）
// ---------------------------------------------------------------------
#let c-yellow = rgb("#FDBD29") // 油相
#let c-blue   = rgb("#5CB0CD") // 水滴（水相）
#let c-gray   = rgb("#939597") // 灰色圆（空隙/接触圆）
#let c-ink    = rgb("#221F20") // 文字、边框与线条

// 线宽与文字样式
#let frame-stroke = stroke(paint: c-ink, thickness: 1.9pt)
#let dash-stroke  = stroke(paint: c-ink, thickness: 1.5pt, dash: (3.2pt, 2.4pt))
#let title-text(body) = text(weight: "bold", size: 16pt, fill: c-ink, body)
#let label-text(body) = text(size: 15.5pt, fill: c-ink, body)
#let hatch-stroke = stroke(paint: c-ink, thickness: 0.8pt)

// ---------------------------------------------------------------------
// 面板内几何常量（以左面板为基准；右面板整体右移 DX）
// ---------------------------------------------------------------------
#let DX = 353.5        // 右面板相对左面板的水平偏移
#let frame-l = 12      // 面板左边框
#let frame-t = 65      // 面板上边框
#let frame-r = 319     // 面板右边框
#let frame-b = 372     // 面板下边框
#let radius = 27       // 灰色圆半径
// 四个圆的圆心（左面板坐标；右面板 +DX）
#let circles = ((64, 142), (163, 190.5), (203, 234), (243.5, 330))

// ---------------------------------------------------------------------
// 油水界面：一条从左边框中部平滑延伸到下边框的曲线
// 以折线控制点表示（x, y），界面右侧/上方为油相，左侧/下方为水相
// ---------------------------------------------------------------------
#let iface = (
  (14, 138), (35, 138), (60, 147), (90, 154), (115, 161),
  (137, 178), (160, 196), (179, 216), (199, 238), (217, 260),
  (227, 278), (236, 298), (243, 316), (246, 340), (246, 372),
)

// 给定纵坐标 y，返回界面横坐标 x_iface(y)（分段线性插值）
#let x-iface(y) = {
  if y <= iface.at(0).at(1) { return iface.at(0).at(0) }
  for i in range(iface.len() - 1) {
    let (x0, y0) = iface.at(i)
    let (x1, y1) = iface.at(i + 1)
    if y >= y0 and y <= y1 {
      return x0 + (x1 - x0) * (y - y0) / (y1 - y0)
    }
  }
  return iface.at(iface.len() - 1).at(0)
}

// 点 (x, y) 是否位于油相（界面右侧/上方）
#let in-oil(x, y) = x >= x-iface(y)

// ---------------------------------------------------------------------
// 箭头：从 tail 指向 tip，头部为开放式 V 形
// ---------------------------------------------------------------------
#let arrow(tail, tip, len: 22, ang: 30deg) = {
  let (tx, ty) = tail
  let (hx, hy) = tip
  draw.line(P(tx, ty), P(hx, hy), stroke: stroke(paint: c-ink, thickness: 2.3pt))
  // 箭头方向（y 向下像素坐标，直接做二维旋转，避免 y 轴翻转造成的角度镜像）
  let dx = tx - hx
  let dy = ty - hy
  let L = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / L
  let uy = dy / L
  let ca = calc.cos(ang)
  let sa = calc.sin(ang)
  for s in (-1, 1) {
    let wx = ux * ca - s * uy * sa
    let wy = s * ux * sa + uy * ca
    draw.line(P(hx, hy), P(hx + len * wx, hy + len * wy), stroke: stroke(paint: c-ink, thickness: 2.3pt))
  }
}

// ---------------------------------------------------------------------
// 右面板：圆内落在油相的部分画 45° 斜线阴影 + 虚线圆弧描边
//   （逐条与圆求交，再按油水界面裁掉水相一侧）
// ---------------------------------------------------------------------
#let hatch-circle(cx, cy, r, off: 0) = {
  // 斜线方向：y = -x + c（“/”方向）
  let s-max = r * calc.sqrt(2)
  let step = 4.2 // 斜线间距（px）
  let c0 = cx + cy // 使 s = c - cx - cy 落在 [-s-max, s-max] 内
  let c = c0 - s-max
  while c <= c0 + s-max {
    // 直线与圆的交点参数 t = x - cx
    let s = c - cx - cy
    let disc = 2 * r * r - s * s
    if disc > 0 {
      let half = calc.sqrt(disc) / 2
      let t0 = (s - half) / 2
      let t1 = (s + half) / 2
      // 在交点区间内以 1 px 步长采样，找出位于油相的连续段
      let n = int(t1 - t0) + 1
      let start = none
      for k in range(n + 1) {
        let t = t0 + k * (t1 - t0) / n
        let x = cx + t
        let y = c - x
        let ok = k < n and in-oil(x - off, y)
        if ok and start == none { start = t }
        if not ok and start != none {
          let xa = cx + start
          let xb = cx + t
          draw.line(P(xa, c - xa), P(xb, c - xb), stroke: hatch-stroke)
          start = none
        }
      }
    }
    c += step
  }
  // 油相一侧的圆周：虚线描边
  let n = 150
  let seg = ()
  for k in range(n + 1) {
    let a = 2 * calc.pi * k / n
    let x = cx + r * calc.cos(a)
    let y = cy + r * calc.sin(a)
    let ok = k < n and in-oil(x - off, y)
    if ok { seg.push((x, y)) } else if seg.len() > 1 {
      // 每隔一小段断开，形成虚线效果
      let m = seg.len()
      let i = 0
      while i < m - 1 {
        let j = calc.min(i + 3, m - 1)
        draw.line(P(seg.at(i).at(0), seg.at(i).at(1)), P(seg.at(j).at(0), seg.at(j).at(1)), stroke: stroke(paint: c-ink, thickness: 1.3pt))
        i = j + 2
      }
      seg = ()
    }
  }
  if seg.len() > 1 {
    let m = seg.len()
    let i = 0
    while i < m - 1 {
      let j = calc.min(i + 3, m - 1)
      draw.line(P(seg.at(i).at(0), seg.at(i).at(1)), P(seg.at(j).at(0), seg.at(j).at(1)), stroke: stroke(paint: c-ink, thickness: 1.3pt))
      i = j + 2
    }
  }
}

// ---------------------------------------------------------------------
// 绘制一个面板
//   dx     : 面板水平偏移
//   title  : 面板标题
//   hatched: 是否对圆做油相斜线阴影
//   arrows : 箭头列表 (tail, tip)（以左面板坐标给出）
// ---------------------------------------------------------------------
#let panel(dx, title, hatched: false, arrows: ()) = {
  // 面板底色：先铺满油相黄，再把水相（界面左下侧）用蓝色多边形覆盖
  draw.rect(P(frame-l + dx, frame-t), P(frame-r + dx, frame-b), fill: c-yellow, stroke: none)
  // 水相多边形：沿界面折线到底部，再回到左边框底部
  let water = iface.map(p => P(p.at(0) + dx, p.at(1)))
  water.push(P(frame-l + dx, frame-b))
  water.push(P(frame-l + dx, iface.at(0).at(1)))
  draw.line(..water, close: true, fill: c-blue, stroke: none)
  // 界面虚线：沿折线画虚线
  for i in range(iface.len() - 1) {
    let (x0, y0) = iface.at(i)
    let (x1, y1) = iface.at(i + 1)
    draw.line(P(x0 + dx, y0), P(x1 + dx, y1), stroke: dash-stroke)
  }
  // 灰色圆
  for (cx, cy) in circles {
    draw.circle(P(cx + dx, cy), radius: radius * u, fill: c-gray, stroke: none)
    if hatched { hatch-circle(cx + dx, cy, radius, off: dx) }
  }
  // 面板边框
  draw.rect(P(frame-l + dx, frame-t), P(frame-r + dx, frame-b), fill: none, stroke: frame-stroke)
  // 标题与区域文字
  draw.content(P(166 + dx, 28), title-text(title), anchor: "center")
  draw.content(P(257 + dx, 88), label-text[oil phase], anchor: "center")
  draw.content(P(24 + dx, 349), label-text[water droplet], anchor: "west")
  // 箭头
  for (tail, tip) in arrows {
    arrow((tail.at(0) + dx, tail.at(1)), (tip.at(0) + dx, tip.at(1)))
  }
}

#canvas({
  // 铺满整页的白色底板，固定画布边界
  draw.rect((0cm, 0cm), (W, -410 * u), fill: white, stroke: none)

  // 左面板：total void area —— 箭头指向第一、第三个圆的空隙区
  panel(0, "total void area", hatched: false, arrows: (
    ((150, 92), (111, 142)),
    ((307, 241), (235, 263)),
  ))

  // 右面板：total oil contact area —— 圆与油相接触的部分加斜线阴影，6 个箭头
  panel(DX, "total oil contact area", hatched: true, arrows: (
    ((74, 77), (69, 113)),
    ((164, 95), (119, 147)),
    ((226.5, 116), (189, 160)),
    ((284, 170), (234, 210)),
    ((304, 242), (241.5, 270)),
    ((316.5, 312), (279, 324)),
  ))
})
