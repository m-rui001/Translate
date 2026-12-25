// =====================================================================
// 图 6.6 —— 单件式硅胶模具的生产流程
// 原图：figures/fig6.6.jpg（510×689）
// 结构：(a) 在盒中安置母模、浇道与排气系统；(b) 浇入 RTV 硅胶；
//       (c) 固化后制得的硅胶模具。盒体为棕色，硅胶为浅蓝，母模为淡黄。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 510
#let H = 689
#let kit = kit(W, H, wcm: 11.0)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let wood = rgb("#a9734a")
#let wood2 = rgb("#8a5a36")
#let silicone = rgb("#bfe4f4")
#let pattern = rgb("#f0e5a0")
#let boxst = 1.0pt + rgb("#3a2a1a")

// 盒体（上端开口，棕色侧壁+底板）
#let moldbox(x0, y0, x1, y1) = {
  // 底板
  draw.rect(P(x0, y1 - 22), P(x1, y1), fill: wood, stroke: boxst)
  // 左侧壁
  draw.rect(P(x0, y0), P(x0 + 28, y1), fill: wood, stroke: boxst)
  // 右侧壁
  draw.rect(P(x1 - 28, y0), P(x1, y1), fill: wood, stroke: boxst)
}

// 母模与浇道/排气系统
#let patternSys(cx, ytop, sc: 1.0, fillc: pattern) = {
  // 母模：中间长条 + 两侧上翘
  let w = 150 * sc
  pl(((cx - w / 2, ytop + 54), (cx + w / 2, ytop + 54), (cx + w / 2 + 14 * sc, ytop + 34), (cx + w / 2 - 4 * sc, ytop + 28), (cx + w / 2 - 14 * sc, ytop + 42), (cx - w / 2 + 14 * sc, ytop + 42), (cx - w / 2 - 4 * sc, ytop + 28), (cx - w / 2 - 14 * sc, ytop + 34)), close: true, fill: fillc, stroke: boxst)
  // 中央浇道（竖直黄条）
  draw.rect(P(cx - 6, ytop), P(cx + 6, ytop + 40), fill: fillc, stroke: boxst)
  // 两侧排气管（细白条）
  draw.rect(P(cx - w / 2 + 4, ytop + 6), P(cx - w / 2 + 12, ytop + 44), fill: white, stroke: boxst)
  draw.rect(P(cx + w / 2 - 12, ytop + 6), P(cx + w / 2 - 4, ytop + 44), fill: white, stroke: boxst)
}

// 引线标注
#let callout(x, y, tx, ty, body, anchor: "east") = {
  ln((x, y), (tx, ty), stroke: st(rgb("#333333"), 0.8pt))
  txt(tx + (if anchor == "west" {6} else {-6}), ty, body, size: 11pt, fill: black, anchor: anchor)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) =================
  moldbox(44, 40, 436, 262)
  // 顶部横梁 桁架（灰条）
  draw.rect(P(44, 40), P(436, 58), fill: rgb("#8a8a8a"), stroke: boxst)
  // 排气管与中央浇道从横梁下伸
  patternSys(240, 58, sc: 1.0, fillc: pattern)
  // 两侧标记线
  ln((168, 148), (168, 172), stroke: st(black, 1.2pt))
  ln((326, 148), (326, 172), stroke: st(black, 1.2pt))
  // 标注
  txt(212, 18, [流道], size: 11pt)
  txt(212, 38, [系统], size: 11pt)
  callout(240, 58, 310, 20, [脱气系统], anchor: "west")
  callout(436, 46, 446, 40, [桁架], anchor: "west")
  callout(160, 150, 6, 148, [母模], anchor: "west")
  callout(406, 160, 444, 152, [分型面标记], anchor: "west")
  callout(430, 230, 446, 222, [砂箱], anchor: "west")
  txt(240, 286, [(a)], size: 14pt, weight: "bold")

  // ================= (b) =================
  moldbox(48, 320, 428, 548)
  // 硅胶充满盒中（浅蓝）
  draw.rect(P(76, 322), P(400, 526), fill: silicone, stroke: st(rgb("#7a9ab0"), 0.6pt))
  patternSys(240, 322, sc: 0.95, fillc: pattern)
  // 白色标签
  draw.rect(P(184, 452), P(300, 502), fill: white, stroke: none)
  txt(242, 466, [RTV 硅胶], size: 11pt)
  txt(242, 486, [橡胶], size: 11pt)
  txt(240, 572, [(b)], size: 14pt, weight: "bold")

  // ================= (c) =================
  moldbox(48, 604, 428, 678)
  // 硅胶块（上表面有起伏）
  pl(((76, 640), (140, 636), (184, 646), (400, 646), (400, 656), (76, 656)), close: true, fill: silicone, stroke: st(rgb("#7a9ab0"), 0.6pt))
  draw.rect(P(76, 652), P(400, 678), fill: silicone, stroke: st(rgb("#7a9ab0"), 0.6pt))
  // 上半部分（带型腔）
  pl(((76, 604), (400, 604), (400, 640), (370, 646), (310, 630), (240, 630), (170, 630), (110, 646), (76, 640)), close: true, fill: silicone, stroke: st(rgb("#7a9ab0"), 0.6pt))
  // 型腔（白色/淡黄母模形）
  pl(((170, 630), (310, 630), (322, 616), (300, 610), (290, 620), (190, 620), (180, 610), (158, 616)), close: true, fill: pattern, stroke: boxst)
  draw.rect(P(236, 606), P(244, 630), fill: pattern, stroke: boxst)
})
