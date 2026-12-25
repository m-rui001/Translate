// ============================================================
// 图 28-9（PNG 名为 ch28_fig12）：公告板/替身射线起点修正对比
// 原图 ch28_fig12.png（850×1241）：6 行 × 4 列网格——
// 列 (a) 场景设置示意（Mirror / Glass 与 Origin、Reference Quad、C）；
// 列 (b) 朴素射线起点、(c) 本文起点修正、(d) 参考四边形渲染结果。
// 行依次为镜面斜置、镜面竖置、镜面正对、玻璃球（黑框）、玻璃球（半透明）、
// 玻璃球（厚边）。底部为四列斜体图注与深绿色分隔线。
// 渲染结果以矢量棋盘格/圆窗作示意近似。
// ============================================================
#set page(width: 850pt, height: 1241pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let green = rgb(156, 190, 60)
#let yellow = rgb(232, 198, 64)
#let cyan = rgb(86, 168, 196)

// 椭圆
#let oval(cx, cy, rx, ry, fill, stroke: none, w: 0pt) = {
  let pts = ()
  for i in range(24) {
    let t = i / 24 * 2 * calc.pi
    pts += (P(cx + rx * calc.cos(t), cy + ry * calc.sin(t)),)
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}
// 棋盘格矩形（从 x0,y0 到 x1,y1，cols×rows，c1/c2 两色）
#let checker(x0, y0, x1, y1, cols, rows, c1: rgb(248, 248, 248), c2: rgb(18, 18, 18)) = {
  for i in range(cols) {
    for j in range(6) {
      if j < rows {
        let xa = x0 + (x1 - x0) * i / cols
        let xb = x0 + (x1 - x0) * (i + 1) / cols
        let ya = y0 + (y1 - y0) * j / rows
        let yb = y0 + (y1 - y0) * (j + 1) / rows
        draw.rect(P(xa, ya), P(xb, yb), fill: if calc.rem(i + j, 2) == 0 { c1 } else { c2 }, stroke: none)
      }
    }
  }
}

// 渲染面板：col 索引 1..3（对应 naive/corrected/reference），row 索引 0..5
#let render-cell(col, row) = {
  let x0 = (218, 421, 624).at(col - 1) - 0
  let x1 = x0 + 197
  let bands = ((15, 163), (171, 360), (367, 557), (564, 760), (768, 964), (971, 1167))
  let (y0, y1) = bands.at(row)
  let ymid = (y0 + y1) / 2
  let hh = y1 - y0
  // 灰底
  draw.rect(P(x0, y0), P(x1, y1), fill: rgb(150, 150, 150), stroke: none)
  if row == 0 {
    // 斜置镜面：大块棋盘格平面
    checker(x0 + 30, y0 + 14, x0 + 168, y1 - 14, 4, 4)
    if col == 1 {
      draw.line(P(x0 + 30, y0 + 14), P(x0 + 30, y1 - 14), stroke: 3pt + rgb(20, 20, 20))
    }
  } else if row == 1 {
    // 竖置镜面：中央竖直棋盘柱
    let cx = x0 + 96
    let w = if col == 1 { 28 } else { 36 }
    checker(cx - w / 2, y0 + 8, cx + w / 2, y1 - 8, 2, 9)
    draw.rect(P(cx - w / 2, y0 + 8), P(cx + w / 2, y1 - 8), fill: none, stroke: 1.6pt + rgb(20, 20, 20))
  } else if row == 2 {
    // 正对镜面：棋盘墙 + 白色竖框
    checker(x0 + 18, y0 + 12, x0 + 180, y1 - 12, 4, 4)
    // 左右白色镜框条
    for bx in (x0 + 14, x0 + 176) {
      draw.rect(P(bx, y0 + 8), P(bx + 8, y1 - 8), fill: rgb(244, 244, 244), stroke: 1pt + rgb(30, 30, 30))
    }
    if col == 1 {
      // 朴素：左缘多一条暗缝
      draw.rect(P(x0 + 8, y0 + 8), P(x0 + 15, y1 - 8), fill: rgb(24, 24, 24), stroke: none)
    }
  } else if row == 3 {
    // 黑框玻璃球：方框内的圆形视窗
    draw.rect(P(x0 + 12, y0 + 12), P(x1 - 12, y1 - 12), fill: rgb(160, 160, 160), stroke: 4.2pt + rgb(10, 10, 10))
    let cx = x0 + 96
    let cy = ymid
    let r = if col == 1 { 32 } else if col == 2 { 38 } else { 38 }
    // 圆内棋盘
    draw.circle(P(cx, cy), radius: r, fill: rgb(240, 240, 240), stroke: 2pt + rgb(20, 20, 20))
    for i in range(-4, 5) {
      for j in range(-4, 5) {
        if calc.rem(i + j, 2) == 0 {
          let xa = cx + i * r / 4
          let ya = cy + j * r / 4
          let xb = xa + r / 4
          let yb = ya + r / 4
          // 近似裁剪到圆内：取小格中心判断
          let mx = (xa + xb) / 2
          let my = (ya + yb) / 2
          if (mx - cx) * (mx - cx) + (my - cy) * (my - cy) < (r - 2) * (r - 2) {
            draw.rect(P(xa, ya), P(xb, yb), fill: rgb(16, 16, 16), stroke: none)
          }
        }
      }
    }
    draw.circle(P(cx, cy), radius: r, fill: none, stroke: 2pt + rgb(20, 20, 20))
  } else if row == 4 {
    // 半透明玻璃球：淡灰圆 + 棋盘投影
    let cx = x0 + 96
    let cy = ymid
    let r = 86
    draw.circle(P(cx, cy), radius: r, fill: rgb(172, 172, 172), stroke: none)
    // 内部棋盘（略小、带灰调）
    let rr = 44
    for i in range(-4, 4) {
      for j in range(-4, 4) {
        if calc.rem(i + j, 2) == 0 {
          let xa = cx + i * rr / 4
          let ya = cy + j * rr / 4
          let xb = xa + rr / 4
          let yb = ya + rr / 4
          let mx = (xa + xb) / 2
          let my = (ya + yb) / 2
          if (mx - cx) * (mx - cx) + (my - cy) * (my - cy) < (rr - 1) * (rr - 1) {
            draw.rect(P(xa, ya), P(xb, yb), fill: rgb(28, 28, 28), stroke: none)
          }
        }
      }
    }
    if col == 1 {
      draw.circle(P(cx, cy), radius: rr, fill: none, stroke: 1.6pt + rgb(40, 40, 40))
    }
    // 玻璃球外沿高光弧
    draw.catmull(P(cx - r + 6, cy - 40), P(cx - r + 22, cy - 70), P(cx - 40, cy - r + 8),
      stroke: (paint: rgb(226, 226, 226), thickness: 4pt, cap: "round"))
    draw.catmull(P(cx + 30, cy - r + 6), P(cx + 60, cy - 66), P(cx + r - 8, cy - 30),
      stroke: (paint: rgb(226, 226, 226), thickness: 4pt, cap: "round"))
    // 底部白色反光
    draw.catmull(P(cx - 40, cy + r - 8), P(cx, cy + r - 2), P(cx + 44, cy + r - 10),
      stroke: (paint: rgb(236, 236, 236), thickness: 5pt, cap: "round"))
  } else {
    // 厚黑边玻璃球
    let cx = x0 + 96
    let cy = ymid
    let r = 84
    draw.circle(P(cx, cy), radius: r, fill: rgb(172, 172, 172), stroke: 8pt + rgb(12, 12, 12))
    let rr = 44
    for i in range(-4, 4) {
      for j in range(-4, 4) {
        if calc.rem(i + j, 2) == 0 {
          let xa = cx + i * rr / 4
          let ya = cy + j * rr / 4
          let xb = xa + rr / 4
          let yb = ya + rr / 4
          let mx = (xa + xb) / 2
          let my = (ya + yb) / 2
          if (mx - cx) * (mx - cx) + (my - cy) * (my - cy) < (rr - 2) * (rr - 2) {
            draw.rect(P(xa, ya), P(xb, yb), fill: rgb(16, 16, 16), stroke: none)
          }
        }
      }
    }
    draw.circle(P(cx, cy), radius: rr, fill: none, stroke: 2pt + rgb(20, 20, 20))
    draw.circle(P(cx, cy), radius: r, fill: none, stroke: 8pt + rgb(12, 12, 12))
  }
}

// 左列场景示意（row 0..5）：绿色入射光线、镜面/玻璃、参考四边形、C 点
#let setup-cell(row) = {
  let bands = ((15, 163), (171, 360), (367, 557), (564, 760), (768, 964), (971, 1167))
  let (y0, y1) = bands.at(row)
  let cy = (y0 + y1) / 2
  let t(k) = y0 + k * (y1 - y0) / 148.0
  // 文字标注（行内统一位置）
  draw.content(P(22, t(32)), anchor: "west", text(size: 12.5pt, fill: rgb(20, 20, 20), font: ("Arial", "Noto Sans SC"))[原点])
  draw.content(P(22, t(88)), anchor: "west", text(size: 12pt, fill: rgb(20, 20, 20))[参考])
  draw.content(P(22, t(106)), anchor: "west", text(size: 12pt, fill: rgb(20, 20, 20))[四边形])
  // 绿色水平入射线（自左缘到 x≈150）
  draw.line(P(12, t(58)), P(150, t(58)), stroke: 2.2pt + green)
  draw.circle(P(14, t(58)), radius: 4.2, fill: green, stroke: none)
  // 参考四边形箭头（指向右上方）
  draw.line(P(60, t(120)), P(112, t(128)), stroke: 2.2pt + black,
    mark: (end: "stealth", scale: 0.6, fill: black))
  if row <= 2 {
    // 镜面：斜/竖/正对（用黑线 + 弧线示意）
    draw.content(P(92, t(20)), anchor: "west", text(size: 12pt, fill: rgb(20, 20, 20), style: "italic")[镜面])
    if row == 0 {
      draw.line(P(112, t(8)), P(174, t(52)), stroke: 2.4pt + black)
      draw.line(P(174, t(52)), P(182, t(52)), stroke: 2.4pt + black)
    } else if row == 1 {
      draw.line(P(160, t(8)), P(160, t(58)), stroke: 2.4pt + black)
      draw.catmull(P(160, t(8)), P(180, t(14)), P(192, t(34)), P(186, t(56)), P(160, t(58)),
        stroke: (paint: black, thickness: 2.4pt, cap: "round"))
    } else {
      draw.line(P(132, t(8)), P(180, t(8)), stroke: 2.4pt + black)
      draw.line(P(132, t(58)), P(180, t(58)), stroke: 2.4pt + black)
    }
    // 绿色反射竖线（从镜面反射点向下）与 C 点
    draw.line(P(158, t(58)), P(158, t(118)), stroke: 2.2pt + green)
    draw.circle(P(158, t(120)), radius: 4, fill: yellow, stroke: 1.4pt + rgb(120, 90, 0))
    draw.content(P(172, t(108)), anchor: "west", text(size: 12pt, fill: rgb(20, 20, 20))[$C$])
  } else {
    // 玻璃：蓝色玻璃面 + 透镜/折射弧线
    draw.content(P(76, t(28)), anchor: "west", text(size: 12pt, fill: cyan)[玻璃])
    if row == 3 {
      draw.line(P(158, t(8)), P(158, t(58)), stroke: 3pt + black)
      draw.line(P(158, t(58)), P(158, t(118)), stroke: 2.2pt + cyan)
      draw.line(P(176, t(8)), P(176, t(118)), stroke: 1.6pt + black,
        mark: (start: "stealth", end: "stealth", scale: 0.5, fill: black))
    } else {
      draw.catmull(P(140, t(8)), P(158, t(34)), P(158, t(88)), P(140, t(118)),
        stroke: (paint: cyan, thickness: 2.6pt, cap: "round"))
      draw.catmull(P(164, t(8)), P(178, t(34)), P(178, t(88)), P(164, t(118)),
        stroke: (paint: cyan, thickness: 2.6pt, cap: "round"))
      draw.line(P(150, t(8)), P(150, t(118)), stroke: 1.4pt + black)
      if row == 5 {
        draw.line(P(164, t(40)), P(164, t(118)), stroke: 2.2pt + cyan)
      }
    }
    draw.circle(P(158, t(118)), radius: 4, fill: yellow, stroke: 1.4pt + rgb(120, 90, 0))
    draw.content(P(170, t(108)), anchor: "west", text(size: 12pt, fill: rgb(20, 20, 20))[$C$])
  }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(850, 1241), fill: white, stroke: none)

  // ===== 6 行 × 4 列网格 =====
  for row in range(6) {
    setup-cell(row)
    for col in range(1, 4) {
      render-cell(col, row)
    }
  }

  // ===== 底部四列图注（斜体） =====
  let caps = (("（a）场景设置", 24), ("（b）朴素起点", 224), ("（c）校正后起点", 426), ("（d）参考四边形", 626))
  for c in caps {
    draw.content(P(c.at(1), 1196), anchor: "west",
      text(size: 15pt, fill: rgb(20, 20, 20), style: "italic", font: ("Arial", "Noto Sans SC"))[#c.at(0)])
  }

  // ===== 底部深绿色分隔线 =====
  draw.line(P(14, 1225), P(836, 1225), stroke: 5pt + rgb(0, 71, 49))
})
