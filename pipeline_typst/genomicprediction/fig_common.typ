// 基因组预测书：位图重绘公共辅助函数（CeTZ 0.5.3）
#import "@preview/cetz:0.5.3": canvas, draw

// 等宽字体（R 控制台输出）
#let mono-font = ("Courier New", "Consolas")
// 普通无衬线字体（R 图形）
#let sans-font = ("Arial", "Noto Sans SC")

// 左对齐文本（x,y 为像素坐标，y 向下）
#let ltext(P, x, y, s, size: 6.5pt, fill: black, font: mono-font, weight: "regular", anchor: "west") = draw.content(P(x, y), text(font: font, size: size, fill: fill, weight: weight, s), anchor: anchor, padding: 0pt)

// 居中文本
#let ctext(P, x, y, s, size: 6.5pt, fill: black, font: mono-font, weight: "regular") = draw.content(P(x, y), text(font: font, size: size, fill: fill, weight: weight, s), anchor: "center", padding: 0pt)

// 线段
#let ln(P, x1, y1, x2, y2, color: black, w: 0.5pt) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: color, thickness: w))

// 折线
#let poly(P, pts, color: black, w: 0.5pt, fill: none, close: false, stroke: none) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: if stroke == none { color } else { stroke }, thickness: w), fill: fill, close: close)

// 矩形
#let rect(P, x1, y1, x2, y2, fill: none, stroke: black, w: 0.5pt) = draw.rect(P(x1, y1), P(x2, y2), fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: w) })

// 圆
#let circ(P, x, y, r, fill: none, stroke: black, w: 0.5pt) = draw.circle(P(x, y), radius: r * 0.0116, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: w) })

// 箭头
#let arrow(P, x1, y1, x2, y2, color: black, w: 0.6pt, size: 2.2pt) = draw.line(P(x1, y1), P(x2, y2), stroke: (paint: color, thickness: w), mark: (end: ">", fill: color, scale: 0.55))

// 坐标轴：画矩形边框 + 刻度数字（用于 R 图形）
#let axisbox(P, x0, y0, x1, y1, w: 0.5pt) = {
  draw.line(P(x0, y0), P(x1, y0), P(x1, y1), P(x0, y1), close: true, stroke: (paint: black, thickness: w))
}

// R 控制台输出块：rows 为 (x, y, 文本) 列表
#let rconsole(W, H, rows) = {
  set page(width: 16cm, height: H * 16cm / W, margin: 0pt)
  let u = 16.0 / W
  let P(x, y) = (x * u, -y * u)
  context canvas({
    draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
    rect(P, 0, 0, W, H, fill: rgb("#f7f7f7"), stroke: rgb("#e5e5e5"), w: 0.4pt)
    for r in rows {
      let (x, y, s) = r
      draw.content(P(x, y), text(font: mono-font, size: 7pt, fill: black, s), anchor: "west", padding: 0pt)
    }
  })
}

// 箱线图：给定像素坐标（cx 中心 x，hw 半宽，y* 为像素 y），白底黑边
#let boxp(P, cx, hw, ylo, yq1, ymed, yq3, yhi, w: 0.6pt) = {
  draw.line(P(cx, ylo), P(cx, yq1), stroke: (paint: black, thickness: w))
  draw.line(P(cx - hw * 0.55, ylo), P(cx + hw * 0.55, ylo), stroke: (paint: black, thickness: w))
  draw.line(P(cx, yq3), P(cx, yhi), stroke: (paint: black, thickness: w))
  draw.line(P(cx - hw * 0.55, yhi), P(cx + hw * 0.55, yhi), stroke: (paint: black, thickness: w))
  draw.rect(P(cx - hw, yq1), P(cx + hw, yq3), fill: white, stroke: (paint: black, thickness: w))
  draw.line(P(cx - hw, ymed), P(cx + hw, ymed), stroke: (paint: black, thickness: w * 1.8))
}

// 多行居中文本
#let ctext-lines(P, x, y, lines, size: 6.5pt, lh: 16, fill: black, font: mono-font) = {
  for (i, s) in lines.enumerate() {
    draw.content(P(x, y + i * lh), text(font: font, size: size, fill: fill, s), anchor: "center", padding: 0pt)
  }
}

// 圆角矩形（填充+描边）
#let rrect(P, x1, y1, x2, y2, fill: none, stroke: black, w: 0.6pt, r: 0.15) = draw.rect(
  P(x1, y1), P(x2, y2), fill: fill,
  stroke: if stroke == none { none } else { (paint: stroke, thickness: w) }, radius: r,
)

// 确定性伪随机数（LCG），用于散点云近似（非从位图提取）
#let lcg(seed, n) = {
  let out = ()
  let s = seed
  for i in range(n) {
    s = calc.rem(s * 1103515245 + 12345, 2147483648)
    out.push(s / 2147483648)
  }
  out
}

// 近似标准正态（4 个均匀数之和）
#let gauss(seed, n, scale: 1.0, mean: 0.0) = {
  let u = lcg(seed, n * 4)
  range(n).map(i => mean + scale * (u.at(4 * i) + u.at(4 * i + 1) + u.at(4 * i + 2) + u.at(4 * i + 3) - 2) * 1.73)
}

// 旋转椭圆轮廓采样点
#let ellipse-pts(cx, cy, a, b, ang, n: 72) = {
  let ca = calc.cos(ang)
  let sa = calc.sin(ang)
  range(n + 1).map(i => {
    let t = 2 * calc.pi * i / n
    let x = a * calc.cos(t)
    let y = b * calc.sin(t)
    (cx + x * ca - y * sa, cy + x * sa + y * ca)
  })
}

// 简易全连接网络绘制：cols 为每层节点数，x0/y0 为层中心起点，dx/dy 为层间/节点间距，r 为半径(cm)
#let draw-net(P, u, x0, y0, cols, dx: 200, dy: 70, r: 16, hide: (), w: 0.7pt, col: black, nodes-fill: white) = {
  for (li, n) in cols.enumerate() {
    for k in range(n) {
      let x = x0 + li * dx
      let y = y0 + (k - (n - 1) / 2) * dy
      let hidden = hide.contains((li, k))
      if not hidden {
        draw.circle(P(x, y), radius: r * u, fill: nodes-fill, stroke: (paint: col, thickness: w))
      }
    }
  }
  for li in range(cols.len() - 1) {
    let n1 = cols.at(li)
    let n2 = cols.at(li + 1)
    for k in range(n1) {
      for m in range(n2) {
        if not hide.contains((li, k)) and not hide.contains((li + 1, m)) {
          let p1 = (x0 + li * dx, y0 + (k - (n1 - 1) / 2) * dy)
          let p2 = (x0 + (li + 1) * dx, y0 + (m - (n2 - 1) / 2) * dy)
          draw.line(P(p1.at(0), p1.at(1)), P(p2.at(0), p2.at(1)), stroke: (paint: col, thickness: w))
        }
      }
    }
  }
}

// 网格矩阵：rows 为二维数组（数字或字符串），空串表示空白格
#let gridmat(P, x, y, cw, ch, rows, fill: none, size: 16pt, font: ("Arial",), w: 1.2pt, stroke: black, color: black) = {
  for (i, row) in rows.enumerate() {
    for (j, v) in row.enumerate() {
      let x1 = x + j * cw
      let y1 = y + i * ch
      draw.rect(P(x1, y1), P(x1 + cw, y1 + ch), fill: fill, stroke: (paint: stroke, thickness: w))
      if v != "" {
        draw.content(P(x1 + cw / 2, y1 + ch / 2), text(font: font, size: size, fill: color, str(v)), anchor: "center", padding: 0pt)
      }
    }
  }
}

// 实心粗箭头（水平向右）：xc1→xc2，yc 为中心线，h 为箭头总高
#let block-arrow(P, xc1, yc, xc2, h, shaft: 0.45, head: 0.65, fill: black) = {
  let hh = h / 2
  let sh = h * shaft / 2
  let xm = xc1 + (xc2 - xc1) * (1 - head)
  poly(P, ((xc1, yc - sh), (xm, yc - sh), (xm, yc - hh), (xc2, yc), (xm, yc + hh), (xm, yc + sh), (xc1, yc + sh)), fill: fill, stroke: none, close: true)
}

// 彩色网格：vals 与 colors 均为二维数组
#let cgridmat(P, x, y, cw, ch, vals, colors, size: 18pt, w: 1.4pt, color: black, font: ("Arial",)) = {
  for (i, row) in vals.enumerate() {
    for (j, v) in row.enumerate() {
      let x1 = x + j * cw
      let y1 = y + i * ch
      draw.rect(P(x1, y1), P(x1 + cw, y1 + ch), fill: colors.at(i).at(j), stroke: (paint: black, thickness: w))
      if v != "" {
        draw.content(P(x1 + cw / 2, y1 + ch / 2), text(font: font, size: size, fill: color, str(v)), anchor: "center", padding: 0pt)
      }
    }
  }
}

// Cox-de Boor 递推计算 B 样条基函数（k 为阶数，i 为基函数序号）
#let bspline(t, kn, i, k) = {
  if k == 1 {
    if i + 1 < kn.len() and kn.at(i) <= t and t < kn.at(i + 1) { 1.0 } else { 0.0 }
  } else {
    let a = if kn.at(i + k - 1) > kn.at(i) {
      (t - kn.at(i)) / (kn.at(i + k - 1) - kn.at(i)) * bspline(t, kn, i, k - 1)
    } else { 0.0 }
    let b = if kn.at(i + k) > kn.at(i + 1) {
      (kn.at(i + k) - t) / (kn.at(i + k) - kn.at(i + 1)) * bspline(t, kn, i + 1, k - 1)
    } else { 0.0 }
    a + b
  }
}

// 分段线性插值：xs 为节点，ys 为值
#let interp(x, xs, ys) = {
  if x <= xs.first() { return ys.first() }
  if x >= xs.last() { return ys.last() }
  for i in range(xs.len() - 1) {
    if x >= xs.at(i) and x <= xs.at(i + 1) {
      let r = (x - xs.at(i)) / (xs.at(i + 1) - xs.at(i))
      return ys.at(i) + r * (ys.at(i + 1) - ys.at(i))
    }
  }
  return ys.last()
}

// 三次 Hermite 样条插值（节点处用中心差分估计斜率），用于平滑曲线重绘
#let hermite(x, xs, ys) = {
  let n = xs.len()
  if x <= xs.first() { return ys.first() }
  if x >= xs.last() { return ys.last() }
  let i = 0
  for k in range(n - 1) {
    if x >= xs.at(k) and x <= xs.at(k + 1) { i = k }
  }
  let h = xs.at(i + 1) - xs.at(i)
  let s = (x - xs.at(i)) / h
  let m0 = if i == 0 {
    (ys.at(1) - ys.at(0)) / (xs.at(1) - xs.at(0))
  } else {
    (ys.at(i + 1) - ys.at(i - 1)) / (xs.at(i + 1) - xs.at(i - 1))
  }
  let m1 = if i == n - 2 {
    (ys.at(n - 1) - ys.at(n - 2)) / (xs.at(n - 1) - xs.at(n - 2))
  } else {
    (ys.at(i + 2) - ys.at(i)) / (xs.at(i + 2) - xs.at(i))
  }
  let s2 = s * s
  let s3 = s2 * s
  let h00 = 2 * s3 - 3 * s2 + 1
  let h10 = s3 - 2 * s2 + s
  let h01 = -2 * s3 + 3 * s2
  let h11 = s3 - s2
  h00 * ys.at(i) + h10 * h * m0 + h01 * ys.at(i + 1) + h11 * h * m1
}
