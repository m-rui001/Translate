// 图 5.1 黏结破坏模式：a 混凝土劈裂破坏；b 拔出破坏（两组试件表面裂缝分布示意）
#set page(width: 15cm, height: 3.74cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.6pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 3.74)
  // 两组：a 12.7 mm（上/左 4 条试件）；b 15.2 mm（下/右 4 条）
  let strip(x, y, w, nc, seed, label) = {
    rect((x, y), (x + w, y + 0.26), fill: luma(248), stroke: 0.5pt + ink)
    for k in range(nc) {
      let cx = x + 0.3 + k * (w - 0.6) / calc.max(1, nc - 1)
      wavy((cx, y + 0.27), (cx + 0.05, y - 0.02), amp: 0.025, n: 5, seed: seed + k, th: 0.45pt)
    }
    lbl(x + w / 2, y + 0.42, label, size: 5.6pt)
  }
  lbl(3.4, 3.6, [(a) 12.7 mm], size: 7.6pt)
  for i in range(4) {
    strip(0.65 + i * 3.45, 2.75, 3.05, 6 + i, i * 11, ("S0", "S1", "S2", "S3").at(i))
  }
  lbl(3.4, 2.35, [(a)], size: 9pt)
  lbl(3.4, 1.85, [(b) 15.2 mm], size: 7.6pt)
  for i in range(4) {
    strip(0.65 + i * 3.45, 1.05, 3.05, 7 + i, 60 + i * 11, ("R0", "R1", "R2", "R3").at(i))
  }
  lbl(3.4, 0.65, [(b)], size: 9pt)
})
