// =====================================================================
// 《代数几何初阶》插图重绘 —— 通用 3D 投影与绘制助手
//
// 原图均为 matplotlib / PyVista 风格的三维视图：橙色（或蓝色、紫色）
// 半透明/不透明曲面 + 灰色立方体边框 + 粗蓝/黑特征曲线。
// 这里实现简单的正交相机投影 + 画家算法（按深度从远到近绘制），
// 使每张三维图都能用 CeTZ 手工重建，而不引用任何位图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

// 3D 向量工具
#let vsub(a, b) = (a.at(0) - b.at(0), a.at(1) - b.at(1), a.at(2) - b.at(2))
#let vcross(a, b) = (
  a.at(1) * b.at(2) - a.at(2) * b.at(1),
  a.at(2) * b.at(0) - a.at(0) * b.at(2),
  a.at(0) * b.at(1) - a.at(1) * b.at(0),
)
#let vdot(a, b) = a.at(0) * b.at(0) + a.at(1) * b.at(1) + a.at(2) * b.at(2)
#let vlen(a) = calc.sqrt(vdot(a, a))
#let vunit(a) = {
  let l = vlen(a)
  if l == 0 { (0, 0, 0) } else { (a.at(0) / l, a.at(1) / l, a.at(2) / l) }
}

// 构造正交投影函数 proj(p) -> (画布坐标, 深度)
// az 为绕 z 轴的方位角，el 为仰角；s 为每数据单位的厘米数。
// 返回 (x, y, depth)，depth 越大越靠近观察者。
#let mk-proj(az: 30deg, el: 22deg, s: 1, cx: 0, cy: 0) = {
  let ca = calc.cos(az)
  let sa = calc.sin(az)
  let ce = calc.cos(el)
  let se = calc.sin(el)
  p => {
    let x = p.at(0)
    let y = p.at(1)
    let z = p.at(2)
    let sx = -x * sa + y * ca
    let sy = -(x * ca + y * sa) * se + z * ce
    let d = (x * ca + y * sa) * ce + z * se
    (cx + sx * s, cy + sy * s, d)
  }
}

// 光照方向（相机坐标系右上前方），用于曲面明暗
#let light-dir = vunit((0.5, -0.5, 0.75))

// 由参数曲面生成四边形网格列表（每项为 4 个三维点 + 平均深度 + 明暗系数）
#let surface-quads(fn, u0, u1, v0, v1, nu: 20, nv: 14, proj, shade: true, clip: none) = {
  let pts = ()
  for i in range(nu + 1) {
    let u = u0 + (u1 - u0) * i / nu
    let row = ()
    for j in range(nv + 1) {
      let v = v0 + (v1 - v0) * j / nv
      row.push(fn(u, v))
    }
    pts.push(row)
  }
  let quads = ()
  for i in range(nu) {
    for j in range(nv) {
      let p00 = pts.at(i).at(j)
      let p10 = pts.at(i + 1).at(j)
      let p11 = pts.at(i + 1).at(j + 1)
      let p01 = pts.at(i).at(j + 1)
      // 可选裁剪：任一顶点不满足条件则跳过该四边形
      if clip != none and (not clip(p00) or not clip(p10) or not clip(p11) or not clip(p01)) { continue }
      // 投影
      let a = proj(p00)
      let b = proj(p10)
      let c = proj(p11)
      let d = proj(p01)
      let depth = (a.at(2) + b.at(2) + c.at(2) + d.at(2)) / 4
      // 法向量与明暗
      let n = vunit(vcross(vsub(p10, p00), vsub(p01, p00)))
      let lam = calc.abs(vdot(n, light-dir))
      let lum = if shade { 0.55 + 0.45 * lam } else { 1.0 }
      quads.push((
        depth: depth,
        pts: ((a.at(0), a.at(1)), (b.at(0), b.at(1)), (c.at(0), c.at(1)), (d.at(0), d.at(1))),
        lum: lum,
      ))
    }
  }
  quads
}

// 将三维点列投影为画布折线
#let proj-line(pts, proj) = {
  pts.map(p => {
    let q = proj(p)
    (q.at(0), q.at(1))
  })
}

// 主绘制函数：统一按深度排序后绘制所有元素（曲面片、曲线段、立方体边、点、文字）。
// spec 字段：
//   surfaces: (dict, ...) 每个 dict:
//       fn: (u,v) => (x,y,z), u0,u1,v0,v1, nu, nv,
//       color: 基色, opacity: 透明度(0..1), stroke: 网格描边或 none,
//       bias: 深度偏移, shade: true/false
//   lines: (dict, ...) 每个 dict:
//       pts: ((x,y,z), ...), color, width, dash: none|"dashed"|"dotted",
//       closed: false, bias: 0.1, opacity: 1
//   points: (dict, ...) 每个 dict: p:(x,y,z), r: 半径(cm), color, bias
//   labels: (dict, ...) 每个 dict: p:(x,y,z), body: content, anchor, fill, size
//   box: (xmin,xmax,ymin,ymax,zmin,zmax) 或 none；box-color, box-width
#let draw-scene(proj, spec) = {
  let items = ()
  // 1) 曲面
  if "surfaces" in spec {
    for s in spec.surfaces {
      let quads = surface-quads(
        s.fn, s.u0, s.u1, s.v0, s.v1, proj,
        nu: s.nu, nv: s.nv,
        shade: if "shade" in s { s.shade } else { true },
        clip: if "clip" in s { s.clip } else { none },
      )
      for q in quads {
        items.push((
          depth: q.depth + (if "bias" in s { s.bias } else { 0 }),
          kind: "poly",
          pts: q.pts,
          color: s.color,
          lum: q.lum,
          opacity: if "opacity" in s { s.opacity } else { 1.0 },
          stroke: if "stroke" in s { s.stroke } else { none },
        ))
      }
    }
  }
  // 2) 立方体边框：拆成小段以便正确遮挡
  if "box" in spec and spec.box != none {
    let (x0, x1, y0, y1, z0, z1) = spec.box
    let corners = (
      (x0, y0, z0), (x1, y0, z0), (x1, y1, z0), (x0, y1, z0),
      (x0, y0, z1), (x1, y0, z1), (x1, y1, z1), (x0, y1, z1),
    )
    let edges = (
      (0, 1), (1, 2), (2, 3), (3, 0),
      (4, 5), (5, 6), (6, 7), (7, 4),
      (0, 4), (1, 5), (2, 6), (3, 7),
    )
    let bc = if "box-color" in spec { spec.box-color } else { rgb("#3a3a3a") }
    let bw = if "box-width" in spec { spec.box-width } else { 0.55pt }
    let nseg = 10
    for e in edges {
      let a = corners.at(e.at(0))
      let b = corners.at(e.at(1))
      for k in range(nseg) {
        let t0 = k / nseg
        let t1 = (k + 1) / nseg
        let p0 = (a.at(0) + (b.at(0) - a.at(0)) * t0, a.at(1) + (b.at(1) - a.at(1)) * t0, a.at(2) + (b.at(2) - a.at(2)) * t0)
        let p1 = (a.at(0) + (b.at(0) - a.at(0)) * t1, a.at(1) + (b.at(1) - a.at(1)) * t1, a.at(2) + (b.at(2) - a.at(2)) * t1)
        let q0 = proj(p0)
        let q1 = proj(p1)
        let dep = (q0.at(2) + q1.at(2)) / 2
        items.push((
          depth: dep,
          kind: "seg",
          p0: (q0.at(0), q0.at(1)),
          p1: (q1.at(0), q1.at(1)),
          color: bc,
          width: bw,
          dash: none,
          mark: none,
          opacity: 1,
        ))
      }
    }
  }
  // 3) 空间曲线：按折线段加入，带深度偏移保证可见
  if "lines" in spec {
    for ln in spec.lines {
      let pts = ln.pts
      let bias = if "bias" in ln { ln.bias } else { 0.06 }
      let n = pts.len()
      let count = if "closed" in ln and ln.closed { n } else { n - 1 }
      for i in range(count) {
        let p0 = pts.at(i)
        let p1 = pts.at(calc.rem(i + 1, n))
        let q0 = proj(p0)
        let q1 = proj(p1)
        let dep = (q0.at(2) + q1.at(2)) / 2 + bias
        items.push((
          depth: dep,
          kind: "seg",
          p0: (q0.at(0), q0.at(1)),
          p1: (q1.at(0), q1.at(1)),
          color: if "color" in ln { ln.color } else { rgb("#2f55c8") },
          width: if "width" in ln { ln.width } else { 1.3pt },
          dash: if "dash" in ln { ln.dash } else { none },
          mark: if "mark" in ln { ln.mark } else { none },
          opacity: if "opacity" in ln { ln.opacity } else { 1 },
        ))
      }
    }
  }
  // 4) 点
  if "points" in spec {
    for pt in spec.points {
      let q = proj(pt.p)
      items.push((
        depth: q.at(2) + (if "bias" in pt { pt.bias } else { 0.1 }),
        kind: "dot",
        p: (q.at(0), q.at(1)),
        r: if "r" in pt { pt.r } else { 0.12 },
        color: if "color" in pt { pt.color } else { rgb("#2f55c8") },
        opacity: if "opacity" in pt { pt.opacity } else { 1 },
      ))
    }
  }
  // 5) 文字（总是最上层）
  if "labels" in spec {
    for lb in spec.labels {
      let q = proj(lb.p)
      items.push((
        depth: 9999,
        kind: "label",
        p: (q.at(0), q.at(1)),
        body: lb.body,
        size: if "size" in lb { lb.size } else { 9pt },
        fill: if "fill" in lb { lb.fill } else { rgb("#222222") },
      ))
    }
  }
  // 画家算法：远→近
  let sorted = items.sorted(key: it => it.depth)
  for it in sorted {
    if it.kind == "poly" {
      let c = if it.lum >= 0.75 { it.color.lighten(calc.min(26%, (it.lum - 0.75) * 150%)) } else { it.color.darken(calc.min(58%, (0.75 - it.lum) * 190%)) }
      draw.line(
        ..it.pts,
        closed: true,
        fill: c.transparentize(100% * (1 - it.opacity)),
        stroke: it.stroke,
      )
    } else if it.kind == "seg" {
      let st = (paint: it.color, thickness: it.width)
      if it.dash == "dashed" {
        st = (paint: it.color, thickness: it.width, dash: "dashed")
      }
      let mk = if "mark" in it and it.mark != none { (mark: it.mark) } else { (:) }
      draw.line(it.p0, it.p1, stroke: st, ..mk)
    } else if it.kind == "dot" {
      draw.circle(it.p, radius: it.r, fill: it.color, stroke: none)
    } else if it.kind == "label" {
      draw.content(it.p, text(size: it.size, fill: it.fill, it.body))
    }
  }
}

// 常用调色板（取自原图）
#let c-orange = rgb("#e8952d")
#let c-orange-hi = rgb("#f6b24a")
#let c-blue = rgb("#4f6fd0")
#let c-blue-deep = rgb("#2f55c8")
#let c-purple = rgb("#7b3fa8")
#let c-yellow = rgb("#ffe629")
