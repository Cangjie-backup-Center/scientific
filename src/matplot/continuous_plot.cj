package matplot

import special.*

public func besselJPlot() {
    fplot({x => besselJ(x, 0)}, 0.0, 10.0).display_name("n = 0")
    hold(true)
    fplot({x => besselJ(x, 1)}, 0.0, 10.0).display_name("n = 1")
    fplot({x => besselJ(x, 2)}, 0.0, 10.0).display_name("n = 2")
    fplot({x => besselJ(x, 3)}, 0.0, 10.0).display_name("n = 3")
    hold(false)
    title("Bessel function of the first kind")
    xlabel("x")
    ylabel("J_n(x)")
    legend(true)
    save("./tests/imgs/special/besselj.svg", "svg")
    clear()
}

public func alphaPlot() {
    fplot({x => alphaPDF(x, 1.0)}, 0.01, 3.0).display_name("a = 1.0")
    hold(true)
    fplot({x => alphaPDF(x, 2.0)}, 0.01, 3.0).display_name("a = 2.0")
    fplot({x => alphaPDF(x, 3.0)}, 0.01, 3.0).display_name("a = 3.0")
    hold(false)
    title("Alpha PDF plot")
    xlabel("x")
    ylabel("f(x,a)")
    legend(true)
    save("./tests/imgs/stats/continuous/alpha/alphapdf.svg", "svg")
    clear()

    fplot({x => alphaCDF(x, 1.0)}, 0.01, 3.0).display_name("a = 1.0")
    hold(true)
    fplot({x => alphaCDF(x, 2.0)}, 0.01, 3.0).display_name("a = 2.0")
    fplot({x => alphaCDF(x, 3.0)}, 0.01, 3.0).display_name("a = 3.0")
    hold(false)
    title("Alpha CDF plot")
    xlabel("x")
    ylabel("F(x,a)")
    legend(true)
    save("./tests/imgs/stats/continuous/alpha/alphacdf.svg", "svg")
    clear()
}

public func anglitPlot() {
    fplot({x => anglitPDF(x)}, -PI64/4.0, PI64/4.0)
    title("Anglit PDF plot")
    xlabel("x")
    ylabel("f(x)")
    save("./tests/imgs/stats/continuous/anglit/anglitpdf.svg", "svg")
    clear()

    fplot({x => anglitCDF(x)}, -PI64/4.0, PI64/4.0)
    title("Anglit CDF plot")
    xlabel("x")
    ylabel("F(x)")
    save("./tests/imgs/stats/continuous/anglit/anglitcdf.svg", "svg")
    clear()
}

public func arcsinePlot() {
    fplot({x => arcsinePDF(x)}, 0.01, 0.99)
    title("Arcsine PDF plot")
    xlabel("x")
    ylabel("f(x)")
    save("./tests/imgs/stats/continuous/arcsine/arcsinepdf.svg", "svg")
    clear()

    fplot({x => arcsineCDF(x)}, 0.01, 0.99)
    title("Arcsine CDF plot")
    xlabel("x")
    ylabel("F(x)")
    save("./tests/imgs/stats/continuous/arcsine/arcsinecdf.svg", "svg")
    clear()
}

public func argusPlot() {
    fplot({x => argusPDF(x, 1.0)}, 0.01, 0.99).display_name("k = 1.0")
    hold(true)
    fplot({x => argusPDF(x, 2.0)}, 0.01, 0.99).display_name("k = 2.0")
    fplot({x => argusPDF(x, 3.0)}, 0.01, 0.99).display_name("k = 3.0")
    hold(false)
    title("Argus PDF plot")
    xlabel("x")
    ylabel("f(x,k)")
    legend(true)
    save("./tests/imgs/stats/continuous/argus/arguspdf.svg", "svg")
    clear()

    fplot({x => argusCDF(x, 1.0)}, 0.01, 0.99).display_name("k = 1.0")
    hold(true)
    fplot({x => argusCDF(x, 2.0)}, 0.01, 0.99).display_name("k = 2.0")
    fplot({x => argusCDF(x, 3.0)}, 0.01, 0.99).display_name("k = 3.0")
    hold(false)
    title("Argus CDF plot")
    xlabel("x")
    ylabel("F(x,k)")
    legend(true)
    save("./tests/imgs/stats/continuous/argus/arguscdf.svg", "svg")
    clear()
}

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

    fplot({x => fatiguelifePDF(x, 1.0)}, 0.01, 10.0).display_name("b = 1.0")
    hold(true)
    fplot({x => fatiguelifePDF(x, 2.0)}, 0.01, 10.0).display_name("b = 2.0")
    fplot({x => fatiguelifePDF(x, 3.0)}, 0.01, 10.0).display_name("b = 3.0")
    hold(false)
    title("Fatiguelife PDF Plot")
    xlabel("x")
    ylabel("f(x)")
    legend(true)
    save("./tests/imgs/stats/continuous/fatiguelife/fatiguelifepdf.svg", "svg")
    clear()

    fplot({x => fatiguelifeCDF(x, 1.0)}, 0.01, 10.0).display_name("b = 1.0")
    hold(true)
    fplot({x => fatiguelifeCDF(x, 2.0)}, 0.01, 10.0).display_name("b = 2.0")
    fplot({x => fatiguelifeCDF(x, 3.0)}, 0.01, 10.0).display_name("b = 3.0")
    hold(false)
    title("Fatiguelife CDF Plot")
    xlabel("x")
    ylabel("F(x)")
    legend(true)
    save("./tests/imgs/stats/continuous/fatiguelife/fatiguelifecdf.svg", "svg")
    clear()
}

public func foldcauchyPlot() {

    fplot({x => foldcauchyPDF(x, 1.0)}, 0.01, 10.0).display_name("b = 1.0")
    hold(true)
    fplot({x => foldcauchyPDF(x, 2.0)}, 0.01, 10.0).display_name("b = 2.0")
    fplot({x => foldcauchyPDF(x, 3.0)}, 0.01, 10.0).display_name("b = 3.0")
    hold(false)
    title("Foldcauchy PDF Plot")
    xlabel("x")
    ylabel("f(x)")
    legend(true)
    save("./tests/imgs/stats/continuous/foldcauchy/foldcauchypdf.svg", "svg")
    clear()

    fplot({x => foldcauchyCDF(x, 1.0)}, 0.01, 10.0).display_name("b = 1.0")
    hold(true)
    fplot({x => foldcauchyCDF(x, 2.0)}, 0.01, 10.0).display_name("b = 2.0")
    fplot({x => foldcauchyCDF(x, 3.0)}, 0.01, 10.0).display_name("b = 3.0")
    hold(false)
    title("Foldcauchy CDF Plot")
    xlabel("x")
    ylabel("F(x)")
    legend(true)
    save("./tests/imgs/stats/continuous/foldcauchy/foldcauchycdf.svg", "svg")
    clear()
}

public func foldnormPlot() {

    fplot({x => foldnormPDF(x, 1.0)}, 0.01, 6.0).display_name("b = 1.0")
    hold(true)
    fplot({x => foldnormPDF(x, 2.0)}, 0.01, 6.0).display_name("b = 2.0")
    fplot({x => foldnormPDF(x, 3.0)}, 0.01, 6.0).display_name("b = 3.0")
    hold(false)
    title("Foldnorm PDF Plot")
    xlabel("x")
    ylabel("f(x)")
    legend(true)
    save("./tests/imgs/stats/continuous/foldnorm/foldnormpdf.svg", "svg")
    clear()

    fplot({x => foldnormCDF(x, 1.0)}, 0.01, 6.0).display_name("b = 1.0")
    hold(true)
    fplot({x => foldnormCDF(x, 2.0)}, 0.01, 6.0).display_name("b = 2.0")
    fplot({x => foldnormCDF(x, 3.0)}, 0.01, 6.0).display_name("b = 3.0")
    hold(false)
    title("Foldnorm CDF Plot")
    xlabel("x")
    ylabel("F(x)")
    legend(true)
    save("./tests/imgs/stats/continuous/foldnorm/foldnormcdf.svg", "svg")
    clear()
}

public func genlogisticPlot() {

    fplot({x => genlogisticPDF(x, 5.0)}, 0.01, 6.0).display_name("b = 5.0")
    hold(true)
    fplot({x => genlogisticPDF(x, 10.0)}, 0.01, 6.0).display_name("b = 10.0")
    fplot({x => genlogisticPDF(x, 15.0)}, 0.01, 6.0).display_name("b = 15.0")
    hold(false)
    title("Genlogistic PDF Plot")
    xlabel("x")
    ylabel("f(x)")
    legend(true)
    save("./tests/imgs/stats/continuous/genlogistic/genlogisticpdf.svg", "svg")
    clear()

    fplot({x => genlogisticCDF(x, 5.0)}, 0.01, 6.0).display_name("b = 5.0")
    hold(true)
    fplot({x => genlogisticCDF(x, 10.0)}, 0.01, 6.0).display_name("b = 10.0")
    fplot({x => genlogisticCDF(x, 15.0)}, 0.01, 6.0).display_name("b = 15.0")
    hold(false)
    title("Genlogistic CDF Plot")
    xlabel("x")
    ylabel("F(x)")
    legend(true)
    save("./tests/imgs/stats/continuous/genlogistic/genlogisticcdf.svg", "svg")
    clear()
}

public func gennormPlot() {

    fplot({x => gennormPDF(x, 1.0)}, -3.0, 3.0).display_name("b = 1.0")
    hold(true)
    fplot({x => gennormPDF(x, 2.0)}, -3.0, 3.0).display_name("b = 2.0")
    fplot({x => gennormPDF(x, 3.0)}, -3.0, 3.0).display_name("b = 3.0")
    hold(false)
    title("Gennorm PDF Plot")
    xlabel("x")
    ylabel("f(x)")
    legend(true)
    save("./tests/imgs/stats/continuous/gennorm/gennormpdf.svg", "svg")
    clear()

    fplot({x => gennormCDF(x, 1.0)}, -3.0, 3.0).display_name("b = 1.0")
    hold(true)
    fplot({x => gennormCDF(x, 2.0)}, -3.0, 3.0).display_name("b = 2.0")
    fplot({x => gennormCDF(x, 3.0)}, -3.0, 3.0).display_name("b = 3.0")
    hold(false)
    title("Gennorm CDF Plot")
    xlabel("x")
    ylabel("F(x)")
    legend(true)
    save("./tests/imgs/stats/continuous/gennorm/gennormcdf.svg", "svg")
    clear()
}

public func genexponPlot() {

    fplot({x => genexponPDF(x, 3.0, 5.0, 7.0)}, 0.01, 1.0).display_name("a = 3.0")
    hold(true)
    fplot({x => genexponPDF(x, 5.0, 5.0, 5.0)}, 0.01, 1.0).display_name("a = 5.0")
    fplot({x => genexponPDF(x, 7.0, 9.0, 11.0)}, 0.01, 1.0).display_name("a = 7.0")
    hold(false)
    ylabel("f(x)")
    save("./tests/imgs/stats/continuous/genexpon/genexponpdf.svg", "svg")
    clear()

    fplot({x => genexponCDF(x, 3.0, 5.0, 7.0)}, 0.01, 1.0).display_name("a = 3.0")
    hold(true)
    fplot({x => genexponCDF(x, 5.0, 5.0, 5.0)}, 0.01, 1.0).display_name("a = 5.0")
    fplot({x => genexponCDF(x, 7.0, 9.0, 11.0)}, 0.01, 1.0).display_name("a = 7.0")
    hold(false)
    ylabel("F(x)")
    save("./tests/imgs/stats/continuous/genexpon/genexponcdf.svg", "svg")
    clear()
}

public func gumbel_lPlot() {

    fplot({x => gumbel_lPDF(x)}, -6.0, 3.0)
    hold(true)
    title("Gumbel_l PDF Plot")
    xlabel("x")
    ylabel("f(x)")
    legend(true)
    save("./tests/imgs/stats/continuous/gumbel_l/gumbel_lpdf.svg", "svg")
    clear()

    fplot({x => gumbel_lCDF(x)}, -6.0, 3.0)
    hold(true)
    title("Gumbel_l CDF Plot")
    xlabel("x")
    ylabel("F(x)")
    legend(true)
    save("./tests/imgs/stats/continuous/gumbel_l/gumbel_lcdf.svg", "svg")
    clear()
}

public func gumbel_rPlot() {

    fplot({x => gumbel_rPDF(x)}, -3.0, 6.0)
    hold(true)
    title("Gumbel_r PDF Plot")
    xlabel("x")
    ylabel("f(x)")
    legend(true)
    save("./tests/imgs/stats/continuous/gumbel_r/gumbel_rpdf.svg", "svg")
    clear()

    fplot({x => gumbel_rCDF(x)}, -3.0, 6.0)
    hold(true)
    title("Gumbel_r CDF Plot")
    xlabel("x")
    ylabel("F(x)")
    legend(true)
    save("./tests/imgs/stats/continuous/gumbel_r/gumbel_rcdf.svg", "svg")
    clear()
}


public func genextremePlot() {

    fplot({x => genextremePDF(x, -0.1)}, -1.99, 6.0).display_name("a = -0.1")
    hold(true)
    fplot({x => genextremePDF(x, -0.2)}, -1.99, 6.0).display_name("a = -0.2")
    fplot({x => genextremePDF(x, -0.5)}, -1.99, 6.0).display_name("a = -0.5")
    hold(false)
    title("Genextreme PDF Plot")
    xlabel("x")
    ylabel("f(x)")
    legend(true)
    save("./tests/imgs/stats/continuous/genextreme/genextremepdf.svg", "svg")
    clear()

    fplot({x => genextremeCDF(x, -0.1)}, -1.99, 6.0).display_name("a = -0.1")
    hold(true)
    fplot({x => genextremeCDF(x, -0.2)}, -1.99, 6.0).display_name("a = -0.2")
    fplot({x => genextremeCDF(x, -0.5)}, -1.99, 6.0).display_name("a = -0.5")
    hold(false)
    title("Genextreme CDF Plot")
    xlabel("x")
    ylabel("F(x)")
    legend(true)
    save("./tests/imgs/stats/continuous/genextreme/genextremecdf.svg", "svg")
    clear()
}


public func gengammaPlot() {

    fplot({x => gengammaPDF(x, 5.0, -3.0)}, 0.2, 1.5).display_name("a = 5.0")
    hold(true)
    fplot({x => gengammaPDF(x, 3.0, -1.0)}, 0.2, 1.5).display_name("a = 3.0")
    fplot({x => gengammaPDF(x, 1.0, 3.0)},  0.2, 1.5).display_name("a = 1.0")
    hold(false)
    title("Gengamma PDF Plot")
    xlabel("x")
    ylabel("f(x)")
    legend(true)
    save("./tests/imgs/stats/continuous/gengamma/gengammapdf.svg", "svg")
    clear()

    fplot({x => gengammaCDF(x, 5.0, -3.0)}, 0.2, 1.5).display_name("a = 5.0")
    hold(true)
    fplot({x => gengammaCDF(x, 3.0, -1.0)}, 0.2, 1.5).display_name("a = 3.0")
    fplot({x => gengammaCDF(x, 1.0, 3.0)},  0.2, 1.5).display_name("a = 1.0")
    hold(false)
    title("Gengamma CDF Plot")
    xlabel("x")
    ylabel("F(x)")
    legend(true)
    save("./tests/imgs/stats/continuous/gengamma/gengammacdf.svg", "svg")
    clear()
}

public func genhalflogisticPlot() {

    fplot({x => genhalflogisticPDF(x, 0.5)}, 0.01, 1.99).display_name("a = 0.5")
    hold(true)
    fplot({x => genhalflogisticPDF(x, 1.0)}, 0.01, 0.99).display_name("a = 1.0")
    fplot({x => genhalflogisticPDF(x, 2.0)}, 0.01, 0.49).display_name("a = 2.0")
    hold(false)
    title("Genhalflogistic PDF Plot")
    xlabel("x")
    ylabel("f(x)")
    legend(true)
    save("./tests/imgs/stats/continuous/genhalflogistic/genhalflogisticpdf.svg", "svg")
    clear()

    fplot({x => genhalflogisticCDF(x, 0.5)}, 0.01, 1.99).display_name("a = 0.5")
    hold(true)
    fplot({x => genhalflogisticCDF(x, 1.0)}, 0.01, 0.99).display_name("a = 1.0")
    fplot({x => genhalflogisticCDF(x, 2.0)}, 0.01, 0.49).display_name("a = 2.0")
    hold(false)
    title("Genhalflogistic CDF Plot")
    xlabel("x")
    ylabel("F(x)")
    legend(true)
    save("./tests/imgs/stats/continuous/genhalflogistic/genhalflogisticcdf.svg", "svg")
    clear()
}

public func gilbratPlot() {

    fplot({x => gilbratPDF(x)}, 0.01, 10.0)
    hold(true)
    title("gilbrat PDF Plot")
    xlabel("x")
    ylabel("f(x)")
    legend(true)
    save("./tests/imgs/stats/continuous/gilbrat/gilbratpdf.svg", "svg")
    clear()

    fplot({x => gilbratCDF(x)}, 0.01, 10.0)
    hold(true)
    title("gilbrat CDF Plot")
    xlabel("x")
    ylabel("F(x)")
    legend(true)
    save("./tests/imgs/stats/continuous/gilbrat/gilbratcdf.svg", "svg")
    clear()
}


public func gompertzPlot() {

    fplot({x => gompertzPDF(x, 1.0)}, 0.01, 10.0).display_name("a = 1.0")
    hold(true)
    fplot({x => gompertzPDF(x, 3.0)}, 0.01, 10.0).display_name("a = 3.0")
    fplot({x => gompertzPDF(x, 5.0)}, 0.01, 10.0).display_name("a = 5.0")
    hold(false)
    title("Gompertz PDF Plot")
    xlabel("x")
    ylabel("f(x)")
    legend(true)
    save("./tests/imgs/stats/continuous/gompertz/gompertzpdf.svg", "svg")
    clear()

    fplot({x => gompertzCDF(x, 1.0)}, 0.01, 10.0).display_name("a = 1.0")
    hold(true)
    fplot({x => gompertzCDF(x, 3.0)}, 0.01, 10.0).display_name("a = 3.0")
    fplot({x => gompertzCDF(x, 5.0)}, 0.01, 10.0).display_name("a = 5.0")
    hold(false)
    title("Gompertz CDF Plot")
    xlabel("x")
    ylabel("F(x)")
    legend(true)
    save("./tests/imgs/stats/continuous/gompertz/gompertzcdf.svg", "svg")
    clear()
}


public func continuousPlot() {
    let f = gcf()
    f.height(f.height() / 2)
    // besselJPlot()
    alphaPlot()
    anglitPlot()
    arcsinePlot()
    argusPlot()
    // exponweibPlot()
    // exponpowPlot()
    // fatiguelifePlot()
    // foldcauchyPlot()
    // foldnormPlot()
    // genlogisticPlot()
    // gennormPlot()
    // genexponPlot()
    // genextremePlot()
    // gumbel_lPlot()
    // gumbel_rPlot()
    // gengammaPlot()
    // genhalflogisticPlot()
    // gilbratPlot()
    // gompertzPlot()
    f.height(f.height() / 2)
}