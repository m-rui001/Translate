// 图 14.13 —— 入口迷宫、邻居的信念/欲望及 BToM 相关（原图 706×696）
#import "_kit.typ": *
#let W = 706
#let H = 696
#let K = kit(W, H, wcm: 12.0)
#let (rect, txt, ln, circle) = (K.rect, K.txt, K.ln, K.circle)
#set page(width: 12.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    txt(24, 34, [(一只)], size: 9.5pt)
    // 星形/十字走廊迷宫 (a)
    let x0 = 34; let y0 = 82; let cs = 44
    // 上部竖廊
    for r in range(2) { rect(x0 + 3 * cs, y0 + r * cs, x0 + 4 * cs, y0 + (r + 1) * cs, fill: white, stroke: st(ink, 0.9pt)) }
    // 横向走廊
    for c in range(7) { rect(x0 + c * cs, y0 + 2 * cs, x0 + (c + 1) * cs, y0 + 3 * cs, fill: white, stroke: st(ink, 0.9pt)) }
    // 左右下伸
    for r in range(1, 3) { rect(x0, y0 + (2 + r) * cs, x0 + cs, y0 + (3 + r) * cs, fill: white, stroke: st(ink, 0.9pt)); rect(x0 + 6 * cs, y0 + (2 + r) * cs, x0 + 7 * cs, y0 + (3 + r) * cs, fill: white, stroke: st(ink, 0.9pt)) }
    txt(x0 + 3.5 * cs, y0 + 0.5 * cs, [N], size: 9pt); txt(x0 + 0.5 * cs, y0 + 4.5 * cs, [W], size: 9pt); txt(x0 + 6.5 * cs, y0 + 4.5 * cs, [E], size: 9pt)
    // 蓝圆与红线
    circle(x0 + 3.5 * cs, y0 + 1.5 * cs, 15, fill: rgb("#28a8d8"), stroke: st(ink, 0.9pt))
    draw.line((K.P)(x0 + 3.5 * cs, y0 + 2 * cs), (K.P)(x0 + 4.5 * cs, y0 + 2.5 * cs), (K.P)(x0 + 4.5 * cs, y0 + 2 * cs), (K.P)(x0 + 2.5 * cs, y0 + 2 * cs), stroke: st(rgb("#d02020"), 1.2pt))
    txt(x0 + 3 * cs, y0 + 3.2 * cs, [入口], size: 7pt)
    // (c) 散点
    txt(500, 34, [(c)], size: 9.5pt)
    let sx = 500; let sy = 70; let sw = 170; let sh = 180
    ln((sx, sy + sh), (sx + sw, sy + sh), stroke: st(ink, 0.9pt)); ln((sx, sy), (sx, sy + sh), stroke: st(ink, 0.9pt))
    for i in range(48) {
      let u = calc.rem(i * 37 + 13, 101) / 101.0
      let v = calc.min(0.9, calc.pow(u, 1.3) * 0.8 + (calc.rem(i * 53, 31) - 15) * 0.012)
      circle(sx + 4 + u * (sw - 8), sy + sh - 4 - calc.max(0, v) * (sh - 8), 2.4, fill: ink, stroke: none)
    }
    txt(sx + 120, sy + 50, [$r = 0.91$], size: 8.5pt)
    txt(sx + sw / 2, sy + sh + 18, [BToM], size: 8.5pt); txt(sx - 10, sy + sh / 2, [人], size: 8.5pt, angle: -90deg)
    // (b) 六个信念/欲望示意迷宫 2×3
    txt(24, 310, [(b)], size: 9.5pt)
    let labels = ([一只], [B], [C])
    for p in range(6) {
      let c = calc.rem(p, 3); let r = calc.quo(p, 3)
      let bx = 76 + c * 210; let by = 356 + r * 160; let cs2 = 26
      for cc in range(7) { rect(bx + cc * cs2, by + cs2, bx + (cc + 1) * cs2, by + 2 * cs2, fill: white, stroke: st(ink, 0.8pt)) }
      rect(bx + 3 * cs2, by, bx + 4 * cs2, by + cs2, fill: white, stroke: st(ink, 0.8pt))
      for rr in range(2) { rect(bx, by + (2 + rr) * cs2, bx + cs2, by + (3 + rr) * cs2, fill: white, stroke: st(ink, 0.8pt)); rect(bx + 6 * cs2, by + (2 + rr) * cs2, bx + 7 * cs2, by + (3 + rr) * cs2, fill: white, stroke: st(ink, 0.8pt)) }
      txt(bx + 3.5 * cs2, by + 0.5 * cs2, ("一只","B","C").at(c), size: 7pt)
      txt(bx + 0.5 * cs2, by + 2.5 * cs2, ("C","B","一只").at(c), size: 7pt); txt(bx + 6.5 * cs2, by + 2.5 * cs2, ("B","C","一只").at(calc.rem(c + 1, 3)), size: 7pt)
    }
  })
}
