// =====================================================================
// 图 2.14 —— 细菌鞭毛的四种排列方式：单毛、双毛、丛毛、周毛
// 原图：2.14.jpg（860×150）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 860
#let H = 150
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.6pt, lang: "zh")

#let teal = rgb("#7ad0c8")
#let teal-d = rgb("#2a9a90")
#let teal-l = rgb("#c8f0ec")
#let flag = rgb("#c87850")
#let flag-d = rgb("#8a4a28")

// 斜置胶囊形细菌（长轴 w、短轴 h，倾角 rot=-25°）
#let capsule(cx, cy, w: 112, h: 46, rot: -25deg) = {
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
  // 高光
  let hl2 = range(8).map(i => rp(-hl + 6 + i / 7 * (2 * hl - 14), -h * 0.22))
  curve(hl2, stroke: st(teal-l, 6pt))
}
// 波浪鞭毛：从 (x,y) 沿 dir 方向延伸 len
#let filament(x, y, ang, len: 110, amp: 12, phase: 0.0, n: 26) = {
  let a = if type(ang) == angle { ang / 1rad } else { ang }
  let dx = calc.cos(a)
  let dy = calc.sin(a)
  let px = -dy
  let py = dx
  let pts = range(n).map(i => {
    let t = i / (n - 1)
    let off = amp * calc.sin(t * 3.4 * calc.pi + phase) * (0.35 + 0.65 * t)
    (x + dx * len * t + px * off, y + dy * len * t + py * off)
  })
  curve(pts, stroke: st(flag-d, 3.4pt))
  curve(pts, stroke: st(flag, 2.2pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 1) 单毛菌：单根鞭毛自一端伸出 ----
  capsule(160, 36)
  filament(118, 50, 175deg, len: 120, amp: 12, phase: 0.5)
  txt(92, 134, [单鞭毛], size: 9pt)

  // ---- 2) 双毛菌：两端各一根 ----
  capsule(392, 32)
  filament(350, 46, 170deg, len: 116, amp: 12, phase: 0.4)
  filament(438, 22, -15deg, len: 88, amp: 11, phase: 1.2)
  txt(350, 134, [两端鞭毛], size: 9pt)

  // ---- 3) 丛毛菌：一端一丛（4 根）----
  capsule(614, 34)
  for (ang, ph, l) in ((160, 0.2, 110), (175, 1.0, 112), (192, 1.8, 105), (205, 2.5, 100)) {
    filament(574, 44, ang, len: l, amp: 13, phase: ph)
  }
  txt(566, 134, [丛鞭毛], size: 9pt)

  // ---- 4) 周毛菌：周身多根 ----
  capsule(814, 36)
  for (ax, ay, ang, l, ph) in (
    (786, 26, -130, 96, 0.2), (798, 16, -105, 100, 1.0), (826, 16, -70, 92, 1.6),
    (846, 24, -42, 86, 2.2), (776, 48, 170, 100, 2.8), (762, 62, 150, 92, 0.6),
    (786, 62, 115, 86, 1.4), (812, 66, 80, 86, 2.0), (840, 58, 34, 90, 2.6),
  ) {
    filament(ax, ay, ang, len: l, amp: 12, phase: ph)
  }
  txt(790, 134, [周鞭毛], size: 9pt)
})
