// 图 2.4 —— Wright-Fisher 抽样：上一代基因库中独立抽取每个等位基因拷贝构成新一代
// 原图 2530×1450，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 2530
#let H = 1450
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let blue = rgb("#2b34c9")
  let red = rgb("#d02a1e")
  let h = 11pt
  // 左侧烧瓶轮廓
  let flask(xc, topw, botw, ybot) = {
    let ytop = 60
    let yneck = 280
    curve(((xc - topw / 2, ytop), (xc - topw / 2, yneck), (xc - botw / 2, 520), (xc - botw / 2, 760), (xc - botw / 3, 920), (xc, 990), (xc + botw / 3, 920), (xc + botw / 2, 760), (xc + botw / 2, 520), (xc + topw / 2, yneck), (xc + topw / 2, ytop)), stroke: st(rgb("#444444"), 2pt))
  }
  flask(480, 300, 940, 990)
  flask(1980, 300, 940, 990)
  // 烧瓶内字母
  let letters(cx, cy, rx, ry, seed) = {
    for i in range(42) {
      let ang = calc.rem(i * 137 + seed, 360) * 1deg
      let rr = calc.sqrt(calc.rem(i * 61 + seed, 1000) / 1000.0)
      let x = cx + rx * rr * calc.cos(ang)
      let y = cy + ry * rr * calc.sin(ang)
      let isG = calc.rem(i * 37 + seed, 100) < 45
      txt(x, y, if isG { "G" } else { "A" }, size: 13pt, fill: if isG { blue } else { red })
    }
  }
  letters(480, 640, 380, 300, 7)
  letters(2000, 660, 380, 300, 23)
  // 顶部文字
  txt(1270, 130, "随机抽取", size: h)
  txt(1270, 250, "每个等位基因", size: h)
  txt(1270, 430, "彼此独立", size: h)
  ln((1040, 500), (1600, 500), stroke: st(ink, 1.6pt))
  txt(1270, 600, "P(G) = p", size: h)
  txt(1270, 720, "P(A) = 1 − p", size: h)
  // 弯曲长箭头
  curve(((860, 520), (900, 420), (1150, 300), (1500, 330), (1650, 470), (1700, 560)), stroke: st(ink, 2.2pt), mark: (end: "stealth", scale: 0.8, fill: ink))
  // 底部标签
  txt(480, 1130, "上一代", size: 12pt)
  txt(1980, 1130, "新一代", size: 12pt)
})
