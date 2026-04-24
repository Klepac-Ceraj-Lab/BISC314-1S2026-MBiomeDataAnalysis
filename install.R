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
        "IRkernel"
    ),
    repos = "https://cloud.r-project.org"
)

IRkernel::installspec(user = TRUE)