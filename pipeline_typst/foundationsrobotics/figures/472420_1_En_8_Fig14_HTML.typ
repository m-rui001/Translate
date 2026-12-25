// 图 8.14  Hoverfly 多旋翼控制板可实现的多种构型
// 原图 1358×1077
#import "_kit.typ": *
#fig(1358, 1077, wcm: 14, h => {
  let (P, rect, circle, txt, ln, pl, arr, arc) = (h.P, h.rect, h.circle, h.txt, h.ln, h.pl, h.arr, h.arc)
  let redc = rgb("#d62728")
  let bluec = rgb("#2b4c9b")
  let sans = "Arial"
  // 旋转椭圆（旋翼）：中心、长短轴、角度、填色
  let ell(cx, cy, rx, ry, ang, col) = {
    let pts = ()
    for i in range(0, 24) {
      let t = i * 15deg
      let x = rx * calc.cos(t)
      let y = ry * calc.sin(t)
      let a = ang * 1deg
      pts.push((cx + x * calc.cos(a) - y * calc.sin(a), cy + x * calc.sin(a) + y * calc.cos(a)))
    }
    pl(pts, fill: col, stroke: st(col, 0.3pt), close: true)
  }
  // 单幅构型布局：中心、机臂端点、每个旋翼的角度与长短轴
  let front(cx, y) = {
    txt(cx, y + 8, [前视], size: 6pt, weight: "bold", font: sans)
    arr((cx, y + 22), (cx, y + 36), col: ink, t: 1.2pt, scale: 0.4)
  }
  let hub(cx, cy) = {
    rect(cx - 18, cy - 18, cx + 18, cy + 18, fill: rgb("#222222"), stroke: none, radius: 1pt)
  }
  let arm(a, b) = { ln(a, b, stroke: st(rgb("#222222"), 1.6pt)) }
  let rotor(cx, cy, ang, col, gap: 10) = {
    ell(cx, cy, 32, 7.5, ang, col)
    // 中间的轮毂留白间隔由圆心小圆表示
    circle(cx, cy, 3, fill: rgb("#eeeeee"))
  }
  let label(cx, y, main, sub: none) = {
    txt(cx, y, main, size: 11pt, font: sans)
    if sub != none { txt(cx, y + 26, sub, size: 7.5pt, font: sans) }
  }

  // ---- (1) QUAD "+" ----
  let cx = 180
  let cy = 240
  front(cx, 6)
  arm((cx, cy), (cx, 105)); arm((cx, cy), (cx, 375))
  arm((cx, cy), (20, cy)); arm((cx, cy), (340, cy))
  rotor(cx, 105, 0, redc); rotor(cx, 375, 0, redc)
  rotor(20, cy, 90, redc); rotor(340, cy, 90, redc)
  hub(cx, cy)
  label(cx, 425, [四旋翼], sub: ["十字型配置"])

  // ---- (2) QUAD "X" ----
  cx = 680
  cy = 245
  front(cx, 6)
  let a1 = 100
  let a2 = 385
  let d = 128
  arm((cx, cy), (cx - d, a1)); arm((cx, cy), (cx + d, a1))
  arm((cx, cy), (cx - d, a2)); arm((cx, cy), (cx + d, a2))
  rotor(cx - d, a1, 45, redc); rotor(cx + d, a1, -45, redc)
  rotor(cx - d, a2, -45, redc); rotor(cx + d, a2, 45, redc)
  hub(cx, cy)
  label(cx, 425, [四旋翼], sub: ["X 型配置"])

  // ---- (3) HEXA ----
  cx = 1170
  cy = 250
  front(cx, 6)
  let hex-pts = ((0, -130), (-120, -32), (120, -32), (-120, 92), (120, 92), (0, 190))
  let hex-ang = (0, 60, -60, -60, 60, 0)
  for (i, q) in hex-pts.enumerate() {
    arm((cx, cy), (cx + q.at(0), cy + q.at(1)))
    rotor(cx + q.at(0), cy + q.at(1), hex-ang.at(i) + 90, redc)
  }
  hub(cx, cy)
  label(cx, 430, [六旋翼])

  // ---- (4) OCTO (coaxial ring) ----
  cx = 185
  cy = 800
  front(cx, 562)
  let oct-pts = ((0, -115), (-82, -82), (82, -82), (-115, 0), (115, 0), (-82, 82), (82, 82), (0, 120))
  for q in oct-pts {
    arm((cx, cy), (cx + q.at(0) * 1.28, cy + q.at(1) * 1.28))
    rotor(cx + q.at(0) * 1.28, cy + q.at(1) * 1.28, calc.atan2(q.at(1), q.at(0)) / 1deg + 90, redc)
  }
  hub(cx, cy)
  label(cx, 975, [八旋翼])

  // ---- (5) X8 同轴四轴 ----
  cx = 680
  cy = 790
  front(cx, 555)
  let x8 = ((cx - 120, 655), (cx + 120, 655), (cx - 120, 905), (cx + 120, 905))
  for q in x8 { arm((cx, cy), q) }
  for q in x8 { rotor(q.at(0), q.at(1), 90, redc) }
  for q in x8 { rotor(q.at(0), q.at(1), 0, bluec) }
  hub(cx, cy)
  label(cx, 975, [X8 旋翼])
  // UPPER / LOWER 小图例
  rotor(500, 965, 90, redc)
  txt(500, 1002, [上层], size: 5.5pt, font: sans)
  rotor(900, 975, 90, bluec)
  txt(900, 1010, [下层], size: 5.5pt, font: sans)

  // ---- (6) Y6 三臂同轴 ----
  cx = 1150
  cy = 820
  front(cx, 565)
  let y6 = ((cx - 120, 690), (cx + 120, 690), (cx, 930))
  for q in y6 { arm((cx, cy), q) }
  for q in y6 { rotor(q.at(0), q.at(1), 90, redc) }
  for q in y6 { rotor(q.at(0), q.at(1), 35, bluec) }
  hub(cx, cy)
  label(cx, 990, [Y6 旋翼])
})
