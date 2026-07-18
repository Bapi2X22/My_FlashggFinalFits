#include "TCanvas.h"
#include "RooPlot.h"
#include "RooRealVar.h"
#include "interface/PdfModelBuilder.h"

using namespace RooFit;

void plotExactPowerLaw()
{
    // Same observable as used in the fit
    RooRealVar CMS_hgg_mass("CMS_hgg_mass","m_{#gamma#gamma}",10.,70.);

    PdfModelBuilder builder;
    builder.setObsVar(&CMS_hgg_mass);

    RooAbsPdf *pdf =
        builder.getPowerLawSingle("env_pdf_0_2024_13TeV_pow3",3);

    RooArgSet *pars = pdf->getParameters(CMS_hgg_mass);

    pars->Print("v");

    // Set parameters from fit result
    RooRealVar *f1 =
        (RooRealVar*)pars->find("env_pdf_0_2024_13TeV_pow3_f1");

    RooRealVar *p1 =
        (RooRealVar*)pars->find("env_pdf_0_2024_13TeV_pow3_p1");

    RooRealVar *p2 =
        (RooRealVar*)pars->find("env_pdf_0_2024_13TeV_pow3_p2");

    f1->setVal(0.400924);
    p1->setVal(-0.531501);
    p2->setVal(-0.532010);

    TCanvas *c = new TCanvas("c","c",800,600);

    RooPlot *frame = CMS_hgg_mass.frame();

    pdf->plotOn(frame,LineColor(kBlack));

    pdf->plotOn(frame,
                Components("env_pdf_0_2024_13TeV_pow3_e1"),
                LineColor(kRed),
                LineStyle(kDashed));

    pdf->plotOn(frame,
                Components("env_pdf_0_2024_13TeV_pow3_e2"),
                LineColor(kBlue),
                LineStyle(kDashed));

    frame->Draw();

    c->SaveAs("pow3_exact.pdf");
}
