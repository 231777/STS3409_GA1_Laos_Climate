# ==============================================================================
# STS3409 Group Assignment 1 — Laos Climate Statistics (MLE Portal)
# Adjusted Complete Shiny Application (Tabs 1–4)
# Packages required: shiny, bslib, plotly, dplyr
# ==============================================================================

library(shiny)
library(bslib)
library(plotly)
library(dplyr)

# ------------------------------------------------------------------------------
# 1. MASTER COLOR PALETTE & THEME
# ------------------------------------------------------------------------------
Laos_theme <- bs_theme(
  version      = 5,
  bg           = "#EEF2F6",
  fg           = "#1F2933",
  primary      = "#1B365D",
  secondary    = "#52606D",
  base_font    = font_google("IBM Plex Sans"),
  heading_font = font_google("IBM Plex Sans")
)

custom_css <- "
  body {
    background-color: #EEF2F6;
    color: #1F2933;
    font-variant-numeric: tabular-nums;
  }

  /* 1. Solid Laos Diplomatic Blue Header + 2px Gold Strip */
  .navbar {
    background-color: #1B365D !important;
    border-bottom: 2px solid #C48F17 !important;
    min-height: 72px;
    padding-top: 0 !important;
    padding-bottom: 0 !important;
  }
  .navbar-brand {
    color: #FFFFFF !important;
    padding: 8px 0;
    line-height: 1.2;
  }
  .brand-title {
    font-size: 20px;
    font-weight: 600;
    letter-spacing: -0.2px;
    display: block;
  }
  .brand-subtitle {
    font-size: 12px;
    font-weight: 400;
    color: rgba(255, 255, 255, 0.80);
    display: block;
  }

  /* Navigation Tabs with 3px Laos Gold Active Underline */
  .navbar-nav .nav-link {
    color: rgba(255, 255, 255, 0.75) !important;
    font-size: 14px;
    font-weight: 500;
    height: 70px;
    box-sizing: border-box;
    display: inline-flex;
    align-items: center;
    border-bottom: 3px solid transparent;
    margin-left: 20px;
    padding-left: 4px !important;
    padding-right: 4px !important;
  }
  .navbar-nav .nav-link:hover {
    color: #FFFFFF !important;
  }
  .navbar-nav .nav-link.active {
    color: #FFFFFF !important;
    border-bottom: 3px solid #C48F17 !important;
    background: transparent !important;
  }

  /* 2. Full-Width Horizontal White Filter Bar */
  .filter-bar {
    background-color: #FFFFFF;
    border-bottom: 1px solid #D8E0E8;
    padding: 12px 0;
    margin-bottom: 28px;
  }
  .filter-inner {
    max-width: 1240px;
    margin: 0 auto;
    padding: 0 24px;
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    justify-content: space-between;
    gap: 16px;
  }
  .filter-group {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    gap: 20px;
  }
  .filter-bar .shiny-input-container {
    margin-bottom: 0 !important;
    width: auto !important;
    display: inline-flex !important;
    align-items: center;
    gap: 8px;
  }
  .filter-bar .shiny-input-container > div {
    flex: 0 0 auto;
  }
  .filter-bar label.control-label {
    font-size: 12px;
    font-weight: 500;
    color: #52606D;
    margin-bottom: 0 !important;
    white-space: nowrap;
  }
  .filter-bar select.form-select {
    font-size: 14px;
    color: #1F2933;
    background-color: #FFFFFF;
    border: 1px solid #D8E0E8;
    border-radius: 4px;
    padding: 6px 36px 6px 12px !important;
    height: 36px;
    line-height: 1.4;
    white-space: nowrap;
    width: auto !important;
    min-width: 90px;
  }
  .filter-bar select.form-select:focus {
    border-color: #1B365D;
    box-shadow: none;
  }

  /* 3. Centered Max-Width Main Container */
  .portal-container {
    max-width: 1240px;
    margin: 0 auto;
    padding: 0 24px 40px 24px;
  }

  /* 4. Flat Pure-White Content Panels + Color-Coded Top Accent Bars */
  .Laos-panel {
    background-color: #FFFFFF;
    border: 1px solid #D8E0E8;
    border-top: 2px solid #1B365D;
    border-radius: 4px;
    padding: 24px 28px;
    margin-bottom: 24px;
  }
  .panel-top-terracotta { border-top-color: #B83A2D !important; }
  .panel-top-teal       { border-top-color: #1D6F5D !important; }
  .panel-top-gold       { border-top-color: #C48F17 !important; }

  .panel-header {
    display: flex;
    flex-wrap: wrap;
    align-items: baseline;
    justify-content: space-between;
    gap: 12px;
    margin-bottom: 18px;
  }
  .panel-title {
    font-size: 16px;
    font-weight: 600;
    color: #1F2933;
    margin: 0;
  }
  .panel-subtitle {
    font-size: 12px;
    color: #52606D;
  }

  /* 5. Typographic Stat Strip */
  .stat-strip {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
  }
  .stat-cell {
    padding: 4px 20px;
    border-right: 1px solid #D8E0E8;
  }
  .stat-cell:first-child { padding-left: 0; }
  .stat-cell:last-child  { border-right: none; padding-right: 0; }
  .stat-value {
    font-size: 30px;
    font-weight: 600;
    color: #1F2933;
    line-height: 1.2;
  }
  .stat-value-teal {
    color: #1D6F5D;
  }
  .stat-label {
    font-size: 12px;
    font-weight: 500;
    color: #52606D;
    margin-top: 4px;
  }

  /* 6. Academic Journal Table Styling (Horizontal Rules Only) */
  .Laos-panel table.table {
    width: 100%;
    border-collapse: collapse;
    margin-bottom: 0;
  }
  .Laos-panel table.table thead tr {
    background-color: #F7F8FA;
    border-top: 2px solid #1F2933;
    border-bottom: 1px solid #1F2933;
  }
  .Laos-panel table.table tbody {
    border-bottom: 2px solid #1F2933;
  }
  .Laos-panel table.table td, .Laos-panel table.table th {
    border-left: none;
    border-right: none;
    border-color: #D8E0E8;
    font-size: 13px;
  }

  /* 7. Left-Bordered Gold Notice Bar */
  .Laos-note {
    border-left: 3px solid #C48F17;
    background-color: #FBF9F2;
    border-top: 1px solid #D8E0E8;
    border-right: 1px solid #D8E0E8;
    border-bottom: 1px solid #D8E0E8;
    border-radius: 0 4px 4px 0;
    padding: 12px 16px;
    margin-bottom: 24px;
    font-size: 13px;
    color: #1F2933;
  }

  /* 8. Primary Flat Button */
  .btn-Laos {
    background-color: #1B365D;
    color: #FFFFFF;
    border: 1px solid #1B365D;
    border-radius: 4px;
    font-size: 14px;
    font-weight: 500;
    padding: 6px 16px;
    height: 36px;
  }
  .btn-Laos:hover {
    background-color: #2B6CB0;
    border-color: #2B6CB0;
    color: #FFFFFF;
  }

  /* 9. Quiet Footer */
  .portal-footer {
    border-top: 1px solid #D8E0E8;
    margin-top: 32px;
    padding-top: 16px;
    display: flex;
    justify-content: space-between;
    font-size: 12px;
    color: #52606D;
  }
"

# ------------------------------------------------------------------------------
# 2. SHARED HORIZONTAL FILTER BAR
# ------------------------------------------------------------------------------
shared_filter_bar <- div(
  class = "filter-bar",
  div(
    class = "filter-inner",
    div(
      class = "filter-group",
      selectInput(
        "indicator", "Indicator",
        choices = c(
          "Rainfall (mm/day)"    = "rain_mm",
          "Air Temperature (°C)" = "temp_C",
          "Wind Speed (m/s)"     = "wind_ms"
        ),
        selectize = FALSE,
        width     = "200px"
      ),
      selectInput(
        "regime", "Regime",
        choices = c(
          "All Daily"     = "all",
          "Wet Season"    = "wet",
          "Dry Season"    = "dry",
          "Annual Maxima" = "maxima"
        ),
        selectize = FALSE,
        width     = "155px"
      ),
      selectInput(
        "start_year", "From",
        choices   = c(1948, 1960, 1975, 1990),
        selected  = 1948,
        selectize = FALSE,
        width     = "95px"
      ),
      selectInput(
        "end_year", "To",
        choices   = c(1990, 2000, 2013),
        selected  = 2013,
        selectize = FALSE,
        width     = "95px"
      ),
      conditionalPanel(
        condition = "input.main_nav != 'Data Explorer'",
        selectInput(
          "distribution", "Distribution",
          choices = c(
            "Gamma"     = "gamma",
            "Normal"    = "normal",
            "Weibull"   = "weibull",
            "Lognormal" = "lognormal"
          ),
          selectize = FALSE,
          width     = "140px"
        )
      )
    ),
    div(
      conditionalPanel(
        condition = "input.main_nav != 'Data Explorer'",
        actionButton("run_mle", "Estimate Parameters", class = "btn-Laos")
      ),
      conditionalPanel(
        condition = "input.main_nav == 'Data Explorer'",
        span(class = "panel-subtitle", "NASA GLDAS 0.25° × 0.25° | 95% CI (α = 0.05)")
      )
    )
  )
)

# ------------------------------------------------------------------------------
# 3. USER INTERFACE
# ------------------------------------------------------------------------------
ui <- page_navbar(
  id = "main_nav",
  title = div(
    span(class = "brand-title", "Laos Climate Statistics"),
    span(class = "brand-subtitle", "NASA GLDAS Daily Indicators (1948–2013)")
  ),
  theme = Laos_theme,
  fillable = FALSE,
  header = tagList(
    tags$head(tags$style(HTML(custom_css))),
    shared_filter_bar
  ),
  
  # ============================================================================
  # TAB 1: DATA EXPLORER
  # ============================================================================
  nav_panel(
    title = "Data Explorer",
    div(
      class = "portal-container",
      div(
        class = "Laos-panel",
        div(
          class = "stat-strip",
          div(class = "stat-cell",
              div(class = "stat-value", textOutput("t1_stat_n", inline = TRUE)),
              div(class = "stat-label", "Observations")),
          div(class = "stat-cell",
              div(class = "stat-value", textOutput("t1_stat_mean", inline = TRUE)),
              div(class = "stat-label", "Mean")),
          div(class = "stat-cell",
              div(class = "stat-value", textOutput("t1_stat_skew", inline = TRUE)),
              div(class = "stat-label", "Skewness")),
          div(class = "stat-cell",
              div(class = "stat-value", textOutput("t1_stat_acf", inline = TRUE)),
              div(class = "stat-label", "Lag-1 Autocorr"))
        )
      ),
      div(
        class = "Laos-panel",
        div(
          class = "panel-header",
          h2(class = "panel-title", "Long-Term Climate Trend"),
          radioButtons(
            "t1_granularity", NULL,
            choices  = c("Monthly" = "monthly", "Annual" = "annual", "Daily" = "daily"),
            selected = "monthly",
            inline   = TRUE
          )
        ),
        plotlyOutput("t1_timeseries_plot", height = "340px")
      ),
      layout_columns(
        col_widths = c(6, 6),
        div(
          class = "Laos-panel panel-top-terracotta",
          div(
            class = "panel-header",
            h2(class = "panel-title", "Empirical Histogram"),
            span(class = "panel-subtitle", "Mean (dashed #B83A2D) & Median (solid #1B365D)")
          ),
          plotlyOutput("t1_histogram_plot", height = "300px")
        ),
        div(
          class = "Laos-panel panel-top-teal",
          div(
            class = "panel-header",
            h2(class = "panel-title", "Seasonal Regime Comparison"),
            span(class = "panel-subtitle", "Wet Season vs. Dry Season")
          ),
          plotlyOutput("t1_boxplot_plot", height = "300px")
        )
      ),
      div(class = "portal-footer",
          span("Source: NASA Earthdata / Giovanni GLDAS_CLSM025_D V2.0 (1948–2013)."),
          span("Laos Climate Statistics — MLE Portal"))
    )
  ),
  
  # ============================================================================
  # TAB 2: MLE ENGINE
  # ============================================================================
  nav_panel(
    title = "MLE Engine",
    div(
      class = "portal-container",
      div(class = "Laos-note", textOutput("t2_filter_note")),
      div(
        class = "Laos-panel",
        div(
          class = "stat-strip",
          div(class = "stat-cell",
              div(class = "stat-value stat-value-teal", textOutput("t2_convergence", inline = TRUE)),
              div(class = "stat-label", "Convergence")),
          div(class = "stat-cell",
              div(class = "stat-value", textOutput("t2_loglik", inline = TRUE)),
              div(class = "stat-label", "Log-Likelihood")),
          div(class = "stat-cell",
              div(class = "stat-value", textOutput("t2_aic", inline = TRUE)),
              div(class = "stat-label", "AIC"))
        )
      ),
      layout_columns(
        col_widths = c(6, 6),
        div(
          class = "Laos-panel",
          div(
            class = "panel-header",
            h2(class = "panel-title", "MLE Parameter Estimates & Score Roots"),
            span(class = "panel-subtitle", textOutput("t2_model_label", inline = TRUE))
          ),
          tableOutput("t2_mle_table")
        ),
        div(
          class = "Laos-panel panel-top-teal",
          div(
            class = "panel-header",
            h2(class = "panel-title", "AIC Model Comparison"),
            span(class = "panel-subtitle", "Lower AIC indicates superior fit")
          ),
          plotlyOutput("t2_aic_plot", height = "280px")
        )
      ),
      div(class = "portal-footer",
          span("Source: NASA Earthdata / Giovanni GLDAS_CLSM025_D V2.0 (1948–2013)."),
          span("Laos Climate Statistics — MLE Portal"))
    )
  ),
  
  # ============================================================================
  # TAB 3: LIKELIHOOD SURFACES (Split 2D & 3D Containers)
  # ============================================================================
  nav_panel(
    title = "Likelihood Surfaces",
    div(
      class = "portal-container",
      div(
        class = "Laos-panel",
        div(
          class = "panel-header",
          h2(class = "panel-title", "Log-Likelihood Surface"),
          radioButtons(
            "t3_surface_mode", NULL,
            choices  = c("2D Contour" = "contour", "3D Surface" = "surface3d"),
            selected = "contour",
            inline   = TRUE
          )
        ),
        layout_columns(
          col_widths = c(9, 3),
          div(
            conditionalPanel(
              condition = "input.t3_surface_mode == 'contour'",
              plotlyOutput("t3_contour_plot", height = "480px")
            ),
            conditionalPanel(
              condition = "input.t3_surface_mode == 'surface3d'",
              plotlyOutput("t3_surface3d_plot", height = "480px")
            )
          ),
          div(
            h3(style = "font-size:13px; font-weight:600; text-transform:uppercase; letter-spacing:0.5px; margin-bottom:16px;",
               "Surface Notes"),
            uiOutput("t3_surface_notes")
          )
        )
      ),
      div(class = "portal-footer",
          span("Source: NASA Earthdata / Giovanni GLDAS_CLSM025_D V2.0 (1948–2013)."),
          span("Laos Climate Statistics — MLE Portal"))
    )
  ),
  
  # ============================================================================
  # TAB 4: INFERENCE & DIAGNOSTICS
  # ============================================================================
  nav_panel(
    title = "Inference & Diagnostics",
    div(
      class = "portal-container",
      layout_columns(
        col_widths = c(6, 6),
        div(
          class = "Laos-panel",
          div(class = "panel-header",
              h2(class = "panel-title", "Observed Fisher Information Matrix")),
          tableOutput("t4_fisher_table"),
          tags$hr(style = "border-color:#D8E0E8; margin:20px 0;"),
          div(class = "panel-header",
              h2(class = "panel-title", "95% Confidence Intervals: Wald vs. Profile Likelihood")),
          tableOutput("t4_ci_table")
        ),
        div(
          class = "Laos-panel panel-top-terracotta",
          div(
            class = "panel-header",
            h2(class = "panel-title", "Profile Log-Likelihood Curve"),
            span(class = "panel-subtitle", "Wilks 95% Cutoff (-1.92)")
          ),
          plotlyOutput("t4_profile_plot", height = "340px")
        )
      ),
      div(
        class = "Laos-panel panel-top-gold",
        layout_columns(
          col_widths = c(4, 4, 4),
          div(
            div(class = "panel-header", h3(class = "panel-title", "Histogram & Fitted PDF")),
            plotlyOutput("t4_pdf_plot", height = "260px")
          ),
          div(
            div(class = "panel-header", h3(class = "panel-title", "Q-Q Plot")),
            plotlyOutput("t4_qq_plot", height = "260px")
          ),
          div(
            div(class = "panel-header", h3(class = "panel-title", "ECDF vs. Theoretical CDF")),
            plotlyOutput("t4_ecdf_plot", height = "260px"),
            div(class = "panel-subtitle", style = "margin-top:8px;",
                textOutput("t4_cdf_discrepancy", inline = TRUE))
          )
        )
      ),
      div(class = "portal-footer",
          span("Source: NASA Earthdata / Giovanni GLDAS_CLSM025_D V2.0 (1948–2013)."),
          span("Laos Climate Statistics — MLE Portal"))
    )
  )
)

# ==============================================================================
# 4. MLE FUNCTIONS (TAB 2 & TAB 3)
# ==============================================================================

# Negative Log-Likelihood Functions
nll_normal <- function(par, x) {
  -sum(dnorm(x, mean = par[1], sd = exp(par[2]), log = TRUE))
}

nll_gamma <- function(par, x) {
  -sum(dgamma(x, shape = exp(par[1]), rate = exp(par[2]), log = TRUE))
}

nll_weibull <- function(par, x) {
  -sum(dweibull(x, shape = exp(par[1]), scale = exp(par[2]), log = TRUE))
}

nll_lognormal <- function(par, x) {
  -sum(dlnorm(x, meanlog = par[1], sdlog = exp(par[2]), log = TRUE))
}

# MLE Estimation Function
fit_distribution <- function(x, distribution) {
  x <- x[is.finite(x)]
  
  if (length(x) < 3) stop("Insufficient observations.")
  if (distribution != "normal" && any(x <= 0)) stop("Selected distribution requires positive observations.")
  if (length(unique(x)) < 2) stop("Data must contain variation.")
  
  if (distribution == "normal") {
    initial <- c(mean(x), log(sd(x)))
    fn <- nll_normal
  } else if (distribution == "gamma") {
    initial <- c(log(mean(x)^2 / var(x)), log(mean(x) / var(x)))
    fn <- nll_gamma
  } else if (distribution == "weibull") {
    initial <- c(log(1.5), log(mean(x)))
    fn <- nll_weibull
  } else if (distribution == "lognormal") {
    initial <- c(mean(log(x)), log(sd(log(x))))
    fn <- nll_lognormal
  } else {
    stop("Unknown distribution.")
  }
  
  fit <- optim(
    par = initial,
    fn = fn,
    x = x,
    method = "BFGS",
    hessian = TRUE,
    control = list(maxit = 2000, reltol = 1e-10)
  )
  
  if (any(!is.finite(fit$par)) || !is.finite(fit$value) || any(!is.finite(fit$hessian))) {
    stop("Numerical optimisation failed.")
  }
  
  if (distribution == "normal") {
    estimates <- c(Mean = fit$par[1], SD = exp(fit$par[2]))
    physical_mean <- estimates[1]
    physical_sd   <- estimates[2]
  } else if (distribution == "gamma") {
    shape <- exp(fit$par[1])
    rate  <- exp(fit$par[2])
    estimates <- c(Shape = shape, Rate = rate)
    physical_mean <- shape / rate
    physical_sd   <- sqrt(shape) / rate
  } else if (distribution == "weibull") {
    shape <- exp(fit$par[1])
    scale <- exp(fit$par[2])
    estimates <- c(Shape = shape, Scale = scale)
    physical_mean <- scale * gamma(1 + 1 / shape)
    physical_sd   <- scale * sqrt(gamma(1 + 2 / shape) - gamma(1 + 1 / shape)^2)
  } else {
    meanlog <- fit$par[1]
    sdlog   <- exp(fit$par[2])
    estimates <- c(Meanlog = meanlog, SDlog = sdlog)
    physical_mean <- exp(meanlog + sdlog^2 / 2)
    physical_sd   <- sqrt((exp(sdlog^2) - 1) * exp(2 * meanlog + sdlog^2))
  }
  
  h <- 1e-5
  score <- sapply(seq_along(fit$par), function(i) {
    par_plus  <- fit$par; par_plus[i]  <- par_plus[i] + h
    par_minus <- fit$par; par_minus[i] <- par_minus[i] - h
    (fn(par_plus, x) - fn(par_minus, x)) / (2 * h)
  })
  
  eigenvalues <- eigen(fit$hessian, symmetric = TRUE, only.values = TRUE)$values
  
  list(
    distribution = distribution,
    estimates    = estimates,
    mean         = physical_mean,
    sd           = physical_sd,
    loglik       = -fit$value,
    AIC          = 2 * length(fit$par) + 2 * fit$value,
    score        = score,
    convergence  = fit$convergence,
    hessian      = fit$hessian,
    eigenvalues  = eigenvalues,
    par          = fit$par,
    fit          = fit,
    n            = length(x)
  )
}

# Data Regime Filtering
prepare_mle_data <- function(data, variable, regime, start_year, end_year) {
  data$date <- as.Date(data$date)
  data <- data[!is.na(data$date) & !is.na(data[[variable]]) & is.finite(data[[variable]]), ]
  data <- data[
    as.integer(format(data$date, "%Y")) >= start_year &
      as.integer(format(data$date, "%Y")) <= end_year,
  ]
  
  if (regime == "wet") {
    data <- data[as.integer(format(data$date, "%m")) %in% 5:10, ]
  } else if (regime == "dry") {
    data <- data[as.integer(format(data$date, "%m")) %in% c(11, 12, 1, 2, 3, 4), ]
  } else if (regime == "maxima") {
    data$year <- as.integer(format(data$date, "%Y"))
    data <- aggregate(data[[variable]], by = list(year = data$year), FUN = max)
    names(data)[2] <- variable
  }
  
  if (variable == "rain_mm") {
    zero_count <- sum(data[[variable]] <= 0.1)
    data <- data[data[[variable]] > 0.1, ]
  } else {
    zero_count <- 0
  }
  
  list(x = data[[variable]], n = length(data[[variable]]), zero_count = zero_count)
}

# Fit All Four Distributions for AIC Comparison
compare_distributions <- function(x) {
  distributions <- c("normal", "gamma", "weibull", "lognormal")
  results <- lapply(distributions, function(d) {
    tryCatch(fit_distribution(x, d), error = function(e) NULL)
  })
  names(results) <- distributions
  
  aic_table <- data.frame(
    Distribution = distributions,
    AIC = sapply(results, function(z) if (is.null(z)) NA_real_ else z$AIC)
  )
  
  list(fits = results, table = aic_table)
}

# Log-Likelihood Surface (Fast Sufficient Statistics, Scaled to +/- 3.5 SE)
make_likelihood_surface <- function(x, result) {
  d <- result$distribution
  p <- result$par
  n <- length(x)
  
  se_u <- tryCatch(sqrt(diag(solve(result$hessian))), error = function(e) c(0.2, 0.2))
  span <- 3.5
  ng   <- 35
  
  if (d == "normal") {
    x_grid <- seq(p[1] - span * se_u[1], p[1] + span * se_u[1], length.out = ng)
    y_grid <- exp(seq(p[2] - span * se_u[2], p[2] + span * se_u[2], length.out = ng))
    s1 <- sum(x); s2 <- sum(x^2)
    z <- matrix(NA_real_, nrow = ng, ncol = ng)
    for (j in seq_len(ng)) {
      sd_j <- y_grid[j]
      z[, j] <- -n * log(sd_j) - 0.5 * n * log(2 * pi) - (s2 - 2 * x_grid * s1 + n * x_grid^2) / (2 * sd_j^2)
    }
    x_name <- "Mean"; y_name <- "SD"
    
  } else if (d == "gamma") {
    x_grid <- exp(seq(p[1] - span * se_u[1], p[1] + span * se_u[1], length.out = ng))
    y_grid <- exp(seq(p[2] - span * se_u[2], p[2] + span * se_u[2], length.out = ng))
    sx <- sum(x); slog <- sum(log(x))
    z <- matrix(NA_real_, nrow = ng, ncol = ng)
    for (j in seq_len(ng)) {
      rt_j <- y_grid[j]
      z[, j] <- n * x_grid * log(rt_j) - n * lgamma(x_grid) + (x_grid - 1) * slog - rt_j * sx
    }
    x_name <- "Shape"; y_name <- "Rate"
    
  } else if (d == "weibull") {
    x_grid <- exp(seq(p[1] - span * se_u[1], p[1] + span * se_u[1], length.out = ng))
    y_grid <- exp(seq(p[2] - span * se_u[2], p[2] + span * se_u[2], length.out = ng))
    slog <- sum(log(x))
    z <- matrix(NA_real_, nrow = ng, ncol = ng)
    for (i in seq_len(ng)) {
      k_i <- x_grid[i]
      sxk <- sum(x^k_i)
      z[i, ] <- n * log(k_i) - n * k_i * log(y_grid) + (k_i - 1) * slog - sxk / (y_grid^k_i)
    }
    x_name <- "Shape"; y_name <- "Scale"
    
  } else {
    x_grid <- seq(p[1] - span * se_u[1], p[1] + span * se_u[1], length.out = ng)
    y_grid <- exp(seq(p[2] - span * se_u[2], p[2] + span * se_u[2], length.out = ng))
    lx <- log(x); s1 <- sum(lx); s2 <- sum(lx^2)
    z <- matrix(NA_real_, nrow = ng, ncol = ng)
    for (j in seq_len(ng)) {
      sl_j <- y_grid[j]
      z[, j] <- -n * log(sl_j) - 0.5 * n * log(2 * pi) - s1 - (s2 - 2 * x_grid * s1 + n * x_grid^2) / (2 * sl_j^2)
    }
    x_name <- "Meanlog"; y_name <- "SDlog"
  }
  
  list(
    x       = x_grid,
    y       = y_grid,
    z       = z,
    x_name  = x_name,
    y_name  = y_name,
    maximum = result$loglik,
    cutoff  = result$loglik - qchisq(0.95, df = 2) / 2
  )
}

# ------------------------------------------------------------------------------
# 5. GLOBAL DATA LOADING (Runs Once at App Startup)
# ------------------------------------------------------------------------------
climate_clean <- read.csv("data/climate_clean.csv", stringsAsFactors = FALSE)
climate_clean$date <- as.Date(climate_clean$date)
climate_clean$season <- ifelse(
  as.integer(format(climate_clean$date, "%m")) %in% 5:10,
  "Wet Season",
  "Dry Season"
)

# ------------------------------------------------------------------------------
# 6. SERVER
# ------------------------------------------------------------------------------
server <- function(input, output, session) {
  
  # ============================================================================
  # TAB 1: DATA EXPLORER
  # ============================================================================
  t1_data <- reactive({
    req(input$indicator, input$regime)
    yr_start <- as.numeric(input$start_year)
    yr_end   <- as.numeric(input$end_year)
    validate(need(yr_start <= yr_end, "Start year must be <= End year."))
    
    variable <- input$indicator
    data <- climate_clean[
      as.integer(format(climate_clean$date, "%Y")) >= yr_start &
        as.integer(format(climate_clean$date, "%Y")) <= yr_end,
    ]
    data <- data[is.finite(data[[variable]]) & !is.na(data[[variable]]), ]
    
    if (input$regime == "wet") {
      data <- data[data$season == "Wet Season", ]
    } else if (input$regime == "dry") {
      data <- data[data$season == "Dry Season", ]
    } else if (input$regime == "maxima") {
      data$year <- as.integer(format(data$date, "%Y"))
      data <- data %>%
        group_by(year) %>%
        slice_max(order_by = .data[[variable]], n = 1, with_ties = FALSE) %>%
        ungroup()
    }
    
    validate(need(nrow(data) >= 3, "Insufficient observations in the selected range."))
    data
  })
  
  output$t1_stat_n <- renderText({
    nrow(t1_data())
  })
  
  output$t1_stat_mean <- renderText({
    round(mean(t1_data()[[input$indicator]]), 3)
  })
  
  output$t1_stat_skew <- renderText({
    x <- t1_data()[[input$indicator]]
    if (sd(x) == 0) return("NA")
    skewness <- mean((x - mean(x))^3) / sd(x)^3
    round(skewness, 3)
  })
  
  output$t1_stat_acf <- renderText({
    x <- t1_data()[[input$indicator]]
    if (length(x) < 3 || sd(x) == 0) return("NA")
    round(acf(x, plot = FALSE, lag.max = 1)$acf[2], 3)
  })
  
  output$t1_timeseries_plot <- renderPlotly({
    data <- t1_data()
    variable <- input$indicator
    granularity <- input$t1_granularity
    
    if (granularity == "monthly") {
      plot_data <- data %>%
        mutate(period = as.Date(format(date, "%Y-%m-01"))) %>%
        group_by(period) %>%
        summarise(value = mean(.data[[variable]]), .groups = "drop")
    } else if (granularity == "annual") {
      plot_data <- data %>%
        mutate(period = as.integer(format(date, "%Y"))) %>%
        group_by(period) %>%
        summarise(value = mean(.data[[variable]]), .groups = "drop")
    } else {
      plot_data <- data %>%
        transmute(period = date, value = .data[[variable]])
    }
    
    plot_ly(
      data = plot_data,
      x = ~period,
      y = ~value,
      type = "scatter",
      mode = "lines",
      line = list(color = "#2B6CB0", width = 1.5)
    ) %>%
      layout(
        xaxis = list(title = "Date"),
        yaxis = list(title = variable),
        showlegend = FALSE
      )
  })
  
  output$t1_histogram_plot <- renderPlotly({
    x <- t1_data()[[input$indicator]]
    
    plot_ly(
      x = x,
      type = "histogram",
      marker = list(color = "#2B6CB0", opacity = 0.78)
    ) %>%
      add_segments(
        x = mean(x), xend = mean(x), y = 0, yend = 1, yref = "paper",
        line = list(color = "#B83A2D", dash = "dash", width = 2),
        name = "Mean"
      ) %>%
      add_segments(
        x = median(x), xend = median(x), y = 0, yend = 1, yref = "paper",
        line = list(color = "#1B365D", dash = "solid", width = 2),
        name = "Median"
      ) %>%
      layout(
        xaxis = list(title = input$indicator),
        yaxis = list(title = "Frequency"),
        showlegend = TRUE
      )
  })
  
  output$t1_boxplot_plot <- renderPlotly({
    data <- t1_data()
    
    plot_ly(
      data = data,
      x = ~season,
      y = as.formula(paste0("~", input$indicator)),
      type = "box",
      color = ~season,
      colors = c("Wet Season" = "#1D6F5D", "Dry Season" = "#A67610"),
      boxpoints = FALSE
    ) %>%
      layout(
        xaxis = list(title = "Season"),
        yaxis = list(title = input$indicator),
        showlegend = FALSE
      )
  })
  
  # ============================================================================
  # TAB 2: MLE ENGINE
  # ============================================================================
  mle_fit <- eventReactive(input$run_mle, {
    req(input$indicator, input$regime, input$distribution)
    yr_start <- as.numeric(input$start_year)
    yr_end   <- as.numeric(input$end_year)
    validate(need(yr_start <= yr_end, "Start year must be <= End year."))
    
    variable <- input$indicator
    prepared <- prepare_mle_data(
      data       = climate_clean,
      variable   = variable,
      regime     = input$regime,
      start_year = yr_start,
      end_year   = yr_end
    )
    x <- prepared$x
    
    validate(
      need(length(x) >= 3, "Insufficient observations after filtering."),
      need(length(unique(x)) >= 2, "The selected data have no variation.")
    )
    
    selected_fit <- fit_distribution(x = x, distribution = input$distribution)
    comparison   <- compare_distributions(x)
    
    list(
      selected   = selected_fit,
      comparison = comparison,
      x          = x,
      n          = length(x),
      zero_count = prepared$zero_count,
      variable   = variable,
      regime     = input$regime
    )
  }, ignoreNULL = FALSE)
  
  output$t2_filter_note <- renderText({
    result <- mle_fit()
    if (result$variable == "rain_mm") {
      paste0(
        "Rainfall wet-day filter applied: ",
        result$zero_count,
        " observations at or below 0.1 mm excluded. ",
        result$n,
        " wet-day observations retained for fitting."
      )
    } else {
      paste0("Data regime: ", result$regime, " | Observations used: ", result$n)
    }
  })
  
  output$t2_convergence <- renderText({
    result <- mle_fit()$selected
    if (result$convergence == 0) "0" else paste("Failed:", result$convergence)
  })
  
  output$t2_loglik <- renderText({
    round(mle_fit()$selected$loglik, 3)
  })
  
  output$t2_aic <- renderText({
    round(mle_fit()$selected$AIC, 3)
  })
  
  output$t2_model_label <- renderText({
    result <- mle_fit()
    paste(toupper(result$selected$distribution), "| n =", result$n)
  })
  
  output$t2_mle_table <- renderTable({
    result <- mle_fit()$selected
    data.frame(
      Quantity = c(
        names(result$estimates),
        "Implied Mean",
        "Implied SD",
        "Score Root (max absolute)",
        "Maximised Log-Likelihood",
        "AIC"
      ),
      Estimate = round(
        c(
          as.numeric(result$estimates),
          result$mean,
          result$sd,
          max(abs(result$score)),
          result$loglik,
          result$AIC
        ),
        6
      )
    )
  }, striped = FALSE, bordered = FALSE, spacing = "m")
  
  output$t2_aic_plot <- renderPlotly({
    aic_data <- mle_fit()$comparison$table
    aic_data <- aic_data[is.finite(aic_data$AIC), ]
    validate(need(nrow(aic_data) > 0, "No valid distribution fits available."))
    
    colors <- c(
      normal    = "#B83A2D",
      gamma     = "#1D6F5D",
      weibull   = "#2B6CB0",
      lognormal = "#C48F17"
    )
    aic_data$Color <- colors[aic_data$Distribution]
    aic_data$Label <- c(
      normal    = "Normal",
      gamma     = "Gamma",
      weibull   = "Weibull",
      lognormal = "Lognormal"
    )[aic_data$Distribution]
    aic_data$Label <- factor(
      aic_data$Label,
      levels = aic_data$Label[order(aic_data$AIC, decreasing = TRUE)]
    )
    
    plot_ly(
      data = aic_data,
      x = ~AIC,
      y = ~Label,
      type = "bar",
      orientation = "h",
      marker = list(color = ~Color),
      text = ~round(AIC, 2),
      textposition = "outside",
      hovertemplate = "Distribution: %{y}<br>AIC: %{x:.3f}<extra></extra>"
    ) %>%
      layout(
        xaxis = list(title = "AIC"),
        yaxis = list(title = ""),
        margin = list(l = 90, r = 50),
        showlegend = FALSE
      )
  })
  
  # ============================================================================
  # TAB 3: LIKELIHOOD SURFACES (Shared Reactive + Fixed Contour + Split Plots)
  # ============================================================================
  t3_surface_data <- reactive({
    result   <- mle_fit()
    selected <- result$selected
    surface  <- make_likelihood_surface(x = result$x, result = selected)
    list(selected = selected, surface = surface)
  })
  
  output$t3_contour_plot <- renderPlotly({
    obj      <- t3_surface_data()
    selected <- obj$selected
    surface  <- obj$surface
    mle_x    <- as.numeric(selected$estimates[1])
    mle_y    <- as.numeric(selected$estimates[2])
    
    plot_ly() %>%
      add_trace(
        x = surface$x, y = surface$y, z = t(surface$z),
        type = "contour",
        ncontours = 18,
        colorscale = list(
          list(0, "#FAF6EC"), list(0.25, "#D1EAE4"),
          list(0.50, "#4D9B9E"), list(0.75, "#2B6CB0"), list(1, "#1B365D")
        ),
        contours = list(coloring = "heatmap"),
        colorbar = list(title = "Log-Likelihood")
      ) %>%
      add_trace(
        x = surface$x, y = surface$y, z = t(surface$z),
        type = "contour",
        showscale = FALSE,
        contours = list(start = surface$cutoff, end = surface$cutoff, size = 1, coloring = "none"),
        line = list(color = "#1F2933", width = 2.5, dash = "dash"),
        hoverinfo = "skip",
        name = "95% Joint CR"
      ) %>%
      add_trace(
        type = "scatter", mode = "markers",
        x = I(mle_x), y = I(mle_y),
        marker = list(color = "#B83A2D", size = 11, symbol = "circle", line = list(color = "white", width = 2)),
        name = "MLE Peak"
      ) %>%
      layout(
        xaxis = list(title = surface$x_name),
        yaxis = list(title = surface$y_name),
        title = "2D Log-Likelihood Contour",
        showlegend = TRUE
      )
  })
  
  output$t3_surface3d_plot <- renderPlotly({
    obj      <- t3_surface_data()
    selected <- obj$selected
    surface  <- obj$surface
    mle_x    <- as.numeric(selected$estimates[1])
    mle_y    <- as.numeric(selected$estimates[2])
    
    plot_ly(
      x = surface$x, y = surface$y, z = t(surface$z),
      type = "surface",
      colorscale = list(
        list(0, "#FAF6EC"), list(0.25, "#D1EAE4"),
        list(0.50, "#4D9B9E"), list(0.75, "#2B6CB0"), list(1, "#1B365D")
      ),
      colorbar = list(title = "Log-Likelihood")
    ) %>%
      add_trace(
        type = "scatter3d", mode = "markers",
        x = I(mle_x), y = I(mle_y), z = I(selected$loglik),
        marker = list(color = "#B83A2D", size = 7, symbol = "circle"),
        name = "MLE Peak"
      ) %>%
      layout(
        scene = list(
          xaxis = list(title = surface$x_name),
          yaxis = list(title = surface$y_name),
          zaxis = list(title = "Log-Likelihood")
        ),
        title = "3D Log-Likelihood Surface",
        showlegend = TRUE
      )
  })
  
  output$t3_surface_notes <- renderUI({
    obj      <- t3_surface_data()
    selected <- obj$selected
    surface  <- obj$surface
    
    score_value <- max(abs(selected$score))
    parameter_text <- paste(names(selected$estimates), round(selected$estimates, 4), collapse = " | ")
    
    tagList(
      h4("Maximum Likelihood Estimates"),
      p(parameter_text),
      tags$hr(),
      h4("Log-Likelihood"),
      p(round(selected$loglik, 4)),
      tags$hr(),
      h4("95% Joint Confidence Region"),
      p(paste0("Wilks' likelihood cutoff: ", round(surface$cutoff, 4))),
      tags$hr(),
      h4("Score Function Verification"),
      p(paste0("Maximum absolute score: ", format(score_value, scientific = TRUE))),
      tags$hr(),
      h4("Interpretation"),
      p(
        "The MLE is located at the maximum of the log-likelihood ",
        "surface. The contour lines illustrate the shape and ",
        "curvature of the likelihood around the estimated parameters."
      ),
      p(
        "Tighter contours indicate greater curvature and generally ",
        "greater parameter precision, while wider contours indicate ",
        "greater uncertainty."
      ),
      p(
        "The dashed contour represents the approximate 95% joint ",
        "confidence region based on the likelihood-ratio cutoff."
      )
    )
  })
  
  # ============================================================================
  # TAB 4: INFERENCE & DIAGNOSTICS (Fast Profile Likelihood + Thinned Plots)
  # ============================================================================
  t4_inference <- reactive({
    res <- mle_fit()
    sel <- res$selected
    x   <- res$x
    n   <- length(x)
    d   <- sel$distribution
    p   <- sel$par
    I_u <- sel$hessian
    
    pnames  <- names(sel$estimates)
    nat_est <- as.numeric(sel$estimates)
    is_log  <- switch(
      d,
      normal    = c(FALSE, TRUE),
      gamma     = c(TRUE, TRUE),
      weibull   = c(TRUE, TRUE),
      lognormal = c(FALSE, TRUE)
    )
    
    cov_u   <- tryCatch(solve(I_u), error = function(e) matrix(NA_real_, 2, 2))
    se_u    <- sqrt(pmax(diag(cov_u), 0))
    J       <- diag(ifelse(is_log, exp(p), 1))
    cov_nat <- J %*% cov_u %*% t(J)
    se_nat  <- sqrt(pmax(diag(cov_nat), 0))
    I_nat   <- tryCatch(solve(cov_nat), error = function(e) I_u)
    
    z         <- qnorm(0.975)
    wald_lo_u <- p - z * se_u
    wald_hi_u <- p + z * se_u
    wald_lo   <- ifelse(is_log, exp(wald_lo_u), wald_lo_u)
    wald_hi   <- ifelse(is_log, exp(wald_hi_u), wald_hi_u)
    
    cutoff <- -0.5 * qchisq(0.95, df = 1)
    max_ll <- sel$loglik
    
    u1_grid <- seq(p[1] - 3.5 * se_u[1], p[1] + 3.5 * se_u[1], length.out = 45)
    u2_grid <- seq(p[2] - 3.5 * se_u[2], p[2] + 3.5 * se_u[2], length.out = 40)
    p1_grid <- if (is_log[1]) exp(u1_grid) else u1_grid
    p2_grid <- if (is_log[2]) exp(u2_grid) else u2_grid
    
    if (d == "normal") {
      mx <- mean(x); s1 <- sum(x); s2 <- sum(x^2)
      sd_hat1   <- sqrt((s2 - 2 * p1_grid * s1 + n * p1_grid^2) / n)
      prof_ll_1 <- -n * log(sd_hat1) - 0.5 * n * (log(2 * pi) + 1)
      ss_m      <- s2 - n * mx^2
      prof_ll_2 <- -n * log(p2_grid) - 0.5 * n * log(2 * pi) - ss_m / (2 * p2_grid^2)
      
    } else if (d == "gamma") {
      sx <- sum(x); mx <- sx / n; slog <- sum(log(x))
      rt_hat1   <- p1_grid / mx
      prof_ll_1 <- n * p1_grid * log(rt_hat1) - n * lgamma(p1_grid) + (p1_grid - 1) * slog - rt_hat1 * sx
      prof_ll_2 <- sapply(p2_grid, function(rt) {
        opt <- optimize(
          function(a) -(n * a * log(rt) - n * lgamma(a) + (a - 1) * slog - rt * sx),
          interval = c(max(nat_est[1] * 0.2, 1e-4), nat_est[1] * 5)
        )
        -opt$objective
      })
      
    } else if (d == "lognormal") {
      lx <- log(x); mlx <- mean(lx); s1 <- sum(lx); s2 <- sum(lx^2)
      sl_hat1   <- sqrt((s2 - 2 * p1_grid * s1 + n * p1_grid^2) / n)
      prof_ll_1 <- -n * log(sl_hat1) - 0.5 * n * (log(2 * pi) + 1) - s1
      ss_m      <- s2 - n * mlx^2
      prof_ll_2 <- -n * log(p2_grid) - 0.5 * n * log(2 * pi) - s1 - ss_m / (2 * p2_grid^2)
      
    } else {
      slog <- sum(log(x))
      prof_ll_1 <- sapply(p1_grid, function(k) {
        sxk <- sum(x^k)
        lam <- (sxk / n)^(1 / k)
        n * log(k) - n * k * log(lam) + (k - 1) * slog - n
      })
      prof_ll_2 <- sapply(p2_grid, function(lam) {
        opt <- optimize(
          function(k) -(n * log(k) - n * k * log(lam) + (k - 1) * slog - sum(x^k) / (lam^k)),
          interval = c(max(nat_est[1] * 0.2, 1e-4), nat_est[1] * 5)
        )
        -opt$objective
      })
    }
    
    rel_prof_1 <- prof_ll_1 - max_ll
    rel_prof_2 <- prof_ll_2 - max_ll
    
    in_ci_1   <- p1_grid[rel_prof_1 >= cutoff]
    prof_lo_1 <- if (length(in_ci_1) > 0) min(in_ci_1) else wald_lo[1]
    prof_hi_1 <- if (length(in_ci_1) > 0) max(in_ci_1) else wald_hi[1]
    
    in_ci_2   <- p2_grid[rel_prof_2 >= cutoff]
    prof_lo_2 <- if (length(in_ci_2) > 0) min(in_ci_2) else wald_lo[2]
    prof_hi_2 <- if (length(in_ci_2) > 0) max(in_ci_2) else wald_hi[2]
    
    list(
      x = x, dist = d, pnames = pnames, est = nat_est, se = se_nat,
      I_obs = I_nat,
      wald_lo = wald_lo, wald_hi = wald_hi,
      prof_lo = c(prof_lo_1, prof_lo_2),
      prof_hi = c(prof_hi_1, prof_hi_2),
      p1_grid = p1_grid, rel_prof_1 = rel_prof_1, cutoff = cutoff
    )
  })
  
  output$t4_fisher_table <- renderTable({
    res <- t4_inference()
    I   <- res$I_obs
    df  <- data.frame(
      Parameter = res$pnames,
      Col1      = sprintf("%.2f", I[, 1]),
      Col2      = sprintf("%.2f", I[, 2]),
      check.names = FALSE
    )
    names(df)[2:3] <- res$pnames
    df
  }, striped = FALSE, hover = TRUE, spacing = "s", align = "lcc")
  
  output$t4_ci_table <- renderTable({
    res <- t4_inference()
    data.frame(
      Parameter = res$pnames,
      MLE       = sprintf("%.4f", res$est),
      SE        = sprintf("%.4f", res$se),
      `95% Wald CI` = sprintf(
        "<span style='color:#52606D;'>[%.4f, %.4f]</span>",
        res$wald_lo, res$wald_hi
      ),
      `95% Profile CI` = sprintf(
        "<strong style='color:#1D6F5D;'>[%.4f, %.4f]</strong>",
        res$prof_lo, res$prof_hi
      ),
      check.names = FALSE
    )
  }, sanitize.text.function = function(x) x, hover = TRUE, spacing = "s", align = "lcccc")
  
  output$t4_profile_plot <- renderPlotly({
    res  <- t4_inference()
    ymin <- max(min(res$rel_prof_1), -6)
    
    plot_ly() %>%
      add_polygons(
        x = c(res$prof_lo[1], res$prof_hi[1], res$prof_hi[1], res$prof_lo[1]),
        y = c(ymin, ymin, 0.25, 0.25),
        fillcolor = "#FBF3DF",
        line = list(color = "transparent"),
        name = "95% Profile CI Band",
        hoverinfo = "skip"
      ) %>%
      add_lines(
        x = res$p1_grid, y = res$rel_prof_1,
        line = list(color = "#2B6CB0", width = 2.5),
        name = "Relative Profile ℓ(θ₁)"
      ) %>%
      add_lines(
        x = range(res$p1_grid), y = c(res$cutoff, res$cutoff),
        line = list(color = "#B83A2D", dash = "dash", width = 1.8),
        name = "Wilks 95% Cutoff (-1.92)"
      ) %>%
      add_markers(
        x = res$est[1], y = 0,
        marker = list(color = "#1B365D", size = 9),
        name = "MLE Peak"
      ) %>%
      layout(
        xaxis = list(title = res$pnames[1], gridcolor = "#EDF0F3"),
        yaxis = list(title = "ℓp(θ₁) − ℓ(θ̂)", gridcolor = "#EDF0F3", range = c(ymin, 0.4)),
        legend = list(orientation = "h", y = -0.22),
        margin = list(t = 12, b = 45, l = 48, r = 12),
        plot_bgcolor = "#FFFFFF",
        paper_bgcolor = "#FFFFFF"
      )
  })
  
  output$t4_pdf_plot <- renderPlotly({
    res <- t4_inference()
    xg  <- seq(min(res$x), max(res$x), length.out = 200)
    pdf_y <- switch(
      res$dist,
      normal    = dnorm(xg, mean = res$est[1], sd = res$est[2]),
      gamma     = dgamma(xg, shape = res$est[1], rate = res$est[2]),
      weibull   = dweibull(xg, shape = res$est[1], scale = res$est[2]),
      lognormal = dlnorm(xg, meanlog = res$est[1], sdlog = res$est[2])
    )
    
    plot_ly() %>%
      add_histogram(
        x = res$x, histnorm = "probability density",
        marker = list(color = "rgba(29, 111, 93, 0.55)", line = list(color = "#1D6F5D", width = 0.5)),
        name = "Empirical"
      ) %>%
      add_lines(
        x = xg, y = pdf_y,
        line = list(color = "#1B365D", width = 2.5),
        name = "Fitted PDF"
      ) %>%
      layout(
        xaxis = list(title = "Value", gridcolor = "#EDF0F3"),
        yaxis = list(title = "Density", gridcolor = "#EDF0F3"),
        showlegend = FALSE,
        margin = list(t = 8, b = 38, l = 42, r = 8),
        plot_bgcolor = "#FFFFFF",
        paper_bgcolor = "#FFFFFF"
      )
  })
  
  output$t4_qq_plot <- renderPlotly({
    res    <- t4_inference()
    xs_all <- sort(res$x)
    idx    <- unique(round(seq(1, length(xs_all), length.out = min(400, length(xs_all)))))
    xs     <- xs_all[idx]
    pr     <- ppoints(length(xs_all))[idx]
    tq     <- switch(
      res$dist,
      normal    = qnorm(pr, mean = res$est[1], sd = res$est[2]),
      gamma     = qgamma(pr, shape = res$est[1], rate = res$est[2]),
      weibull   = qweibull(pr, shape = res$est[1], scale = res$est[2]),
      lognormal = qlnorm(pr, meanlog = res$est[1], sdlog = res$est[2])
    )
    rng <- range(c(tq, xs), na.rm = TRUE)
    
    plot_ly() %>%
      add_markers(
        x = tq, y = xs,
        marker = list(color = "rgba(43, 108, 176, 0.85)", size = 5),
        name = "Quantiles"
      ) %>%
      add_lines(
        x = rng, y = rng,
        line = list(color = "#B83A2D", width = 1.8),
        name = "45° Reference"
      ) %>%
      layout(
        xaxis = list(title = "Theoretical Quantiles", gridcolor = "#EDF0F3"),
        yaxis = list(title = "Sample Quantiles", gridcolor = "#EDF0F3"),
        showlegend = FALSE,
        margin = list(t = 8, b = 38, l = 42, r = 8),
        plot_bgcolor = "#FFFFFF",
        paper_bgcolor = "#FFFFFF"
      )
  })
  
  output$t4_ecdf_plot <- renderPlotly({
    res    <- t4_inference()
    xs_all <- sort(res$x)
    idx    <- unique(round(seq(1, length(xs_all), length.out = min(400, length(xs_all)))))
    xs     <- xs_all[idx]
    emp    <- idx / length(xs_all)
    theo   <- switch(
      res$dist,
      normal    = pnorm(xs, mean = res$est[1], sd = res$est[2]),
      gamma     = pgamma(xs, shape = res$est[1], rate = res$est[2]),
      weibull   = pweibull(xs, shape = res$est[1], scale = res$est[2]),
      lognormal = plnorm(xs, meanlog = res$est[1], sdlog = res$est[2])
    )
    
    plot_ly() %>%
      add_lines(
        x = xs, y = emp,
        line = list(color = "#1D6F5D", width = 2),
        name = "Empirical CDF"
      ) %>%
      add_lines(
        x = xs, y = theo,
        line = list(color = "#B83A2D", dash = "dash", width = 2),
        name = "Theoretical CDF"
      ) %>%
      layout(
        xaxis = list(title = "Value", gridcolor = "#EDF0F3"),
        yaxis = list(title = "Cumulative Prob.", gridcolor = "#EDF0F3"),
        showlegend = FALSE,
        margin = list(t = 8, b = 38, l = 42, r = 8),
        plot_bgcolor = "#FFFFFF",
        paper_bgcolor = "#FFFFFF"
      )
  })
  
  output$t4_cdf_discrepancy <- renderText({
    res  <- t4_inference()
    xs   <- sort(res$x)
    emp  <- seq_along(xs) / length(xs)
    theo <- switch(
      res$dist,
      normal    = pnorm(xs, mean = res$est[1], sd = res$est[2]),
      gamma     = pgamma(xs, shape = res$est[1], rate = res$est[2]),
      weibull   = pweibull(xs, shape = res$est[1], scale = res$est[2]),
      lognormal = plnorm(xs, meanlog = res$est[1], sdlog = res$est[2])
    )
    sprintf("Max ECDF–CDF Discrepancy (KS D-stat): %.4f", max(abs(emp - theo)))
  })
}

shinyApp(ui = ui, server = server)