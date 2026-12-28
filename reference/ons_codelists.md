# Explore codes and lists

Used to get details about codes and code lists stored by ONS. Codes are
used to provide a common definition when presenting statistics with
related categories. Codes are gathered in code lists, which may change
over time to include new or different codes. The meaning of a code
should not change over time, but new codes may be created where new
meaning is required.

## Usage

``` r
ons_codelists()

ons_codelist(code_id = NULL)

ons_codelist_editions(code_id = NULL)

ons_codelist_edition(code_id = NULL, edition = NULL)
```

## Arguments

- code_id:

  `[character]`. The id of a codelist.

- edition:

  `[character]` A subset of the dataset representing a specific time
  period. For some datasets this edition can contain all time periods
  (all historical data). The latest version of this is displayed by
  default.

## Value

A list or character vector.

## Examples

``` r
# \donttest{
ons_codelists()
#>  [1] "administrative-geography"        "adzuna-jobs-category"           
#>  [3] "age-groups"                      "averages-and-percentiles"       
#>  [5] "build-status"                    "calendar-month"                 
#>  [7] "calendar-years"                  "cause-of-death"                 
#>  [9] "cdid"                            "city-regions"                   
#> [11] "construction-classifications"    "construction-series-type"       
#> [13] "countries"                       "countries-and-territories"      
#> [15] "cpih1dim1aggid"                  "dd-mm"                          
#> [17] "decade"                          "economic-activity"              
#> [19] "england-regions"                 "enterprise-regions"             
#> [21] "enterprises-and-local-units"     "financial-and-calendar-years"   
#> [23] "healthcare-financing-scheme"     "healthcare-function"            
#> [25] "healthcare-provider"             "hours-and-earnings"             
#> [27] "house-sales-and-prices"          "household-reference-person"     
#> [29] "income-type"                     "index-and-year-change"          
#> [31] "life-expectancy-cohort"          "life-expectancy-type"           
#> [33] "local-enterprise-partnership"    "local-health-board"             
#> [35] "measure-of-wellbeing"            "middle-layer-super-output-area" 
#> [37] "mmm"                             "mmm-mmm-yyyy"                   
#> [39] "mmm-yy"                          "nuts"                           
#> [41] "parliamentary-constituencies"    "pedestrians-and-vehicles"       
#> [43] "place-of-death"                  "property-type"                  
#> [45] "quarter"                         "quarterly-index-and-growth-rate"
#> [47] "quarters-months"                 "quintile"                       
#> [49] "recorded-deaths"                 "registration-or-occurrence"     
#> [51] "seasonal-adjustment"             "sector"                         
#> [53] "sex"                             "sexual-orientation"             
#> [55] "ship-and-visit-type"             "shipping-port"                  
#> [57] "sic"                             "sic-unofficial"                 
#> [59] "single-year-of-age"              "sitc"                           
#> [61] "soc"                             "soc"                            
#> [63] "speak-welsh"                     "spend-category"                 
#> [65] "tax-benefit-type"                "trade-direction"                
#> [67] "traffic-camera-area"             "travel-to-work-area"            
#> [69] "two-year-intervals"              "type-of-prices"                 
#> [71] "uk-business-unit"                "uk-only"                        
#> [73] "unit-of-measure"                 "value-deflation"                
#> [75] "week-number"                     "wellbeing-estimate"             
#> [77] "welsh-household-composition"     "working-pattern"                
#> [79] "workplace-or-residence"          "years-quarters-months"          
#> [81] "yyyy"                            "yyyy-qq"                        
#> [83] "yyyy-to-yyyy-yy"                 "yyyy-yy"                        
ons_codelist(code_id = "quarter")
#> $links
#> $links$self
#> $links$self$id
#> [1] "quarter"
#> 
#> $links$self$href
#> [1] "https://api.beta.ons.gov.uk/v1/code-lists/quarter"
#> 
#> 
#> $links$editions
#> $links$editions$href
#> [1] "https://api.beta.ons.gov.uk/v1/code-lists/quarter/editions"
#> 
#> 
#> 

#editions
ons_codelist_editions(code_id = "quarter")
#>   edition label links.self.id
#> 1 one-off             one-off
#>                                                      links.self.href
#> 1 https://api.beta.ons.gov.uk/v1/code-lists/quarter/editions/one-off
#>                                                   links.href
#> 1 https://api.beta.ons.gov.uk/v1/code-lists/quarter/editions
#>                                                                 links.href
#> 1 https://api.beta.ons.gov.uk/v1/code-lists/quarter/editions/one-off/codes
ons_codelist_edition(code_id = "quarter", edition = "one-off")
#> $edition
#> [1] "one-off"
#> 
#> $label
#> [1] ""
#> 
#> $links
#> $links$self
#> $links$self$id
#> [1] "one-off"
#> 
#> $links$self$href
#> [1] "https://api.beta.ons.gov.uk/v1/code-lists/quarter/editions/one-off"
#> 
#> 
#> $links$editions
#> $links$editions$href
#> [1] "https://api.beta.ons.gov.uk/v1/code-lists/quarter/editions"
#> 
#> 
#> $links$codes
#> $links$codes$href
#> [1] "https://api.beta.ons.gov.uk/v1/code-lists/quarter/editions/one-off/codes"
#> 
#> 
#> 
# }
```
