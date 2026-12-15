# __ShinyApp_moved/app.R -- the "moved" page that stands at the OLD address of the app.
#
# The comparative brain-trait data app is now Evo-Trait-Data, at
#   https://alealisousa.shinyapps.io/evo-trait-data/
# This page only says so and links there. It carries no data and needs no package other than shiny.
# A link with a query string (for example ?label=OLD or ?label=OLD|OLD2) is forwarded with the SAME
# query string: the link on the page carries it, and the page sends the browser on after a few
# seconds. A link without a query string stays on this page.
#
# Deployed by hand, once, with _tools/deploy_moved_page.R (it asks first). Never part of a sweep:
# _run_all_scripts_v2.R skips this folder.
library(shiny)

NEW_URL         <- "https://alealisousa.shinyapps.io/evo-trait-data/"
FORWARD_SECONDS <- 5      # wait before a deep link is forwarded; 0 = at once
MAX_QUERY_CHARS <- 4000   # a longer query string is not forwarded (the plain link is shown)

# The query string of a request, as a safe suffix of NEW_URL: "" or "?label=X".
# Control characters are removed and a raw space becomes %20; everything else is passed on unchanged.
# (A #fragment never reaches the server, so it is not forwarded.)
forward_suffix <- function(query_string) {
  q <- if (is.null(query_string) || length(query_string) != 1L || is.na(query_string)) "" else as.character(query_string)
  q <- sub("^\\?", "", q)
  q <- gsub("[[:cntrl:]]", "", q)
  q <- gsub(" ", "%20", q, fixed = TRUE)
  if (!nzchar(q) || nchar(q, type = "bytes") > MAX_QUERY_CHARS) return("")
  paste0("?", q)
}

ui <- function(req) {
  target <- paste0(NEW_URL, forward_suffix(req$QUERY_STRING))
  fluidPage(
    tags$head(
      tags$title("Moved: Evo-Trait-Data"),
      if (!identical(target, NEW_URL))
        tags$meta(`http-equiv` = "refresh", content = paste0(FORWARD_SECONDS, ";url=", target))
    ),
    div(style = "max-width: 640px; margin: 4rem auto; font-family: sans-serif; line-height: 1.5;",
      h2("This app has moved"),
      p("The comparative brain-trait data explorer that was called \"Evo-M1 Comparative Brain-Trait Data\" ",
        "is now called ", strong("Evo-Trait-Data: Comparative Brain-Trait Data", .noWS = "after"), "."),
      p("The new address is:"),
      p(tags$a(id = "new_address", href = target, target)),
      if (!identical(target, NEW_URL))
        p(id = "forwarding", paste0("You are being taken to the new address in ", FORWARD_SECONDS,
                                    " seconds. If nothing happens, use the link above.")),
      p("Please update your bookmarks and links. This page is kept only so that old links still lead to the app.")
    )
  )
}

server <- function(input, output, session) {}

shinyApp(ui, server)
