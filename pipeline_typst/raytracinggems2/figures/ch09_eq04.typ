// ============================================================
// 公式 (9.7)：复折射率下 b^2 的表达式
// 原图为 1458×298 像素的行间公式。
// ============================================================
#set page(width: 1458pt, height: 298pt, margin: 0pt)
#set text(font: ("Cambria Math", "Times New Roman"), size: 44pt)
#context {
  place(top + left, dx: 15pt, dy: 55pt,
    block(width: 1430pt,
      grid(
        columns: (1fr, 100pt),
        align: (center + horizon, right + horizon),
        $b^2 = 1 / (2 eta_d^2) { sqrt((eta_c^2 - κ^2 - eta_d^2 sin^2 θ_i)^2 + 4 eta_c^2 κ^2) - (eta_c^2 - κ^2 - eta_d^2 sin^2 θ_i) },$,
        text(size: 26pt)[(9.7)],
      )
    )
  )
}
