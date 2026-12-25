// =====================================================================
// 图 3.17 —— 痤疮皮损：(a) 正常毛囊、白头粉刺与黑头粉刺的皮肤剖面示意；
//             (b) 鼻部粉刺患者照片（矢量示意近似）
// 原图：3.17.jpg（936×418）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 936
#let H = 418
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt, rect) = (k.P, k.circle, k.curve, k.pl, k.txt, k.rect)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.2pt, lang: "zh")

#let epi = rgb("#f4d4b8")
#let epi-d = rgb("#c89870")
#let derm = rgb("#fbece0")
#let derm2 = rgb("#f6dcd0")
#let fatc = rgb("#f8ecb8")
#let fat-d = rgb("#d0b060")
#let art = rgb("#e07878")
#let vein = rgb("#8a9ae0")
#let hair = rgb("#8a6a4a")
#let foll = rgb("#b89ac8")
#let foll-d = rgb("#7a5a90")
#let seb = rgb("#f0e090")
#let seb-d = rgb("#b8a040")
#let plug = rgb("#f0e2a0")
#let black = rgb("#3a2e24")

// 皮肤剖面单元（x0 左边，w 宽；mode = "normal" / "whitehead" / "blackhead"）
#let skinpanel(x0, w: 160, mode: "normal") = {
  let cx = x0 + w / 2
  // ---- 背景皮肤层 ----
  // 真皮浅色填充
  draw.rect(P(x0, 112), P(x0 + w, 392), fill: derm, stroke: none)
  // 真皮深层略深
  draw.rect(P(x0, 250), P(x0 + w, 392), fill: rgb("#f8e2d4"), stroke: none)
  // 表皮（顶部浅棕带波浪）
  let ep = ()
  for i in range(30) {
    let t = i / 29
    ep.push((x0 + t * w, 96 + 5 * calc.sin(t * 9)))
  }
  let ep2 = ()
  for i in range(30) {
    let t = i / 29
    ep2.push((x0 + (1 - t) * w, 114 + 4 * calc.sin(t * 7)))
  }
  curve(ep + ep2, fill: epi, stroke: st(epi-d, 1.4pt), close: true)
  // 表皮乳头（下方波浪）
  for i in range(5) {
    let bx = x0 + 14 + i * 30
    curve(((bx, 116), (bx + 8, 136), (bx + 18, 140), (bx + 26, 118)), stroke: st(epi-d, 1.2pt))
  }
  // 毛囊周围蓝紫色组织
  pl(((cx - 30, 130), (cx + 10, 130), (cx + 44, 300), (cx + 16, 300)),
     fill: rgb("#e8d8f0"), stroke: st(foll-d, 1.2pt), close: true)

  // ---- 血管与神经（真皮内）----
  curve(((x0 + 8, 200), (x0 + 30, 170), (x0 + 44, 150), (x0 + 62, 140)), stroke: st(art, 2pt))
  curve(((x0 + 8, 240), (x0 + 40, 220), (x0 + 66, 196)), stroke: st(vein, 2.2pt))
  curve(((x0 + 140, 160), (x0 + 116, 180), (x0 + 100, 206), (x0 + 96, 240)), stroke: st(vein, 2.2pt))
  curve(((x0 + 138, 214), (x0 + 120, 234), (x0 + 106, 250)), stroke: st(art, 2pt))
  curve(((x0 + 70, 360), (x0 + 66, 330), (x0 + 84, 310)), stroke: st(vein, 2pt))
  curve(((x0 + 106, 370), (x0 + 100, 340), (x0 + 118, 316)), stroke: st(art, 1.8pt))

  // ---- 脂肪小叶（底部/两侧黄色团）----
  for (fx, fy, r) in ((x0 + 14, 300, 16), (x0 + 30, 330, 16), (x0 + 12, 350, 14),
                      (x0 + 144, 300, 16), (x0 + 130, 332, 15), (x0 + 148, 356, 14),
                      (x0 + 84, 352, 14)) {
    circle(fx, fy, r, fill: fatc, stroke: st(fat-d, 1.2pt))
  }

  // ---- 毛囊（斜向下的管道）----
  pl(((cx - 14, 100), (cx + 4, 100), (cx + 34, 286), (cx + 8, 286)),
     fill: rgb("#f8e8d0"), stroke: st(foll-d, 1.6pt), close: true)
  // 毛干
  draw.line(P(cx - 8, 10), P(cx - 4, 100), stroke: st(hair, 2.2pt))
  // 毛囊下部膨大（毛球）
  circle(cx + 20, 284, 18, fill: rgb("#f4e4c8"), stroke: st(foll-d, 1.4pt))
  // 皮脂腺（毛囊左侧黄色分叶团）
  for (dx, dy, r) in ((-30, 190, 12), (-42, 206, 13), (-28, 212, 12), (-40, 228, 11), (-22, 232, 10)) {
    circle(cx + dx, dy, r, fill: seb, stroke: st(seb-d, 1.2pt))
  }
  // 皮脂腺导管接入毛囊
  draw.line(P(cx - 18, 212), P(cx, 200), stroke: st(seb-d, 3pt))

  // ---- 各类型特征 ----
  if mode == "normal" {
    // 正常毛孔：毛干穿出，无堵塞
    draw.line(P(cx - 4, 100), P(cx + 2, 122), stroke: st(foll-d, 1.8pt))
  } else if mode == "whitehead" {
    // 白头：角质/皮脂堵塞在毛孔下方，表面仅轻微隆起
    let bump = ((cx - 16, 104), (cx - 10, 90), (cx + 8, 88), (cx + 16, 104))
    curve(bump, fill: rgb("#f8e8d8"), stroke: st(epi-d, 1.4pt), close: true)
    let p = ((cx - 10, 118), (cx - 26, 140), (cx - 30, 168), (cx - 10, 182), (cx + 14, 176), (cx + 22, 150), (cx + 10, 120))
    curve(p, fill: rgb("#f6e8a0"), stroke: st(seb-d, 1.6pt), close: true)
    circle(cx - 12, 150, 7, fill: rgb("#faf2c0"), stroke: none)
    // 腺体分泌到堵塞区
    curve(((cx - 20, 208), (cx - 14, 190), (cx - 12, 176)), stroke: st(seb-d, 3pt))
  } else {
    // 黑头：角质栓从毛孔露出并氧化变黑
    let p = ((cx - 14, 92), (cx - 10, 70), (cx + 10, 68), (cx + 18, 92), (cx + 20, 140), (cx + 4, 168), (cx - 12, 152), (cx - 16, 116))
    curve(p, fill: black, stroke: st(rgb("#1a1410"), 1.6pt), close: true)
    // 栓表面高光
    curve(((cx - 4, 78), (cx + 2, 96), (cx + 4, 126)), stroke: st(rgb("#6a5a48"), 3pt))
    // 下方皮脂（浅黄）
    curve(((cx - 8, 170), (cx + 10, 176), (cx + 18, 196), (cx + 2, 206), (cx - 12, 194)),
          fill: rgb("#f6e8a0"), stroke: st(seb-d, 1.4pt), close: true)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- (a) 三个剖面 ----
  skinpanel(0, w: 162, mode: "normal")
  skinpanel(172, w: 164, mode: "whitehead")
  skinpanel(344, w: 164, mode: "blackhead")
  // 白色分隔（窄缝）
  draw.rect(P(163, 96), P(171, 392), fill: white, stroke: none)
  draw.rect(P(336, 96), P(343, 392), fill: white, stroke: none)

  txt(48, 4, [正常], size: 8.8pt)
  txt(44, 22, [皮肤毛孔], size: 8.8pt)
  txt(166, 4, [白头粉刺], size: 8.8pt)
  txt(310, 4, [黑头粉刺], size: 8.8pt)
  txt(255, 402, [(a)], size: 8.8pt)

  // ---- (b) 鼻部粉刺照片（矢量示意近似）----
  // 暗色背景
  draw.rect(P(540, 4), P(930, 392), fill: rgb("#3a3a3a"), stroke: none)
  // 鼻部皮肤（斜向的大块肤色多边形）
  let nose = ((548, 270), (580, 180), (660, 120), (760, 80), (860, 50), (920, 70), (930, 220),
              (900, 340), (820, 390), (720, 386), (640, 372), (590, 340), (560, 310))
  curve(nose, fill: rgb("#d8b090"), stroke: st(rgb("#b08a68"), 1.4pt), close: true)
  // 鼻翼高光
  curve(((570, 280), (640, 250), (760, 210), (860, 190)), stroke: st(rgb("#ecd0b0"), 5pt))
  // 鼻尖/鼻翼红斑区（偏红褐色）
  let redp = ((630, 290), (700, 250), (790, 248), (850, 282), (840, 340), (770, 372), (680, 366), (636, 330))
  curve(redp, fill: rgb("#b87060"), stroke: none, close: true)
  // 黑头小点（密布于鼻翼与鼻背）
  for i in range(70) {
    let t = i / 69
    let x = 580 + t * 330
    let y = 150 + t * 190 + 28 * calc.sin(t * 7.3)
    if calc.rem(i, 2) == 0 {
      circle(x, y, 1.6 + calc.rem(i * 0.31, 1) * 1.2, fill: rgb("#4a3828"), stroke: none)
    } else {
      circle(x + 6, y - 8 * calc.sin(t * 9), 1.6, fill: rgb("#6a5038"), stroke: none)
    }
  }
  // 鼻孔（左下深色椭圆）
  let nostril = range(24).map(i => {
    let t = i / 24 * 2 * calc.pi
    (574 + 22 * calc.cos(t), 326 + 14 * calc.sin(t))
  })
  curve(nostril, fill: rgb("#2a1e18"), stroke: st(rgb("#1a120e"), 1.4pt), close: true)
  txt(880, 402, [(b)], size: 8.8pt)
})
