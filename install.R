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
    )
)

IRkernel::installspec(user = FALSE)