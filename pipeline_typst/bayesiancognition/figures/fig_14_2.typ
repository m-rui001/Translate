// 图 14.2 —— 逆决策实验：奖励/选项结构、模型-人类排名相关与 47 个刺激示意（原图 1040×1004）
#import "_kit.typ": *
#let W = 1040
#let H = 1004
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, arr, circle, ellipse, pl) = (K.rect, K.txt, K.ln, K.arr, K.circle, K.ellipse, K.pl)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // ---------- (a) 逆决策示意 ----------
    txt(26, 28, [(一只) 逆向决策方法], size: 10pt, anchor: "west")
    txt(24, 64, [奖励], size: 9pt, angle: -90deg)
    for i in range(5) {
      let x = 54 + i * 58
      let h = (150 - i * 22) * 0.9
      rect(x, 226 - h, x + 40, 226, fill: rgb("#8a8a8a"), stroke: st(ink, 0.8pt))
      // 下方小食物图标
      let cx = x + 20
      if i == 0 { rect(cx - 13, 244, cx + 13, 268, fill: rgb("#e8e8e8"), stroke: st(ink, 0.8pt)); circle(cx, 250, 5, fill: rgb("#d0d0d0"), stroke: st(ink, 0.7pt)) }
      if i == 1 { circle(cx, 256, 12, fill: rgb("#f4f4f4"), stroke: st(ink, 0.8pt)); circle(cx - 3, 254, 2, fill: ink); circle(cx + 3, 254, 2, fill: ink); circle(cx, 259, 3, fill: rgb("#c04040")) }
      if i == 2 { (K.polygon)(((cx - 14, 262), (cx + 10, 262), (cx + 14, 252), (cx - 10, 248)), fill: rgb("#e8d8c8"), stroke: st(ink, 0.8pt)) }
      if i == 3 { (K.polygon)(((cx - 12, 252), (cx + 12, 252), (cx, 266)), fill: rgb("#e8d8c8"), stroke: st(ink, 0.8pt)) }
      if i == 4 { circle(cx, 256, 12, fill: rgb("#4a4a4a"), stroke: st(ink, 0.8pt)); ln((cx, 246), (cx, 254), stroke: st(ink, 1.2pt)) }
    }
    // 三张小卡片（选项）
    let card(x, y, w, first, second) = {
      rect(x, y, x + w, y + 84, fill: white, stroke: st(ink, 1.0pt))
    }
    card(396, 54, 62, 0, 0)
    (K.polygon)(((410, 112), (436, 76), (450, 106)), fill: rgb("#e8d8c8"), stroke: st(ink, 0.9pt))
    (K.ellipse)(428, 118, 24, 8, fill: rgb("#d8d8d8"), stroke: st(ink, 0.8pt))
    rect(500, 54, 566, 138, fill: white, stroke: st(ink, 1.0pt))
    (K.ellipse)(533, 96, 26, 20, fill: rgb("#e8e8e8"), stroke: st(ink, 0.9pt)); (K.ellipse)(533, 96, 12, 9, fill: rgb("#f8f8f8"), stroke: st(ink, 0.7pt))
    rect(610, 54, 676, 138, fill: white, stroke: st(ink, 1.0pt))
    (K.polygon)(((620, 104), (650, 74), (664, 96), (640, 122)), fill: rgb("#e0d0c0"), stroke: st(ink, 0.9pt))
    txt(512, 170, [奖励], size: 9.5pt)
    txt(700, 170, [选项], size: 9.5pt)
    // 椭圆 Rewards / Options
    ellipse(404, 244, 78, 30, fill: white, stroke: st(ink, 1.1pt)); txt(404, 244, [奖励], size: 9.5pt)
    ellipse(724, 244, 78, 30, fill: white, stroke: st(ink, 1.1pt)); txt(724, 244, [选项], size: 9.5pt)
    ellipse(560, 390, 74, 28, fill: white, stroke: st(ink, 1.1pt)); txt(560, 390, [选择], size: 9.5pt)
    arr((430, 272), (522, 364), col: ink, t: 1.0pt, scale: 0.45)
    arr((700, 272), (596, 364), col: ink, t: 1.0pt, scale: 0.45)
    rect(790, 54, 852, 138, fill: white, stroke: st(rgb("#d02020"), 1.4pt))
    (K.polygon)(((810, 108), (830, 74), (850, 104)), fill: rgb("#e8d8c8"), stroke: st(ink, 0.9pt))
    arr((790, 330), (740, 384), col: ink, t: 0.9pt, scale: 0.4); arr((852, 330), (800, 384), col: ink, t: 0.9pt, scale: 0.4)
    // ---------- (b) 实验结果 ----------
    txt(600, 28, [(b) 实验结果], size: 10pt, anchor: "west")
    let bx = 690; let by = 60; let bw = 300; let bh = 270
    ln((bx, by + bh), (bx + bw, by + bh), stroke: st(ink, 0.9pt))
    ln((bx, by), (bx, by + bh), stroke: st(ink, 0.9pt))
    for t in (0, 10, 20, 30, 40) {
      let xx = bx + t / 48 * bw; txt(xx, by + bh + 14, str(t), size: 7pt)
      let yy = by + bh - t / 48 * bh; txt(bx - 8, yy, str(t), size: 7pt, anchor: "east")
    }
    txt(bx + bw / 2, by + bh + 36, [模型排序], size: 9pt)
    txt(bx - 40, by + bh / 2, [均值人类排序], size: 9pt, angle: -90deg)
    txt(bx + 66, by + 36, [$p = 0.98$], size: 10pt)
    draw.line((K.P)(bx, by + bh), (K.P)(bx + 28 / 48 * bw, by + bh - 28 / 48 * bh), stroke: st(rgb("#666666"), 1.0pt))
    for i in range(47) {
      let r = 1 + i
      let v = calc.min(46, r * 0.93 + calc.rem(i * 17 + 5, 7) - 3)
      let xx = bx + r / 48 * bw; let yy = by + bh - v / 48 * bh
      circle(xx, yy, 1.5, fill: ink, stroke: none)
      if calc.rem(i, 3) == 0 or i > 39 { txt(xx + 7, yy - 7, str(i + 1), size: 5.5pt) }
    }
    // ---------- (c) 47 个刺激示意 ----------
    txt(26, 398, [(c) 示意图的实验刺激], size: 10pt, anchor: "west")
    // 把 1..47 排成 5 列 × 10 行的序列图：每个编号对应一串彩色字母
    let colors = (rgb("#3a7ab8"), rgb("#e07a30"), rgb("#3a9a5a"), rgb("#b040a0"), rgb("#d02020"))
    let letters = ("一只","B","C","D","X")
    for n in range(1, 48) {
      let col = calc.quo(n - 1, 10); let row = calc.rem(n - 1, 10)
      let x = 56 + col * 190 + row * 28
      let y = 424 + col * 26 + row * 48
      txt(x, y, str(n) + ".", size: 6.2pt, anchor: "east")
      // 每个刺激是 1--4 个字母的纵向序列（颜色编码）
      let len = 2 + calc.rem(n * 7, 3)
      for k in range(len) {
        let idx = calc.rem(n * 3 + k * 5, 5)
        txt(x + 12, y + 8 + k * 13, letters.at(idx), size: 7pt, fill: colors.at(idx))
      }
    }
  })
}
