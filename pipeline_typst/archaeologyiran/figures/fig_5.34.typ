// =====================================================================
// 图 5.34 —— Tepe Guran，G1 沟渠的发掘剖面图以及相关的彩陶类型
// 原图：figures/fig_5.34.jpg（1041×428）
// 说明：左侧为土丘南壁阶梯状剖面（分层用细密竖排晕滃线表现，夹黑色
//       厚层、砾石与冲蚀虚线）；右侧竖排标注各陶系名称并绘出典型陶器
//       （黑彩带、锯齿纹、划纹、红陶等）。保留剖面列字母 A–V、
//       左下角标题与 0–5 m 比例尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1041
#let H = 428
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 16.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.4pt, lang: "zh", region: "cn")

#let ink = rgb("#1b1b1b")

// 分段线性插值：pts 为 ((x, y), …) 且 x 递增
#let lin(x, pts) = {
  if x <= pts.at(0).at(0) { return pts.at(0).at(1) }
  if x >= pts.at(pts.len() - 1).at(0) { return pts.at(pts.len() - 1).at(1) }
  for i in range(pts.len() - 1) {
    let a = pts.at(i)
    let b = pts.at(i + 1)
    if x >= a.at(0) and x <= b.at(0) {
      let t = (x - a.at(0)) / (b.at(0) - a.at(0))
      return a.at(1) + (b.at(1) - a.at(1)) * t
    }
  }
  return pts.at(pts.len() - 1).at(1)
}

// 剖面顶面（土丘表面）与底面（阶梯状发掘底边）
#let top-pts = (
  (6.4, 205), (48.0, 188), (112.0, 165), (184.0, 148), (264.0, 132), (336.0, 112),
  (400.0, 90), (464.0, 72), (528.0, 58), (592.0, 48), (656.0, 42), (720.0, 40),
  (768.0, 44), (800.0, 52),
)
#let bot-pts = (
  (6.4, 262), (32.0, 262), (32.0, 280), (62.4, 280), (62.4, 305), (94.4, 305),
  (94.4, 330), (128.0, 330), (128.0, 352), (160.0, 352), (160.0, 368), (193.6, 368),
  (193.6, 382), (227.2, 382), (227.2, 396), (260.8, 396), (260.8, 408), (294.4, 408),
  (294.4, 422), (328.0, 422), (328.0, 428), (560.0, 428), (560.0, 424), (720.0, 424),
  (720.0, 428), (800.0, 428),
)
// 画一个陶器：类型 kind: "bowl-hatch" / "bowl-plain" / "cup-lines" / "bowl-zig" / "bowl-black" / "jar-plain"
#let pot(cx, ytop, w, h, kind) = {
  let hw = w / 2
  if kind == "碗-排线" {
    // 半球形碗，右半填交叉线
    draw.line(P(cx - hw, ytop), P(cx + hw, ytop), stroke: (paint: ink, thickness: 1.4pt))
    draw.line(P(cx - hw, ytop), P(cx - hw + 2, ytop + h * 0.55), P(cx - hw * 0.35, ytop + h), P(cx + hw * 0.35, ytop + h), P(cx + hw - 2, ytop + h * 0.55), P(cx + hw, ytop), stroke: (paint: ink, thickness: 0.6pt))
    // 右半交叉线
    for k in range(9) {
      draw.line(P(cx, ytop + 2 + k * (h - 4) / 9), P(cx + hw * 0.95, ytop + 2 + k * (h - 4) / 9), stroke: (paint: ink, thickness: 0.3pt))
      draw.line(P(cx + k * hw / 9, ytop + 2), P(cx + hw - 2, ytop + h - 2 - k * (h - 4) / 12), stroke: (paint: ink, thickness: 0.3pt))
    }
    draw.line(P(cx, ytop + 1), P(cx, ytop + h), stroke: (paint: ink, thickness: 0.5pt))
  } else if kind == "碗-素面" {
    draw.line(P(cx - hw, ytop), P(cx + hw, ytop), stroke: (paint: ink, thickness: 1.4pt))
    draw.line(P(cx - hw, ytop), P(cx - hw + 2, ytop + h * 0.55), P(cx - hw * 0.35, ytop + h), P(cx - 4, ytop + h), stroke: (paint: ink, thickness: 0.6pt))
    draw.line(P(cx + hw, ytop), P(cx + hw - 2, ytop + h * 0.55), P(cx + hw * 0.35, ytop + h), P(cx + 4, ytop + h), stroke: (paint: ink, thickness: 0.6pt))
    draw.line(P(cx, ytop + 1), P(cx, ytop + h), stroke: (paint: ink, thickness: 0.5pt))
  } else if kind == "碗-锯齿" {
    draw.line(P(cx - hw, ytop), P(cx + hw, ytop), stroke: (paint: ink, thickness: 1.6pt))
    draw.line(P(cx - hw, ytop), P(cx - hw + 2, ytop + h * 0.6), P(cx - hw * 0.3, ytop + h), P(cx + hw * 0.3, ytop + h), P(cx + hw - 2, ytop + h * 0.6), P(cx + hw, ytop), stroke: (paint: ink, thickness: 0.6pt))
    draw.line(P(cx, ytop + 1), P(cx, ytop + h), stroke: (paint: ink, thickness: 0.5pt))
    // 近口沿锯齿纹
    let pts = ()
    for i in range(9) {
      pts.push(P(cx - hw + 6 + i * (w - 12) / 8, ytop + 6 + (if calc.rem(i, 2) == 0 { -3 } else { 3 })))
    }
    draw.line(..pts, stroke: (paint: ink, thickness: 0.5pt))
  } else if kind == "碗-黑" {
    // 红陶黑口沿碗
    draw.line(P(cx - hw, ytop), P(cx + hw, ytop), stroke: (paint: ink, thickness: 3.2pt))
    draw.line(P(cx - hw, ytop), P(cx - hw + 3, ytop + h * 0.6), P(cx - hw * 0.35, ytop + h), P(cx - 6, ytop + h), stroke: (paint: ink, thickness: 0.6pt))
    draw.line(P(cx + hw, ytop), P(cx + hw - 3, ytop + h * 0.6), P(cx + hw * 0.35, ytop + h), P(cx + 6, ytop + h), stroke: (paint: ink, thickness: 0.6pt))
    draw.line(P(cx, ytop + 1), P(cx, ytop + h), stroke: (paint: ink, thickness: 0.5pt))
  } else if kind == "杯-线" {
    draw.line(P(cx - hw, ytop), P(cx + hw, ytop), stroke: (paint: ink, thickness: 0.8pt))
    draw.line(P(cx - hw, ytop), P(cx - hw + 3, ytop + h * 0.65), P(cx - hw * 0.6, ytop + h), P(cx + hw * 0.6, ytop + h), P(cx + hw - 3, ytop + h * 0.65), P(cx + hw, ytop), stroke: (paint: ink, thickness: 0.6pt))
    // 腹部竖划纹
    for k in range(5) {
      let xx = cx - hw * 0.5 + k * hw * 0.25
      draw.line(P(xx, ytop + h * 0.35), P(xx, ytop + h * 0.9), stroke: (paint: ink, thickness: 0.45pt))
    }
    draw.line(P(cx, ytop + 1), P(cx, ytop + h), stroke: (paint: ink, thickness: 0.45pt))
  } else if kind == "罐-素面" {
    draw.line(P(cx - hw * 0.7, ytop), P(cx + hw * 0.7, ytop), stroke: (paint: ink, thickness: 1.0pt))
    draw.line(P(cx - hw * 0.7, ytop), P(cx - hw, ytop + h * 0.25), P(cx - hw * 0.8, ytop + h * 0.8), P(cx - hw * 0.5, ytop + h), P(cx + hw * 0.5, ytop + h), P(cx + hw * 0.8, ytop + h * 0.8), P(cx + hw, ytop + h * 0.25), P(cx + hw * 0.7, ytop), stroke: (paint: ink, thickness: 0.6pt))
    draw.line(P(cx, ytop + 1), P(cx, ytop + h), stroke: (paint: ink, thickness: 0.5pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 剖面轮廓底填充 ----------
  let outline = ()
  for p in top-pts { outline.push(P(p.at(0), p.at(1))) }
  for i in range(bot-pts.len()).rev() {
    let p = bot-pts.at(i)
    outline.push(P(p.at(0), p.at(1)))
  }
  draw.line(..outline, close: true, fill: rgb("#f6f5f0"), stroke: none)

  // ---------- 分层晕滃：按深度比例画细密竖线 ----------
  let fracs = (0.10, 0.18, 0.27, 0.36, 0.46, 0.57, 0.68, 0.80, 1.0)
  let x0 = 10
  let x1 = 798
  // 每一深度层内画竖排短线
  for b in range(fracs.len() - 1) {
    let f0 = fracs.at(b)
    let f1 = fracs.at(b + 1)
    let x = x0
    while x < x1 {
      let yt = lin(x, top-pts)
      let yb = lin(x, bot-pts)
      if yb - yt > 12 {
        let ya = yt + (yb - yt) * f0 + 1
        let yb2 = yt + (yb - yt) * f1 - 1
        if yb2 - ya > 2 {
          draw.line(P(x, ya), P(x + 0.6, yb2), stroke: (paint: rgb("#3a3a3a"), thickness: 0.28pt))
        }
      }
      x += 3.7
    }
  }
  // 层界线（细）与部分黑色厚层（粗）
  for (i, f) in fracs.enumerate() {
    let pts = ()
    let x = x0
    while x <= x1 {
      let yt = lin(x, top-pts)
      let yb = lin(x, bot-pts)
      pts.push(P(x, yt + (yb - yt) * f))
      x += 12
    }
    draw.line(..pts, stroke: (paint: ink, thickness: if i == 2 or i == 4 or i == 5 { 1.5pt } else { 0.45pt }))
  }

  // ---------- 表面冲蚀虚线（顶部浅层） ----------
  for k in range(14) {
    let ax = 420 + k * 34
    let ay = lin(ax, top-pts) + 10 + 6 * calc.sin(k * 1.3)
    let pts = ()
    for j in range(8) {
      pts.push(P(ax + j * 14, ay + 5 * calc.sin(j * 0.9 + k) - j * 0.4))
    }
    draw.line(..pts, stroke: (paint: rgb("#777777"), thickness: 0.3pt, dash: (2pt, 2pt)))
  }

  // ---------- 砾石与石块（上部与中部） ----------
  let stones = (
    (376, 95, 8, 5), (404, 84, 6, 4), (438, 70, 7, 4), (474, 62, 9, 5),
    (512, 56, 6, 4), (552, 52, 7, 4), (588, 50, 8, 5), (632, 48, 6, 4),
    (672, 46, 7, 4), (716, 46, 6, 4), (756, 52, 7, 4), (744, 78, 8, 5),
    (768, 92, 6, 4), (720, 86, 7, 4), (688, 70, 8, 5), (656, 62, 6, 4),
    (608, 78, 7, 4), (560, 88, 8, 5), (520, 96, 6, 4), (480, 108, 7, 4),
    (444, 122, 8, 4), (416, 140, 6, 4), (384, 168, 7, 4), (608, 140, 8, 5),
    (656, 136, 6, 4), (704, 130, 7, 4), (744, 140, 6, 4), (688, 200, 8, 5),
    (720, 210, 6, 4), (752, 220, 7, 4), (640, 260, 8, 5), (688, 280, 6, 4),
    (736, 290, 7, 4), (400, 230, 7, 4), (448, 250, 6, 4), (512, 270, 8, 5),
    (560, 300, 6, 4), (608, 320, 7, 4), (656, 340, 8, 5), (704, 360, 6, 4),
    (448, 330, 7, 4), (496, 350, 6, 4), (560, 370, 8, 5), (624, 392, 6, 4),
    (240, 300, 6, 4), (280, 320, 7, 4), (336, 330, 6, 4), (384, 350, 8, 5),
  )
  for (sx, sy, rx, ry) in stones {
    draw.circle(P(sx, sy), radius: rx * u, fill: rgb("#e9e7e0"), stroke: (paint: ink, thickness: 0.45pt))
    draw.circle(P(sx + rx * 0.3, sy - ry * 0.2), radius: 1.0 * u, fill: rgb("#9a9a9a"), stroke: none)
  }

  // ---------- 剖面外轮廓（黑线） ----------
  draw.line(..outline, close: true, fill: none, stroke: (paint: ink, thickness: 1.0pt))

  // ---------- 右侧剖面列字母 A–V ----------
  let letters = (
    ("A", 14), ("B-C", 34), ("D", 68), ("E", 78), ("F", 88), ("G", 98),
    ("H", 124), ("J", 134), ("K", 142), ("L", 172), ("M", 182), ("N", 204),
    ("O", 214), ("P", 230), ("Q", 238), ("R", 246), ("S", 258), ("T", 264),
    ("U", 270), ("V", 374),
  )
  // 沿剖面右边界画一条竖线
  draw.line(P(802, 44), P(802, 428), stroke: (paint: ink, thickness: 0.5pt))
  for (lab, ly) in letters {
    draw.content(P(808, ly), text(size: 6.4pt)[#lab], anchor: "west")
  }

  // ---------- 左下标题与比例尺 ----------
  draw.content(P(16, 374), text(size: 8.8pt)[泰佩·古兰 1963], anchor: "west")
  draw.content(P(16, 392), text(size: 8.8pt)[G1 南 剖面], anchor: "west")
  // 比例尺 0–5 m（黑白相间）
  let sx = 16
  let sy = 416
  let seg = 78
  draw.rect(P(sx, sy), P(sx + seg, sy + 5), fill: ink, stroke: (paint: ink, thickness: 0.4pt))
  draw.rect(P(sx + seg, sy), P(sx + 2 * seg, sy + 5), fill: white, stroke: (paint: ink, thickness: 0.4pt))
  draw.content(P(sx - 2, sy - 9), text(size: 6.6pt)[0], anchor: "center")
  draw.content(P(sx + 2 * seg + 4, sy - 9), text(size: 6.6pt)[5 m], anchor: "west")
  // 左侧半段刻度（原图为 0–1–5m 分段）
  draw.line(P(sx + 22, sy), P(sx + 22, sy + 8), stroke: (paint: ink, thickness: 0.6pt))

  // ---------- 右侧陶器类型：竖排文字与器物 ----------
  // 左侧一组：Standard painted ware / Archaic painted ware / Greyish-brown ware
  draw.content(P(836, 122), rotate(-90deg, reflow: true, text(size: 8.0pt)[标准彩陶]), anchor: "center")
  draw.content(P(836, 294), rotate(-90deg, reflow: true, text(size: 8.0pt)[古风期彩陶]), anchor: "center")
  draw.content(P(856, 322), rotate(-90deg, reflow: true, text(size: 8.0pt)[灰褐陶]), anchor: "center")
  // 右侧三组
  draw.content(P(924, 110), rotate(-90deg, reflow: true, text(size: 8.0pt)[素面浅黄陶]), anchor: "center")
  draw.content(P(940, 110), rotate(-90deg, reflow: true, text(size: 8.0pt)[萨拉卜几何纹陶]), anchor: "center")
  draw.content(P(958, 110), rotate(-90deg, reflow: true, text(size: 8.0pt)[红釉 陶系]), anchor: "center")

  // 陶器：Standard painted ware（4 件小碗/杯）
  pot(892, 148, 44, 36, "碗-排线")
  pot(890, 196, 34, 28, "碗-素面")
  pot(890, 226, 34, 28, "杯-线")
  pot(894, 262, 48, 34, "碗-锯齿")

  // Archaic painted ware / Greyish-brown ware（2 件）
  pot(892, 294, 42, 30, "碗-锯齿")
  pot(896, 334, 44, 34, "杯-线")

  // 右侧：Undecorated buff ware / Sarab geometric ware / Red-slipped ware
  pot(1006, 80, 46, 32, "碗-黑")
  pot(1008, 122, 54, 38, "碗-锯齿")
  pot(1006, 212, 70, 66, "罐-素面")
})
