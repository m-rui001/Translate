// =====================================================================
// 图 9.58 —— 印章（bronze / stone / bone stamps）六件照片
// 原图：figures/fig_9.58.jpg（532×389）
// 说明：三列标题：Bronze stamps（铜印）、Stone stamps（石印）、Bone stamps（骨印）。
//   上排：MAI 141 铜印（三瓣云头形，青灰底，附白标签条）；
//         MAI 864 石印（齿轮状圆盘，中心阶梯十字）；
//         MAI 6111 骨印（浅灰白圆片，放射星叶纹，中心小孔）；
//   下排：MAI 4365 铜印（深青绿残印，附白标签）；
//         MAI 1436 石印残片（顶部折线/回纹，底部黑白比例尺）；
//         MAI 7676 骨/角印（黑底深褐长方块，回纹阴刻）。
//   每件下注 MAI 编号。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 532
#let H = 389
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")
#let pale = rgb("#c8ccc2")
#let caption(x, y, s) = draw.content(P(x, y), text(size: 9.5pt)[#s], anchor: "center")

// 回纹/折线带图案（用于石印残片与骨印）
#let meander(x0, y0, w, h, cols, rows, col, lw: 1.2pt) = {
  let cw = w / cols
  let ch = h / rows
  for r in range(rows) {
    for c in range(cols) {
      let bx = x0 + c * cw
      let by = y0 + r * ch
      // 单元：折线（回纹化简）
      draw.line(P(bx + cw * 0.14, by + ch * 0.82), P(bx + cw * 0.14, by + ch * 0.18),
        P(bx + cw * 0.86, by + ch * 0.18), P(bx + cw * 0.86, by + ch * 0.64),
        P(bx + cw * 0.42, by + ch * 0.64), P(bx + cw * 0.42, by + ch * 0.42),
        stroke: (paint: col, thickness: lw))
    }
  }
}
// 颗粒斑（石/骨表面）
#let speckle(x0, y0, w, h, n, col, rmin: 0.8, rmax: 2.2, seed: 0.1) = {
  for i in range(n) {
    let fx = calc.fract(i * 0.6180339 + seed)
    let fy = calc.fract(i * 0.7548776 + seed * 2.1)
    draw.circle(P(x0 + fx * w, y0 + fy * h), radius: (rmin + (rmax - rmin) * calc.fract(i * 0.37)) * u, fill: col, stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 三列标题 =================
  draw.content(P(8, 10), text(size: 11pt)[铜印], anchor: "west")
  draw.content(P(190, 10), text(size: 11pt)[石印], anchor: "west")
  draw.content(P(376, 10), text(size: 11pt)[骨印], anchor: "west")

  // ================= 上排左：MAI 141 铜印 =================
  draw.rect(P(8, 26), P(162, 158), fill: pale, stroke: (paint: rgb("#8a9088"), thickness: 0.4pt))
  // 三瓣云头形印面（深青铜色）
  let bc = rgb("#3a4a40")
  let bcl = rgb("#6a8072")
  draw.line(P(34, 122), P(32, 100), P(24, 84), P(34, 68), P(50, 66), P(60, 76),
    P(74, 60), P(90, 56), P(104, 68), P(108, 82), P(124, 74), P(138, 84), P(142, 100),
    P(136, 118), P(140, 122), close: true, fill: bc, stroke: (paint: rgb("#1a2420"), thickness: 0.8pt))
  // 内部凹凸圆窝（三瓣内各一圆，带高光）
  for (hx, hy) in ((48, 100), (86, 96), (120, 104)) {
    draw.circle(P(hx, hy), radius: 11 * u, fill: rgb("#2a3832"), stroke: (paint: bcl, thickness: 1.2pt))
    draw.hobby(P(hx - 5, hy - 4), P(hx, hy - 7), P(hx + 4, hy - 5), stroke: (paint: rgb("#8aa090"), thickness: 1pt))
  }
  // 表面锈斑
  speckle(28, 62, 116, 64, 20, rgb("#5a7064"), rmin: 1, rmax: 2.6, seed: 0.3)
  // 白标签条（左下）
  draw.rect(P(16, 146), P(62, 158), fill: rgb("#f0f0ec"), stroke: none)
  speckle(28, 62, 116, 64, 8, rgb("#1e2a24"), rmin: 0.8, rmax: 1.6, seed: 0.7)
  caption(84, 174, "MAI 141")

  // ================= 上排中：MAI 864 石印 =================
  draw.rect(P(180, 26), P(346, 158), fill: rgb("#f6f6f4"), stroke: none)
  let sx = 264
  let sy = 88
  // 齿轮状圆盘（细齿外缘）
  draw.circle(P(sx, sy), radius: 46 * u, fill: rgb("#4a4a48"), stroke: (paint: rgb("#222220"), thickness: 1pt))
  // 齿（外圈小矩形）
  for k in range(28) {
    let a = k * 360deg / 28
    let x1 = sx + 44 * calc.cos(a)
    let y1 = sy + 44 * calc.sin(a)
    let x2 = sx + 51 * calc.cos(a)
    let y2 = sy + 51 * calc.sin(a)
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: rgb("#3a3a38"), thickness: 4.5pt))
  }
  // 内圈同心环
  draw.circle(P(sx, sy), radius: 37 * u, fill: rgb("#6a6a66"), stroke: (paint: rgb("#2a2a28"), thickness: 1pt))
  draw.circle(P(sx, sy), radius: 30 * u, fill: rgb("#4e4e4a"), stroke: (paint: rgb("#2a2a28"), thickness: 0.8pt))
  // 中心阶梯十字（回纹十字）
  let cc = rgb("#262624")
  let cl = rgb("#8a8a84")
  draw.line(P(sx - 10, sy - 10), P(sx + 10, sy - 10), P(sx + 10, sy + 10), P(sx - 10, sy + 10), close: true,
    fill: cc, stroke: (paint: cl, thickness: 1.4pt))
  for (dx, dy) in ((-16, 0), (16, 0), (0, -16), (0, 16)) {
    draw.rect(P(sx + dx - 6, sy + dy - 6), P(sx + dx + 6, sy + dy + 6), fill: cc, stroke: (paint: cl, thickness: 1.2pt))
  }
  draw.line(P(sx - 24, sy), P(sx + 24, sy), stroke: (paint: cl, thickness: 2pt))
  draw.line(P(sx, sy - 24), P(sx, sy + 24), stroke: (paint: cl, thickness: 2pt))
  speckle(sx - 42, sy - 42, 84, 84, 30, rgb("#3a3a36"), rmin: 0.7, rmax: 1.8, seed: 0.2)
  caption(264, 174, "MAI 864")

  // ================= 上排右：MAI 6111 骨印 =================
  draw.rect(P(364, 26), P(528, 160), fill: rgb("#f6f6f4"), stroke: none)
  let bx = 446
  let by = 88
  draw.circle(P(bx, by), radius: 48 * u, fill: rgb("#c8c4b8"), stroke: (paint: rgb("#8a867a"), thickness: 0.8pt))
  // 放射星/叶瓣纹（8 瓣）
  for k in range(8) {
    let a = k * 45deg
    let r1 = 12
    let r2 = 40
    let p1x = bx + r1 * calc.cos(a)
    let p1y = by + r1 * calc.sin(a)
    let p2x = bx + r2 * calc.cos(a)
    let p2y = by + r2 * calc.sin(a)
    draw.line(P(p1x, p1y), P(p2x, p2y), stroke: (paint: rgb("#9a9688"), thickness: 2pt))
    for sgn in (-1, 1) {
      let a2 = a + sgn * 16deg
      let ex = bx + r2 * 0.86 * calc.cos(a2)
      let ey = by + r2 * 0.86 * calc.sin(a2)
      draw.line(P(p1x, p1y), P(ex, ey), stroke: (paint: rgb("#aaa698"), thickness: 1.4pt))
    }
    // 瓣端小圆点
    draw.circle(P(p2x, p2y), radius: 3 * u, fill: rgb("#8a8678"), stroke: none)
  }
  // 中心小孔（深色）+ 高光
  draw.circle(P(bx, by), radius: 4.5 * u, fill: rgb("#2a2620"), stroke: (paint: rgb("#6a6658"), thickness: 1pt))
  // 裂纹与污斑
  draw.line(P(bx - 18, by - 34), P(bx - 4, by - 12), P(bx - 10, by + 2), stroke: (paint: rgb("#6a6658"), thickness: 1pt))
  draw.hobby(P(bx + 6, by + 36), P(bx + 22, by + 18), P(bx + 34, by + 24), stroke: (paint: rgb("#7a7668"), thickness: 1pt))
  speckle(bx - 44, by - 44, 88, 88, 30, rgb("#9a9688"), rmin: 0.8, rmax: 2, seed: 0.5)
  caption(446, 180, "MAI 6111")

  // ================= 下排左：MAI 4365 铜印 =================
  draw.rect(P(8, 196), P(162, 304), fill: pale, stroke: (paint: rgb("#8a9088"), thickness: 0.4pt))
  let bc2 = rgb("#3e5a58")
  let bc2l = rgb("#7a9a94")
  draw.line(P(44, 262), P(38, 238), P(52, 226), P(58, 242), P(74, 222), P(94, 216), P(108, 232),
    P(122, 222), P(136, 236), P(132, 258), P(122, 270), P(110, 250), P(96, 262), P(84, 278),
    P(64, 280), P(52, 268), close: true, fill: bc2, stroke: (paint: rgb("#1e2a28"), thickness: 0.8pt))
  // 表面凹凸高光/斑
  draw.hobby(P(60, 250), P(76, 240), P(94, 244), stroke: (paint: bc2l, thickness: 1.6pt))
  draw.hobby(P(100, 252), P(114, 248), P(124, 254), stroke: (paint: bc2l, thickness: 1.4pt))
  speckle(44, 220, 92, 56, 26, rgb("#6a8a84"), rmin: 1, rmax: 2.6, seed: 0.4)
  // 白标签条（左）
  draw.rect(P(14, 214), P(30, 246), fill: rgb("#f0f0ec"), stroke: none)
  caption(84, 328, "MAI 4365")

  // ================= 下排中：MAI 1436 石印残片 =================
  draw.rect(P(180, 196), P(346, 304), fill: pale, stroke: (paint: rgb("#8a9088"), thickness: 0.4pt))
  // 残片轮廓（梯形/三角残块）
  let stn = rgb("#a8a49a")
  draw.line(P(206, 282), P(200, 232), P(218, 212), P(256, 206), P(266, 218), P(306, 226), P(330, 252),
    P(320, 278), P(270, 288), P(240, 286), close: true, fill: stn, stroke: (paint: rgb("#4a4840"), thickness: 0.9pt))
  // 顶部回纹带（深色阴刻）
  meander(212, 214, 106, 34, 5, 2, rgb("#3a3830"), lw: 1.4pt)
  // 表面石质颗粒与裂线
  speckle(206, 210, 122, 74, 36, rgb("#8a867c"), rmin: 0.8, rmax: 2, seed: 0.6)
  draw.line(P(206, 282), P(234, 264), P(252, 286), stroke: (paint: rgb("#5a5648"), thickness: 1pt))
  // 残片底部黑白比例尺（同面板底缘）
  let sx0 = 190
  let sy0 = 296
  for k in range(8) {
    draw.rect(P(sx0 + k * 19, sy0), P(sx0 + (k + 1) * 19, sy0 + 7),
      fill: if calc.even(k) { rgb("#1a1a1a") } else { rgb("#f4f4f4") }, stroke: (paint: rgb("#1a1a1a"), thickness: 0.4pt))
  }
  caption(264, 328, "MAI 1436")

  // ================= 下排右：MAI 7676 骨/角印 =================
  draw.rect(P(364, 196), P(528, 308), fill: rgb("#0e0e0c"), stroke: none)
  // 深褐长方块
  draw.rect(P(388, 212), P(506, 292), fill: rgb("#5a4234"), stroke: (paint: rgb("#2a1c14"), thickness: 1pt))
  // 内框
  draw.rect(P(394, 218), P(500, 286), fill: rgb("#4a3428"), stroke: (paint: rgb("#8a6a54"), thickness: 1.2pt))
  // 阴刻回纹（浅色线，5 列 2 行）
  meander(398, 222, 98, 58, 6, 2, rgb("#c8a88a"), lw: 1.6pt)
  // 高光斑
  draw.hobby(P(398, 218), P(430, 216), P(464, 218), stroke: (paint: rgb("#a88870"), thickness: 1.2pt))
  speckle(390, 214, 112, 74, 24, rgb("#2e2018"), rmin: 0.8, rmax: 1.8, seed: 0.9)
  caption(446, 336, "MAI 7676")
})
