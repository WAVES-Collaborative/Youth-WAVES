
<!-- README.md is generated from README.Rmd. Please edit that file -->

# Youth WAVES

Thank you for your collaboration in Youth WAVES, the youth (children and
adolescents) arm of the Wrist Algorithm Verification and Evaluation
Study (WAVES). This branch of the repository contains all the code
needed to run multiple youth-specific wrist algorithms against your raw
data.

## Proposed Flow Diagram

The proposed flow diagram outlines the process for how the validation
data and data pipeline will work with the WAVES team and groups who have
potentially available validation data.

<figure>
<img src="man/figures/WAVES_Diagram.png" alt="Flow Diagram" />
<figcaption aria-hidden="true">Flow Diagram</figcaption>
</figure>

**Full description of the flow diagram coming soon**

## Getting Started

Visit the [Github Pages for
WAVES](https://waves-collaborative.github.io/WAVES/) and click on the
“Get Started” tab.

FIGURE showing the “Get Started” page

## Methods Implemented

| Method                                                                 | MVPA | SED | Steps |
|------------------------------------------------------------------------|------|-----|-------|
| Trost/Chowdhury 2017<sup>1</sup> Random Forest (school-age wrist classifier) | ✔️   | ✔️  | ❌    |
| Trost 2014<sup>2</sup> Regularised Logistic Regression                 | ✔️   | ✔️  | ❌    |
| Hildebrand 2014<sup>3</sup>/2017<sup>4</sup>                           | ✔️   | ✔️  | ❌    |
| Oak<sup>5</sup> (forest; Oak 1.0 and pre-release)                      | ❌   | ❌  | ✔️    |
| Small 2024<sup>6</sup> (stepcount v3.17.0<sup>7</sup>)                 | ❌   | ❌  | ✔️    |
| Step Detection Threshold<sup>8</sup> (SDT)                             | ❌   | ❌  | ✔️    |
| Verisense (Original)<sup>9</sup>                                       | ❌   | ❌  | ✔️    |
| Verisense (Revised)<sup>10</sup>                                       | ❌   | ❌  | ✔️    |

The step-count methods are carried over from the WAVES pipeline and were
developed in adult samples.

## TODO

- Pilot test the Youth WAVES pipeline with the youth algorithms.

  - Trost/Chowdhury 2017 Random Forest
  - Trost 2014 Regularised Logistic Regression
  - Hildebrand 2014/2017 cut-points

## Code of Conduct

Please note that the Youth-WAVES project is released with a
[Contributor Code of Conduct](CODE_OF_CONDUCT.md). By contributing to this
project, you agree to abide by its terms. See also the
[contributing guidelines](.github/CONTRIBUTING.md).

## References for Methods

<div id="refs" class="references csl-bib-body">

<div id="ref-chowdhury2017" class="csl-entry">

<span class="csl-left-margin">1.
</span><span class="csl-right-inline">Chowdhury AK, Tjondronegoro D,
Chandran V, et al. [Ensemble methods for classification of physical
activities from wrist
accelerometry](https://doi.org/10.1249/MSS.0000000000001291). *Medicine
& Science in Sports & Exercise* 2017; 49: 1965–1973.</span>

</div>

<div id="ref-trost2014" class="csl-entry">

<span class="csl-left-margin">2.
</span><span class="csl-right-inline">Trost SG, Zheng Y, Wong W-K.
[Machine learning for activity recognition: Hip versus wrist
data](https://doi.org/10.1088/0967-3334/35/11/2183). *Physiological
Measurement* 2014; 35: 2183–2189.</span>

</div>

<div id="ref-hildebrand2014" class="csl-entry">

<span class="csl-left-margin">3.
</span><span class="csl-right-inline">Hildebrand M, Van Hees VT, Hansen
BH, et al. [Age group comparability of raw accelerometer output from
wrist- and hip-worn
monitors](https://doi.org/10.1249/MSS.0000000000000289). *Medicine &
Science in Sports & Exercise* 2014; 46: 1816.</span>

</div>

<div id="ref-hildebrand2017" class="csl-entry">

<span class="csl-left-margin">4.
</span><span class="csl-right-inline">Hildebrand M, Hansen BH, Hees VT
van, et al. [Evaluation of raw acceleration sedentary thresholds in
children and adults](https://doi.org/10.1111/sms.12795). *Scandinavian
Journal of Medicine & Science in Sports* 2017; 27: 1814–1823.</span>

</div>

<div id="ref-straczkiewicz2023" class="csl-entry">

<span class="csl-left-margin">5.
</span><span class="csl-right-inline">Straczkiewicz M, Huang EJ, Onnela
J-P. [A “one-size-fits-most” walking recognition method for smartphones,
smartwatches, and wearable
accelerometers](https://doi.org/10.1038/s41746-022-00745-z). *npj
Digital Medicine* 2023; 6: 29.</span>

</div>

<div id="ref-small2024" class="csl-entry">

<span class="csl-left-margin">6.
</span><span class="csl-right-inline">Small SR, Chan S, Walmsley R, et
al. [Self-supervised machine learning to characterize step counts from
wrist-worn accelerometers in the UK
biobank](https://doi.org/10.1249/MSS.0000000000003478). *Medicine &
Science in Sports & Exercise* 2024; 56: 1945.</span>

</div>

<div id="ref-chan2026" class="csl-entry">

<span class="csl-left-margin">7.
</span><span class="csl-right-inline">Chan S, Small SR, Acquah A, et al.
*Improved step counting via foundation models for wrist-worn
accelerometers*. Zenodo. Epub ahead of print 15 January 2026. DOI:
[10.5281/zenodo.18255030](https://doi.org/10.5281/zenodo.18255030).</span>

</div>

<div id="ref-ducharme2021" class="csl-entry">

<span class="csl-left-margin">8.
</span><span class="csl-right-inline">Ducharme SW, Lim J, Busa MA, et
al. A Transparent Method for Step Detection Using an Acceleration
Threshold. Epub ahead of print 25 October 2021. DOI:
[10.1123/jmpb.2021-0011](https://doi.org/10.1123/jmpb.2021-0011).</span>

</div>

<div id="ref-gu2017" class="csl-entry">

<span class="csl-left-margin">9.
</span><span class="csl-right-inline">Gu F, Khoshelham K, Shang J, et
al. [Robust and accurate smartphone-based step counting for indoor
localization](https://doi.org/10.1109/JSEN.2017.2685999). *IEEE Sensors
Journal* 2017; 17: 3453–3460.</span>

</div>

<div id="ref-maylor2022" class="csl-entry">

<span class="csl-left-margin">10.
</span><span class="csl-right-inline">Maylor BD, Edwardson CL, Dempsey
PC, et al. Stepping towards More Intuitive Physical Activity Metrics
with Wrist-Worn Accelerometry: Validity of an Open-Source Step-Count
Algorithm. *Sensors*; 22. Epub ahead of print 18 December 2022. DOI:
[10.3390/s22249984](https://doi.org/10.3390/s22249984).</span>

</div>

</div>
