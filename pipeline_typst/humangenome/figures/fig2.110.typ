// 图 2.110 —— 两个基因树示例（A、B）：人科与旧世界猴的系统发育关系，标尺 0.01 替换/位点
// 原图 1695×844
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 1695
#let H = 844
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#222222")
  let gy = rgb("#999999")
  let dots = rgb("#1f4a55")
  // 绘制一棵矩形系统发育树；node = 字符串（叶）或 (深度, 子1, 子2)
  let drawtree(node, base, pw, y0, dy) = {
    let px(d) = base + d * pw
    // 先递归计算所有线段与叶标签，再统一绘制（避免在递归中直接调用绘图）
    let rec(nd, ya) = {
      if type(nd) != array {
        let yy = ya + dy / 2
        return (yy, 1, px(1.0), (("label", px(1.05), yy, nd),))
      }
      let d = nd.at(0)
      let (y1, n1, x1, l1) = rec(nd.at(1), ya)
      let (y2, n2, x2, l2) = rec(nd.at(2), ya + n1 * dy)
      let x = px(d)
      let segs = (("v", x, y1, y2), ("h", x, x1, y1), ("h", x, x2, y2))
      return ((y1 + y2) / 2, n1 + n2, x, l1 + l2 + segs)
    }
    let (_, _, _, segs) = rec(node, y0)
    for seg in segs {
      if seg.at(0) == "label" {
        txt(seg.at(1), seg.at(2), seg.at(3), size: 6pt, anchor: "west")
      } else if seg.at(0) == "v" {
        ln((seg.at(1), seg.at(2)), (seg.at(1), seg.at(3)), stroke: st(o, 0.9pt))
      } else {
        ln((seg.at(1), seg.at(2)), (seg.at(3), seg.at(2)), stroke: st(o, 0.9pt))
      }
    }
  }
  // ---------- 树 A ----------
  let A = (0.02,
      (0.10,
        (0.34,
          (0.62, "Pan paniscus", "Pan troglodytes"),
          "Gorilla gorilla"),
        "Pongo pygmaeus"),
      (0.46,
        (0.58, "Hylobates lar", "Symphalangus syndactylus"),
        (0.12,
          (0.44,
            (0.66,
              (0.80, "Macaca mulatta", "Macaca fascicularis"),
              (0.78, "Papio hamadryas", "Theropithecus gelada")),
            (0.72, "Cercopithecus aethiops", "Erythrocebus patas")),
          (0.40,
            (0.66,
              (0.80, "Colobus guereza", "Colobus polykomos"),
              (0.78, "Presbytis entellus", "Trachypithecus cristatus")),
            (0.76, "Pygathrix nemaeus", "Nasalis larvatus")))))
  txt(60, 22, "A", size: 12.7pt, weight: "bold", anchor: "west")
  drawtree(A, 90, 540, 40, 37)
  // 标尺 0.01
  ln((90, 740), (170, 740), stroke: st(o, 1.2pt))
  ln((90, 735), (90, 745), stroke: st(o, 1.2pt)); ln((170, 735), (170, 745), stroke: st(o, 1.2pt))
  txt(180, 740, "0.01", size: 6.3pt, anchor: "west")
  // ---------- 树 B ----------
  let B = (0.02,
      (0.10,
        (0.32,
          (0.50, "Homo sapiens", "Pan troglodytes"),
          (0.44, "Gorilla gorilla", "Pongo pygmaeus")),
        "Hylobates lar"),
      (0.36,
        (0.58,
          (0.80, "Macaca sylvanus", "Macaca nemestrina"),
          (0.76,
            (0.88, "Macaca fascicularis", "Macaca mulatta"),
            (0.86, "Papio hamadryas", "Papio cynocephalus"))),
        (0.54,
          (0.74,
            (0.88, "Theropithecus gelada", "Mandrillus sphinx"),
            (0.86, "Cercocebus torquatus", "Cercopithecus aethiops")),
          (0.52,
            (0.70,
              (0.86, "Erythrocebus patas", "Colobus guereza"),
              (0.84, "Colobus polykomos", "Presbytis entellus")),
            (0.82, "Trachypithecus cristatus", "Nasalis larvatus")))))
  txt(900, 22, "B", size: 12.7pt, weight: "bold", anchor: "west")
  drawtree(B, 920, 560, 40, 37)
})
