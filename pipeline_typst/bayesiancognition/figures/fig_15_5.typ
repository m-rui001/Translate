// 图 15.5 —— 三个试次的反事实眼跳（原图 973×601）
#import "_kit.typ": *
#let W = 973
#let H = 601
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, ln, circle, ellipse) = (K.rect, K.txt, K.ln, K.circle, K.ellipse)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    txt(20, 34, [(一只)], size: 9.5pt)
    // 三个黑框试次
    for p in range(3) {
      let x0 = 40 + p * 316; let y0 = 54; let w = 288; let h = 190
      rect(x0, y0, x0 + w, y0 + h, fill: white, stroke: st(ink, 2.2pt))
      txt(x0 + w / 2, y0 + 164, str(p + 1), size: 11pt)
      let n(x, y, s) = { circle(x, y, 13, fill: rgb("#e8a090"), stroke: st(ink, 0.8pt)); txt(x, y, s, size: 8pt) }
      n(x0 + 34, y0 + 48, [B]); n(x0 + 166, y0 + 62, [一只]); n(x0 + 166, y0 + 86, [B])
      n(x0 + 264, y0 + 44, [一只]); n(x0 + 248, y0 + 126, [B])
      ln((x0 + 264, y0 + 48), (x0 + 180, y0 + 64), stroke: st(ink, 0.9pt), mark: (end: "stealth", scale: 0.4))
      ln((x0 + 244, y0 + 118), (x0 + 180, y0 + 90), stroke: st(ink, 0.9pt), mark: (end: "stealth", scale: 0.4))
      ln((x0 + 154, y0 + 86), (x0 + 48, y0 + 54), stroke: (paint: ink, thickness: 0.9pt, dash: (3pt, 3pt)), mark: (end: "stealth", scale: 0.4))
      // 左壁粉色带
      rect(x0 + 2, y0 + 44, x0 + 10, y0 + 124, fill: rgb("#f0a0b0"), stroke: none)
    }
    // (b) 柱状图
    txt(200, 288, [(b)], size: 9.5pt)
    let bx = 210; let by = 300; let bw = 300; let bh = 240
    ln((bx, by + bh), (bx + bw, by + bh), stroke: st(ink, 0.9pt)); ln((bx, by), (bx, by + bh), stroke: st(ink, 0.9pt))
    for t in (0, 25, 50, 75, 100) { let yy = by + bh - t / 100 * bh; ln((bx, yy), (bx - 4, yy), stroke: st(ink, 0.7pt)); txt(bx - 8, yy, str(t), size: 7pt, anchor: "east") }
    for g in range(3) {
      let vals = ((88, 88), (74, 68), (32, 22)).at(g)
      for k in range(2) {
        let hh = vals.at(k) / 100 * bh
        rect(bx + 32 + g * 90 + k * 26, by + bh - hh, bx + 54 + g * 90 + k * 26, by + bh, fill: if k == 0 { rgb("#b0b0b0") } else { rgb("#111111") }, stroke: none)
      }
      txt(bx + 55 + g * 90, by + bh + 16, str(g + 1), size: 8pt)
    }
    txt(bx - 40, by + bh / 2, [一致性带有因果], size: 8pt, angle: -90deg)
    txt(bx - 56, by + bh / 2 + 12, [statement], size: 8pt, angle: -90deg)
    txt(bx + 150, by + 30, [■ 数据], size: 8pt); txt(bx + 150, by + 50, [■ 模型], size: 8pt)
    // (c) 散点
    txt(566, 288, [(c)], size: 9.5pt)
    let sx = 600; let sy = 304; let sw = 330; let sh = 230
    rect(sx, sy, sx + sw, sy + sh, fill: white, stroke: st(ink, 2.2pt))
    for i in range(60) {
      let u = calc.rem(i * 37 + 13, 101) / 101.0
      let v = calc.rem(i * 53 + 7, 97) / 97.0
      let x = sx + 30 + u * (sw - 60); let y = sy + 30 + v * (sh - 70)
      if calc.rem(i, 3) == 0 { circle(x, y, 4.5, fill: white, stroke: st(ink, 0.9pt)) } else { circle(x, y, 3, fill: rgb("#444444"), stroke: none) }
    }
    txt(sx + 30, sy + sh - 40, [○ 反事实眼跳 (29%)], size: 7.5pt, anchor: "west")
    txt(sx + 30, sy + sh - 22, [● 其他眼跳 (71%)], size: 7.5pt, anchor: "west")
  })
}
