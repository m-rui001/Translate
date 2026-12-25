// =====================================================================
// 图 42.4  Grace Hopper GPU 的页表（内存一致性示意）
// 原图：pipeline_typst/parallelprogramming/figures/grace-hopper-paging.png
// 内容：CPU 物理内存（LPDDR5X，页 A）与 GPU 物理内存（HBM3，页 B），
//       Grace CPU / Hopper GPU 通过 NVLink-C2C 相连，共享一张由 ATS 启用的
//       系统页表（PTE A / PTE B），把 CPU malloc() 的地址转换为 CPU 或 GPU 地址。
// =====================================================================
#import "../figkit.typ": *

#let W = 16
#let u = W / 1000
#let H = 600 * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt, lang: "zh", region: "cn")

#let c-cpu = rgb("#8dc63f")
#let c-cpu-cell = rgb("#6aa84f")
#let c-gpu = rgb("#93c47d")
#let c-gpu-cell = rgb("#6aa84f")
#let c-blue = rgb("#3d85c6")
#let c-blue-l = rgb("#cfe2f3")
#let c-orange = rgb("#e69138")
#let c-orange-l = rgb("#fce5cd")
#let c-link = rgb("#9fc5e8")
#let c-green = rgb("#2e8b57")
#let c-green-l = rgb("#d9ead3")
#let c-page = rgb("#2e8b57")

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 标题 ----------
  tx(P(500, 42), "Grace-Hopper GPU/CPU 内存一致性", size: 13.5pt, weight: "bold")

  // ---------- 左侧：CPU 物理内存 ----------
  rc(P(150, 115), P(235, 455), fill: c-blue-l, stroke: 0.8pt + c-blue)
  rc(P(150, 115), P(235, 152), fill: c-blue, stroke: 0.8pt + c-blue)
  tx(P(192, 134), "LPDDR5X", size: 7pt, fill: white)
  rc(P(150, 180), P(235, 238), fill: rgb("#1f6fb2"), stroke: 0.8pt + c-blue)
  tx(P(192, 209), "页 A", size: 8.5pt, fill: white, weight: "bold")
  // 斜纹示意（周期性细线，表示物理内存）
  for k in range(0, 17) {
    let yy = 245 + k * 12
    draw.line(P(152, yy), P(233, yy + 10), stroke: (paint: rgb("#a9c7e6"), thickness: 0.35pt))
  }
  draw.content(P(88, 285), text(size: 10pt, weight: "bold", rotate(-90deg, reflow: true)[CPU 物理内存]))

  // ---------- 右侧：GPU 物理内存 ----------
  rc(P(800, 115), P(885, 455), fill: c-orange-l, stroke: 0.8pt + c-orange)
  rc(P(800, 115), P(885, 152), fill: c-orange, stroke: 0.8pt + c-orange)
  tx(P(842, 134), "HBM3", size: 7pt, fill: white)
  rc(P(800, 245), P(885, 303), fill: rgb("#d97706"), stroke: 0.8pt + c-orange)
  tx(P(842, 274), "页 B", size: 8.5pt, fill: white, weight: "bold")
  for k in range(0, 12) {
    let yy = 310 + k * 12
    draw.line(P(802, yy), P(883, yy + 10), stroke: (paint: rgb("#f2c38a"), thickness: 0.35pt))
  }
  draw.content(P(945, 285), text(size: 10pt, weight: "bold", rotate(-90deg, reflow: true)[GPU 物理内存]))

  // ---------- 中部：GRACE CPU / NVLink-C2C / HOPPER GPU ----------
  let gridblock(x0, y0, x1, y1, n, fill1, fill2, label) = {
    rc(P(x0, y0), P(x1, y1), fill: fill1, stroke: 0.9pt + rgb("#4d7a2b"))
    let pad = 10
    let gx = (x1 - x0 - 2 * pad) / n
    let gy = (y1 - y0 - 2 * pad) / n
    for i in range(n) {
      for j in range(n) {
        rc(P(x0 + pad + i * gx + 2, y0 + pad + j * gy + 2), P(x0 + pad + (i + 1) * gx - 2, y0 + pad + (j + 1) * gy - 2), fill: fill2, stroke: none, radius: 1.5pt)
      }
    }
    // 中央标签底块
    rc(P((x0 + x1) / 2 - 48, (y0 + y1) / 2 - 19), P((x0 + x1) / 2 + 48, (y0 + y1) / 2 + 19), fill: fill1, stroke: none)
    tx(P((x0 + x1) / 2, (y0 + y1) / 2), label, size: 10.5pt, fill: white, weight: "bold")
  }
  gridblock(300, 105, 495, 240, 4, c-cpu, c-cpu-cell, "GRACE CPU")
  gridblock(545, 105, 720, 240, 4, c-gpu, c-gpu-cell, "HOPPER GPU")
  // NVLink-C2C 桥
  rc(P(500, 135), P(540, 210), fill: c-link, stroke: 0.7pt + rgb("#4a7a9a"))
  draw.content(P(520, 172), text(size: 6.8pt, weight: "bold", rotate(-90deg, reflow: true)[NVLink-C2C]))

  // ---------- 底部：系统页表 ----------
  rc(P(330, 400), P(710, 442), fill: c-green-l, stroke: 0.9pt + rgb("#5a8f5a"))
  // 斜纹表示页表项区域
  for k in range(0, 29) {
    let xx = 385 + k * 10
    draw.line(P(xx, 402), P(xx + 8, 440), stroke: (paint: rgb("#b7d7b7"), thickness: 0.35pt))
  }
  rc(P(345, 398), P(375, 444), fill: rgb("#6aa84f"), stroke: 0.7pt + rgb("#3d7a3d"))
  draw.content(P(360, 421), text(size: 6.5pt, fill: white, weight: "bold", rotate(-90deg, reflow: true)[PTE A]))
  rc(P(665, 398), P(695, 444), fill: rgb("#6aa84f"), stroke: 0.7pt + rgb("#3d7a3d"))
  draw.content(P(680, 421), text(size: 6.5pt, fill: white, weight: "bold", rotate(-90deg, reflow: true)[PTE B]))
  tx(P(520, 462), "系统页表", size: 9pt, weight: "bold")
  tx(P(520, 482), "将 CPU malloc() 转换为 CPU 或 GPU 地址", size: 8.2pt)
  tx(P(520, 515), "单一页表，由地址转换服务（ATS）启用", size: 8.8pt)

  // ---------- 访问箭头 ----------
  let ac = (paint: c-green, thickness: 1.25pt)
  // CPU 本地访问：CPU -> 页 A，CPU -> PTE A
  draw.line(P(315, 165), P(238, 200), stroke: ac, mark: (end: "stealth", fill: c-green, scale: 0.6))
  draw.line(P(380, 240), P(360, 398), stroke: ac, mark: (end: "stealth", fill: c-green, scale: 0.6))
  // GPU 本地访问：GPU -> 页 B，GPU -> PTE B
  draw.line(P(705, 170), P(798, 270), stroke: ac, mark: (end: "stealth", fill: c-green, scale: 0.6))
  draw.line(P(650, 240), P(680, 398), stroke: ac, mark: (end: "stealth", fill: c-green, scale: 0.6))
  // 远程访问：CPU -> PTE B，GPU -> PTE A
  draw.line(P(455, 240), P(668, 398), stroke: ac, mark: (end: "stealth", fill: c-green, scale: 0.6))
  draw.line(P(590, 240), P(372, 398), stroke: ac, mark: (end: "stealth", fill: c-green, scale: 0.6))

  // 标签底框（避免压线）
  rc(P(242, 258), P(318, 276), fill: white, stroke: none)
  tx(P(280, 267), "CPU 驻留访问", size: 7.8pt, fill: c-green, weight: "bold")
  rc(P(720, 276), P(796, 294), fill: white, stroke: none)
  tx(P(758, 285), "GPU 驻留访问", size: 7.8pt, fill: c-green, weight: "bold")
  rc(P(490, 330), P(570, 348), fill: white, stroke: none)
  tx(P(530, 339), "远程访问", size: 7.8pt, fill: c-green, weight: "bold")

  // ---------- TACC 徽标与页码 ----------
  tx(P(45, 565), "TACC", size: 20pt, fill: rgb("#1b2a7a"), weight: "bold", anchor: "west")
  tx(P(975, 578), "71", size: 6.5pt, fill: luma(120), anchor: "east")
})
