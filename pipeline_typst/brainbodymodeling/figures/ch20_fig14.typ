// =============================================================
// 图 ch20_fig14 —— GMRES 迭代 15 次的相对残差收敛曲线
// 原图：ch20_fig14.jpg（1184×934）
// 说明：曲线/散点按原图位置手工量取；对数轴以 log10 坐标映射。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 1184
#let H = 934
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
    let m = mapf(100, 45, 1145, 800, (0, 15), (-4.0, 0.0))
    axes(k, 100,45,1145,800, (0,15), (-4.0,0.0), xticks: (0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15), yticks: (-4.0, -3.0, -2.0, -1.0, 0.0), yticklabels: ("$10^{-4}$", "$10^{-3}$", "$10^{-2}$", "$10^{-1}$", "$10^{0}$"), xlabel: "迭代次数", ylabel: "相对残差", label-size: 16pt, tick-size: 13pt, ylab-pad: 85, xlab-pad: 50, title: "迭代求解的相对残差", title-size: 16pt)
    ln((100, (m.y)(-4.0)), (1145, (m.y)(-4.0)), stroke: st(rgb("#e0e0e0"), 0.4pt))
    ln((100, (m.y)(-3.0)), (1145, (m.y)(-3.0)), stroke: st(rgb("#e0e0e0"), 0.4pt))
    ln((100, (m.y)(-2.0)), (1145, (m.y)(-2.0)), stroke: st(rgb("#e0e0e0"), 0.4pt))
    ln((100, (m.y)(-1.0)), (1145, (m.y)(-1.0)), stroke: st(rgb("#e0e0e0"), 0.4pt))
    ln((100, (m.y)(0.0)), (1145, (m.y)(0.0)), stroke: st(rgb("#e0e0e0"), 0.4pt))
    ln(((m.x)(1), 45), ((m.x)(1), 800), stroke: st(rgb("#e0e0e0"), 0.4pt))
    ln(((m.x)(2), 45), ((m.x)(2), 800), stroke: st(rgb("#e0e0e0"), 0.4pt))
    ln(((m.x)(3), 45), ((m.x)(3), 800), stroke: st(rgb("#e0e0e0"), 0.4pt))
    ln(((m.x)(4), 45), ((m.x)(4), 800), stroke: st(rgb("#e0e0e0"), 0.4pt))
    ln(((m.x)(5), 45), ((m.x)(5), 800), stroke: st(rgb("#e0e0e0"), 0.4pt))
    ln(((m.x)(6), 45), ((m.x)(6), 800), stroke: st(rgb("#e0e0e0"), 0.4pt))
    ln(((m.x)(7), 45), ((m.x)(7), 800), stroke: st(rgb("#e0e0e0"), 0.4pt))
    ln(((m.x)(8), 45), ((m.x)(8), 800), stroke: st(rgb("#e0e0e0"), 0.4pt))
    ln(((m.x)(9), 45), ((m.x)(9), 800), stroke: st(rgb("#e0e0e0"), 0.4pt))
    ln(((m.x)(10), 45), ((m.x)(10), 800), stroke: st(rgb("#e0e0e0"), 0.4pt))
    ln(((m.x)(11), 45), ((m.x)(11), 800), stroke: st(rgb("#e0e0e0"), 0.4pt))
    ln(((m.x)(12), 45), ((m.x)(12), 800), stroke: st(rgb("#e0e0e0"), 0.4pt))
    ln(((m.x)(13), 45), ((m.x)(13), 800), stroke: st(rgb("#e0e0e0"), 0.4pt))
    ln(((m.x)(14), 45), ((m.x)(14), 800), stroke: st(rgb("#e0e0e0"), 0.4pt))
    dline(k, m, (1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15), (0.0, -0.6576, -1.0706, -1.4202, -1.757, -1.9876, -2.2218, -2.3979, -2.5528, -2.7212, -2.8941, -3.0458, -3.1249, -3.2076, -3.284), col: rgb("#2f7fb8"), t: 1.3pt)
    circle((m.x)(1), (m.y)(0.0), 4.5, fill: white, stroke: st(rgb("#2f7fb8"), 1.1pt))
    circle((m.x)(2), (m.y)(-0.6575773191777937), 4.5, fill: white, stroke: st(rgb("#2f7fb8"), 1.1pt))
    circle((m.x)(3), (m.y)(-1.0705810742857071), 4.5, fill: white, stroke: st(rgb("#2f7fb8"), 1.1pt))
    circle((m.x)(4), (m.y)(-1.4202164033831899), 4.5, fill: white, stroke: st(rgb("#2f7fb8"), 1.1pt))
    circle((m.x)(5), (m.y)(-1.7569619513137056), 4.5, fill: white, stroke: st(rgb("#2f7fb8"), 1.1pt))
    circle((m.x)(6), (m.y)(-1.987584625237567), 4.5, fill: white, stroke: st(rgb("#2f7fb8"), 1.1pt))
    circle((m.x)(7), (m.y)(-2.221848749616356), 4.5, fill: white, stroke: st(rgb("#2f7fb8"), 1.1pt))
    circle((m.x)(8), (m.y)(-2.3979400086720375), 4.5, fill: white, stroke: st(rgb("#2f7fb8"), 1.1pt))
    circle((m.x)(9), (m.y)(-2.5528419686577806), 4.5, fill: white, stroke: st(rgb("#2f7fb8"), 1.1pt))
    circle((m.x)(10), (m.y)(-2.721246399047171), 4.5, fill: white, stroke: st(rgb("#2f7fb8"), 1.1pt))
    circle((m.x)(11), (m.y)(-2.8941493256148565), 4.5, fill: white, stroke: st(rgb("#2f7fb8"), 1.1pt))
    circle((m.x)(12), (m.y)(-3.0457574905606752), 4.5, fill: white, stroke: st(rgb("#2f7fb8"), 1.1pt))
    circle((m.x)(13), (m.y)(-3.1249387366083), 4.5, fill: white, stroke: st(rgb("#2f7fb8"), 1.1pt))
    circle((m.x)(14), (m.y)(-3.207608310501746), 4.5, fill: white, stroke: st(rgb("#2f7fb8"), 1.1pt))
    circle((m.x)(15), (m.y)(-3.283996656365201), 4.5, fill: white, stroke: st(rgb("#2f7fb8"), 1.1pt))
    circle((m.x)(6), (m.y)(-1.987584625237567), 5.5, fill: ink)
    rect(510, 295, 680, 367, fill: white, stroke: st(rgb("#888888"), 0.7pt), radius: 6pt)
    txt(524, 317, "X 6", size: 14pt, anchor: "west")
    txt(524, 345, "Y 0.01029", size: 14pt, anchor: "west", fill: rgb("#1f77b4"))
    circle((m.x)(12), (m.y)(-2.8941493256148565), 5.5, fill: ink)
    rect(920, 470, 1090, 542, fill: white, stroke: st(rgb("#888888"), 0.7pt), radius: 6pt)
    txt(934, 492, "X 12", size: 14pt, anchor: "west")
    txt(934, 520, "Y 0.001276", size: 14pt, anchor: "west", fill: rgb("#1f77b4"))
    circle((m.x)(15), (m.y)(-3.283679403226036), 5.5, fill: ink)
    rect(900, 650, 1070, 722, fill: white, stroke: st(rgb("#888888"), 0.7pt), radius: 6pt)
    txt(914, 672, "X 15", size: 14pt, anchor: "west")
    txt(914, 700, "Y 0.00052038", size: 14pt, anchor: "west", fill: rgb("#1f77b4"))
})
