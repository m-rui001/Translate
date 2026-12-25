// ============================================================
// 图 42-12：光谱渲染公式下方的变量说明（1449×228 像素）
// 顶部为被裁切的公式残片，下面三行解释 λ_i、A(λ) 与带宽 Δ。
// ============================================================
#set page(width: 1449pt, height: 228pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 23pt, style: "italic")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(1449, 228), fill: white, stroke: none)
  // 顶部被裁切的公式残迹（下沿）
  draw.content(P(300, 2), anchor: "center", text(size: 30pt, style: "normal")[$
    integral_(λ_n^+) (λ_n^-) A(λ) thin thin "d"λ ≈ A(λ_i) Δ
  $])
  draw.content(P(2, 72), anchor: "west",
    [where λ#sub[i] is the wavelength at the boundary λ#sub[i] = λ#sub[n]#super[−] or λ#sub[i] = λ#sub[n]#super[+], A(λ) is the value of the asset at λ, and Δ is])
  draw.content(P(2, 126), anchor: "west",
    [the spectral bandwidth of the bin (i.e., Δ = λ#sub[n]#super[+] − λ#sub[n]#super[−]).])
})
