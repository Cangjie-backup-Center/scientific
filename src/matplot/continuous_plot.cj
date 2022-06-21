package matplot

public func exponweibPlot() {
    fplot({x => exponweibPDF(x, 0.5, 2.0)}, 0.01, 3.0).display_name("a = 0.5")
    hold(true)
    fplot({x => exponweibPDF(x, 1.0, 2.0)}, 0.01, 3.0).display_name("a = 1.0")
    fplot({x => exponweibPDF(x, 3.0, 2.0)}, 0.01, 3.0).display_name("a = 3.0")
    hold(false)
    title("Exponweib PDF Plot")
    xlabel("x")
    ylabel("f(x)")
    legend(true)
    save("./tests/imgs/stats/continuous/exponweib/exponweibpdf.svg", "svg")
    clear()

    fplot({x => exponweibCDF(x, 0.5, 2.0)}, 0.01, 3.0).display_name("a = 0.5")
    hold(true)
    fplot({x => exponweibCDF(x, 1.0, 2.0)}, 0.01, 3.0).display_name("a = 1.0")
    fplot({x => exponweibCDF(x, 3.0, 2.0)}, 0.01, 3.0).display_name("a = 3.0")
    hold(false)
    title("Exponweib CDF Plot")
    xlabel("x")
    ylabel("F(x)")
    legend(true)
    save("./tests/imgs/stats/continuous/exponweib/exponweibcdf.svg", "svg")
    clear()
}

public func exponpowPlot() {
    fplot({x => exponpowPDF(x, 1.0)}, 0.01, 2.0).display_name("b = 1.0")
    hold(true)
    fplot({x => exponpowPDF(x, 2.0)}, 0.01, 2.0).display_name("b = 2.0")
    fplot({x => exponpowPDF(x, 3.0)}, 0.01, 2.0).display_name("b = 3.0")
    hold(false)
    title("Exponpow PDF Plot")
    xlabel("x")
    ylabel("f(x)")
    legend(true)
    save("./tests/imgs/stats/continuous/exponpow/exponpowpdf.svg", "svg")
    clear()

    fplot({x => exponpowCDF(x, 1.0)}, 0.01, 2.0).display_name("b = 1.0")
    hold(true)
    fplot({x => exponpowCDF(x, 2.0)}, 0.01, 2.0).display_name("b = 2.0")
    fplot({x => exponpowCDF(x, 3.0)}, 0.01, 2.0).display_name("b = 3.0")
    title("Exponpow CDF Plot")
    xlabel("x")
    ylabel("F(x)")
    legend(true)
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

public func foldnormPlot() {

    fplot({x => foldnormPDF(x, 2.0)}, 0.1, 6.0)
    title("Foldnorm PDF Plot")
    xlabel("x")
    ylabel("FoldnormPDF(x,2.0)")
    save("./tests/imgs/stats/continuous/foldnorm/foldnormpdf.svg", "svg")
    clear()

    fplot({x => foldnormCDF(x, 2.0)}, 0.1, 6.0)
    title("Foldnorm CDF Plot")
    xlabel("x")
    ylabel("FoldnormCDF(x,2.0)")
    save("./tests/imgs/stats/continuous/foldnorm/foldnormcdf.svg", "svg")
    clear()
}

public func genlogisticPlot() {

    fplot({x => genlogisticPDF(x, 2.0)}, 0.1, 6.0)
    title("Genlogistic PDF Plot")
    xlabel("x")
    ylabel("GenlogisticPDF(x,2.0)")
    save("./tests/imgs/stats/continuous/genlogistic/genlogisticpdf.svg", "svg")
    clear()

    fplot({x => genlogisticCDF(x, 2.0)}, 0.1, 6.0)
    title("Genlogistic CDF Plot")
    xlabel("x")
    ylabel("GenlogisticCDF(x,2.0)")
    save("./tests/imgs/stats/continuous/genlogistic/genlogisticcdf.svg", "svg")
    clear()
}

public func gennormPlot() {

    fplot({x => gennormPDF(x, 2.0)}, -3.0, 3.0)
    title("Gennorm PDF Plot")
    xlabel("x")
    ylabel("GennormPDF(x,2.0)")
    save("./tests/imgs/stats/continuous/gennorm/gennormpdf.svg", "svg")
    clear()

    fplot({x => gennormCDF(x, 2.0)}, -3.0, 3.0)
    title("Gennorm CDF Plot")
    xlabel("x")
    ylabel("GennormCDF(x,2.0)")
    save("./tests/imgs/stats/continuous/gennorm/genlogisticcdf.svg", "svg")
    clear()
}

public func genexponPlot() {

    fplot({x => genexponPDF(x, 3.0, 5.0, 7.0)}, 0.01, 1.0).display_name("a = 3.0")
    hold(true)
    fplot({x => genexponPDF(x, 7.0, 5.0, 3.0)}, 0.01, 1.0).display_name("a = 7.0")
    fplot({x => genexponPDF(x, 10.0, 15.0, 5.0)}, 0.01, 1.0).display_name("a = 10.0")
    hold(false)
    ylabel("f(x)")
    save("./tests/imgs/stats/continuous/genexpon/genexponpdf.svg", "svg")
    clear()

    fplot({x => genexponCDF(x, 3.0, 5.0, 7.0)}, 0.01, 1.0).display_name("a = 3.0")
    hold(true)
    fplot({x => genexponCDF(x, 7.0, 5.0, 3.0)}, 0.01, 1.0).display_name("a = 7.0")
    fplot({x => genexponCDF(x, 10.0, 15.0, 5.0)}, 0.01, 1.0).display_name("a = 10.0")
    hold(false)
    ylabel("F(x)")
    save("./tests/imgs/stats/continuous/genexpon/genexponpdf.svg", "svg")
    clear()
}

public func continuousPlot() {
    let f = gcf()
    f.height(f.height() / 2)
    exponweibPlot()
    exponpowPlot()
    fatiguelifePlot()
    foldcauchyPlot()
    foldnormPlot()
    genlogisticPlot()
    gennormPlot()
    genexponPlot()
    f.height(f.height() / 2)
}