# Agent guidelines

## Plot quality (research/publication standard)

All plots produced by the toolbox (especially in `+GUI/ViewerTab.m`) must be
publication quality. Follow the conventions used by the correlation and
Bland-Altman plots:

- Create figures with `createPublicationFigure` (white background, forced light
  theme) and style every axes with `styleAxesForPublication` (Arial, 12 pt,
  1.2 line width, box on, black axis colours, light grid). Disable the grid
  only when a plot is clearer without it.
- Use bold axis labels with units (e.g. `T_1 (ms)`), black text, and 14 pt bold
  titles / panel labels such as `(A)`, `(B)`.
- Use a colour-blind-friendly, high-contrast palette; filled markers; line
  widths of 1-2.2 pt. Reference lines (identity, bias, centre slice) are dashed.
- Show variability (error bars as mean ± SD) and sample size (N) where it suits
  the plot (e.g. correlation); omit them when they clutter it (e.g. slice
  variation). Put summary statistics in a white-background annotation box.
- Pad axis limits (~5-15 %) so data and reference lines are not flush with the
  axes box. Never rely on `axis tight`.
- Legends: no box, black text, placed outside the data (`eastoutside`).
- Use `tiledlayout` with compact spacing for multi-panel figures.
- Provide a TIFF export at 300 dpi via `exportgraphics(fig, file, 'Resolution', 300)`
  with the figure hidden (`fig.Visible = 'off'`) and deleted afterwards.
- Do not depend on the OS/app dark mode; all colours must be explicit.
