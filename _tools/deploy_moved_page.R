#!/usr/bin/env Rscript
# =============================================================================
# _tools/deploy_moved_page.R -- DELIBERATE, MANUAL deploy of the "moved" page.
#
# What it does: replaces the app that stands at the OLD address of the Shiny app with the tiny page in
# __ShinyApp_moved/ (a notice and a link to https://alealisousa.shinyapps.io/evo-trait-data/, forwarding a
# ?label=... query string). The full app is NOT kept at the old address afterwards. Undo = deploy the full app
# under the old name again (not wanted).
#
# Run it ONCE, by hand, from a terminal, ONLY AFTER the new app (evo-trait-data) is deployed, its instance size is
# set and it has been checked:
#       Rscript _tools/deploy_moved_page.R             (from the repository folder)
#       Rscript _tools/deploy_moved_page.R --dry-run   (all checks, no question, no deploy)
#
# It stops (nothing deployed) unless ALL of these hold:
#   1. it is run from a terminal (not from a sweep, a pipe, a script runner or `source()`);
#   2. https://alealisousa.shinyapps.io/evo-trait-data/ answers HTTP 200 (a 202 "app is starting" is waited for, up to a minute);
#   3. package rsconnect is installed, an account "alealisousa" exists, and that account has BOTH the new app
#      and the old app (it never creates an app);
#   4. you type  yes  at the question (anything else cancels).
# It is kept out of every sweep: _run_all_scripts_v2.R lists it (and the whole __ShinyApp_moved/ folder) in
# SKIP_PATTERNS; it contains no top-level action when source()d.
# After deploying, it sets the instance size of the old address to "small" (the smallest) and prints the result;
# rsconnect writes its own record file into __ShinyApp_moved/rsconnect/ (this script never writes one itself).
# =============================================================================

NEW_APP_NAME <- "evo-trait-data"
NEW_URL      <- "https://alealisousa.shinyapps.io/evo-trait-data/"
OLD_APP_NAME <- "evo-m1-brain-traits"          # the app that stands at the OLD address: the target of this deploy
OLD_URL      <- paste0("https://alealisousa.shinyapps.io/", OLD_APP_NAME, "/")
ACCOUNT      <- "alealisousa"
SERVER       <- "shinyapps.io"
MOVED_TITLE  <- "Moved: Evo-Trait-Data"
MOVED_DIR    <- "__ShinyApp_moved"
INSTANCE_SIZE <- "small"                       # smallest instance size of shinyapps.io

# HTTP status of a GET request to a URL (redirects followed); NA when it cannot be reached.
# curl is used because base R's curlGetHeaders() sends HEAD, which shinyapps.io answers with 405.
http_status <- function(url) {
  out <- tryCatch(suppressWarnings(system2("curl", c("-s", "-L", "-m", "60", "-o", "/dev/null", "-w", shQuote("%{http_code}"), shQuote(url)),
                                           stdout = TRUE, stderr = FALSE)), error = function(e) NA_character_)
  code <- suppressWarnings(as.integer(out[length(out)]))
  if (length(code) != 1L || is.na(code) || code == 0L) NA_integer_ else code
}

# shinyapps.io answers 202 while a sleeping app is starting: ask again (up to `tries` times, `pause` seconds apart).
status_when_awake <- function(url, status_fn, tries = 6L, pause = 10) {
  st <- status_fn(url)
  while (identical(st, 202L) && tries > 0L) { cat("          HTTP 202 (app is starting), asking again in ", pause, " s\n", sep = ""); Sys.sleep(pause); tries <- tries - 1L; st <- status_fn(url) }
  st
}

# The repository folder: the folder above _tools/ (this script), else the working directory.
find_root <- function() {
  a <- sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1])
  d <- if (!is.na(a) && nzchar(a)) dirname(dirname(normalizePath(a))) else normalizePath(getwd())
  if (file.exists(file.path(d, MOVED_DIR, "app.R"))) d else normalizePath(getwd())
}

# The owner's typed answer; "" when there is no terminal.
ask_yes <- function(prompt) {
  if (interactive()) return(trimws(readline(prompt)))
  cat(prompt); flush.console()
  con <- file("stdin"); on.exit(close(con)); trimws(readLines(con, n = 1L, warn = FALSE))
}

stop_here <- function(...) { cat("\nSTOPPED, nothing was deployed: ", ..., "\n", sep = ""); invisible(FALSE) }

main <- function(root = find_root(), dry_run = "--dry-run" %in% commandArgs(TRUE),
                 rs = NULL, status_fn = http_status, ask_fn = ask_yes, wake_pause = 10,
                 terminal = (interactive() || isatty(stdin()))) {
  cat("Moved page: replace the app at ", OLD_URL, "\n", sep = "")
  if (!terminal) return(stop_here("this script must be started by hand from a terminal (it asks a question); it never runs unattended."))
  if (!file.exists(file.path(root, MOVED_DIR, "app.R"))) return(stop_here(MOVED_DIR, "/app.R not found under ", root))
  if (dir.exists(file.path(root, MOVED_DIR, "rsconnect")))
    cat("note: ", MOVED_DIR, "/rsconnect/ exists already (a record of an earlier deploy of this page).\n", sep = "")

  # 1. the new app must answer
  st <- status_when_awake(NEW_URL, status_fn, pause = wake_pause)
  cat("check 1: ", NEW_URL, " -> HTTP ", if (is.na(st)) "no answer" else st, "\n", sep = "")
  if (!identical(st, 200L)) return(stop_here("the new address does not answer HTTP 200. Deploy and check the new app first."))

  # 2. rsconnect, account, both apps present
  if (is.null(rs)) {
    if (!requireNamespace("rsconnect", quietly = TRUE)) return(stop_here("package rsconnect is not installed (install.packages('rsconnect'))."))
    rs <- list(accounts = rsconnect::accounts, applications = rsconnect::applications,
               deployApp = rsconnect::deployApp, configureApp = rsconnect::configureApp)
  }
  acc <- tryCatch(rs$accounts(), error = function(e) NULL)
  if (is.null(acc) || !(ACCOUNT %in% acc$name)) return(stop_here("no rsconnect account '", ACCOUNT, "' on this computer (rsconnect::setAccountInfo)."))
  apps <- tryCatch(rs$applications(account = ACCOUNT, server = SERVER), error = function(e) e)
  if (inherits(apps, "error")) return(stop_here("could not list the applications of '", ACCOUNT, "': ", conditionMessage(apps)))
  cat("check 2: applications on ", ACCOUNT, ": ", paste(sort(apps$name), collapse = ", "), "\n", sep = "")
  if (!(NEW_APP_NAME %in% apps$name)) return(stop_here("the account has no application '", NEW_APP_NAME, "' yet."))
  if (!(OLD_APP_NAME %in% apps$name)) return(stop_here("the account has no application '", OLD_APP_NAME, "' to replace (this script never creates one)."))
  old_row <- apps[apps$name == OLD_APP_NAME, , drop = FALSE]
  cat("          old app: id ", old_row$id[1], ", status ", as.character(old_row$status[1] %||% NA), ", url ", as.character(old_row$url[1] %||% NA), "\n", sep = "")

  if (dry_run) { cat("\nDRY RUN: all checks passed; nothing deployed, nothing asked.\n"); return(invisible(TRUE)) }

  # 3. the owner types yes
  cat("\nThis REPLACES the full app at ", OLD_URL, "\nwith the moved page (notice + link to ", NEW_URL, ").\n", sep = "")
  ans <- ask_fn("Type  yes  to deploy the moved page (anything else cancels): ")
  if (!identical(trimws(ans), "yes")) return(stop_here("answer was not 'yes'."))

  old_wd <- setwd(root); on.exit(setwd(old_wd), add = TRUE)
  rs$deployApp(appDir = "__ShinyApp_moved", appName = "evo-m1-brain-traits", appTitle = MOVED_TITLE,
               account = ACCOUNT, server = SERVER, forceUpdate = TRUE, launch.browser = FALSE)
  size_ok <- tryCatch({ rs$configureApp(appName = OLD_APP_NAME, appDir = "__ShinyApp_moved", account = ACCOUNT, server = SERVER,
                                        size = INSTANCE_SIZE, redeploy = FALSE); TRUE }, error = function(e) { message("instance size NOT set: ", conditionMessage(e)); FALSE })
  cat("\nDeployed. Now check ", OLD_URL, " (the moved page) and ", OLD_URL, "?label=Brain_mass in a browser.\n", sep = "")
  if (!size_ok) cat("Set the instance size of ", OLD_APP_NAME, " to the smallest by hand on the shinyapps.io dashboard.\n", sep = "")
  invisible(TRUE)
}
`%||%` <- function(a, b) if (is.null(a) || length(a) == 0L || is.na(a[1])) b else a

# Runs only when started with Rscript / R -f at the top level; source() and sweeps' library-style loading do nothing.
if (sys.nframe() == 0L) quit(status = if (isTRUE(main())) 0L else 1L)
