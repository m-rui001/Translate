// =====================================================================
// p088_0 —— 羊群金字塔：精英群、扩繁群与商品群及公羊流向示意
// 原图：p088_0.jpg（979×625）
// 内容：大三角形（底层商品群绿色梯形 + 上层精英群黄色小三角），
//       左侧三组名称与引线，右侧棕色说明文字，底部绿色区域蓝色说明文字，
//       以及公羊流向箭头（上行宽箭头、下行大箭头、循环/虚线箭头、细长斜箭头）。
// 说明：图形几何按原图像素量取，坐标为左上原点。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 979
#let H = 625
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.arr, kit.pl, kit.curve, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.4pt, lang: "zh", region: "cn")

#let green-bg = rgb("#b6f2a0")
#let yellow-bg = rgb("#fbe168")
#let border-col = rgb("#8a1a1a")
#let arrow-fill = rgb("#a6d4f2")
#let arrow-line = rgb("#2c7fc0")
#let note-brown = rgb("#7a3020")
#let note-blue = rgb("#1a6aa8")

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 金字塔主体 ----------------
  // 下层绿色梯形（商品群）
  draw.line(P(310, 225), P(535, 225), P(775, 595), P(100, 595), fill: green-bg, stroke: none, close: true)
  // 上层黄色三角形（精英群/扩繁群）
  draw.line(P(415, 40), P(535, 225), P(310, 225), fill: yellow-bg, stroke: none, close: true)
  // 外框与分层线
  draw.line(P(415, 40), P(775, 595), P(100, 595), close: true, stroke: st(border-col, 1.8pt))
  draw.line(P(310, 225), P(535, 225), stroke: st(border-col, 1.4pt))

  // ---------------- 内部箭头 ----------------
  // 1) 向上宽箭头（黄色区域左中）
  draw.line(
    P(400, 225), P(400, 95), P(372, 95), P(420, 58), P(462, 95), P(434, 95), P(434, 225),
    close: true, fill: arrow-fill, stroke: st(arrow-line, 1.2pt),
  )
  // 2) 向下大箭头（由黄色区域指向绿色区域）
  draw.line(
    P(430, 200), P(455, 200), P(455, 255), P(472, 255), P(448, 288), P(424, 255), P(438, 255), P(438, 200),
    close: true, fill: arrow-fill, stroke: st(arrow-line, 1.2pt),
  )
  // 3) 细长斜箭头（由上向下指向商品群）
  draw.line(P(405, 78), P(357, 290), stroke: st(arrow-line, 1.2pt), mark: (end: "stealth", scale: 0.9, fill: arrow-line))
  // 4) 黄色区域顶部的循环箭头（蓝色圆弧箭头，表示群体内循环）
  draw.arc(P(425, 130), start: 60deg, stop: 380deg, radius: 22 * u, stroke: st(arrow-line, 1.8pt), mark: (end: "stealth", scale: 0.7, fill: arrow-line))
  // 5) 垂直虚线箭头（循环右侧）
  draw.line(P(450, 88), P(450, 165), stroke: st(arrow-line, 1.1pt, dash: (array: (3pt, 2pt))), mark: (end: "stealth", scale: 0.6, fill: arrow-line))

  // ---------------- 左侧标签与引线 ----------------
  txt(358, 72, [核心种羊群（父系种羊场）], size: 7pt, anchor: "east")
  draw.line(P(368, 72), P(392, 72), stroke: st(ink, 0.7pt))
  txt(316, 148, [扩繁种羊群（女儿种羊场）], size: 7pt, anchor: "east")
  draw.line(P(326, 148), P(360, 148), stroke: st(ink, 0.7pt))
  txt(232, 280, [商品羊群], size: 7pt, anchor: "east")
  draw.line(P(242, 280), P(290, 280), stroke: st(ink, 0.7pt))

  // ---------------- 右侧棕色说明（精英群/扩繁群） ----------------
  let right-notes = (
    (
      (575, 34),
      (
        "核心种羊群使用极优秀公羊作种公羊，并",
        "向其他核心种羊群、扩繁种羊群和",
        "商品羊群出售公羊。它们使用本群或",
        "其他核心种羊群培育的公羊。",
      ),
    ),
    (
      (575, 126),
      (
        "扩繁种羊群使用优秀公羊作种公羊，并",
        "向其他扩繁种羊群和商品羊群",
        "出售公羊。它们使用本群培育的公羊或",
        "核心种羊群培育的公羊。",
      ),
    ),
  )
  for note in right-notes {
    let y = note.at(0).at(1)
    for line in note.at(1) {
      txt(note.at(0).at(0), y, line, size: 5.1pt, fill: note-brown, anchor: "west")
      y = y + 15.5
    }
  }

  // ---------------- 绿色区域蓝色说明（商品群） ----------------
  let green-notes = (
    (
      358,
      (
        "商品羊群从核心种羊群和扩繁种羊群",
        "购买种公羊。它们自己",
        "不培育种公羊。",
      ),
    ),
    (
      437,
      (
        "商品羊群使用的母羊，或为本群自繁，",
        "或购自其他商品羊群；其父本为",
        "商品群的种公羊。",
      ),
    ),
  )
  for note in green-notes {
    let y = note.at(0)
    for line in note.at(1) {
      txt(440, y, line, size: 5.1pt, fill: note-blue)
      y = y + 15.5
    }
  }
})
