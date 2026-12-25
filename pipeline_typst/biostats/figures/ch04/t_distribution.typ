// 图 4.x —— 四格 xkcd 漫画：学生 t 分布的诞生（原图 740×263）
// 四格依次为：思考 HMM、否定 ... NOPE、摊手、画图并标注 "INCREASES VARIABILITY"。
#import "/figures/_vec_common.typ": *
#let W = 740
#let H = 263
#let u = 11 / W

// 人物（头 + 身体），画在桌子之前；hx,hy 为头心
#let person(P, hx, hy, r, lean: 0) = {
  // 身体轮廓（白色填充，靠桌沿截断）
  let body = ((hx - r * 0.9, hy + r * 1.1), (hx - r * 1.45, hy + r * 2.4), (hx - r * 2.0 + lean, hy + r * 4.6), (hx + r * 2.2 + lean, hy + r * 4.6), (hx + r * 1.4, hy + r * 2.2), (hx + r * 0.9, hy + r * 1.1))
  ln(P, body, closed: true, fill: white, paint: black, sw: 1.4pt)
  // 头
  let hp = ()
  for k in range(24) {
    let a = k * 2 * calc.pi / 24
    hp.push((hx + r * calc.cos(a), hy + r * 0.85 * calc.sin(a)))
  }
  ln(P, hp, closed: true, fill: white, paint: black, sw: 1.5pt)
  // 手臂（趴在桌上）
  seg(P, hx - r * 1.1, hy + r * 2.0, hx - r * 2.1, hy + r * 3.4, paint: black, sw: 1.3pt)
  seg(P, hx + r * 1.0, hy + r * 2.0, hx + r * 2.4, hy + r * 3.4, paint: black, sw: 1.3pt)
}
// 桌子与桌上的纸
#let desk(P, x0, y0, w, label_size: 4.6pt) = {
  seg(P, x0, y0, x0 + w, y0, paint: black, sw: 1.8pt)
  seg(P, x0 + 8, y0, x0 + 8, y0 + 58, paint: black, sw: 1.6pt)
  seg(P, x0 + w - 8, y0, x0 + w - 8, y0 + 58, paint: black, sw: 1.6pt)
  // 纸
  box(P, x0 + w * 0.26, y0 - 20, x0 + w * 0.72, y0, fill: white, paint: black, sw: 1.1pt)
  t(P, x0 + w * 0.49, y0 - 14, "STUDENT'S", size: label_size, anchor: "center")
  t(P, x0 + w * 0.49, y0 - 7, "T DISTRIBUTION", size: label_size, anchor: "center")
}

#fig(W, H, u, P => {
  let fx = (12, 194, 376, 558)
  for x0 in fx {
    box(P, x0, 16, x0 + 170, 232, fill: white, paint: black, sw: 1.8pt)
  }
  // ---------- 第 1 格：思考 HMM ----------
  person(P, fx.at(0) + 92, 92, 20, lean: 4)
  desk(P, fx.at(0) + 8, 154, 154)
  t(P, fx.at(0) + 32, 48, "HMM", size: 8pt, anchor: "start")
  // 思考的弯曲小线
  seg(P, fx.at(0) + 50, 58, fx.at(0) + 58, 68, paint: black, sw: 1.1pt)
  seg(P, fx.at(0) + 58, 68, fx.at(0) + 66, 62, paint: black, sw: 1.1pt)
  // ---------- 第 2 格：... NOPE ----------
  person(P, fx.at(1) + 82, 88, 20, lean: -5)
  desk(P, fx.at(1) + 8, 154, 154)
  t(P, fx.at(1) + 78, 38, "... NOPE.", size: 8pt, anchor: "start")
  // ---------- 第 3 格：摊开手 ----------
  person(P, fx.at(2) + 82, 92, 20, lean: 0)
  desk(P, fx.at(2) + 8, 154, 154)
  // 举起的小纸片（竖排文字）
  box(P, fx.at(2) + 42, 62, fx.at(2) + 58, 110, fill: white, paint: black, sw: 1.1pt)
  t(P, fx.at(2) + 50, 86, "T DIST.", size: 4.4pt, anchor: "center", rot: 90deg)
  seg(P, fx.at(2) + 58, 92, fx.at(2) + 72, 104, paint: black, sw: 1.3pt)
  seg(P, fx.at(2) + 64, 112, fx.at(2) + 40, 128, paint: black, sw: 1.3pt)
  // ---------- 第 4 格：画图 ----------
  person(P, fx.at(3) + 74, 96, 20, lean: 0)
  desk(P, fx.at(3) + 8, 154, 154)
  // 墙上的尖峰曲线（教师 t 分布）
  let spike = ((fx.at(3) + 62, 136), (fx.at(3) + 72, 62), (fx.at(3) + 80, 92), (fx.at(3) + 88, 44), (fx.at(3) + 96, 86), (fx.at(3) + 104, 54), (fx.at(3) + 112, 92), (fx.at(3) + 120, 72), (fx.at(3) + 130, 100), (fx.at(3) + 146, 90), (fx.at(3) + 160, 108))
  ln(P, spike, paint: black, sw: 1.4pt)
  t(P, fx.at(3) + 106, 118, "TEACHER'S", size: 6.4pt, anchor: "center", rot: -16deg)
  t(P, fx.at(3) + 104, 130, "T DISTRIBUTION", size: 5.8pt, anchor: "center", rot: -16deg)
  // 底部说明
  t(P, fx.at(3) + 84, 202, "INCREASES", size: 6.6pt, anchor: "center")
  t(P, fx.at(3) + 84, 214, "VARIABILITY", size: 6.6pt, anchor: "center")
}, size: 8pt, font: ("Comic Sans MS", "Noto Sans SC"))
