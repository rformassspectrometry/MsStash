# Store contents of MS objects as mzTab-M files

The
[`saveMsObject()`](https://rformassspectrometry.github.io/MsStash/reference/saveMsObject.md)
and
[`readMsObject()`](https://rformassspectrometry.github.io/MsStash/reference/saveMsObject.md)
methods with the `MzTabMParam` option enable users to save/load
different type of mass spectrometry (MS) object as a mzTab-M file
in/from a specified folder. This folder, defined with the `path`
parameter, will be created by the
[`saveMsObject()`](https://rformassspectrometry.github.io/MsStash/reference/saveMsObject.md)
function. Writing data to a folder that contains already exported data
will result in an error.

For `MzTabMParam` all data is expected to be exported to mzTab-M file.

To support writing/reading with `MzTabMParam`, the `saveMsData()` and
`readMsData()` methods have to be implemented for the respective class.

See the package vignette for example implementations and details.

## Usage

``` r
MzTabMParam(path = tempdir())
```

## Arguments

- path:

  For `MzTabMParam()`: `character(1)`, defining where the file is going
  to be stored/ should be loaded from. The default is
  `path = tempdir()`.

## Value

For `MzTabMParam()`: a `MzTabMParam` class.
[`saveMsObject()`](https://rformassspectrometry.github.io/MsStash/reference/saveMsObject.md)
does not return anything but saves the object in a mzTab-M file. The
[`readMsObject()`](https://rformassspectrometry.github.io/MsStash/reference/saveMsObject.md)
method returns the restored data as an instance of the class specified
with parameter `object`.

## See also

Other MS object export and import formats.:
[`AlabasterParam()`](https://rformassspectrometry.github.io/MsStash/reference/AlabasterParam.md),
[`PlainTextParam()`](https://rformassspectrometry.github.io/MsStash/reference/PlainTextParam.md)

## Author

Gabriele Tomè, Philippine Louail, Johannes Rainer

## Examples

``` r

## Create a MzTabMParam object
p <- MzTabMParam()
p
#> Object of class:  MzTabMParam 
#>  Parameters:
#>  - path: [1] "/tmp/Rtmpxv4ZDJ"

## For example implementations and details see the package vignette
```
