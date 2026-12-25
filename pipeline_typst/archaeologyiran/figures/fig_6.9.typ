// =====================================================================
// 图 6.9 —— 泥锥、泥球、泥盘与双锥器统计（柱状图 + 标本图录）
// 原图：figures/fig_6.9.jpg（677×758）
// 说明：上部柱状图：Cone ≈52、Sphere ≈26、Disk ≈18、Bicone ≈2（纵轴 0–60，
//       步长 10），各柱顶附实物小图；下部为四组器物图录（每件上线描图、
//       下黑剪影与编号）：Cones（1000–4001）、Spheres（1111–2241）、
//       Disks and ovoids（1211–2312）、Bicones and other shapes（1311–3312）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 677
#let H = 758
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 5pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let blue = rgb("#4a84bd")
#let greyc = rgb("#9a9a9a")
#let ln = (paint: ink, thickness: 0.5pt)
#let ln2 = (paint: ink, thickness: 0.35pt)

// 柱状图纵轴：y=276 为 0，每 10 单位 43 px（60 → y=18）
#let yval(v) = 276 - v * 4.3

// 小器物图：type 1 锥 2 球 3 盘 4 双锥
#let objimg(cx, cy, typ, s: 1, dark: false) = {
  let f = if dark { rgb("#303030") } else { rgb("#c8c8c8") }
  let st = if dark { (paint: rgb("#1a1a1a"), thickness: 0.4pt) } else { ln2 }
  if typ == 1 {
    // 锥：三角锥体 + 底脚
    draw.line(P(cx - 9 * s, cy + 14 * s), P(cx - 2 * s, cy - 14 * s), P(cx + 4 * s, cy - 14 * s),
      P(cx + 10 * s, cy + 14 * s), close: true, fill: f, stroke: st)
    draw.line(P(cx - 6 * s, cy + 14 * s), P(cx + 6 * s, cy + 14 * s), P(cx + 8 * s, cy + 20 * s),
      P(cx - 8 * s, cy + 20 * s), close: true, fill: f, stroke: st)
  } else if typ == 2 {
    draw.circle(P(cx, cy + 2 * s), radius: 17 * s * u, fill: f, stroke: st)
    draw.line(P(cx - 8 * s, cy - 8 * s), P(cx + 2 * s, cy - 14 * s), P(cx + 10 * s, cy - 4 * s), stroke: st)
  } else if typ == 3 {
    draw.line(P(cx - 16 * s, cy - 8 * s), P(cx, cy - 12 * s), P(cx + 16 * s, cy - 6 * s),
      P(cx + 14 * s, cy + 10 * s), P(cx, cy + 14 * s), P(cx - 14 * s, cy + 8 * s), close: true, fill: f, stroke: st)
  } else {
    // 双锥：哑铃/线轴形
    draw.line(P(cx - 16 * s, cy - 6 * s), P(cx - 8 * s, cy - 10 * s), P(cx - 4 * s, cy - 4 * s),
      P(cx - 4 * s, cy + 8 * s), P(cx - 10 * s, cy + 12 * s), P(cx - 16 * s, cy + 6 * s), close: true, fill: f, stroke: st)
    draw.line(P(cx + 16 * s, cy - 6 * s), P(cx + 8 * s, cy - 10 * s), P(cx + 4 * s, cy - 4 * s),
      P(cx + 4 * s, cy + 8 * s), P(cx + 10 * s, cy + 12 * s), P(cx + 16 * s, cy + 6 * s), close: true, fill: f, stroke: st)
    draw.line(P(cx - 4 * s, cy), P(cx + 4 * s, cy), stroke: (paint: ink, thickness: 1.4pt))
  }
}

// 标本条目：上线描、下黑剪影、编号文字
#let item(cx, cy, typ, seed: 1, tag: "") = {
  // 线描图
  objimg(cx, cy, typ, s: 0.72, dark: false)
  // 黑色剪影（正/侧视小剪影）
  objimg(cx, cy + 22, typ, s: 0.5, dark: true)
  if tag != "" {
    draw.content(P(cx, cy + 34), text(size: 3.6pt)[#tag], anchor: "center")
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上部：柱状图 =================
  // 纵轴线与刻度
  draw.line(P(64, 18), P(64, 276), stroke: ln)
  draw.line(P(64, 276), P(664, 276), stroke: ln)
  for k in range(7) {
    let y = 276 - k * 43
    draw.line(P(58, y), P(64, y), stroke: ln)
    draw.content(P(52, y), text(size: 5.2pt)[#(k * 10)], anchor: "east")
    if k > 0 { draw.line(P(64, y), P(664, y), stroke: (paint: rgb("#dddddd"), thickness: 0.3pt)) }
  }
  // 柱（数值：Cone 52，Sphere 26，Disk 18，Bicone 2.5）
  let bars = ((92, 52, "锥形", 1), (252, 26, "球形器", 2), (412, 18, "圆盘", 3), (572, 2.5, "双锥形器", 4))
  for b in bars {
    let x0 = b.at(0)
    let v = b.at(1)
    draw.rect(P(x0, yval(v)), P(x0 + 64, 276), fill: blue, stroke: none)
    draw.content(P(x0 + 32, 290), text(size: 7pt)[#(b.at(2))], anchor: "center")
    // 柱顶实物小图
    let cx = x0 + 32
    let cy = yval(v) - 26
    if b.at(3) == 1 { objimg(cx, cy, 1, s: 1.1, dark: true) }
    else if b.at(3) == 2 { objimg(cx, cy, 2, s: 0.95, dark: true) }
    else if b.at(3) == 3 { objimg(cx, cy, 3, s: 0.95, dark: true) }
    else { objimg(cx, cy, 4, s: 0.8, dark: true) }
  }

  // ================= 左下：Cones =================
  draw.content(P(12, 346), text(size: 8pt)[锥形器], anchor: "west")
  let ctags = (
    ("1000", "1001", "1011", "1020", "1021", "1030", "1031"),
    ("2000", "2001", "2010", "2021", "2030", "2031", ""),
    ("3000", "3001", "3010", "3021", "3030", "3031", ""),
    ("4000", "4001", "4010", "4021", "4030", "4031", ""),
  )
  for r in range(4) {
    for c in range(7) {
      let cx = 28 + c * 44
      let cy = 376 + r * 52
      let tg = ctags.at(r).at(c)
      if tg != "" { item(cx, cy, 1, seed: r * 7 + c, tag: tg) }
    }
  }

  // ================= 右下：Spheres =================
  draw.content(P(350, 346), text(size: 8pt)[球形器], anchor: "west")
  let stags = (
    ("1111", "1112", "1121", "1122", "1211", "1221", "1231"),
    ("2111", "2112", "2211", "2212", "2311", "2321", "2241"),
  )
  for r in range(2) {
    for c in range(7) {
      let cx = 370 + c * 44
      let cy = 380 + r * 62
      item(cx, cy, 2, tag: stags.at(r).at(c))
    }
  }

  // ================= 左下：Disks and ovoids =================
  draw.content(P(12, 594), text(size: 8pt)[圆盘 与 ovoids], anchor: "west")
  let dtags = (
    ("1211", "1212", "1221", "1222", "1231", "1232"),
    ("2111", "2112", "2211", "2212", "2311", "2312"),
  )
  for r in range(2) {
    for c in range(6) {
      let cx = 30 + c * 50
      let cy = 626 + r * 56
      item(cx, cy, 3, tag: dtags.at(r).at(c))
    }
  }
  // 右侧一列（球/椭圆小件）
  for r in range(2) {
    for c in range(2) {
      item(362 + c * 44, 626 + r * 56, 2, tag: "")
    }
  }

  // ================= 右下：Bicones and other shapes =================
  draw.content(P(350, 594), text(size: 8pt)[双锥形器 与 其他 shapes], anchor: "west")
  let btags = (
    ("1311", "1311", "1321", "1331", "1331", ""),
    ("3111", "3111", "3211", "3211", "3311", ""),
  )
  for r in range(2) {
    for c in range(6) {
      let cx = 374 + c * 48
      let cy = 624 + r * 58
      item(cx, cy, 4, tag: btags.at(r).at(c))
    }
  }
  // 右下最右一列（两件方形/圆角）
  for r in range(2) {
    draw.rect(P(640, 612 + r * 58), P(662, 632 + r * 58), fill: rgb("#c8c8c8"), stroke: ln2)
    draw.rect(P(644, 636 + r * 58), P(660, 650 + r * 58), fill: rgb("#303030"), stroke: none)
  }
})
