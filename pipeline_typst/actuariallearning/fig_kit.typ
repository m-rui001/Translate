// 精算学习图册公共绘图工具（CeTZ 0.5.3）
// 所有图均以原图像素坐标（左上原点，y 向下）为基准绘制：
//   画布统一宽 16.7cm（= 书心宽度），u = 16.7 / 原图宽（cm/px），
//   这样按章节中的 width 百分比插入时，图内字号与线宽和原图一致。
#import "@preview/cetz:0.5.3": canvas, draw

#let WCM = 16.7

// 渲染单幅图的页面与白色满幅底板
#let fig(wpx, hpx, body) = {
  let w = WCM
  let h = WCM * hpx / wpx
  let u = WCM / wpx
  let p = (x, y) => (x * u, (hpx - y) * u)
  set page(width: w * 1cm, height: h * 1cm, margin: 0pt)
  set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt,
           lang: "zh", region: "cn", hyphenate: false)
  canvas({
    draw.rect((0, 0), (w, h), fill: white, stroke: none)
    body(u, p)
  })
}

// 像素坐标 → CeTZ 坐标（y 翻转）
#let mkp(u) = (x, y) => (x * u, -y * u)

// 字号换算：px 为原图中的字体像素高度对应的字号（px 字号 ≈ 1.333 × cap 高）
#let fpt(px, u) = px * u * 28.3465pt

// 文本（支持锚点与旋转）
#let txt(p, x, y, body, size: 6pt, anchor: "center", fill: black, rot: 0deg, weight: "regular") = {
  draw.content(
    p(x, y),
    rotate(rot, reflow: true, text(size: size, fill: fill, weight: weight, body)),
    anchor: anchor,
  )
}

// 直线段
#let seg(p, a, b, lw: 0.5pt, color: black, dash: none) = {
  draw.line(
    p(a.at(0), a.at(1)),
    p(b.at(0), b.at(1)),
    stroke: (paint: color, thickness: lw, dash: dash),
  )
}

// 折线（可选闭合/填充）
#let poly(p, pts, lw: 0.5pt, color: black, fill: none, close: false, dash: none) = {
  let q = ()
  for pt in pts {
    q.push(p(pt.at(0), pt.at(1)))
  }
  if close {
    draw.line(..q, close: true, fill: fill, stroke: (paint: color, thickness: lw, dash: dash))
  } else {
    draw.line(..q, stroke: (paint: color, thickness: lw, dash: dash))
  }
}

// 实心/空心圆点
#let circ(u, p, x, y, r, fill: black, stroke: none) = {
  draw.circle(p(x, y), radius: r * u, fill: fill, stroke: stroke)
}

// 矩形（像素左上、右下）
#let boxr(p, x0, y0, x1, y1, fill: none, stroke: 0.5pt + black, r: 0pt) = {
  draw.rect(p(x0, y0), p(x1, y1), fill: fill, stroke: stroke, radius: r)
}

// 椭圆
#let oval(u, p, x, y, rx, ry, fill: none, stroke: 0.5pt + black) = {
  let q = ()
  for k in range(0, 72) {
    let a = k * 5deg
    q.push(p(x + rx * calc.cos(a), y + ry * calc.sin(a)))
  }
  draw.line(..q, close: true, fill: fill, stroke: stroke)
}

// 密集散点：pts 为 (x,y,r,color) 四元组
#let dots(u, p, pts) = {
  for pt in pts {
    draw.circle(p(pt.at(0), pt.at(1)), radius: pt.at(2) * u, fill: pt.at(3), stroke: none)
  }
}

// 便捷别名：黑色细线/灰色网格线
#let blk = rgb(0, 0, 0)
#let gry = rgb(120, 120, 120)
#let lgry = rgb(190, 190, 190)
#let red = rgb(214, 39, 40)
#let blue = rgb(31, 119, 180)
#let green = rgb(44, 160, 44)
#let orange = rgb(255, 127, 14)
#let purple = rgb(148, 103, 189)
#let brown = rgb(140, 86, 75)
#let pink = rgb(227, 119, 194)

// ---------------------------------------------------------------------------
// 通用绘图辅助（第 10–13 章统计图共用）
// ---------------------------------------------------------------------------

// 开放折线（像素坐标点列）
#let curve(p, pts, lw: 0.7pt, color: black, dash: none) = {
  if pts.len() >= 2 {
    let q = ()
    for pt in pts {
      q.push(p(pt.at(0), pt.at(1)))
    }
    draw.line(..q, stroke: (paint: color, thickness: lw, dash: dash))
  }
}

// 两条曲线之间的填充带（ribbon）：top/bottom 均为像素坐标点列
#let ribbon(p, top, bot, fill: rgb(180, 230, 230)) = {
  let q = ()
  for pt in top { q.push(p(pt.at(0), pt.at(1))) }
  for i in range(bot.len()) {
    let pt = bot.at(bot.len() - 1 - i)
    q.push(p(pt.at(0), pt.at(1)))
  }
  draw.line(..q, close: true, fill: fill, stroke: none)
}

// 开放/实心散点
#let scatter(p, pts, r: 0.7, fill: none, stroke: 0.55pt + black) = {
  for pt in pts {
    let x = pt.at(0)
    let y = pt.at(1)
    draw.circle(p(x, y), radius: r, fill: fill, stroke: stroke)
  }
}

// 散点（单个像素半径由 u 换算）
#let pts_open(u, p, pts, rpx: 2.4, lw: 0.55pt, color: black) = {
  for pt in pts {
    draw.circle(p(pt.at(0), pt.at(1)), radius: rpx * u, fill: none,
                stroke: (paint: color, thickness: lw))
  }
}
#let pts_fill(u, p, pts, rpx: 2.4, color: black) = {
  for pt in pts {
    draw.circle(p(pt.at(0), pt.at(1)), radius: rpx * u, fill: color, stroke: none)
  }
}

// 箱线图：cx 箱中心，w 箱宽；lo/q1/med/q3/hi 为像素 y 坐标（向下）
#let boxplot(p, cx, w, lo, q1, med, q3, hi, fill: rgb(217, 217, 217),
             color: black, lw: 0.6pt, outs: (), outr: 2.2, outfill: none) = {
  // 须线
  seg(p, (cx, lo), (cx, q1), lw: lw, color: color)
  seg(p, (cx, q3), (cx, hi), lw: lw, color: color)
  seg(p, (cx - w * 0.28, lo), (cx + w * 0.28, lo), lw: lw, color: color)
  seg(p, (cx - w * 0.28, hi), (cx + w * 0.28, hi), lw: lw, color: color)
  // 箱体（q1 为下四分位、q3 为上四分位；y 向下故 q1 > q3）
  draw.rect(p(cx - w / 2, q3), p(cx + w / 2, q1), fill: fill,
            stroke: (paint: color, thickness: lw))
  // 中位数
  seg(p, (cx - w / 2, med), (cx + w / 2, med), lw: lw * 1.3, color: color)
  // 离群点
  for o in outs {
    draw.circle(p(o.at(0), o.at(1)), radius: outr, fill: outfill, stroke: (paint: color, thickness: lw))
  }
}

// 柱形（像素矩形：x0..x1，ybase 为零线，yval 为柱顶）
#let bar(p, x0, x1, ybase, yval, fill: rgb(190, 190, 190), stroke: none, lw: 0.5pt) = {
  let (yt, yb) = if yval < ybase { (yval, ybase) } else { (ybase, yval) }
  draw.rect(p(x0, yt), p(x1, yb), fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: lw) })
}

// 混淆矩阵（9 类火灾原因）：x0,y0 为左上角，cw/ch 单元格宽高
#let confusion(p, x0, y0, cw, ch, data, rowlab, collab, hl, fsize, f: 14,
               colrot: -90deg) = {
  for i in range(data.len()) {
    for j in range(data.at(i).len()) {
      let v = data.at(i).at(j)
      let xa = x0 + j * cw
      let ya = y0 + i * ch
      let ishl = hl.contains((i, j))
      draw.rect(p(xa, ya), p(xa + cw, ya + ch),
                fill: if ishl { rgb(255, 235, 40) } else { white },
                stroke: (paint: rgb(90, 90, 90), thickness: 0.35pt, dash: (0.7pt, 1.1pt)))
      txt(p, xa + cw / 2, ya + ch / 2, str(v), size: f(fsize),
          anchor: "center", fill: black)
    }
    txt(p, x0 - 6, y0 + (i + 0.5) * ch, rowlab.at(i), size: f(fsize - 2),
        anchor: "east", fill: black)
  }
  for j in range(collab.len()) {
    txt(p, x0 + (j + 0.5) * cw, y0 + data.len() * ch + 42, collab.at(j),
        size: f(fsize - 7), anchor: "center", fill: black, rot: colrot)
  }
}

// 外框坐标轴：x0,y0 左上，x1,y1 右下
#let frame(p, x0, y0, x1, y1, lw: 0.55pt, color: black) = {
  draw.rect(p(x0, y0), p(x1, y1), fill: none,
            stroke: (paint: color, thickness: lw))
}
