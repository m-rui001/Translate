// 图 11.2 —— 三种测试刺激与基于特征的层级树预测（原图 871×585）
#import "_kit.typ": *
#let W = 871
#let H = 585
#let K = kit(W, H, wcm: 13.0)
#let (rect, txt, ln, circle, pl) = (K.rect, K.txt, K.ln, K.circle, K.pl)
#set page(width: 13.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 左侧：三个刺激（圆、方、环）与特征编码
    txt(30, 210, [试次], size: 9.5pt); txt(30, 250, [刺激], size: 9.5pt); txt(30, 290, [特征], size: 9.5pt)
    txt(120, 210, [I], size: 9.5pt); txt(214, 210, [II], size: 9.5pt); txt(300, 210, [III], size: 9.5pt)
    circle(120, 248, 28, fill: ink)
    rect(190, 220, 242, 276, fill: ink)
    circle(300, 248, 26, fill: white, stroke: st(ink, 3.0pt))
    txt(120, 292, [111], size: 9pt); txt(214, 292, [011], size: 9pt); txt(300, 292, [100], size: 9pt)
    // 右侧树：子集/特征树（结点为方框内的小刺激）
    let nod(x, y, kind) = {
      rect(x - 20, y - 16, x + 20, y + 16, fill: white, stroke: st(ink, 1.0pt))
      if kind == 0 { circle(x, y, 8, fill: ink) }
      if kind == 1 { rect(x - 8, y - 8, x + 8, y + 8, fill: ink) }
      if kind == 2 { circle(x, y, 8, fill: white, stroke: st(ink, 2.0pt)) }
    }
    let grp(x, y, kinds, prob) = {
      rect(x, y, x + 100, y + 36, fill: white, stroke: st(ink, 1.0pt))
      for (i, k) in kinds.enumerate() {
        let cx = x + 18 + i * 30
        if k == 0 { circle(cx, y + 18, 8, fill: ink) }
        if k == 1 { rect(cx - 8, y + 10, cx + 8, y + 26, fill: ink) }
        if k == 2 { circle(cx, y + 18, 8, fill: white, stroke: st(ink, 2.0pt)) }
      }
      txt(x + 50, y + 54, prob, size: 9pt)
    }
    // 左列组
    nod(380, 120, 0); nod(380, 300, 0)
    grp(488, 78, (0, 1), "0.27"); grp(488, 138, (0, 1), "0.23")
    grp(488, 258, (0, 1), "0.27"); grp(488, 318, (0, 1), "0.23")
    ln((400, 120), (438, 120), stroke: st(ink, 0.8pt)); ln((438, 120), (438, 200), stroke: st(ink, 0.8pt))
    ln((438, 200), (488, 200), stroke: st(ink, 0.8pt))
    ln((400, 300), (438, 300), stroke: st(ink, 0.8pt)); ln((438, 300), (438, 200), stroke: st(ink, 0.8pt))
    // 中列组
    grp(714, 66, (0, 1, 2), "0.33"); grp(714, 164, (0, 1, 2), "0.16")
    grp(714, 278, (0, 2, 1), "0.16"); grp(714, 362, (0, 1, 2), "0.08")
    grp(714, 458, (0, 1, 2), "0.27")
    // 连线
    for (x1, y1, x2, y2) in ((588, 96, 714, 84), (588, 156, 714, 182), (588, 276, 714, 296), (588, 276, 714, 380), (588, 336, 714, 476), (588, 336, 714, 114)) {
      ln((x1, y1), (x2, y2), stroke: st(ink, 0.7pt))
    }
    // 两个红色椭圆
    for (cx, cy) in ((806, 84), (806, 476)) {
      let rx = 82; let ry = 34
      for a in range(0, 360, step: 20) {
        let a0 = a * 1deg; let a1 = (a + 12) * 1deg
        ln((cx + rx * calc.cos(a0), cy + ry * calc.sin(a0)), (cx + rx * calc.cos(a1), cy + ry * calc.sin(a1)), stroke: st(rgb("#e02020"), 1.4pt))
      }
    }
  })
}
