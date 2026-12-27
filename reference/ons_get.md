# Download data from ONS

This functions is used to find information about data published by the
ONS. `Datasets` are published in unique `versions`, which are
categorized by `edition`. Available datasets are given an `id`. All
available `id` can be viewed with
[`ons_ids()`](https://kvasilopoulos.github.io/onsr/reference/ons_datasets.md).

## Usage

``` r
ons_get(
  id = NULL,
  edition = NULL,
  version = NULL,
  ons_read = getOption("onsr.read"),
  ...
)

ons_get_obs(id = NULL, edition = NULL, version = NULL, ...)
```

## Arguments

- id:

  `[character]` Id that represents a dataset.

- edition:

  `[character]` A subset of the dataset representing a specific time
  period. For some datasets this edition can contain all time periods
  (all historical data). The latest version of this is displayed by
  default.

- version:

  `[character]` A specific instance of the edition at a point in time.
  New versions can be published as a result of corrections, revisions or
  new data becoming available.

- ons_read:

  `[character]`. Reading backend, one of `readr`, `data.table` or
  `vroom`.

- ...:

  Further arguments passed on the methods.

## Value

A tibble with the dataset in tidy format.

## Examples

``` r
# \donttest{
ons_get(id = "cpih01")
#> # A tibble: 55,754 × 7
#>     v4_0 `mmm-yy` Time   `uk-only` Geography      cpih1dim1aggid Aggregate      
#>    <dbl> <chr>    <chr>  <chr>     <chr>          <chr>          <chr>          
#>  1  118. Jan-26   Jan-26 K02000001 United Kingdom CP055          05.5 Tools and…
#>  2  132. Jan-26   Jan-26 K02000001 United Kingdom CP061          06.1 Medical p…
#>  3  131  Jan-26   Jan-26 K02000001 United Kingdom CP092          09.2 Other maj…
#>  4  124. Jan-26   Jan-26 K02000001 United Kingdom CP093          09.3 Other rec…
#>  5  160  Jan-26   Jan-26 K02000001 United Kingdom CP096          09.6 Package h…
#>  6  149. Jan-26   Jan-26 K02000001 United Kingdom CP112          11.2 Accommoda…
#>  7  102. Jan-26   Jan-26 K02000001 United Kingdom CP1232         12.3.2 Other p…
#>  8  146. Jan-26   Jan-26 K02000001 United Kingdom CP0114         01.1.4 Milk, c…
#>  9  107. Jan-26   Jan-26 K02000001 United Kingdom CP054          05.4 Glassware…
#> 10  150. Jan-26   Jan-26 K02000001 United Kingdom CP0122         01.2.2 Mineral…
#> # ℹ 55,744 more rows

# Same dataset but older version
ons_get(id = "cpih01", version = "5")
#> # A tibble: 55,977 × 7
#>     v4_0 `mmm-yy` Time   `uk-only` Geography      cpih1dim1aggid   Aggregate    
#>    <dbl> <chr>    <chr>  <chr>     <chr>          <chr>            <chr>        
#>  1  90.9 Jul-11   Jul-11 K02000001 United Kingdom cpih1dim1G110100 11.1 Caterin…
#>  2  68.7 Feb-98   Feb-98 K02000001 United Kingdom cpih1dim1S10102  01.1.2 Meat  
#>  3  94.9 Mar-12   Mar-12 K02000001 United Kingdom cpih1dim1S80200  08.2.0 Telep…
#>  4  84.9 Aug-93   Aug-93 K02000001 United Kingdom cpih1dim1S120102 12.1.2/3 App…
#>  5 102.  Dec-12   Dec-12 K02000001 United Kingdom cpih1dim1S50200  05.2.0 House…
#>  6  91.4 Apr-91   Apr-91 K02000001 United Kingdom cpih1dim1S90303  09.3.3 Garde…
#>  7   0   Jun-96   Jun-96 K02000001 United Kingdom cpih1dim1S120400 12.4.0 Socia…
#>  8 108.  Mar-03   Mar-03 K02000001 United Kingdom cpih1dim1S50200  05.2.0 House…
#>  9  30.8 May-96   May-96 K02000001 United Kingdom cpih1dim1G20200  02.2 Tobacco 
#> 10  85.3 Jun-99   Jun-99 K02000001 United Kingdom cpih1dim1G50500  05.5 Tools a…
#> # ℹ 55,967 more rows
# }
# \donttest{
# Take only specific observations
ons_get_obs("cpih01", geography = "K02000001", aggregate = "cpih1dim1A0", time = "Oct-11")
#> Fetched 0/0 (limit = 10000, offset = 0) 
#> # A tibble: 0 × 0

# Or can use a wildcard for the time
ons_get_obs("cpih01", geography = "K02000001", aggregate = "cpih1dim1A0", time = "*")
#> Fetched 0/0 (limit = 10000, offset = 0) 
#> # A tibble: 0 × 0

# }
```
