// ============================================================
// 公式 (9.1) 与 (9.2)：Fresnel 反射率（s 与 p 偏振）
// 原图为 1183×454 像素的两行行间公式。
// ============================================================
#set page(width: 1183pt, height: 454pt, margin: 0pt)
#set text(font: ("Cambria Math", "Times New Roman"), size: 44pt)
#context {
  place(top + left, dx: 15pt, dy: 55pt,
    block(width: 1150pt, {
      set par(leading: 1.0em, spacing: 1.2em)
      grid(
        columns: (1fr, 90pt),
        row-gutter: 42pt,
        align: (center + horizon, right + horizon),
        $R_s = (eta_1 cos θ_i - eta_2 sqrt(1 - (eta_1 / eta_2 sin θ_i)^2)) / (eta_1 cos θ_i + eta_2 sqrt(1 - (eta_1 / eta_2 sin θ_i)^2))$,
        text(size: 26pt)[(9.1)],
        $R_p = (eta_1 sqrt(1 - (eta_1 / eta_2 sin θ_i)^2) - eta_2 cos θ_i)^2 / (eta_1 sqrt(1 - (eta_1 / eta_2 sin θ_i)^2) + eta_2 cos θ_i)^2$,
        text(size: 26pt)[(9.2)],
      )
    })
  )
}
