// 图 3.4 严重塑性变形工艺、应变梯度与晶粒细化之间的关系（流程示意）
// 原图 863×551 px；按原图像素坐标（左上原点、y 向下）量取重绘。
// 版式：顶部框为三种 SPD 工艺（ECAP / ARB / HPT）；中部为“变形（应变）梯度 → 几何必需位错 → 晶界”链条；
//       左下为应变梯度示意（含刃型位错符号、滑移箭头与阴影条带）；右下为晶粒细化三阶段；三条灰色粗弧形箭头构成循环。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14.0
#let u = W / 863
#let P(x, y) = (x * u, -y * u)

// 由像素长度换算磅值（用于字号/线宽）
#let pt(px) = px * u * 1cm
// 字号：按原图字高（cap height ≈ 0.7 em）换算
#let fsz(px) = px * u / 0.72 * 1cm

#let ink = rgb("#111111")
#let gray-die = rgb("#d9d9d9")
#let gray-billet = rgb("#808080")
#let gray-bar = rgb("#c9c9c9")
#let arc-g = rgb("#b0b0b0")
#let arc-g2 = rgb("#c6c6c6")
#let hex-g = rgb("#b3b3b3")

#set page(width: W * 1cm, height: 551 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Cambria Math"), size: 9pt, lang: "zh", region: "cn")

// 线段
#let seg(a, b, w: 1pt, c: ink) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: c, thickness: w))
}
// 折线/多边形：pts 为像素点列；closed=true 时闭合并可填充
#let poly(pts, w: 1pt, c: ink, fill: none, closed: false) = {
  let p = pts.map(q => P(q.at(0), q.at(1)))
  draw.line(..p, close: closed, fill: fill, stroke: (paint: c, thickness: w))
}
// 实心三角箭头：tip 尖端，(dx,dy) 为朝向（像素坐标系），len 头长，hw 半宽
#let arrowhead(tip, dir, len, hw, c: ink) = {
  let n = calc.sqrt(dir.at(0) * dir.at(0) + dir.at(1) * dir.at(1))
  let ux = dir.at(0) / n
  let uy = dir.at(1) / n
  let bx = tip.at(0) - ux * len
  let by = tip.at(1) - uy * len
  let px = -uy * hw
  let py = ux * hw
  poly(((tip.at(0), tip.at(1)), (bx - px, by - py), (bx + px, by + py)), w: 0.6pt, c: c, fill: c, closed: true)
}
// 直线箭头：从 a 到 b，w 为杆粗，head 头长/半宽
#let arrow(a, b, w: 2pt, head: 12, hw: 8, c: ink) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let n = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / n
  let uy = dy / n
  seg(a, (b.at(0) - ux * head * 0.85, b.at(1) - uy * head * 0.85), w: w, c: c)
  arrowhead(b, (dx, dy), head, hw, c: c)
}
// 多边形裁剪（Sutherland–Hodgman）：把多边形裁到矩形 [x0,x1]×[y0,y1] 内（用于蜂窝晶粒图案的边界裁切）
#let clip-rect(pts, x0, y0, x1, y1) = {
  let cur = pts
  // 四条半平面：axis=0 表示按 x 裁，axis=1 按 y 裁；sign=1 表示保留 >= lim，-1 表示保留 <= lim
  for (axis, lim, sign) in ((0, x0, 1), (0, x1, -1), (1, y0, 1), (1, y1, -1)) {
    let nxt = ()
    let m = cur.len()
    if m == 0 { break }
    for i in range(m) {
      let a = cur.at(i)
      let b = cur.at(calc.rem(i + 1, m))
      let va = sign * (a.at(axis) - lim)
      let vb = sign * (b.at(axis) - lim)
      if va >= 0 { nxt.push(a) }
      if (va >= 0) != (vb >= 0) {
        let t = va / (va - vb)
        nxt.push((a.at(0) + t * (b.at(0) - a.at(0)), a.at(1) + t * (b.at(1) - a.at(1))))
      }
    }
    cur = nxt
  }
  cur
}
// 平顶六边形蜂窝晶粒图案：面板矩形，a 为六边形边长；线条浅灰、内部白色
#let honeycomb(x0, y0, x1, y1, a) = {
  let dx = 1.5 * a
  let dy = calc.sqrt(3) * a
  let ncol = int((x1 - x0) / dx) + 3
  let nrow = int((y1 - y0) / dy) + 3
  // 平顶六边形的 6 个相对顶点（0°,60°,...,300°）
  let verts = range(6).map(k => (a * calc.cos(k * 60deg), a * calc.sin(k * 60deg)))
  for c in range(ncol) {
    for rr in range(nrow) {
      let cx = x0 + (c - 1) * dx
      let cy = y0 + (rr - 1) * dy + (if calc.rem(c, 2) == 1 { dy / 2 } else { 0 })
      let pts = verts.map(v => (cx + v.at(0), cy + v.at(1)))
      let cl = clip-rect(pts, x0, y0, x1, y1)
      if cl.len() >= 3 {
        draw.line(..cl.map(q => P(q.at(0), q.at(1))), close: true, fill: none, stroke: (paint: hex-g, thickness: pt(2.2)))
      }
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(863, 551), fill: white, stroke: none)

  // ============ 三条灰色粗弧形箭头（循环） ============
  // 1) 左弧：自顶部框下方（变形梯度文字左侧）向下弯入左下应变梯度图顶部
  poly(((173, 218), (171, 242), (175, 266), (185, 288), (200, 306), (220, 320), (242, 330)), w: pt(22), c: arc-g)
  poly(((260, 339), (233, 315), (224, 346)), fill: arc-g, c: arc-g, closed: true)
  // 2) 底部直箭头：自左下应变梯度图右侧指向晶粒细化框（右下）
  poly(((310, 388), (404, 417), (392, 392), (448, 437), (366, 463), (388, 431), (310, 405)), fill: arc-g, c: arc-g, closed: true)
  // 3) 右弧：自晶粒细化框右上方向左上弯，指向顶部框右下角
  poly(((830, 362), (831, 338), (827, 312), (816, 288), (796, 262), (770, 240), (745, 222), (722, 207)), w: pt(20), c: arc-g2)
  poly(((658, 176), (728, 167), (715, 197), (760, 225), (744, 251), (700, 229)), fill: arc-g2, c: arc-g2, closed: true)

  // ============ 顶部框：Severe Plastic Deformation Processes ============
  draw.rect(P(47, 13), P(655, 216), fill: white, stroke: (paint: ink, thickness: pt(2.4)))
  draw.rect(P(47, 13), P(655, 47), fill: gray-bar, stroke: none)
  seg((47, 47), (655, 47), w: pt(1.6))
  draw.content(P(351, 30), text(size: 9pt, weight: "bold")[剧烈塑性变形工艺])
  draw.content(P(8, 14), anchor: "north-west", text(size: 13pt)[-(a)])

  // ---------- (a) ECAP 等通道转角挤压 ----------
  // 模具：浅灰块，中央为 L 形通道
  draw.rect(P(80, 73), P(174, 174), fill: gray-die, stroke: (paint: ink, thickness: pt(2.6)))
  // 通道入口白区（模具顶面开口）
  draw.rect(P(112, 71), P(129, 87), fill: white, stroke: none)
  // 坯料（深灰 L 形，45° 剪切面）
  poly(((112, 86), (129, 86), (129, 120), (158, 120), (158, 140), (112, 140)), w: pt(2.2), c: ink, fill: gray-billet, closed: true)
  seg((131, 120), (112, 140), w: pt(2.4))  // 剪切面
  // 出口白区
  draw.rect(P(161, 120), P(174, 140), fill: white, stroke: (paint: ink, thickness: pt(2.2)))
  // 冲头（向下粗箭头）
  draw.rect(P(115, 42), P(125, 66), fill: ink, stroke: none)
  arrowhead((120, 80), (0, 1), 14, 12)
  draw.content(P(155, 60), text(size: 7pt)[加压])
  // 出口箭头
  arrow((182, 130), (222, 130), w: pt(6), head: 14, hw: 11)
  draw.content(P(130, 197), text(size: 8.5pt, weight: "bold")[ECAP])

  // ---------- (b) ARB 累积叠轧焊 ----------
  // 左上叠放的两块板
  for yy in (66, 90) {
    draw.rect(P(272, yy), P(313, yy + 12), fill: gray-billet, stroke: (paint: ink, thickness: pt(2.2)))
  }
  // 两板间的小斜箭头（叠合前的表面处理/相对剪切）
  arrow((309, 79), (277, 89), w: pt(3.5), head: 8, hw: 5)
  arrow((320, 90), (329, 79), w: pt(3.5), head: 8, hw: 5)
  // 向左箭头 + 上方长板
  arrow((345, 86), (319, 86), w: pt(6), head: 14, hw: 9)
  draw.rect(P(334, 79), P(448, 91), fill: gray-billet, stroke: (paint: ink, thickness: pt(2.2)))
  // 长板上方下压箭头 / 下方上顶箭头（叠合）
  draw.rect(P(389, 62), P(395, 71), fill: ink, stroke: none)
  arrowhead((392, 79), (0, 1), 10, 8)
  draw.rect(P(389, 96), P(395, 106), fill: ink, stroke: none)
  arrowhead((392, 88), (0, -1), 12, 7)
  // 左下坯料板与送入箭头
  draw.rect(P(272, 131), P(314, 151), fill: gray-billet, stroke: (paint: ink, thickness: pt(2.2)))
  arrow((310, 141), (331, 141), w: pt(6), head: 13, hw: 9)
  // 轧辊（浅灰圆，先填底再画板，最后描边使轮廓压在板上）
  for cy in (126, 160) {
    draw.circle(P(377, cy), radius: 16 * u * 1cm, fill: gray-die, stroke: none)
  }
  // 送入板 + 轧后薄板
  draw.rect(P(330, 131), P(362, 151), fill: gray-billet, stroke: (paint: ink, thickness: pt(2.2)))
  draw.rect(P(356, 137), P(437, 148), fill: gray-billet, stroke: (paint: ink, thickness: pt(2.2)))
  // 轧辊轮廓、转动标记 “+” 与弧形转动箭头
  for (cy, up) in ((126, false), (160, true)) {
    draw.circle(P(377, cy), radius: 16 * u * 1cm, fill: none, stroke: (paint: ink, thickness: pt(3)))
    seg((370, cy), (384, cy), w: pt(3.4))
    seg((377, cy - 7), (377, cy + 7), w: pt(3.4))
    if not up {
      // 上辊左侧：自上向下弯的转动箭头
      draw.line(P(369, 116), P(363, 122), P(363, 128), P(366, 132), stroke: (paint: ink, thickness: pt(2.2)))
      arrowhead((368, 135), (0.5, 1), 6, 3.5)
    } else {
      // 下辊左侧：自下向上弯的转动箭头
      draw.line(P(369, 170), P(363, 164), P(363, 158), P(366, 154), stroke: (paint: ink, thickness: pt(2.2)))
      arrowhead((368, 150), (0.5, -1), 6, 3.5)
    }
  }
  // 自轧辊向上叠合的两支小上箭头
  draw.rect(P(389, 96), P(395, 106), fill: ink, stroke: none)
  draw.rect(P(399, 114), P(404, 125), fill: ink, stroke: none)
  arrowhead((402, 104), (0, -1), 9, 6)
  draw.content(P(306, 161), text(size: 7.5pt)[堆叠])
  draw.content(P(431, 162), text(size: 7.5pt)[轧制复合])
  draw.content(P(362, 200), text(size: 8.5pt, weight: "bold")[ARB])

  // ---------- (c) HPT 高压扭转 ----------
  draw.content(P(584, 80), text(size: 7pt)[加压])
  // 加压箭头
  draw.rect(P(548, 62), P(554, 93), fill: ink, stroke: none)
  arrowhead((551, 100), (0, 1), 9, 9)
  // 下模（宽块）与上压头（窄块）
  draw.rect(P(518, 150), P(582, 182), fill: gray-die, stroke: (paint: ink, thickness: pt(2.6)))
  draw.rect(P(543, 100), P(558, 162), fill: gray-die, stroke: (paint: ink, thickness: pt(2.4)))
  // 扭转弧箭头（绕上压头前侧自左向右上）
  draw.line(P(541, 116), P(533, 123), P(535, 133), P(549, 137), P(562, 136), P(568, 128), P(566, 117), stroke: (paint: ink, thickness: pt(2.6)))
  arrowhead((565, 110), (0.05, -1), 10, 6)
  draw.content(P(593, 128), text(size: 7.5pt)[扭转])
  draw.content(P(550, 197), text(size: 8.5pt, weight: "bold")[HPT])

  // ============ 中部文字链条 ============
  draw.content(P(405, 235), text(size: 9.5pt, weight: "bold")[变形（应变）梯度])
  // 灰色双头小箭头（斜向）
  arrow((384, 254), (409, 271), w: pt(4), head: 7, hw: 4.5, c: arc-g)
  arrow((409, 271), (384, 254), w: pt(4), head: 7, hw: 4.5, c: arc-g)
  draw.content(P(428, 288), text(size: 9pt, weight: "bold")[几何必需位错])
  // 公式 Σ b_i ≠ 0（Σ 放大，b 斜体，i 下标）
  draw.content(P(580, 292), text(size: 12pt)[#text(size: 13pt)[Σ]#h(2pt)#text(size: 9pt, style: "italic")[b]#text(size: 6pt, style: "italic")[i]#h(4pt)#text(size: 9pt)[≠ 0]])
  arrow((449, 311), (473, 331), w: pt(4), head: 7, hw: 4.5, c: arc-g)
  arrow((473, 331), (449, 311), w: pt(4), head: 7, hw: 4.5, c: arc-g)
  draw.content(P(574, 341), text(size: 9.5pt, weight: "bold")[晶界])

  // ============ 左下：应变梯度面板 ============
  // 梯形边框（上边略斜，左边斜，右边竖直，底边水平）
  // 先画内部：斜晶格线族（与左边平行，斜率 dx/dy = -0.197）
  let slope = -0.197
  let ytop(xx) = 344 + (xx - 75) * 13 / 224   // 上边直线
  for xx in range(80, 300, step: 23) {
    let xa = xx
    let ya = ytop(xa)
    let xb = xa + slope * (461 - ya)
    if xb > 52 and xb < 299 and xb < 299 {
      seg((xa, ya), (xb, 461), w: pt(1.8), c: rgb("#9a9a9a"))
    }
  }
  // 两条灰色水平晶格线
  for yy in (405.5, 431.5) {
    let xl = 52 + (461 - yy) * 23 / 117
    seg((xl, yy), (299, yy), w: pt(1.8), c: rgb("#9a9a9a"))
  }
  // 阴影条带（位错塞积带）：与左边平行的斜带
  let band(x, yy) = x * 1.0
  let xl(yy) = 170 + slope * (yy - 350)
  let xr(yy) = 213 + slope * (yy - 350)
  poly(((xl(350), 350), (xr(350), 350), (xr(461), 461), (xl(461), 461)), fill: rgb("#cfcfcf"), c: rgb("#cfcfcf"), closed: true)
  // 四条滑移箭头（向右）+ 刃型位错符号 ⊥（竖线 + 底横 + 顶短横）
  let disl = ((103, 360, 158), (100, 389, 158), (98, 418, 150), (88, 446, 140))
  let sym = ((192, 353, 374), (186, 382, 400), (181, 412, 428), (170, 440, 456))
  for i in range(4) {
    let d = disl.at(i)
    let s = sym.at(i)
    let y0 = s.at(1)
    let y1 = s.at(2)
    let xc = s.at(0)
    // 箭头
    arrow((d.at(0), d.at(1)), (d.at(2) + 14, d.at(1)), w: pt(7.5), head: 14, hw: 8.5)
    // ⊥ 符号
    seg((xc, y0), (xc, y1), w: pt(4.2))
    seg((xc - 9, y1), (xc + 9, y1), w: pt(4.2))
    seg((xc - 5, y0), (xc + 5, y0), w: pt(4.2))
  }
  // 梯形粗边
  poly(((75, 344), (299, 357), (299, 461), (52, 461)), w: pt(4), c: ink, closed: true)
  draw.content(P(187, 488), text(size: 10pt)[应变梯度])

  // ============ 右下：Grain Refinement by SPD processes 框 ============
  draw.rect(P(448, 360), P(847, 517), fill: white, stroke: (paint: ink, thickness: pt(2.2)))
  draw.rect(P(448, 360), P(847, 382), fill: gray-die, stroke: none)
  seg((448, 382), (847, 382), w: pt(1.6))
  draw.content(P(647, 376), text(size: 8pt, weight: "bold")[SPD 工艺导致的晶粒细化])
  // 三个晶粒面板：粗晶 → 中晶 → 细晶（蜂窝六边形逐级细化）
  let panels = ((464, 567, 26), (599, 702, 14), (731, 834, 7.2))
  for (x0, x1, a) in panels {
    draw.rect(P(x0, 404), P(x1, 515), fill: white, stroke: (paint: ink, thickness: pt(2.2)))
    honeycomb(x0 + 1.2, 405.2, x1 - 1.2, 513.8, a)
    draw.rect(P(x0, 404), P(x1, 515), fill: none, stroke: (paint: ink, thickness: pt(2.2)))
  }
  // 面板间向右箭头
  for (xa, xb) in ((571, 597), (706, 730)) {
    arrow((xa, 452), (xb, 452), w: pt(6), head: 13, hw: 9)
  }
})
