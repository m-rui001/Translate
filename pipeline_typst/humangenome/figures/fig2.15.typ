// 图 2.15 —— WF 模型中的合并：两条谱系在上一代同一亲本处合并
// 原图 3738×1450，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 3738
#let H = 1450
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let bl = rgb("#3050d8")
  let rd = rgb("#d02a1e")
  // 正向/反向时间箭头
  txt(1750, 70, "FORWARD TIME", size: 12pt)
  arr((1100, 170), (2740, 170), col: ink, t: 2.4pt, scale: 0.8)
  txt(3300, 120, "现在", size: 12pt)
  txt(3300, 220, "世代", size: 12pt)
  // 四个烧瓶
  let flask(cx, dots, reds) = {
    curve(((cx - 110, 230), (cx - 110, 380), (cx - 320, 450), (cx - 320, 760), (cx - 260, 1000), (cx - 100, 1120), (cx, 1130), (cx + 100, 1120), (cx + 260, 1000), (cx + 320, 760), (cx + 320, 450), (cx + 110, 380), (cx + 110, 230)), stroke: st(rgb("#444444"), 2pt))
    for (i, (dx, dy)) in dots.enumerate() {
      circle(cx + dx, 720 + dy, 22, fill: if i in reds { rd } else { bl })
    }
  }
  let dots0 = ((-150, -230), (-30, -280), (40, -180), (-100, -100), (120, -60), (200, 40), (-220, 60), (20, 100), (140, 180), (-60, 220), (-170, 160), (60, -60))
  let dots1 = ((-170, -180), (-40, -210), (100, -190), (-90, -80), (60, 20), (190, 80), (-210, 140), (10, 150), (-40, 260), (120, 230))
  let dots2 = ((-160, -190), (20, -240), (130, -170), (-60, -60), (150, 40), (-200, 100), (40, 180), (200, 160), (-80, 260))
  let dots3 = ((-140, -180), (-40, -220), (90, -190), (180, -100), (-190, 40), (60, 20), (-80, 140), (150, 140), (-30, 250), (130, 240))
  flask(620, dots0, (4,))
  flask(1560, dots1, (3,))
  flask(2630, dots2, (1, 2))
  flask(3430, dots3, (1, 5))
  // 红色谱系箭头：自左向右
  curve(((0, 720), (300, 700), (520, 660), (700, 690)), stroke: st(rd, 3pt), mark: (end: "stealth", scale: 0.7, fill: rd))
  curve(((780, 700), (1100, 640), (1300, 700), (1440, 860)), stroke: st(rd, 3pt), mark: (end: "stealth", scale: 0.7, fill: rd))
  curve(((800, 700), (1100, 760), (1700, 760), (2500, 640), (2850, 660)), stroke: st(rd, 3pt), mark: (end: "stealth", scale: 0.7, fill: rd))
  curve(((1640, 860), (2000, 760), (2200, 660), (2450, 680)), stroke: st(rd, 3pt), mark: (end: "stealth", scale: 0.7, fill: rd))
  curve(((1690, 860), (2100, 900), (2600, 900), (2800, 840)), stroke: st(rd, 3pt), mark: (end: "stealth", scale: 0.7, fill: rd))
  curve(((2780, 660), (3000, 520), (3250, 580), (3390, 660)), stroke: st(rd, 3pt), mark: (end: "stealth", scale: 0.7, fill: rd))
  curve(((2800, 840), (3100, 900), (3300, 860), (3400, 880)), stroke: st(rd, 3pt), mark: (end: "stealth", scale: 0.7, fill: rd))
  // 反向时间
  txt(1750, 1280, "BACKWARD TIME", size: 12pt)
  arr((2740, 1350), (1100, 1350), col: ink, t: 2.4pt, scale: 0.8)
  txt(620, 1420, "t = 3", size: 11pt)
  txt(1560, 1420, "t = 2", size: 11pt)
  txt(2630, 1420, "t = 1", size: 11pt)
  txt(3430, 1420, "t = 0", size: 11pt)
})
