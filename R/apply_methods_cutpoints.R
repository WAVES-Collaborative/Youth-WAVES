#' @title Apply cutpoints.
#'
#' @description
#' Applies the Hildebrand cutpoints for children, following the GGIR article on cutpoints
#' titled \href(https://wadpac.github.io/GGIR/articles/CutPoints.html){Published cut-points and how to use them in GGIR}.
#'
#' @section How the cutpoints were extracted/implemented:
#'
#' All cutpoints are for the non-dominant wrist. Brand specific cutpoints were used when possible, with the
#' GENEActiv cutpoint used if the supplied data comes from a non-specific brand (i.e. user supplies Axivity
#' data, the Hildebrand GENEActiv cutpoint will be used).
#'
#' Euclidean Norm Minus One (ENMO) methods:
#'
#' * hildebrand: Children (7-11 y) cutpoints for Youth WAVES. Sedentary threshold
#' cutpoint from Hildebrand et al., 2017, moderate intensity threshold cutpoint from
#' Hildebrand et al., 2014 (ActiGraph 35.6 / 201.4 mg; GENEActiv 56.3 / 191.6 mg).
#'
#' @section References:
#'
#' ENMO methods:
#'
#' * \href(https://doi.org/10.1249/mss.0000000000000289){Hildebrand et al., 2014 (mvpa cutpoint)}
#'
#' * \href(https://doi.org/10.1111/sms.12795){Hildebrand et al., 2017 (sedentary cutpoint)}
#'
#' @param fpa_basic
#' @param dir_write
#'
#' @returns
#' @export
#'
#' @examples
apply_methods_cutpoints <- function(fpa_basic,
                                    df_start_tz,
                                    dir_write) {

  if (is.null(fpa_basic)) return(NULL)

  load(fpa_basic)

  if (!exists("M", inherits = FALSE) ||
      is.null(M) ||
      is.null(M$metashort) ||
      nrow(M$metashort) == 0) {
    warning(
      sprintf(
        "Skipping cutpoint output for '%s' because GGIR metadata is missing metashort data.",
        basename(fpa_basic)
      ),
      call. = FALSE
    )
    return(NULL)
  }

  fnm_sans_ext <-
    fpa_basic |>
    basename() |>
    file_path_sans_ext()
  brand <- if (identical(I$monn, "actigraph")) "actigraph" else "other"

  # Check if file was already created from a previous run of the pipeline.
  fpa_write <- file.path(dir_write, paste0(fnm_sans_ext, ".parquet"))

  if (file.exists(fpa_write)) return(fpa_write)

  df_cutpoint <-
    M$metashort |>
    mutate(
      # GGIR goes to the next quarter of an hour for safety. Regardless, keep
      # in UTC time until merging. Keep in mind comments from get_df_start_tz
      # function.
      datetime =
        timestamp |>
        ymd_hms(tz = "UTC") |>
        force_tz(tzone = df_start_tz$tz[df_start_tz$fnm == fnm_sans_ext]) |>
        with_tz(tzone = "UTC"),
      # To millig
      ENMO = ENMO * 1000,
      # ENMO cutpoints
      # Youth WAVES: Hildebrand cutpoints for children (7-11 y), non-dominant wrist.
      # Sedentary: Hildebrand et al., 2017; moderate (vigorous): Hildebrand et al., 2014.
      # Adult values (WAVES) were 44.8 / 100.6 (ActiGraph) and 45.8 / 93.2 (GENEActiv).
      intensity_hildebrand = switch(
        brand,
        "actigraph" = {cut(
          ENMO,
          breaks = c(-Inf, 35.6, 201.4, # 707.0,
                     Inf),
          labels = c("sedentary", "light", # "moderate", "vigorous",
                     "mvpa")
        )},
        "other" = {cut(
          ENMO,
          breaks = c(-Inf, 56.3, 191.6, # 695.8,
                     Inf),
          labels = c("sedentary", "light", # "moderate", "vigorous",
                     "mvpa")
        )}
      )
    ) |>
    reframe(
      datetime = seq.POSIXt(
        from = datetime[1],
        to = last(datetime) + 4,
        by = "1 sec"
      ),
      across(
        .cols = starts_with("intensity"),
        .fns = ~rep(.x, each = 5)
      )
    )

  # Return ----
  arrow::write_parquet(df_cutpoint, sink = fpa_write)
  return(fpa_write)

}
