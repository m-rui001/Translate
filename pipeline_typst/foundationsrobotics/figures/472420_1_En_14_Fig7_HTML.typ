// 图 14.7  功率与力限制操作的风险缓解：(a) 缓解前，(b) 缓解后（改编自 ISO/TS 15066）
// 原图 1066×587
#import "_kit.typ": *
#fig(1066, 587, wcm: 13, h => {
  let (P, rect, circle, ellipse, txt, ln, pl) = (h.P, h.rect, h.circle, h.ellipse, h.txt, h.ln, h.pl)
  let blk = rgb("#111111")
  let gray = rgb("#bdbdbd")
  let redl = rgb("#b03030")
  let redf = rgb("#d98a8a")
  // 旋转椭圆（用多边形采样）
  let rot-ellipse(cx, cy, rx, ry, ang, fill: none, stroke: none) = {
    let n = 36
    let pts = ()
    let a0 = ang * 1deg
    for i in range(0, n) {
      let t = i * 2 * 3.14159265 / n
      let x = rx * calc.cos(t)
      let y = ry * calc.sin(t)
      pts.push((cx + x * calc.cos(a0) - y * calc.sin(a0), cy + x * calc.sin(a0) + y * calc.cos(a0)))
    }
    pl(pts, fill: fill, stroke: stroke, close: true)
  }
  // 机械臂（厚灰色连杆 + 关节圆）
  let robot(ox) = {
    let a = (ox + 45, 110)
    let b = (ox + 265, 120)
    let c = (ox + 372, 200)
    // 关节圆
    circle(a.at(0), a.at(1), 30, fill: gray, stroke: st(blk, 3pt))
    circle(b.at(0), b.at(1), 30, fill: gray, stroke: st(blk, 3pt))
    circle(c.at(0), c.at(1), 22, fill: gray, stroke: st(blk, 3pt))
    // 连杆 1（水平粗杆）
    let w = 20
    pl(((a.at(0), a.at(1) - w), (b.at(0), b.at(1) - w), (b.at(0), b.at(1) + w), (a.at(0), a.at(1) + w)),
      fill: gray, stroke: none)
    ln((a.at(0) + 20, a.at(1) - w), (b.at(0), b.at(1) - w), stroke: st(blk, 3pt))
    ln((a.at(0) + 20, a.at(1) + w), (b.at(0), b.at(1) + w), stroke: st(blk, 3pt))
    // 连杆 2（斜向右下）
    let dx = c.at(0) - b.at(0)
    let dy = c.at(1) - b.at(1)
    let len = calc.sqrt(dx * dx + dy * dy)
    let nx = -dy / len * w
    let ny = dx / len * w
    pl(((b.at(0) + nx * 0.5, b.at(1) + ny * 0.5), (c.at(0) + nx * 0.5, c.at(1) + ny * 0.5),
        (c.at(0) - nx * 0.5, c.at(1) - ny * 0.5), (b.at(0) - nx * 0.5, b.at(1) - ny * 0.5)),
      fill: gray, stroke: none)
    ln((b.at(0) + nx * 0.9, b.at(1) + ny * 0.9), (c.at(0) + nx * 0.9, c.at(1) + ny * 0.9), stroke: st(blk, 3pt))
    ln((b.at(0) - nx * 0.9, b.at(1) - ny * 0.9), (c.at(0) - nx * 0.9, c.at(1) - ny * 0.9), stroke: st(blk, 3pt))
    // 末端执行器（叉形）
    let ee = (c.at(0) + 22, c.at(1) + 22)
    ln((c.at(0) + 8, c.at(1) + 12), (ee.at(0), ee.at(1)), stroke: st(blk, 3pt))
    ln((ee.at(0) - 14, ee.at(1) - 14), (ee.at(0) + 12, ee.at(1) + 2), stroke: st(blk, 3pt))
    ln((ee.at(0) + 4, ee.at(1) + 2), (ee.at(0) + 14, ee.at(1) - 14), stroke: st(blk, 3pt))
    txt(ee.at(0) + 26, ee.at(1) + 22, "EE", size: 25pt, anchor: "west")
    // 速度弧线箭头
    let ar = 118
    let pts = ()
    let n = 20
    for i in range(0, n + 1) {
      let t = -160 + 90 * i / n
      let ax = b.at(0)
      let ay = b.at(1)
      pts.push((ax + ar * calc.cos(t * 1deg), ay + ar * calc.sin(t * 1deg)))
    }
    pl(pts, stroke: st(blk, 5pt))
    let e0 = pts.at(n - 1)
    let e1 = pts.at(n)
    pl(((e1.at(0), e1.at(1)), (e0.at(0) - 16, e0.at(1) - 2), (e0.at(0), e0.at(1) - 20)),
      fill: blk, stroke: none, close: true)
    txt(b.at(0) + 4, 20, "速度", size: 25pt)
    // cobot 标签
    txt(ox + 65, 46, "协作机器人", size: 25pt)
  }
  // 人体（俯视/侧视示意：头、躯干、两臂、两腿、墙体）
  let human(ox) = {
    // 两臂（倾斜椭圆）
    rot-ellipse(ox + 78, 350, 86, 26, 42, fill: redf, stroke: st(redl, 3pt))
    rot-ellipse(ox + 318, 350, 86, 26, -42, fill: redf, stroke: st(redl, 3pt))
    // 两腿（水平椭圆）
    rot-ellipse(ox + 120, 392, 115, 16, 0, fill: redf, stroke: st(redl, 3pt))
    rot-ellipse(ox + 288, 392, 115, 16, 0, fill: redf, stroke: st(redl, 3pt))
    // 头部（圆/竖椭圆）
    rot-ellipse(ox + 202, 368, 52, 46, 0, fill: redf, stroke: st(redl, 3pt))
  }
  // ======== (a) 缓解前 ========
  robot(0)
  human(0)
  // 墙
  rect(92, 446, 448, 466, fill: gray, stroke: st(blk, 3pt))
  txt(270, 506, "墙", size: 25pt)
  txt(180, 574, "(a)", size: 25pt)
  // 编号 (2) 在关节处
  // ======== (b) 缓解后 ========
  let ox = 600
  robot(ox)
  human(ox)
  // 墙（移除）——按原图仅保留人形与编号
  txt(ox + 206, 470, "(5)", size: 25pt)
  txt(ox + 50, 506, "(1)", size: 25pt)
  txt(ox - 38, 190, "(2)", size: 25pt)
  txt(ox + 390, 86, "(3)", size: 25pt)
  txt(ox + 460, 228, "(4)", size: 25pt)
  txt(ox + 180, 574, "(b)", size: 25pt)
})
