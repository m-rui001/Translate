// =====================================================================
// 图 5.4 —— 微元六面体上的应力张量分量（上层：z 向面；下层：x/y 向面）
// 原图：figures/fig5.4.png（1160×1048），顶部在原图中已被裁切。
// 两幅斜投影六面体：每个面中心画 3 个方向应力箭头，各面应力表达式标注在周围，
// 虚线为局部坐标轴与指引线。此处为精确线框重绘（示意性 3D 投影）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1160
#let H = 1048
#let k = kit(W, H, wcm: 14.0)
#let (P, txt, u) = (k.P, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.5pt, lang: "zh", region: "cn")

// 大箭头（尖三角）
#let bigarr(a, b, t: 1.2pt) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(ink, t),
    mark: (end: "triangle", scale: 0.8, fill: ink))
}
// 虚线
#let dline(a, b, t: 0.8pt) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(ink, t, dash: (2pt, 2.5pt)))
}
// 细实线
#let sline(a, b, t: 0.7pt) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(ink, t))
}
// 数学公式标签
#let mlabel(x, y, body, size: 8pt) = {
  let body2 = if type(body) == str { body } else { body }
  draw.content(P(x, y), anchor: "center", text(size: size, fill: ink, body2))
}

// 画一个斜投影六面体：A 前下左，dx=(+dx,0)，dy=(+rx,-ry)，dz=(0,-h)
#let box3(A: (0, 0), dx: 350, dy: (180, -225), dz: 280) = {
  let a = A
  let b = (A.at(0) + dx, A.at(1))
  let c = (b.at(0) + dy.at(0), b.at(1) + dy.at(1))
  let d = (a.at(0) + dy.at(0), a.at(1) + dy.at(1))
  let a2 = (a.at(0), a.at(1) - dz)
  let b2 = (b.at(0), b.at(1) - dz)
  let c2 = (c.at(0), c.at(1) - dz)
  let d2 = (d.at(0), d.at(1) - dz)
  // 棱（外轮廓与可见棱）
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), P(c.at(0), c.at(1)),
    P(d.at(0), d.at(1)), close: true, stroke: st(ink, 1.2pt))
  // 竖棱
  for (p, q) in ((a, a2), (b, b2), (c, c2), (d, d2)) {
    draw.line(P(p.at(0), p.at(1)), P(q.at(0), q.at(1)), stroke: st(ink, 1.2pt))
  }
  // 顶面
  draw.line(P(a2.at(0), a2.at(1)), P(b2.at(0), b2.at(1)), P(c2.at(0), c2.at(1)),
    P(d2.at(0), d2.at(1)), close: true, stroke: st(ink, 1.2pt))
  // 各面中心
  let mid(p, q, r, s) = ((p.at(0) + q.at(0) + r.at(0) + s.at(0)) / 4,
    (p.at(1) + q.at(1) + r.at(1) + s.at(1)) / 4);
  let res = (
    a: a, b: b, c: c, d: d, a2: a2, b2: b2, c2: c2, d2: d2,
    front: mid(a, b, b2, a2), right: mid(b, c, c2, b2),
    top: mid(a2, b2, c2, d2), back: mid(d, c, c2, d2),
    bottom: mid(a, b, c, d), left: mid(a, d, d2, a2),
  )
  return res
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 上层六面体（z 向面应力） =================
  let T = box3(A: (345, 323), dx: 360, dy: (175, -215), dz: 280)
  let (ta, tb, tc, td, ta2, tb2, tc2, td2, tf, tr, tt, tbk, tbt, tl) = (T.a, T.b, T.c, T.d, T.a2, T.b2, T.c2, T.d2, T.front, T.right, T.top, T.back, T.bottom, T.left)
  // 面中心与顶点的连线（细线，模拟原图对角线）
  for ff in (tf, tr) {
    for v in (ta, tb, tc, td, ta2, tb2, tc2, td2) {
      if calc.abs(v.at(0) - ff.at(0)) + calc.abs(v.at(1) - ff.at(1)) < 400 {
        sline(ff, v)
      }
    }
  }
  // 局部坐标轴（中心为原点，虚线）
  let oc = (640, 82)
  draw.circle(P(oc.at(0), oc.at(1)), radius: 7 * u, stroke: st(ink, 1.2pt))
  draw.circle(P(oc.at(0), oc.at(1)), radius: 2.5 * u, fill: ink)
  bigarr(oc, (oc.at(0) + 52, oc.at(1)), t: 1.2pt)
  bigarr(oc, (oc.at(0), oc.at(1) - 62), t: 1.2pt)
  bigarr(oc, (oc.at(0) + 38, oc.at(1) - 46), t: 1.2pt)
  dline(oc, (oc.at(0) + 52, oc.at(1)), t: 0.9pt)
  dline(oc, (oc.at(0), oc.at(1) - 62), t: 0.9pt)
  dline(oc, (oc.at(0) + 38, oc.at(1) - 46), t: 0.9pt)
  txt(oc.at(0) + 54, oc.at(1) + 10, [$x$], size: 10pt)
  txt(oc.at(0) + 2, oc.at(1) - 72, [$z$], size: 10pt)
  txt(oc.at(0) + 46, oc.at(1) - 50, [$y$], size: 10pt)
  dline(oc, (oc.at(0) + 190, oc.at(1) - 82), t: 0.8pt)   // 指向右后角的虚线

  // 面上应力箭头（左前侧面、右侧面）
  let fl = tl
  bigarr(fl, (fl.at(0) - 70, fl.at(1) - 8))
  bigarr(fl, (fl.at(0) - 42, fl.at(1) + 34))
  bigarr(fl, (fl.at(0), fl.at(1) + 62))
  let fr = (tf.at(0) + 100, tf.at(1) + 20)
  bigarr(fr, (fr.at(0) - 66, fr.at(1) - 12))
  bigarr(fr, (fr.at(0) - 38, fr.at(1) + 30))
  bigarr(fr, (fr.at(0), fr.at(1) + 52))

  // 上层：左/下/右标签
  mlabel(140, 90, [$tau_(x x) + frac(partial tau_(x x), partial x) (-frac(d x, 2))$])
  mlabel(140, 165, [$tau_(x y) + frac(partial tau_(x y), partial x) (-frac(d x, 2))$])
  mlabel(140, 232, [$tau_(x z) + frac(partial tau_(x z), partial x) (-frac(d x, 2))$])
  mlabel(400, 392, [$tau_(z x) + frac(partial tau_(z x), partial z) (-frac(d z, 2))$])
  mlabel(400, 455, [$tau_(z y) + frac(partial tau_(z y), partial z) (-frac(d z, 2))$])
  mlabel(400, 515, [$tau_(z z) + frac(partial tau_(z z), partial z) (-frac(d z, 2))$])
  mlabel(810, 370, [$tau_(z z) + frac(partial tau_(z z), partial z) frac(d z, 2)$])
  mlabel(810, 440, [$tau_(z y) + frac(partial tau_(z y), partial z) frac(d z, 2)$])
  mlabel(810, 500, [$tau_(z x) + frac(partial tau_(z x), partial z) frac(d z, 2)$])

  // 尺寸标注（上层）
  txt(300, 250, [dz], size: 15pt)
  txt(630, 355, [dx], size: 15pt)
  txt(830, 245, [迪], size: 15pt)
  // 尺寸线端部短斜线
  for (x, y) in ((318, 300), (305, 45), (322, 308), (308, 52), (760, 330), (900, 120), (915, 125), (775, 335)) {
    draw.line(P(x - 6, y + 8), P(x + 9, y - 8), stroke: st(ink, 1.6pt))
  }
  // 指引线
  dline((250, 92), (420, 118), t: 0.8pt)
  dline((250, 168), (395, 136), t: 0.8pt)
  dline((250, 235), (425, 195), t: 0.8pt)
  dline((470, 395), (525, 250), t: 0.8pt)
  dline((470, 458), (540, 270), t: 0.8pt)
  dline((470, 518), (555, 285), t: 0.8pt)
  dline((740, 380), (700, 300), t: 0.8pt)
  dline((740, 445), (715, 330), t: 0.8pt)
  dline((740, 505), (760, 300), t: 0.8pt)

  // 顶部被裁切的公式残片
  mlabel(1010, 6, [$tau_(y y) + frac(partial tau_(y y), partial y) frac(d y, 2)$])

  // ================= 下层六面体（x / y 向面应力） =================
  let B = box3(A: (385, 970), dx: 375, dy: (180, -225), dz: 280)
  let (bta, btb, btc, btd, bta2, btb2, btc2, btd2, btf, btr, btt, btbk, btbt, btl) = (B.a, B.b, B.c, B.d, B.a2, B.b2, B.c2, B.d2, B.front, B.right, B.top, B.back, B.bottom, B.left)
  for f in (btf, btr, btt) {
    for v in (bta, btb, btc, btd, bta2, btb2, btc2, btd2) {
      if calc.abs(v.at(0) - f.at(0)) + calc.abs(v.at(1) - f.at(1)) < 420 {
        sline(f, v)
      }
    }
  }
  // 局部坐标轴
  let oc2 = (662, 720)
  draw.circle(P(oc2.at(0), oc2.at(1)), radius: 7 * u, stroke: st(ink, 1.2pt))
  draw.circle(P(oc2.at(0), oc2.at(1)), radius: 2.5 * u, fill: ink)
  dline(oc2, (oc2.at(0) + 62, oc2.at(1)), t: 0.9pt)
  dline(oc2, (oc2.at(0), oc2.at(1) - 70), t: 0.9pt)
  dline(oc2, (oc2.at(0) + 44, oc2.at(1) - 52), t: 0.9pt)
  bigarr(oc2, (oc2.at(0) + 62, oc2.at(1)))
  bigarr(oc2, (oc2.at(0), oc2.at(1) - 70))
  bigarr(oc2, (oc2.at(0) + 44, oc2.at(1) - 52))
  txt(oc2.at(0) + 60, oc2.at(1) + 10, [$x$], size: 10pt)
  txt(oc2.at(0) + 1, oc2.at(1) - 80, [$z$], size: 10pt)
  txt(oc2.at(0) + 52, oc2.at(1) - 58, [$y$], size: 10pt)
  // 面上的点划线
  dline((385, 760), (565, 760), t: 0.8pt)
  dline((565, 760), (940, 760), t: 0.8pt)
  dline((385, 690), (385, 970), t: 0.7pt)

  // 面上应力箭头
  // 顶面中心
  let ft = btt
  bigarr(ft, (ft.at(0), ft.at(1) - 72))
  bigarr(ft, (ft.at(0) + 62, ft.at(1) - 2))
  bigarr(ft, (ft.at(0) + 44, ft.at(1) - 52))
  // 右面中心
  let fr2_ = (850, 805)
  bigarr(fr2_, (fr2_.at(0), fr2_.at(1) - 66))
  bigarr(fr2_, (fr2_.at(0) + 66, fr2_.at(1) - 4))
  bigarr(fr2_, (fr2_.at(0) + 48, fr2_.at(1) - 54))
  // 前下（左侧面中心）
  let fl2 = (575, 830)
  bigarr(fl2, (fl2.at(0) - 106, fl2.at(1) - 3))
  bigarr(fl2, (fl2.at(0) - 62, fl2.at(1) + 48))
  bigarr(fl2, (fl2.at(0), fl2.at(1) + 72))

  // 下层：右下 / 左下 标签
  mlabel(1060, 625, [$tau_(x z) + frac(partial tau_(x z), partial x) frac(d x, 2)$])
  mlabel(1060, 700, [$tau_(x y) + frac(partial tau_(x y), partial x) frac(d x, 2)$])
  mlabel(1060, 760, [$tau_(x x) + frac(partial tau_(x x), partial x) frac(d x, 2)$])
  mlabel(130, 845, [$tau_(y x) + frac(partial tau_(y x), partial y) (-frac(d y, 2))$])
  mlabel(130, 910, [$tau_(y y) + frac(partial tau_(y y), partial y) (-frac(d y, 2))$])
  mlabel(130, 975, [$tau_(y z) + frac(partial tau_(y z), partial y) (-frac(d y, 2))$])

  // 尺寸标注（下层）
  txt(340, 765, [dz], size: 15pt)
  txt(590, 1032, [dx], size: 15pt)
  txt(900, 885, [迪], size: 15pt)
  for (x, y) in ((360, 755), (365, 965), (372, 985), (768, 985), (935, 752), (950, 758)) {
    draw.line(P(x - 6, y + 8), P(x + 9, y - 8), stroke: st(ink, 1.6pt))
  }
  // 指引线
  dline((955, 628), (880, 640), t: 0.8pt)
  dline((955, 702), (870, 690), t: 0.8pt)
  dline((955, 762), (880, 760), t: 0.8pt)
  dline((245, 847), (470, 830), t: 0.8pt)
  dline((245, 912), (450, 855), t: 0.8pt)
  dline((245, 977), (470, 860), t: 0.8pt)
  dline((760, 560), (830, 520), t: 0.8pt)
  dline((830, 520), (850, 605), t: 0.8pt)
  dline((740, 540), (810, 440), t: 0.8pt)
})
