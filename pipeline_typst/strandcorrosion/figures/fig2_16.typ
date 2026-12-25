// 图 2.16 预测曲线与试验曲线对比：a R12；b R32；c R52；d S11；e S21；f S41（应力—应变曲线）
#set page(width: 15cm, height: 17.0cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 17.0)
  let mkcurve(meas, pred, eps_max) = {
    // 典型双折线：弹性段到屈服后强化
    let e_py = 0.0085
    let s_py = if meas == "R52" { 1690 } else { 1720 }
    let e_u = eps_max
    let s_u = if meas == "R52" { 1720 } else if meas == "R12" { 1850 } else if meas == "R32" { 1830 } else if meas == "S11" { 1930 } else if meas == "S21" { 1810 } else { 1800 }
    let m = ((0, 0), (e_py, s_py), (e_u, s_u))
    let p = ((0, 0), (e_py * 0.96, s_py * 0.975), (e_u * 0.995, s_u * 0.965))
    m
  }
  let panel(x0, y0, letter, name, rho, eps_max, ymax) = {
    let w = 5.9
    let h = 4.15
    let m = mapper(x0, y0, w, h, (0, 0.03), (0, ymax))
    axes(x0, y0, w, h, xr: (0, 0.03), yr: (0, ymax), xt: (0, 0.005, 0.01, 0.015, 0.02, 0.025, 0.03),
         yt: if ymax == 2500 { (0, 250, 500, 750, 1000, 1250, 1500, 1750, 2000, 2250, 2500) } else { (0, 250, 500, 750, 1000, 1250, 1500, 1750, 2000, 2250) },
         xl: [应变], yl: [应力（MPa）], fs: 6.2pt, yl-pos: (x0 - 0.62, y0 + h / 2))
    // 曲线
    let e_py = 0.0088
    let s_py = if name == "R52" { 1680 } else { 1720 }
    let s_u = if name == "R52" { 1720 } else if name == "R12" { 1860 } else if name == "R32" { 1840 } else if name == "S11" { 1940 } else if name == "S21" { 1820 } else { 1800 }
    let measured = ((0, 0), (0.004, 860), (e_py, s_py + 30), (e_py + 0.002, s_u - 20), (eps_max, s_u))
    let pred = ((0, 0), (0.004, 840), (e_py * 0.94, s_py - 10), (e_py + 0.0016, s_u - 60), (eps_max * 0.97, s_u - 34))
    curry(m, measured, col: lblue, th: 0.85pt)
    curry(m, pred, col: red, th: 0.75pt, dash: "dashed")
    // 曲线组名称
    lbl(x0 + 3.65, y0 + 2.35, name, size: 11pt)
    lbl(x0 + 4.22, y0 + 2.35, [ρ=], size: 10pt, style: "italic")
    lbl(x0 + 4.62, y0 + 2.35, rho, size: 10pt)
    // 图例
    line((x0 + 2.8, y0 + 1.5), (x0 + 3.35, y0 + 1.5), stroke: 0.85pt + lblue)
    lbl(x0 + 3.45, y0 + 1.5, [试验值], anchor: "west", size: 7pt)
    line((x0 + 2.8, y0 + 1.24), (x0 + 3.35, y0 + 1.24), stroke: (paint: red, thickness: 0.75pt, dash: "dashed"))
    lbl(x0 + 3.45, y0 + 1.24, [预测值], anchor: "west", size: 7pt)
    lbl(x0 + w / 2, y0 - 0.62, [(#letter)], size: 10pt)
  }
  panel(0.95, 13.0, "a", "R12", "4.56%", 0.0160, 2500)
  panel(8.55, 13.0, "b", "R32", "10.40%", 0.0150, 2500)
  panel(0.95, 7.55, "c", "R52", "27.50%", 0.0096, 2250)
  panel(8.55, 7.55, "d", "S11", "6.10%", 0.0205, 2250)
  panel(0.95, 2.1, "e", "S21", "9.95%", 0.0138, 2250)
  panel(8.55, 2.1, "f", "S41", "17.51%", 0.0099, 2250)
})
