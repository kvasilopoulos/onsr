# ONS Datasets

A grouping of data (editions) with shared dimensions, for example Sex,
Age and Geography, and all published history of this group of data. The
options in these dimensions can change over time leading to separate
editions. For example: Population Estimates for UK, England and Wales,
Scotland and Northern Ireland.

## Usage

``` r
ons_datasets()

ons_ids()
```

## Value

A tibble with the datasets.

## Examples

``` r
# \donttest{
# Find all the information about the data
ons_datasets()
#> # A tibble: 60 × 24
#>    contacts     description      keywords id    last_updated links$editions$href
#>    <list>       <chr>            <list>   <chr> <chr>        <chr>              
#>  1 <df [1 × 3]> Seasonally and … <chr>    well… 2023-12-13T… https://api.beta.o…
#>  2 <df [1 × 3]> Estimates of li… <chr>    well… 2023-12-13T… https://api.beta.o…
#>  3 <df [1 × 3]> Provisional cou… <chr>    week… 2026-07-01T… https://api.beta.o…
#>  4 <df [1 × 3]> Provisional cou… <chr>    week… 2024-01-09T… https://api.beta.o…
#>  5 <df [1 × 3]> Provisional cou… <chr>    week… 2024-01-09T… https://api.beta.o…
#>  6 <df [1 × 3]> Provisional cou… <chr>    week… 2026-07-01T… https://api.beta.o…
#>  7 <df [1 × 3]> Breakdown of ex… <chr>    uk-t… 2026-11-24T… https://api.beta.o…
#>  8 <df [1 × 3]> These data seri… <NULL>   uk-s… 2024-05-16T… https://api.beta.o…
#>  9 <df [1 × 3]> The data contai… <chr>    uk-b… 2022-11-03T… https://api.beta.o…
#> 10 <df [1 × 3]> Experimental da… <NULL>   traf… 2024-06-20T… https://api.beta.o…
#> # ℹ 50 more rows
#> # ℹ 21 more variables: links$latest_version <df[,2]>, $self <df[,1]>,
#> #   $taxonomy <df[,1]>, methodologies <list>, national_statistic <lgl>,
#> #   next_release <chr>, qmi <tibble[,1]>, related_datasets <list>,
#> #   release_frequency <chr>, state <chr>, title <chr>, unit_of_measure <chr>,
#> #   license <chr>, type <chr>, topics <list>, publications <list>,
#> #   is_based_on <df[,2]>, canonical_topic <chr>, subtopics <list>, …

# Just the ids
ons_ids()
#>  [1] "wellbeing-quarterly"                                                             
#>  [2] "wellbeing-local-authority"                                                       
#>  [3] "weekly-deaths-region"                                                            
#>  [4] "weekly-deaths-local-authority"                                                   
#>  [5] "weekly-deaths-health-board"                                                      
#>  [6] "weekly-deaths-age-sex"                                                           
#>  [7] "uk-trade-services-industry-country-service-type"                                 
#>  [8] "uk-spending-on-cards"                                                            
#>  [9] "uk-business-by-enterprises-and-local-units"                                      
#> [10] "traffic-camera-activity"                                                         
#> [11] "trade"                                                                           
#> [12] "tax-benefits-statistics"                                                         
#> [13] "suicides-in-the-uk"                                                              
#> [14] "standardised-illness-ratios-national-statistics-socio-economic-classification-ew"
#> [15] "sexual-orientation-by-region"                                                    
#> [16] "sexual-orientation-by-age-and-sex"                                               
#> [17] "retail-sales-index-large-and-small-businesses"                                   
#> [18] "retail-sales-index-all-businesses"                                               
#> [19] "retail-sales-index"                                                              
#> [20] "regional-gdp-by-year"                                                            
#> [21] "regional-gdp-by-quarter"                                                         
#> [22] "projections-older-people-sex-ratios"                                             
#> [23] "projections-older-people-in-single-households"                                   
#> [24] "output-in-the-construction-industry"                                             
#> [25] "online-job-advert-estimates"                                                     
#> [26] "older-people-sex-ratios"                                                         
#> [27] "older-people-net-internal-migration"                                             
#> [28] "older-people-economic-activity"                                                  
#> [29] "mid-year-pop-est"                                                                
#> [30] "life-expectancy-by-local-authority"                                              
#> [31] "labour-market"                                                                   
#> [32] "index-private-housing-rental-prices"                                             
#> [33] "house-prices-local-authority"                                                    
#> [34] "health-accounts"                                                                 
#> [35] "gva-by-industry-by-local-authority"                                              
#> [36] "generational-income"                                                             
#> [37] "gdp-to-four-decimal-places"                                                      
#> [38] "gdp-by-local-authority"                                                          
#> [39] "faster-indicators-shipping-data"                                                 
#> [40] "cpih01"                                                                          
#> [41] "childrens-wellbeing"                                                             
#> [42] "ashe-tables-9-and-10"                                                            
#> [43] "ashe-tables-7-and-8"                                                             
#> [44] "ashe-tables-3"                                                                   
#> [45] "ashe-tables-27-and-28"                                                           
#> [46] "ashe-tables-26"                                                                  
#> [47] "ashe-tables-25"                                                                  
#> [48] "ashe-tables-20"                                                                  
#> [49] "ashe-tables-11-and-12"                                                           
#> [50] "ashe-table-5"                                                                    
#> [51] "ageing-population-projections"                                                   
#> [52] "ageing-population-estimates"                                                     
#> [53] "TS079"                                                                           
#> [54] "TS078"                                                                           
#> [55] "TS077"                                                                           
#> [56] "TS076"                                                                           
#> [57] "TS075"                                                                           
#> [58] "TS074"                                                                           
#> [59] "TS073"                                                                           
#> [60] "TS072"                                                                           
# }
```
