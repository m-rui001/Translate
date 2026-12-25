// =====================================================================
// 图 4.3 —— 龋齿(dental caries)的发展过程：
//   细菌生物膜(牙菌斑)产酸 → 釉质脱矿 → 龋洞扩展至牙本质 → 牙髓感染与根尖脓肿
// 原图：4.3.jpg（934×508）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 934
#let H = 508
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.8pt, lang: "zh")

#let enamel = rgb("#fbf7ee")
#let enameld = rgb("#c8c0ac")
#let dentin = rgb("#ecd2a8")
#let dentind = rgb("#c09a68")
#let pulp = rgb("#e07848")
#let pulpd = rgb("#a85028")
#let pulpinf = rgb("#d84030")
#let gum = rgb("#f0a0a0")
#let gumd = rgb("#c06060")
#let bone = rgb("#ecdcb8")
#let boned = rgb("#c0a878")
#let cav = rgb("#1e1814")
#let abs = rgb("#f0e0a0")

// 牙齿纵剖面（cx, stage: 1 早期釉质龋 / 2 牙本质龋 / 3 牙髓炎+根尖脓肿）
#let tooth(cx, stage: 1) = {
  // ---- 牙槽骨（背景，带孔隙）----
  draw.rect(P(cx - 118, 322), P(cx + 118, 480), fill: bone, stroke: none)
  for i in range(26) {
    let px = cx - 108 + calc.rem(i * 37, 210)
    let py = 338 + calc.rem(i * 53, 128)
    circle(px, py, 2.4 + 0.8 * calc.rem(i, 3), fill: rgb("#d8c494"), stroke: none)
  }
  // ---- 牙龈（粉红，包绕牙颈）----
  curve(((cx - 112, 300), (cx - 96, 286), (cx - 74, 284), (cx - 60, 296), (cx - 52, 322),
         (cx - 100, 330), (cx - 110, 318)), fill: gum, stroke: st(gumd, 1.6pt), close: true)
  curve(((cx + 112, 300), (cx + 96, 286), (cx + 74, 284), (cx + 60, 296), (cx + 52, 322),
         (cx + 100, 330), (cx + 110, 318)), fill: gum, stroke: st(gumd, 1.6pt), close: true)
  // ---- 牙根（牙本质 + 牙骨质外缘）----
  // 左根
  curve(((cx - 40, 292), (cx - 52, 360), (cx - 56, 420), (cx - 44, 448), (cx - 28, 438), (cx - 20, 380), (cx - 14, 310)),
        fill: dentin, stroke: st(dentind, 1.8pt), close: true)
  // 右根
  curve(((cx + 14, 310), (cx + 20, 380), (cx + 24, 426), (cx + 36, 440), (cx + 48, 420), (cx + 42, 360), (cx + 38, 292)),
        fill: dentin, stroke: st(dentind, 1.8pt), close: true)
  // 牙根表面细纹
  for i in range(5) {
    draw.line(P(cx - 44 + i * 5, 330 + i * 20), P(cx - 36 + i * 5, 336 + i * 20), stroke: st(dentind, 1pt))
    draw.line(P(cx + 26 + i * 3, 330 + i * 20), P(cx + 34 + i * 3, 336 + i * 20), stroke: st(dentind, 1pt))
  }
  // ---- 牙冠：釉质（外层白色）----
  let crown = ((cx - 84, 292), (cx - 82, 214), (cx - 62, 168), (cx - 26, 148), (cx, 142),
               (cx + 26, 148), (cx + 62, 168), (cx + 82, 214), (cx + 84, 292),
               (cx + 54, 304), (cx + 16, 310), (cx - 16, 310), (cx - 54, 304))
  curve(crown, fill: enamel, stroke: st(enameld, 1.8pt), close: true)
  // 釉质表面水平纹（釉柱）
  for i in range(6) {
    let yy = 168 + i * 20
    curve(((cx - 76 + i * 2, yy), (cx - 40, yy - 4), (cx, yy - 2), (cx + 40, yy - 4), (cx + 76 - i * 2, yy)),
          stroke: st(rgb("#e4dece"), 1.2pt))
  }
  // ---- 牙本质（内层米黄）----
  let dent = ((cx - 68, 290), (cx - 64, 218), (cx - 46, 182), (cx - 18, 164), (cx, 160),
              (cx + 18, 164), (cx + 46, 182), (cx + 64, 218), (cx + 68, 290),
              (cx + 46, 300), (cx, 304), (cx - 46, 300))
  curve(dent, fill: dentin, stroke: st(dentind, 1.6pt), close: true)
  // 牙本质小管（放射状细线）
  for i in range(9) {
    let a = -80deg + i * 20deg
    draw.line(P(cx + 10 * calc.cos(a), 240 + 30 * calc.sin(a)),
              P(cx + 56 * calc.cos(a), 240 + 56 * calc.sin(a)), stroke: st(rgb("#d8b888"), 1.2pt))
  }
  // ---- 牙髓腔与根管 ----
  let pulpcol = if stage == 3 { pulpinf } else { pulp }
  // 髓室 + 两根管
  curve(((cx - 22, 252), (cx - 16, 226), (cx, 220), (cx + 16, 226), (cx + 22, 252),
         (cx + 10, 292), (cx + 4, 340), (cx + 10, 400), (cx + 22, 430), (cx + 14, 436), (cx, 404),
         (cx - 4, 350), (cx - 8, 300), (cx - 20, 292)),
        fill: pulpcol, stroke: st(pulpd, 1.6pt), close: true)
  // 右根管
  curve(((cx + 10, 300), (cx + 16, 360), (cx + 26, 406), (cx + 38, 426), (cx + 32, 432), (cx + 16, 406), (cx + 4, 360), (cx - 2, 306)),
        fill: pulpcol, stroke: st(pulpd, 1.4pt), close: true)
  // 髓腔内小血管点
  for (dx, dy) in ((-6, 240), (6, 252), (0, 268)) {
    circle(cx + dx, dy, 3, fill: rgb("#f8b090"), stroke: none)
  }

  // ---- 各阶段病变 ----
  if stage == 1 {
    // 早期：釉质表面小龋洞（黑色）
    curve(((cx - 22, 158), (cx - 16, 142), (cx - 4, 136), (cx + 8, 140), (cx + 16, 152),
           (cx + 10, 164), (cx - 4, 168), (cx - 18, 168)),
          fill: cav, stroke: st(rgb("#0a0806"), 1.2pt), close: true)
  } else if stage == 2 {
    // 进展：大龋洞深入牙本质，底部近髓；牙颈部菌斑黑点
    curve(((cx - 30, 176), (cx - 28, 150), (cx - 12, 132), (cx + 10, 130), (cx + 28, 146),
           (cx + 30, 178), (cx + 20, 206), (cx + 4, 218), (cx - 12, 212), (cx - 24, 196)),
          fill: cav, stroke: st(rgb("#0a0806"), 1.2pt), close: true)
    // 龋洞内部深色阴影（牙本质深层）
    curve(((cx - 10, 190), (cx + 4, 186), (cx + 16, 196), (cx + 10, 212), (cx - 4, 212), (cx - 12, 202)),
          fill: rgb("#3a2e22"), stroke: none, close: true)
    // 颈部牙菌斑（小黑点，左右牙龈缘）
    for (dx, dy) in ((-74, 282), (-70, 288), (-66, 282), (-72, 294), (-62, 290), (68, 284), (72, 290), (78, 282), (66, 292)) {
      circle(cx + dx, dy, 2.2, fill: cav, stroke: none)
    }
  } else {
    // 晚期：龋洞深达牙髓，牙髓充血发红（感染），根尖脓肿
    curve(((cx - 32, 200), (cx - 30, 160), (cx - 12, 138), (cx + 12, 136), (cx + 30, 154),
           (cx + 32, 200), (cx + 22, 240), (cx + 6, 264), (cx - 12, 258), (cx - 26, 232)),
          fill: cav, stroke: st(rgb("#0a0806"), 1.2pt), close: true)
    // 髓腔顶部感染并连至髓室（深红）
    curve(((cx - 18, 250), (cx - 8, 240), (cx + 4, 246), (cx + 14, 240), (cx + 18, 254), (cx, 262), (cx - 16, 260)),
          fill: rgb("#8a1a12"), stroke: none, close: true)
    // 根尖脓肿（黄色脓腔 + 红晕）
    circle(cx + 44, 444, 18, fill: rgb("#f0c0a0"), stroke: none)
    circle(cx + 42, 446, 13, fill: abs, stroke: st(rgb("#b08040"), 1.4pt))
    circle(cx + 38, 442, 5, fill: rgb("#fbf4d0"), stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左上：口内照片局部示意 =================
  draw.rect(P(4, 4), P(172, 98), fill: rgb("#f0d8d0"), stroke: st(rgb("#b0a090"), 1pt))
  // 下排牙齿（白色圆角形）
  for i in range(4) {
    let tx = 18 + i * 38
    curve(((tx, 46), (tx + 4, 28), (tx + 16, 22), (tx + 28, 28), (tx + 32, 46), (tx + 30, 78), (tx + 20, 98), (tx + 10, 98), (tx + 2, 78)),
          fill: rgb("#fbf6ec"), stroke: st(rgb("#c8c0b0"), 1.4pt), close: true)
  }
  // 上排牙齿
  for i in range(4) {
    let tx = 16 + i * 38
    curve(((tx, 22), (tx + 4, 8), (tx + 16, 4), (tx + 28, 8), (tx + 32, 22), (tx + 24, 34), (tx + 8, 34)),
          fill: rgb("#f8f2e6"), stroke: st(rgb("#c8c0b0"), 1.2pt), close: true)
  }
  // 牙龈与菌斑（黄色）
  draw.rect(P(6, 46), P(170, 60), fill: rgb("#e8a0a0"), stroke: none)
  curve(((120, 44), (134, 38), (152, 42), (160, 50), (150, 58), (132, 54), (120, 52)),
        fill: rgb("#e8d060"), stroke: st(rgb("#b89820"), 1pt), close: true)
  // 黑色标注圈
  circle(86, 56, 34, fill: none, stroke: st(rgb("#2a2420"), 1.8pt))

  // ================= 弧形箭头（自照片圆圈 → 第一个牙的龋洞）=================
  let arc = ((110, 80), (170, 100), (226, 130), (258, 160))
  // 宽带（半透明灰色）
  pl(((106, 74), (166, 86), (222, 114), (262, 148), (272, 168), (250, 176), (204, 148), (152, 124), (100, 96)),
     fill: rgb("#dcdcdc"), stroke: st(rgb("#8a8a8a"), 1.6pt), close: true)
  pl(((262, 148), (288, 170), (258, 182)), fill: rgb("#dcdcdc"), stroke: st(rgb("#8a8a8a"), 1.6pt), close: true)

  // ================= 说明文字 =================
  txt(268, 76, [细菌生物膜（牙菌斑）], size: 9.2pt, anchor: "west")
  txt(268, 94, [生长并产酸，], size: 9.2pt, anchor: "west")
  txt(268, 112, [可溶解牙釉质。], size: 9.2pt, anchor: "west")

  // ================= 三颗牙齿（三个病变阶段）=================
  tooth(248, stage: 1)
  tooth(540, stage: 2)
  tooth(790, stage: 3)

  // ================= 标注与引线 =================
  // 阶段 1
  txt(96, 152, [牙釉质], size: 9pt, anchor: "west")
  draw.line(P(152, 152), P(168, 150), stroke: st(ink, 1.3pt))
  txt(96, 192, [牙本质], size: 9pt, anchor: "west")
  draw.line(P(150, 192), P(184, 184), stroke: st(ink, 1.3pt))
  txt(96, 268, [牙髓], size: 9pt, anchor: "west")
  draw.line(P(140, 266), P(206, 246), stroke: st(ink, 1.3pt))
  txt(348, 150, [衰亡], size: 9pt, anchor: "west")
  draw.line(P(346, 154), P(288, 128), stroke: st(ink, 1.3pt))

  // 阶段 2
  txt(410, 200, [牙本质], size: 9pt, anchor: "west")
  draw.line(P(462, 202), P(484, 190), stroke: st(ink, 1.3pt))
  txt(410, 238, [牙菌斑], size: 9pt, anchor: "west")
  draw.line(P(464, 236), P(478, 212), stroke: st(ink, 1.3pt))

  // 阶段 3
  txt(700, 164, [感染], size: 9pt, anchor: "west")
  txt(700, 180, [牙髓], size: 9pt, anchor: "west")
  draw.line(P(746, 176), P(794, 196), stroke: st(ink, 1.3pt))
  txt(690, 414, [脓肿], size: 9pt, anchor: "west")
  draw.line(P(748, 414), P(786, 454), stroke: st(ink, 1.3pt))
})
