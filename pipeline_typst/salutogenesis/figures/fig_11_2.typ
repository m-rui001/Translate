// =====================================================================
// 图 11.2 —— SOC 问卷跨国使用“地球”（CeTZ 手工重绘）
// 原图 1500×1349 px；蓝色地球经纬网，四周列出国名。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 15.0
#let PW = 1500
#let PH = 1349
#let U = W / PW
#let P(x, y) = (x * U, -y * U)
#set page(width: W * 1cm, height: PH * U * 1cm, margin: 0pt)
#set text(font: ("Calibri", "Arial"), size: 6.8pt, lang: "zh")
#canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)
  let blue = rgb("#3D7CB8")
  let cx = 760
  let cy = 680
  let r = 330
  draw.circle(P(cx, cy), radius: r * U, fill: rgb("#EAF3FB"), stroke: stroke(paint: blue, thickness: 1.5pt))
  for k in (0.2, 0.45, 0.7) {
    draw.circle(P(cx, cy), radius: r * U * k, stroke: stroke(paint: blue, thickness: 0.8pt), fill: none)
  }
  for k in (-0.75, -0.4, 0, 0.4, 0.75) {
    let hw = calc.sqrt(1 - k * k) * r
    draw.line(P(cx - hw, cy + k * r), P(cx + hw, cy + k * r), stroke: stroke(paint: blue, thickness: 0.8pt))
  }
  for a in range(0, 180, step: 30) {
    let rad = a * 1deg
    let rx = calc.abs(calc.cos(rad)) * r
    draw.line(P(cx - rx, cy - r), P(cx + rx, cy + r), stroke: stroke(paint: white, thickness: 0.6pt))
  }
  draw.line(P(cx, cy - r), P(cx, cy + r), stroke: stroke(paint: blue, thickness: 0.7pt))
  draw.line(P(cx - r, cy), P(cx + r, cy), stroke: stroke(paint: blue, thickness: 0.7pt))
  draw.content(P(cx, cy), block(width: 210 * U * 1cm, align(center, text(size: 8pt)[SOC 问卷已用于世界各地的研究，针对不同年龄、文化和学科的不同样本])), anchor: "center")
  // 四周国名
  let L = (
    ("英国", 760, 60), ("USA", 760, 90), ("澳大利亚", 830, 40), ("奥地利", 830, 70),
    ("比利时", 1010, 70), ("巴西", 1090, 80), ("保加利亚", 1060, 110), ("加拿大", 1040, 130),
    ("捷克", 1110, 140), ("中国", 1100, 165), ("哥伦比亚", 1080, 190), ("克罗地亚", 1130, 220),
    ("丹麦", 1160, 260), ("埃塞俄比亚", 1140, 310), ("厄立特里亚", 1180, 335), ("爱沙尼亚", 1170, 360),
    ("芬兰", 1160, 410), ("法国", 1140, 440), ("德国", 1120, 470), ("希腊", 1150, 510),
    ("匈牙利", 1140, 610), ("冰岛", 1100, 660), ("印度", 1160, 665), ("伊朗", 1120, 700),
    ("以色列", 1080, 700), ("意大利", 1100, 725), ("爱尔兰", 1050, 700), ("日本", 900, 760),
    ("立陶宛", 760, 800), ("马来西亚", 770, 690), ("荷兰", 770, 790), ("新西兰", 770, 690),
    ("挪威", 770, 725), ("波兰", 760, 650), ("葡萄牙", 760, 620), ("罗马尼亚", 770, 590),
    ("俄罗斯", 760, 560), ("塞尔维亚", 770, 430), ("新加坡", 850, 420), ("斯洛伐克", 760, 465),
    ("斯洛文尼亚", 760, 440), ("南非", 760, 410), ("西班牙", 760, 390), ("苏丹", 760, 370),
    ("瑞典", 760, 355), ("瑞士", 760, 335), ("台湾", 860, 350), ("泰国", 820, 330),
    ("土耳其", 860, 315), ("刚果民主共和国", 960, 810), ("韩国", 960, 845), ("科索沃", 960, 870),
  )
  for (name, x, y) in L { draw.content(P(x, y), text(size: 6.5pt, name), anchor: "center") }
})
