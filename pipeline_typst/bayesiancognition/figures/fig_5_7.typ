// 图 5.7 —— 潜在狄利克雷分配的三个直观视角（原图 844×1544）
// (a) 词共现网络；(b) 二维 MDS 词分布；(c) 主题-词概率矩阵。
#import "_kit.typ": *
#let W = 844
#let H = 1544
#let K = kit(W, H, wcm: 13.0)
#let (rect, txt, ln, circle, arr, ellipse) = (K.rect, K.txt, K.ln, K.circle, K.arr, K.ellipse)
#set page(width: 13.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.4pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // (a) 网络
    txt(42, 44, [(一只)], size: 11pt)
    let words = (("数据", 210, 82), ("采矿", 360, 70), ("河岸", 490, 96), ("金融", 590, 110), ("reserves", 650, 175), ("利息", 560, 230), ("河流", 420, 250), ("溪流", 190, 205), ("meadow", 120, 160), ("小溪", 175, 290), ("flow", 430, 180), ("联邦", 690, 280), ("森林", 600, 330), ("field", 500, 360), ("野花", 330, 350))
    for (s, x, y) in words { txt(x, y, s, size: 10.5pt, weight: if s in ("河岸","溪流","reserves") { "bold" } else { "regular" }) }
    let edges = ((210,82,190,205),(190,205,120,160),(190,205,175,290),(210,82,360,70),(360,70,490,96),(490,96,590,110),(590,110,650,175),(590,110,560,230),(490,96,430,180),(420,250,430,180),(420,250,175,290),(490,96,690,280),(690,280,600,330),(600,330,500,360),(500,360,330,350),(430,180,420,250),(190,205,420,250),(560,230,690,280),(420,250,500,360))
    for (x1,y1,x2,y2) in edges { ln((x1,y1), (x2,y2), stroke: st(rgb("#222222"), 1.0pt)) }
    for (s,x,y) in words { draw.circle((K.P)(x,y), radius: 3.2pt, fill: white, stroke: none) }
    // (b) MDS 投影
    txt(42, 428, [(b)], size: 11pt)
    rect(96, 446, 792, 482, fill: white, stroke: st(ink, 0.8pt))
    let mds = (("数据", 220, 474), ("采矿", 330, 470), ("河岸", 470, 482), ("金融", 610, 486), ("reserves", 690, 520), ("利息", 590, 560), ("河流", 430, 600), ("溪流", 180, 586), ("meadow", 130, 560), ("小溪", 170, 640), ("flow", 450, 528), ("联邦", 730, 586), ("森林", 650, 630), ("field", 520, 650), ("野花", 330, 664))
    for (s, x, y) in mds {
      txt(x, y, s, size: 9pt, weight: if s in ("河岸","溪流","reserves") { "bold" } else { "regular" })
      draw.circle((K.P)(x, y), radius: 2pt, fill: ink, stroke: none)
    }
    // (c) 矩阵热图
    txt(42, 782, [(c)], size: 11pt)
    rect(96, 804, 792, 822, fill: white, stroke: st(ink, 0.8pt))
    let cw = 69.4; let ch = 58
    for r in range(10) {
      for c in range(10) {
        let v = calc.rem(r * 17 + c * 29 + calc.rem(r * c, 7) * 11, 23) / 23.0
        let col = rgb("#2c4a9a").lighten(100% - v * 100%)
        rect(96 + c * cw, 842 + r * ch, 96 + (c + 1) * cw, 842 + (r + 1) * ch, fill: col, stroke: st(white, 0.5pt))
      }
      txt(90, 842 + r * ch + ch / 2, str(r + 1), size: 7pt, anchor: "east")
    }
    let topwords = ("溪流", "河流", "河岸", "金融", "保护区", "联邦", "水", "货币", "森林", "FLOW")
    for (c, w) in topwords.enumerate() { txt(96 + c * cw + cw / 2, 834, w, size: 5.5pt, angle: 90deg, anchor: "east") }
    // 图例
    txt(540, 1550, [Topic-词概率], size: 8pt)
  })
}
