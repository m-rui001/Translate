// 学习分析教材 ch18 的 ENA / ONA 网络图与点图共用助手（CeTZ 0.5.3）。
// 坐标约定：与各图一致，直接在原图像素坐标系中作图（P(x,y) 已由调用方定义）。
// ENA 六个标准节点相对“坐标轴交点”的像素偏移（以 ch18_01 = 621×409 为基准），
// 其他图按 s = 图宽/621 缩放即可与原图节点位置吻合（已逐图校验）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "_la_vec.typ": *

#let EN = (
  TC: (-122, -128),
  DR: (126, -34),
  Data: (-14, 18),
  Perf: (119, 108),
  Client: (-38, 97),
  Collab: (-258, 71),
)
#let EN_LABEL = (
  TC: "Technical.Constraints",
  DR: "Design.Reasoning",
  Data: "Data",
  Perf: "Performance.Parameters",
  Client: "Client.and.Consultant.Requests",
  Collab: "Collaboration",
)
// 每个节点标签的锚点与偏移（以基准像素计）
#let EN_ANCHOR = (
  TC: ("south", 0, -10),
  DR: ("south", 0, -10),
  Data: ("west", 10, 0),
  Perf: ("west", 10, 0),
  Client: ("east", -10, 0),
  Collab: ("south", 0, 10),
)

// 颜色
#let AXCOL = rgb("#555555")
#let NODECOL = rgb("#262638")
#let NODECORE = rgb("#e8a0a8")
#let EDGE_PINK = rgb("#e85a70")
#let EDGE_BLUE = rgb("#4a78c8")

// 画坐标轴十字：从 (cx,cy) 延伸到给定边界
#let ena-axes(P, cx, cy, x0, x1, y0, y1, stroke: 0.8pt + AXCOL) = {
  draw.line(P(x0, cy), P(x1, cy), stroke: stroke)
  draw.line(P(cx, y0), P(cx, y1), stroke: stroke)
}

// 画节点（圆点 + 标签）
#let ena-nodes(P, u, cx, cy, s, W,
              keys: ("TC", "DR", "Data", "Perf", "Client", "Collab"),
              r: 4.8, node-fill: NODECOL, core: NODECORE, labels: true,
              font-px: 10.5, label-fill: rgb("#2e2e2e"), label-keys: (:)) = {
  let fs = font-px * 14.0 / W * 28.35
  for k in keys {
    let (dx, dy) = EN.at(k)
    let x = cx + dx * s
    let y = cy + dy * s
    draw.circle(P(x, y), radius: r * s * u * 1cm, fill: node-fill, stroke: none)
    if core != none and r > 2 {
      draw.circle(P(x, y), radius: r * s * 0.38 * u * 1cm, fill: core, stroke: none)
    }
    if labels {
      let (anc, ox, oy) = EN_ANCHOR.at(k)
      let lab = if k in label-keys { label-keys.at(k) } else { EN_LABEL.at(k) }
      draw.content(P(x + ox * s, y + oy * s), text(font: "Arial", size: fs * 1pt, fill: label-fill)[#lab], anchor: anc, padding: 0pt)
    }
  }
}

// 通用网络：edges 为 (a, b, weight) 数组，weight 0..1 决定粗细/透明度；
// 先画边后画节点，保证节点覆盖边端。
#let ena-net(P, u, cx, cy, s, W, edges,
             color: EDGE_PINK, max-w: 7.0, min-alpha: 0.12, max-alpha: 0.95,
             node-r: 4.8, keys: ("TC", "DR", "Data", "Perf", "Client", "Collab"),
             labels: true, font-px: 10.5, label-fill: rgb("#2e2e2e"), label-keys: (:),
             core: NODECORE, node-fill: NODECOL, faint: 0.0) = {
  // 可选：为未列出的节点对补画极淡的背景边（还原原图中几乎透明的完整连接网）
  let allpairs = (("TC","DR"),("TC","Data"),("TC","Perf"),("TC","Client"),("TC","Collab"),
    ("DR","Data"),("DR","Perf"),("DR","Client"),("DR","Collab"),("Data","Perf"),
    ("Data","Client"),("Data","Collab"),("Perf","Client"),("Perf","Collab"),("Client","Collab"))
  if faint > 0 {
    let have = edges.map(e => (e.at(0), e.at(1)))
    for pr in allpairs {
      if not (pr in have) {
        let (a, b) = pr
        let (adx, ady) = EN.at(a)
        let (bdx, bdy) = EN.at(b)
        draw.line(P(cx + adx * s, cy + ady * s), P(cx + bdx * s, cy + bdy * s),
          stroke: 0.45pt + color.transparentize(92%))
      }
    }
  }
  for e in edges {
    let (a, b, w) = e
    let (adx, ady) = EN.at(a)
    let (bdx, bdy) = EN.at(b)
    let lw = max-w * w * s * u * 1cm
    let alpha = min-alpha + (max-alpha - min-alpha) * w
    draw.line(P(cx + adx * s, cy + ady * s), P(cx + bdx * s, cy + bdy * s),
      stroke: lw + color.transparentize((1 - alpha) * 1%))
  }
  ena-nodes(P, u, cx, cy, s, W, keys: keys, r: node-r, node-fill: node-fill, core: core,
    labels: labels, font-px: font-px, label-fill: label-fill, label-keys: label-keys)
}

// 点图：直接按原图像素坐标画散点（pts 为 (x,y) 数组），可选均值方块与置信区间箱。
#let ena-points(P, u, W, pts, color: rgb("#e03a3a"), r: 4.0, shape: "circle") = {
  for pt in pts {
    let (x, y) = pt
    if shape == "circle" {
      draw.circle(P(x, y), radius: r * u * 1cm, fill: color, stroke: none)
    } else if shape == "square" {
      draw.rect(P(x - r, y + r), P(x + r, y - r), fill: color, stroke: none)
    } else {
      draw.rect(P(x - r, y + r), P(x + r, y - r), fill: none, stroke: 1.2pt + color)
    }
  }
}

// 置信区间箱 + 均值方块（以均值点 mx,my 与半宽 hw、半高 hh 绘制）
#let ena-ci(P, u, W, mx, my, hw, hh, color: rgb("#c82828"), box: rgb("#8a1a1a")) = {
  // 箱体（矩形）与内部十字线、四角短刻线、中心均值方块
  draw.rect(P(mx - hw, my + hh), P(mx + hw, my - hh), fill: none, stroke: 1.2pt + box)
  draw.line(P(mx - hw, my), P(mx + hw, my), stroke: 1pt + box)
  draw.line(P(mx, my - hh), P(mx, my + hh), stroke: 1pt + box)
  draw.rect(P(mx - 4, my + 4), P(mx + 4, my - 4), fill: box, stroke: none)
}

// ===================== ONA / 高亮粗带网络（ch18_14 起）=====================
// ONA 六节点相对十字交点的偏移（基准 ch18_14 = 633×665），布局相对 ENA 旋转。
#let ON = (
  DR: (47, -146),
  TC: (-98, -82),
  Client: (-10, -18),
  Collab: (-186, 66),
  Data: (-39, 226),
  Perf: (149, 110),
)
#let ON_R = (DR: 17.0, TC: 23.0, Client: 5.0, Collab: 6.0, Data: 17.0, Perf: 13.0)
#let ON_LABEL = (DR: "Design.Reasoning", TC: "Technical.Constraints", Client: "Client.and.Consultant.Requests", Collab: "Collaboration", Data: "Data", Perf: "Performance.Parameters")
// 标签偏移：相对于节点中心（基准像素，随 s 缩放）
#let ON_LAB = (
  DR: ("south", 0, -14, 10.5),
  TC: ("south", -10, -18, 10.5),
  Client: ("south", 0, -8, 9.5),
  Collab: ("east", -8, 0, 9.5),
  Data: ("west", 8, 0, 10.5),
  Perf: ("south", 24, -4, 10.5),
)

// 绘制 ONA 粗带网络：edges 为 (a,b,weight,color)；ribbon-w 为权重 1 对应的带宽度（像素）
#let ona-net(P, u, cx, cy, s, W, edges,
             node-r: ON_R, node-fill: rgb("#2b2b3a"), core: rgb("#f0a8b0"),
             ribbon-w: 26.0, faint: 0.55, labels: true, font-px: 10.5,
             label-fill: rgb("#333333"), edge-alpha: 0.45) = {
  // 背景浅灰全连接网
  let allpairs = (("TC","DR"),("TC","Data"),("TC","Perf"),("TC","Client"),("TC","Collab"),
    ("DR","Data"),("DR","Perf"),("DR","Client"),("DR","Collab"),("Data","Perf"),
    ("Data","Client"),("Data","Collab"),("Perf","Client"),("Perf","Collab"),("Client","Collab"))
  if faint > 0 {
    for pr in allpairs {
      let (a, b) = pr
      let (adx, ady) = ON.at(a)
      let (bdx, bdy) = ON.at(b)
      draw.line(P(cx + adx * s, cy + ady * s), P(cx + bdx * s, cy + bdy * s),
        stroke: 0.5pt + rgb("#777777").transparentize(75%))
    }
  }
  for e in edges {
    let (a, b, w, col) = e
    let (adx, ady) = ON.at(a)
    let (bdx, bdy) = ON.at(b)
    let lw = ribbon-w * w * s * u * 1cm
    draw.line(P(cx + adx * s, cy + ady * s), P(cx + bdx * s, cy + bdy * s),
      stroke: lw + col.transparentize((1 - edge-alpha) * 1%))
  }
  for (k, dx) in ON {
    let x = cx + dx.at(0) * s
    let y = cy + dx.at(1) * s
    let r = node-r.at(k)
    draw.circle(P(x, y), radius: r * s * u * 1cm, fill: node-fill, stroke: none)
    draw.circle(P(x, y), radius: r * s * 0.34 * u * 1cm, fill: core, stroke: none)
    if labels {
      let (anc, ox, oy, fpx) = ON_LAB.at(k)
      let fs = fpx * 14.0 / W * 28.35
      draw.content(P(x + ox * s, y + oy * s), text(font: "Arial", size: fs * 1pt, fill: label-fill)[#ON_LABEL.at(k)], anchor: anc, padding: 0pt)
    }
  }
}

// 居中粗体标题（ch18 各网络图顶部）
#let ena-title(P, W, H, body, y: 12, font-px: 12.5) = {
  let fs = font-px * 14.0 / W * 28.35
  draw.content(P(W / 2, y), text(font: "Arial", size: fs * 1pt, weight: "bold", fill: rgb("#222222"))[#body], padding: 0pt)
}
