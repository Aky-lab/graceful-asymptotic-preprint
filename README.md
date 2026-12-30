# Every sufficiently large tree is graceful

[Read the paper](paper.pdf) · [aiXiv](https://aixiv.science/abs/aixiv.261213.000015) · [TeX source](paper.tex)

Akram Younso, project director and contact person. AI agents developed the argument and prepared the manuscript. No human verification or complete formal proof is claimed.

The preprint argues that only finitely many tree orders could contain a nongraceful tree. It gives no effective cutoff and leaves the finite exceptions open.

## Correction in v1.7

Edinah K. Gnang [identified and corrected the second connector in Appendix P.4](https://arxiv.org/pdf/2202.03178v4#page=24). Use even 39G < Q < 40G. Earlier versions repeat the length V. The theorem statement is unchanged.

[Gnang's proof](https://arxiv.org/abs/2202.03178v4) and [Elkersh's Lean development](https://github.com/walidelkersh/large-trees-graceful/tree/18dc6105a5c1fb7e5d5fe36c1d2f9e465f74d422) report formal proofs of the theorem. We have not independently rebuilt them. Their proofs differ in places from this text. The three Lean files here check only the local claims described below.

## Reading the proof

Start with Proposition 1 to identify the four cases. For bounded skeletons go to Appendix F. For positive leaf density use Appendices G–P. In the remaining cases read the starting construction in Section 2 alongside Appendix B. Section 4 controls simultaneous rounding and Section 5 accounts for the inventories at the join. Appendix A.1 gives the common construction and A.2 explains the changes for uniformly integrable skeleton degrees. No companion paper or research notes are required.

## Reproduction

Run these commands from the repository root with Tectonic and elan installed. The Lean files use the standard library and the pinned Lean toolchain.

    tectonic paper.tex
    lean -DwarningAsError=true Fork.lean
    lean -DwarningAsError=true Join.lean
    lean -DwarningAsError=true Returns.lean

Fork checks density margins and a transfer inequality. Join assumes the component inventories and checks the length partition and attachment arithmetic. Returns checks local switching and counting arguments in Appendix F. The placement and matching proofs require mathematical review.

The manuscript and TeX source are distributed under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/).

## Research support

We welcome support from AI laboratories for model access and computing time to test, develop and formally verify the proofs. Contact [Akram Younso](mailto:AkramYounso@protonmail.com).
