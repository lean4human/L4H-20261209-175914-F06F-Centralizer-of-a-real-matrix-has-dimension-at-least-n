# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Centralizer of a real matrix has dimension at least n

## Original statement

    For every $n$ and every real $n\times n$ matrix $A$, the centralizer $\mathcal Z(A)=\{F\in\mathbb R^{n\times n}: AF=FA\}$ has real dimension $\dim_{\mathbb R}\mathcal Z(A)\ge n$.

## Source or original work

    Mathesis: koljancic-oblak-2026-nssp-minimum-arcs-problem-1-8, version 3.
    Original manuscript: https://github.com/mathesis-papers/10.5281-zenodo.23904481-the-2n-1-arc-minimum-in-koljancic-oblak-problem-1-8-p-759/blob/c4de2953fd939ca7941edefa7068ca789c97197c/versions/v3/manuscript/note.tex
    Statement location: quote_1: bytes 4244..4306 sha256 1345496f67b293e084d5a302064d2c388a01135d9a391809d46b71e97e6f0d42; quote_2: bytes 3999..4048 sha256 470f92b325d9c2cf6fd7cc86432dffe880910809dab4a1f9cff65a5c2b038f6d
    Mathesis target: mathesis-papers/10.5281-zenodo.23904481-the-2n-1-arc-minimum-in-koljancic-oblak-problem-1-8-p-759/direct-c1aec73a0ff9c52d535ccee9
    Source SHA-256: c282bed3aaaff30635b81d8aaed4267ce34e2737e66cd54f0da1763bba264369
    Target SHA-256: f65f518437df48ccee1a0139166d96e25fed6b1369e9c5083d717af1726dd960
    Public package SHA-256: cfc2a32fc935ab1102bab5f3bb2baef88db584a596baee6468e0c44ec6082966

## Definitions and assumptions

    definitions: $\mathcal Z(A)=\{F\in\mathbb R^{n\times n}: AF=FA\}$, a real linear subspace of matrices.
    
    domains: $n\in\mathbb N$, $A\in\mathbb R^{n\times n}$.
    
    quantifiers: For all $n$ and all real $A$.
    
    assumptions: None.
    
    boundaries: $n=0$ trivially included. Equality holds e.g. for nonderogatory $A$; scalar $A$ gives $n^2$.
    
    nonvacuity: No hypotheses; e.g. $A=0$ gives $\mathcal Z(A)$ of dimension $n^2\ge n$.
    
    prerequisites: Cyclic decomposition of finitely generated torsion modules over the PID $\mathbb R[t]$.
