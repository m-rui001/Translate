// =====================================================================
// 图 2.15 —— 细菌运动方式：翻滚（tumbling，鞭毛顺时针旋转）与
//             直线泳动（running，鞭毛逆时针旋转成束）
// 原图：2.15.jpg（624×298）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 624
#let H = 298
#let k = kit(W, H, wcm: 13.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 13.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.8pt, lang: "zh")

#let teal = rgb("#7ad0c8")
#let teal-d = rgb("#2a9a90")
#let teal-l = rgb("#c8f0ec")
#let flag = rgb("#c87850")
#let flag-d = rgb("#8a4a28")
#let darkred = rgb("#a81e2e")

#let capsule(cx, cy, w: 168, h: 68, rot: -8deg) = {
  let a = rot / 1rad
  let rp(x, y) = (cx + x * calc.cos(a) - y * calc.sin(a), cy + x * calc.sin(a) + y * calc.cos(a))
  let pts = ()
  let hl = w / 2 - h / 2
  for i in range(10) {
    let t = -calc.pi / 2 + i / 9 * calc.pi
    pts.push(rp(hl + h / 2 * calc.cos(t), h / 2 * calc.sin(t)))
  }
  for i in range(10) {
    let t = calc.pi / 2 + i / 9 * calc.pi
    pts.push(rp(-hl + h / 2 * calc.cos(t), h / 2 * calc.sin(t)))
  }
  curve(pts, fill: teal, stroke: st(teal-d, 2pt), close: true)
  let hl2 = range(8).map(i => rp(-hl + 8 + i / 7 * (2 * hl - 18), -h * 0.22))
  curve(hl2, stroke: st(teal-l, 9pt))
}
#let filament(x, y, ang, len: 120, amp: 14, phase: 0.0, n: 28) = {
  let a = if type(ang) == angle { ang / 1rad } else { ang }
  let dx = calc.cos(a)
  let dy = calc.sin(a)
  let px = -dy
  let py = dx
  let pts = range(n).map(i => {
    let t = i / (n - 1)
    let off = amp * calc.sin(t * 3.6 * calc.pi + phase) * (0.4 + 0.6 * t)
    (x + dx * len * t + px * off, y + dy * len * t + py * off)
  })
  curve(pts, stroke: st(flag-d, 3.8pt))
  curve(pts, stroke: st(flag, 2.4pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：tumbling =================
  capsule(152, 132, w: 164, h: 68, rot: -4deg)
  // 8 根向四周散开的鞭毛
  for (ax, ay, ang, l, ph) in (
    (92, 108, 150, 112, 0.2), (98, 146, 172, 116, 1.4), (110, 170, 100, 112, 2.2),
    (176, 170, 82, 106, 0.8), (206, 100, -42, 110, 1.8), (194, 96, -68, 108, 0.5),
    (238, 128, -6, 92, 2.6), (50, 126, 176, 76, 0.9),
  ) {
    filament(ax, ay, ang, len: l, amp: 13, phase: ph)
  }
  // 深红色环形箭头（顺时针旋转指示）
  let cr = 86
  let cx = 152
  let cy = 132
  draw.arc(P(cx, cy), start: 80deg, stop: 390deg, radius: cr * k.u,
           stroke: st(darkred, 5pt),
           mark: (end: "triangle", fill: darkred, scale: 2.0))
  // 在环上另加两个箭头表示顺时针：
  // 画小三角（右、下、左、上各一）
  for ang in (0, 90, 180, 270) {
    let a = ang * 1deg
    let px = cx + cr * calc.cos(a)
    let py = cy + cr * calc.sin(a)
    // 切线方向（顺时针）：(-sin, cos) in screen y-down? 屏幕 y 向下，顺时针切向 = (-sin, cos)? 取角度+90
    let ta = (ang + 90) * 1deg
    let tx = calc.cos(ta)
    let ty = calc.sin(ta)
    let nx = -ty
    let ny = tx
    let s = 10
    pl(((px + tx * s, py + ty * s), (px - tx * s + nx * s * 0.8, py - ty * s + ny * s * 0.8),
        (px - tx * s - nx * s * 0.8, py - ty * s - ny * s * 0.8)), fill: darkred, stroke: none, close: true)
  }
  txt(246, 214, [顺时针], size: 8.8pt, anchor: "west")
  txt(246, 234, [旋转], size: 8.8pt, anchor: "west")
  txt(246, 254, [鞭毛], size: 8.8pt, anchor: "west")
  txt(152, 288, [翻转], size: 9.8pt, weight: "bold")

  // ================= 右：running =================
  capsule(542, 122, w: 168, h: 68, rot: -4deg)
  // 逆时针旋转使鞭毛聚成束（向左后方）
  for (dx, dy, ph) in ((0, 0, 0.0), (-4, 8, 0.6), (-8, -8, 1.2), (-6, 16, 1.8), (-10, -16, 2.4),
                       (-2, 24, 3.0), (-12, 0, 3.6)) {
    filament(464 + dx, 122 + dy, 168deg, len: 150, amp: 12, phase: ph)
  }
  // 红色水平大箭头（泳动方向，向右）
  draw.line(P(366, 52), P(524, 52), stroke: st(darkred, 5pt),
    mark: (end: "triangle", fill: darkred, scale: 2.2))
  txt(436, 174, [逆时针], size: 8.8pt)
  txt(430, 194, [鞭毛旋转], size: 8.8pt)
  txt(540, 288, [平游], size: 9.8pt, weight: "bold")
})
