install.packages(
    c(
        "tidyverse", 
        "janitor", 
        "vegan", 
        "tidymodels",
        "ranger",
        "vip", 
        "patchwork", 
        "broom",
        "IRkernel",
        "devtools",
        "caret",
        "randomForest"
    ),
    repos = "https://cloud.r-project.org"
)

IRkernel::installspec(user = TRUE)

devtools::install_github("biobakery/maaslin3")