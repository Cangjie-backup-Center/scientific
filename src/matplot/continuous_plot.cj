package matplot

public func exponweibPlot() {

    fplot({x => exponweibPDF(x, 3.0, 2.0)}, 0.5, 3.0)
    title("Exponweib PDF Plot")
    xlabel("x")
    ylabel("ExponweibPDF(x,3.0,2.0)")
    save("./tests/imgs/stats/continuous/exponweib/exponweibpdf.svg", "svg")
    clear()

    fplot({x => exponweibCDF(x, 3.0, 2.0)}, 0.5, 3.0)
    title("Exponweib CDF Plot")
    xlabel("x")
    ylabel("ExponweibCDF(x,3.0,2.0)")
    save("./tests/imgs/stats/continuous/exponweib/exponweibcdf.svg", "svg")
    clear()
}

public func exponpowPlot() {

    fplot({x => exponpowPDF(x, 2.7)}, 0.2, 2.0)
    title("Exponpow PDF Plot")
    xlabel("x")
    ylabel("ExponpowPDF(x,2.7)")
    save("./tests/imgs/stats/continuous/exponpow/exponpowpdf.svg", "svg")
    clear()

    fplot({x => exponpowCDF(x, 2.7)}, 0.2, 2.0)
    title("Exponpow CDF Plot")
    xlabel("x")
    ylabel("ExponpowCDF(x,2.7)")
    save("./tests/imgs/stats/continuous/exponpow/exponpowcdf.svg", "svg")
    clear()
}

public func fatiguelifePlot() {

    fplot({x => fatiguelifePDF(x, 2.0)}, 0.1, 10.0)
    title("Fatiguelife PDF Plot")
    xlabel("x")
    ylabel("FatiguelifePDF(x,2.0)")
    save("./tests/imgs/stats/continuous/fatiguelife/fatiguelifepdf.svg", "svg")
    clear()

    fplot({x => fatiguelifeCDF(x, 2.0)}, 0.1, 10.0)
    title("Fatiguelife CDF Plot")
    xlabel("x")
    ylabel("FatiguelifeCDF(x,2.0)")
    save("./tests/imgs/stats/continuous/fatiguelife/fatiguelifecdf.svg", "svg")
    clear()
}

public func foldcauchyPlot() {

    fplot({x => foldcauchyPDF(x, 2.0)}, 0.1, 10.0)
    title("Foldcauchy PDF Plot")
    xlabel("x")
    ylabel("FoldcauchyPDF(x,2.0)")
    save("./tests/imgs/stats/continuous/foldcauchy/foldcauchypdf.svg", "svg")
    clear()

    fplot({x => foldcauchyCDF(x, 2.0)}, 0.1, 10.0)
    title("Foldcauchy CDF Plot")
    xlabel("x")
    ylabel("FoldcauchyCDF(x,2.0)")
    save("./tests/imgs/stats/continuous/foldcauchy/foldcauchycdf.svg", "svg")
    clear()
}

public func continuousPlot() {
    exponweibPlot()
    exponpowPlot()
    fatiguelifePlot()
    foldcauchyPlot()
}