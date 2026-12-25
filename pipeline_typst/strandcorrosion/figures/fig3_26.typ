// 图 3.26 锈胀压力分布：a 七丝钢绞线横截面径向压力；b 单根钢丝表面压力
// 左列为环形极坐标色带图，右列为压力沿角度—纵向展开的三维曲面（定性重绘）
#set page(width: 15cm, height: 12.5cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.6pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 12.5)

  // 环形色带：以 60 个扇形小块近似极坐标云图
  // r0 内半径，r1 外半径；fn(angle, r) 给出 0~1 值
  let ring(cx, cy, r0, r1, fn, n: 72) = {
    for i in range(n) {
      let a0 = i / n * 360deg
      let a1 = (i + 1) / n * 360deg
      let v = fn(a0 + 180deg / n, (r0 + r1) / 2)
      let c = jet(v)
      let p0 = (cx + r0 * calc.cos(a0), cy + r0 * calc.sin(a0))
      let p1 = (cx + r1 * calc.cos(a0), cy + r1 * calc.sin(a0))
      let p2 = (cx + r1 * calc.cos(a1), cy + r1 * calc.sin(a1))
      let p3 = (cx + r0 * calc.cos(a1), cy + r0 * calc.sin(a1))
      poly((p0, p1, p2, p3), fill: c, col: c, th: 0.3pt, close: true)
    }
  }

  // 极坐标刻度：径向 0~10 mm、角度 0/60/.../300
  let polar-ticks(cx, cy, rmax, labels: ("0", "60", "120", "180", "240", "300")) = {
    // 左侧半径刻度（线性 0~10 mm，标在竖直轴上）
    line((cx - rmax - 0.55, cy - rmax), (cx - rmax - 0.55, cy + rmax), stroke: 0.5pt + ink)
    for k in range(5) {
      let mm = k * 2.5
      let yy = cy - rmax + k * 2 * rmax / 4
      line((cx - rmax - 0.55, yy), (cx - rmax - 0.45, yy), stroke: 0.45pt + ink)
      content((cx - rmax - 0.65, yy), anchor: "east", text(size: 5.2pt, str(if mm == 0 { 0 } else if mm > 5 { 10 - mm } else { mm })))
    }
    content((cx - rmax - 0.85, cy), anchor: "center", text(size: 6pt, trot([半径（mm）])))
    for (k, lab) in labels.enumerate() {
      let ang = (90 - k * 60) * calc.pi / 180
      let p = (cx + (rmax + 0.32) * calc.cos(ang), cy + (rmax + 0.32) * calc.sin(ang))
      content(p, anchor: "center", text(size: 5.8pt, lab))
    }
  }

  // 三维曲面（斜二测投影：角度 -180~180 横向，纵向 0~150 mm 沿斜向，压力为高度）
  let surface(ox, oy, w, d, h, fn) = {
    // 底面框线
    poly(((ox, oy), (ox + w, oy), (ox + w + d * 0.5, oy + d * 0.62), (ox + d * 0.5, oy + d * 0.62)), fill: luma(250), col: ink, th: 0.5pt, close: true)
    // 曲面网格：沿角度与纵向剖分，每个小四边形按高度（压力）着色并抬高
    let na = 36
    let nl = 12
    let H(a, l) = fn((a / na * 360 - 180) * calc.pi / 180, l / nl)
    for j in range(nl) {
      for i in range(na) {
        let a0 = i / na * 360 - 180
        let a1 = (i + 1) / na * 360 - 180
        let l0 = j / nl
        let l1 = (j + 1) / nl
        // 屏幕坐标：角度→横向，纵向→斜向右上，高度→竖直
        let P(a, l) = (ox + (a + 180) / 360 * w + l * d * 0.5, oy + l * d * 0.62 + H(a, l) * h + 0.15)
        // 由于 H 随 a,l 变化，投影点直接使用 H 值
        let Hp(a, l) = fn(a * calc.pi / 180, l)
        let p00 = (ox + (a0 + 180) / 360 * w + l0 * d * 0.5, oy + l0 * d * 0.62 + Hp(a0, l0) * h + 0.1)
        let p10 = (ox + (a1 + 180) / 360 * w + l0 * d * 0.5, oy + l0 * d * 0.62 + Hp(a1, l0) * h + 0.1)
        let p11 = (ox + (a1 + 180) / 360 * w + l1 * d * 0.5, oy + l1 * d * 0.62 + Hp(a1, l1) * h + 0.1)
        let p01 = (ox + (a0 + 180) / 360 * w + l1 * d * 0.5, oy + l1 * d * 0.62 + Hp(a0, l1) * h + 0.1)
        let v = (Hp(a0, l0) + Hp(a1, l0) + Hp(a1, l1) + Hp(a0, l1)) / 4
        poly((p00, p10, p11, p01), fill: jet(v), col: jet(v), th: 0.25pt, close: true)
      }
    }
    // 轴标签
    content((ox + w / 2 + d * 0.25, oy - 0.35), anchor: "north", text(size: 7pt, [角度（°）]))
    for (k, lab) in ("-180", "-120", "-60", "0", "60", "120", "180").enumerate() {
      content((ox + k / 6 * w, oy - 0.1), anchor: "north", text(size: 5.2pt, lab))
    }
    content((ox + w + d * 0.5 + 0.3, oy + d * 0.62 + h * 0.35), anchor: "center", text(size: 6.2pt, trot([纵向长度（mm）])))
    for (k, lab) in ("0", "30", "60", "90", "120", "150").enumerate() {
      content((ox + w + k / 5 * d * 0.5 + 0.05, oy + k / 5 * d * 0.62 + 0.05), anchor: "west", text(size: 5.2pt, lab))
    }
    // 外框竖线
    line((ox, oy), (ox, oy + h * 0.9), stroke: 0.45pt + ink)
    line((ox + w, oy), (ox + w, oy + h * 0.9), stroke: 0.45pt + ink)
  }

  // ================= (a) 七丝钢绞线 =================
  // 左：横截面径向压力色带（环 r=6.0~7.3 cm 比例：r=10mm → 1.55cm）
  let cx1 = 3.55
  let cy1 = 9.1
  let sc = 0.155
  ring(cx1, cy1, 6.5 * sc, 10.0 * sc, (ang, r) => {
    // 呈 3 个周期（对应 6 根外层钢丝挤压）的角向压力分布
    let a = ang + 20deg
    0.42 + 0.30 * calc.cos(3 * a) + 0.16 * calc.cos(6 * a + 30deg)
  })
  // 中心钢丝（白色圆 r=5mm）
  circle((cx1, cy1), radius: 2.5 * sc * 2, fill: white, stroke: 1.2pt + ink)
  // 6 根外层钢丝（直径 5mm，中心位于半径 5mm 处）
  for k in range(6) {
    let a = (90 - k * 60) * calc.pi / 180
    circle((cx1 + 5.0 * sc * calc.cos(a), cy1 + 5.0 * sc * calc.sin(a)), radius: 2.5 * sc, fill: white, stroke: 1.2pt + ink)
  }
  polar-ticks(cx1, cy1, 10 * sc)
  // 色条 a
  colorbar(5.55, 7.7, 0.28, 2.8, 2.440, 10.680, title: [压力（MPa）], n: 40, ticks: (0, 0.2, 0.4, 0.6, 0.8, 1.0), fs: 5.6pt)
  // 右：曲面 (a)
  surface(8.05, 8.0, 5.5, 2.2, 1.5, (a, l) => 0.5 + 0.28 * calc.cos(3 * a + 0.8) + 0.12 * calc.sin(2 * l * calc.pi + a) + 0.08 * calc.cos(6 * a))
  colorbar(14.1, 7.7, 0.28, 2.8, 1.740, 10.680, title: [压力（MPa）], n: 40, ticks: (0, 0.25, 0.5, 0.75, 1.0), fs: 5.4pt)
  lbl(4.8, 6.05, [(a)], size: 10pt)

  // ================= (b) 单根钢丝 =================
  let cx2 = 3.55
  let cy2 = 3.35
  // 环 r=8.0~10.0
  ring(cx2, cy2, 8.0 * sc, 10.0 * sc, (ang, r) => {
    0.5 + 0.34 * calc.cos(2 * (ang - 80deg)) + 0.1 * calc.cos(4 * ang)
  })
  // 中央孔（钢丝）
  circle((cx2, cy2), radius: 8.0 * sc, fill: white, stroke: 1.2pt + ink)
  polar-ticks(cx2, cy2, 10 * sc, labels: ("0", "90", "180", "270"))
  colorbar(5.55, 1.95, 0.28, 2.8, 5.100, 13.550, title: [压力（MPa）], n: 40, ticks: (0, 0.2, 0.4, 0.6, 0.8, 1.0), fs: 5.6pt)
  // 右：曲面 (b)（沿纵向周期起伏，角向近似两个宽峰）
  surface(8.05, 2.25, 5.5, 2.2, 1.5, (a, l) => 0.5 + 0.3 * calc.cos(2 * a) * (0.6 + 0.4 * calc.cos(2 * l * calc.pi)) + 0.12 * calc.cos(4 * a + 0.4))
  colorbar(14.1, 1.95, 0.28, 2.8, 3.500, 13.550, title: [压力（MPa）], n: 40, ticks: (0, 0.25, 0.5, 0.75, 1.0), fs: 5.4pt)
  lbl(4.8, 0.3, [(b)], size: 10pt)
})
