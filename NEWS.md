# Youth-WAVES 0.0.0.9000

- Removed algorithms that are not listed in the README: Bakrania, Ellis,
  Esliger, Fraysse, GGIR default cut-points, Mielke, Montoye, Staudenmayer and
  White. If you ran the pipeline before this change, delete the
  `OUTPUT-RAW_PARQUET` and `OUTPUT-CUTPOINT_PARQUET` folders (in
  `data/2_INTERIM` and `data/0_CONFIG`) and re-run it, otherwise the old
  columns are kept in the merged output.
- Updated the reference values used by the configuration report to the
  Hildebrand cut-points for children (they still used the adult cut-points).
- Youth-WAVES is forked from WAVES (adult pipeline) and adapted to youth.
- Added Hildebrand 2014/2017 cut-points for children (7-11 y).
- Added contributing guidelines (CONTRIBUTING.md), code of conduct (CODE_OF_CONDUCT.md), and changelog (NEWS.md).
