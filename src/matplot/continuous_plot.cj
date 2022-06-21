package matplot

public func exponweibPlot() {

    fplot({x => exponweibPDF(x, 1.0, 2.0)}, 1.0, 4.0)
    save("./tests/imgs/stats/continuous/exponweib/exponweibpdf.svg", "svg")
    clear()

    fplot({x => exponweibCDF(x, 1.0, 2.0)}, 1.0, 4.0)
    save("./tests/imgs/stats/continuous/exponweib/exponweibcdf.svg", "svg")
    clear()
}

public func exponpowPlot() {

    fplot({x => exponpowPDF(x, 2.0)}, 1.0, 3.0)
    save("./tests/imgs/stats/continuous/exponpow/exponpowpdf.svg", "svg")
    clear()

    fplot({x => exponpowCDF(x, 2.0)}, 1.0, 3.0)
    save("./tests/imgs/stats/continuous/exponpow/exponpowcdf.svg", "svg")
    clear()
}

public func fatiguelifePlot() {

    fplot({x => fatiguelifePDF(x, 2.0)}, 1.0, 10.0)
    save("./tests/imgs/stats/continuous/fatiguelife/fatiguelifepdf.svg", "svg")
    clear()

    fplot({x => fatiguelifeCDF(x, 2.0)}, 1.0, 10.0)
    save("./tests/imgs/stats/continuous/fatiguelife/fatiguelifecdf.svg", "svg")
    clear()
}

public func continuousPlot() {
    exponweibPlot()
    exponpowPlot()
    fatiguelifePlot()
}