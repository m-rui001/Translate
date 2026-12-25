// 图 2.18 —— 谱系的逐步构建：K 从 6 降到 1，每次随机合并两条谱系
// 原图 3622×1315，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 3622
#let H = 1315
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS", "Arial"), size: 8pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let rd = rgb("#e0403a")
  let o = rgb("#333333")
  txt(20, 65, "LINEAGES:", size: 13pt, anchor: "west")
  let ks = (6, 5, 4, 3, 2, 1)
  for (i, kk) in ks.enumerate() {
    let cx = 120 + i * 590
    txt(cx, 130, "K = " + str(kk), size: 13pt)
    // 底部叶节点
    let leafx = range(0, kk).map(j => cx - (kk - 1) * 22 + j * 44)
    for x in leafx {
      circle(x, 1140, 12, stroke: st(rd, 3pt))
    }
    // 各阶段树形（手工拓扑递增）
    let t = (cx + 0, 600) // unused
    if kk == 6 {
      for x in leafx { ln((x, 1128), (x, 1060), stroke: st(rd, 3pt)) }
    } else if kk == 5 {
      for x in leafx { ln((x, 1128), (x, 1000), stroke: st(rd, 3pt)) }
      ln((leafx.at(1), 1000), (leafx.at(2), 840), stroke: st(rd, 3pt))
      ln((leafx.at(2), 1000), (leafx.at(2), 840), stroke: st(rd, 3pt))
      ln((leafx.at(1), 840), (leafx.at(2), 840), stroke: st(rd, 3pt))
      ln(((leafx.at(1) + leafx.at(2)) / 2, 840), ((leafx.at(1) + leafx.at(2)) / 2, 780), stroke: st(rd, 3pt))
    } else if kk == 4 {
      for x in leafx { ln((x, 1128), (x, 970), stroke: st(rd, 3pt)) }
      ln((leafx.at(1), 970), (leafx.at(1), 830), stroke: st(rd, 3pt)); ln((leafx.at(2), 970), (leafx.at(2), 830), stroke: st(rd, 3pt)); ln((leafx.at(1), 830), (leafx.at(2), 830), stroke: st(rd, 3pt))
      ln((leafx.at(2), 830), (leafx.at(2), 720), stroke: st(rd, 3pt))
      ln((leafx.at(2), 720), (leafx.at(3), 720), stroke: st(rd, 3pt)); ln((leafx.at(3), 970), (leafx.at(3), 720), stroke: st(rd, 3pt))
    } else if kk == 3 {
      let ls = (cx - 50, cx, cx + 50)
      for x in ls { circle(x, 1140, 12, stroke: st(rd, 3pt)); ln((x, 1128), (x, 980), stroke: st(rd, 3pt)) }
      ln((ls.at(0), 980), (ls.at(0), 700), stroke: st(rd, 3pt))
      ln((ls.at(1), 980), (ls.at(1), 820), stroke: st(rd, 3pt)); ln((ls.at(2), 980), (ls.at(2), 820), stroke: st(rd, 3pt)); ln((ls.at(1), 820), (ls.at(2), 820), stroke: st(rd, 3pt))
      ln((ls.at(2), 820), (ls.at(2), 660), stroke: st(rd, 3pt))
    } else if kk == 2 {
      let ls = (cx - 60, cx, cx + 60, cx + 120)
      // 这里 K=2 阶段仍有 6 个叶的完整结构（按原图六叶）
      let lx = (cx - 150, cx - 90, cx - 30, cx + 30, cx + 90, cx + 150)
      for x in lx { circle(x, 1140, 12, stroke: st(rd, 3pt)); ln((x, 1128), (x, 920), stroke: st(rd, 3pt)) }
      ln((lx.at(0), 920), (lx.at(0), 520), stroke: st(rd, 3pt))
      ln((lx.at(1), 920), (lx.at(1), 700), stroke: st(rd, 3pt)); ln((lx.at(2), 920), (lx.at(2), 760), stroke: st(rd, 3pt)); ln((lx.at(1), 700), (lx.at(2), 700), stroke: st(rd, 3pt))
      ln((lx.at(2), 760), (lx.at(2), 660), stroke: st(rd, 3pt))
      ln((lx.at(3), 920), (lx.at(3), 880), stroke: st(rd, 3pt)); ln((lx.at(4), 920), (lx.at(4), 880), stroke: st(rd, 3pt)); ln((lx.at(3), 880), (lx.at(4), 880), stroke: st(rd, 3pt))
      ln((lx.at(3), 520), (lx.at(0), 520), stroke: st(rd, 3pt)); ln((lx.at(3), 880), (lx.at(3), 520), stroke: st(rd, 3pt))
      ln((lx.at(4), 880), (lx.at(4), 700), stroke: st(rd, 3pt))
      ln((lx.at(5), 920), (lx.at(5), 760), stroke: st(rd, 3pt)); ln((lx.at(4), 760), (lx.at(5), 760), stroke: st(rd, 3pt))
    } else {
      let lx = (cx - 150, cx - 90, cx - 30, cx + 30, cx + 90, cx + 150)
      for x in lx { circle(x, 1140, 12, stroke: st(rd, 3pt)); ln((x, 1128), (x, 920), stroke: st(rd, 3pt)) }
      ln((lx.at(0), 920), (lx.at(0), 300), stroke: st(rd, 3pt)); ln((lx.at(1), 920), (lx.at(1), 380), stroke: st(rd, 3pt)); ln((lx.at(0), 380), (lx.at(1), 380), stroke: st(rd, 3pt))
      ln((lx.at(2), 920), (lx.at(2), 700), stroke: st(rd, 3pt)); ln((lx.at(3), 920), (lx.at(3), 760), stroke: st(rd, 3pt))
      ln((lx.at(2), 760), (lx.at(3), 760), stroke: st(rd, 3pt)); ln(((lx.at(2) + lx.at(3)) / 2, 760), ((lx.at(2) + lx.at(3)) / 2, 600), stroke: st(rd, 3pt))
      ln((lx.at(4), 920), (lx.at(4), 880), stroke: st(rd, 3pt)); ln((lx.at(5), 920), (lx.at(5), 820), stroke: st(rd, 3pt)); ln((lx.at(4), 880), (lx.at(5), 880), stroke: st(rd, 3pt))
      ln((lx.at(5), 820), (lx.at(5), 760), stroke: st(rd, 3pt))
      ln(((lx.at(2) + lx.at(3)) / 2, 600), (lx.at(1), 380), stroke: st(rd, 3pt))
      ln((lx.at(5), 760), (lx.at(4), 760), stroke: st(rd, 3pt)); ln((lx.at(4), 760), (lx.at(4), 520), stroke: st(rd, 3pt))
      ln((lx.at(1), 380), (lx.at(5), 460), stroke: st(rd, 3pt))
      ln((lx.at(4), 520), (lx.at(5), 560), stroke: st(rd, 3pt)); ln((lx.at(5), 560), (lx.at(5), 220), stroke: st(rd, 3pt))
      ln((lx.at(5), 220), (lx.at(5), 200), stroke: st(rd, 3pt))
    }
    if i < 5 {
      arr((cx + 240, 620), (cx + 380, 620), col: o, t: 2.4pt, scale: 0.8)
    }
  }
})
