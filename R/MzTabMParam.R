#' @title Store contents of MS objects as mzTab-M files
#'
#' @name MzTabMParam
#'
#' @aliases MzTabMParam-class
#'
#' @export
#'
#' @family MS object export and import formats.
#'
#' @description
#'
#' The `saveMsObject()` and `readMsObject()` methods with the `MzTabMParam`
#' option enable users to save/load different type of mass spectrometry (MS)
#' object as a mzTab-M file in/from a specified folder.
#' This folder, defined with the `path` parameter, will be created by the
#' `saveMsObject()` function. Writing data to a folder that contains already
#' exported data will result in an error.
#'
#' For `MzTabMParam` all data is expected to be exported to mzTab-M file.
#'
#' To support writing/reading with `MzTabMParam`, the `saveMsData()` and
#' `readMsData()` methods have to be implemented for the respective class.
#'
#' See the package vignette for example implementations and details.
#'
#' @param path For `MzTabMParam()`: `character(1)`, defining where the file
#'   is going to be stored/ should be loaded from. The default is
#'   `path = tempdir()`.
#'
#' @return For `MzTabMParam()`: a `MzTabMParam` class. `saveMsObject()`
#' does not return anything but saves the object in a mzTab-M file. The
#' `readMsObject()` method returns the restored data as an instance of the
#' class specified with parameter `object`.
#'
#' @author Gabriele Tomè, Philippine Louail, Johannes Rainer
#'
#' @importFrom methods new
#'
#' @importClassesFrom ProtGenerics Param
#'
#' @examples
#'
#' ## Create a MzTabMParam object
#' p <- MzTabMParam()
#' p
#'
#' ## For example implementations and details see the package vignette
NULL

#' @noRd
#'
#' @export
setClass("MzTabMParam",
         slots = c(path = "character"),
         contains = "Param",
         prototype = prototype(
             path = character()),
         validity = function(object) {
             msg <- NULL
             if (length(object@path) != 1)
                 msg <- c("'path' has to be a character string of length 1")
             msg
         })

#' @rdname MzTabMParam
#'
#' @export
MzTabMParam <- function(path = tempdir()) {
    new("MzTabMParam", path = path)
}
