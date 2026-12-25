// code/ch07_34.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 835×412 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 300.60pt, height: 148.32pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 8.85pt, fill: black)
#set par(leading: 0.61em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.66pt, raw(block: true, lang: "r", "compute_and_plot_variable_importance <- function(rf_model) {\n  importance(rf_model, type = 2) |>\n    as.data.frame() |>\n    (function(x) mutate(x, variable = rownames(x)))() -> var_imp_df\n\n  row.names(var_imp_df) <- 1:nrow(var_imp_df)\n  colnames(var_imp_df) <- c(\"importance\",\"variable\")\n\n  ggplot(var_imp_df,\n         aes(x = reorder(variable, importance), y = importance)) +\n    geom_col(width = 0.35) +\n    labs(x = \"\", y = \"\", title = \"Feature importance\") +\n    coord_flip() +\n    theme_minimal()\n}"))
