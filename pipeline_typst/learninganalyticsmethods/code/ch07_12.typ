// code/ch07_12.png：代码片段（手写矢量文本块，内容按原截屏逐行转录）
// 原图 906×441 px；页面按原图比例，字号与行距按原图测量换算。
#set page(width: 326.16pt, height: 158.76pt, margin: 0pt)
#set text(font: ("DejaVu Sans Mono",), size: 9.97pt, fill: black)
#set par(leading: 0.64em, spacing: 0pt)
#pad(left: 1.80pt, top: 0.60pt, raw(block: true, lang: "r", "# Compute event counts across action types and course weeks\nevents |>\n  count(course_week, action) |>\n  arrange(course_week, desc(n)) -> action_dist_across_weeks\n\n# Visualise the event distribution\naction_dist_across_weeks |>\n  mutate(Action = as.factor(action)) |>\n  ggplot(aes(x = course_week, y = n, fill = action)) +\n  geom_col(position = position_fill()) +\n  scale_fill_brewer(palette = 'Paired') +\n  scale_x_continuous(breaks = seq(1,7)) +\n  labs(x = \"\\nCourse week\", y = \"Proportion\\n\", fill =\"Action\") +\n  theme_minimal()"))
