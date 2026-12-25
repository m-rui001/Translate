// 图 9.12 钢绞线—混凝土界面黏结应力—滑移关系（三折线/幂函数模型）
#set page(width: 12.0cm, height: 8.4cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.2pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(12.0, 8.4)
  let m = mapper(1.1, 0.95, 10.2, 5.5, (0, 10), (0, 1.5))
  // 仅画左轴与横轴（无刻度）
  line((1.1, 0.95), (1.1, 6.3), stroke: 0.8pt + ink)
  line((1.1, 0.95), (11.0, 0.95), stroke: 0.8pt + ink)
  lbl(0.7, 3.6, [$τ$], size: 8pt, style: "italic")
  lbl(11.35, 0.7, [滑移], size: 7.6pt)
  // 曲线：上升段幂函数 → 峰值 τ_max → 下降段 → 残余平台 τ_f=0.4τ_max
  let s2 = 5.0
  let s3 = 6.6
  let tmax = 1.22
  let tf = 0.4 * tmax
  // 上升段
  let up = ()
  for k in range(31) {
    let s = k * s2 / 30
    let t = tmax * calc.pow(s / s2, 0.45)
    up.push((s, t))
  }
  curry(m, up, col: blue, th: 1.2pt)
  // 平台（峰值处小段）
  curry(m, ((s2, tmax), (s3, tmax)), col: blue, th: 1.2pt)
  // 下降段
  curry(m, ((s3, tmax), (s3 + 1.2, tf)), col: blue, th: 1.2pt)
  // 残余段
  curry(m, ((s3 + 1.2, tf), (9.6, tf)), col: blue, th: 1.2pt)
  // 参考线
  line(m(s2, 0), m(s2, tmax), stroke: (paint: ink, thickness: 0.45pt, dash: "dashed"))
  line(m(s3, 0), m(s3, tf), stroke: (paint: ink, thickness: 0.45pt, dash: "dashed"))
  line((m(0, tf).at(0), m(0, tf).at(1)), m(s3 + 1.2, tf), stroke: (paint: red, thickness: 0.5pt, dash: "dashed"))
  line(m(0, 0.7 * tmax), m(s2, 0.7 * tmax), stroke: (paint: red, thickness: 0.5pt, dash: "dashed"))
  // 特征点与标注
  circle(m(s2, tmax), radius: 0.06, fill: ink)
  lbl(m(s2, tmax).at(0), m(s2, tmax).at(1) + 0.22, [$τ_max$], size: 7.4pt, style: "italic")
  lbl(m(s2, 0).at(0), m(s2, 0).at(1) - 0.28, [$s_2$], size: 7.4pt, style: "italic")
  lbl(m(s3, 0).at(0), m(s3, 0).at(1) - 0.28, [$s_3$], size: 7.4pt, style: "italic")
  lbl(m(0, 0.7 * tmax).at(0) - 0.2, m(0, 0.7 * tmax).at(1), [$τ_("ave") = 0.7 τ_max$], size: 7.0pt, fill: red)
  lbl(m(6.0, tf).at(0), m(6.0, tf).at(1) - 0.32, [$τ_f = τ_f = 0.4τ_max$], size: 7.0pt)
  // 公式
  content((m(2.3, 1.35).at(0), m(2.3, 1.35).at(1)), anchor: "center", text(size: 7.0pt, fill: blue, [$τ = τ_max (s \/ s_2)^α$]))
  content((m(7.4, 1.35).at(0), m(7.4, 1.35).at(1)), anchor: "center", text(size: 6.8pt, fill: blue, [$τ = τ_max - (τ_max - τ_f) (s - s_2) \/ (s_3 - s_2)$]))
})
