# Signal Processing MATLAB Experiments

This repository contains a collection of MATLAB scripts demonstrating fundamental concepts and algorithms in Digital Signal Processing (DSP). These scripts serve as practical experiments and practice files for understanding signals, systems, and various transformations.

## Table of Contents

- [Overview](#overview)
- [List of Experiments & Scripts](#list-of-experiments--scripts)
- [Prerequisites](#prerequisites)
- [How to Run](#how-to-run)
- [Topics Covered](#topics-covered)

## Overview

The scripts in this repository implement basic to intermediate signal processing operations. They are designed to compute mathematical transformations, plot signal responses (amplitude, phase, magnitude), and compare custom implementations (like manual DFT calculations) with MATLAB's built-in functions.

## List of Experiments & Scripts

Here is a summary of the key MATLAB files included in this repository:

*   **`experiment2_Abhishek_kumar.m` & `experiment2_sachin_mathuria.m`**
    *   **Aim:** Compute the linear convolution of two discrete signals.
    *   **Features:** Takes user input for sequences, computes convolution using `conv()`, and plots the input and output sequences using `stem()`.
*   **`Experiment3_Abhishek_kumar.m`**
    *   **Aim:** Compute the Discrete Fourier Transform (DFT) and Inverse DFT (IDFT) of a given signal without using built-in functions.
    *   **Features:** Implements the DFT and IDFT mathematical formulas directly using loops. Plots the input sequence, magnitude response, phase response, and the reconstructed IDFT sequence.
*   **`Experiment4_Abhishek_Kumar.m`**
    *   **Aim:** Compute DFT/IDFT manually and compare the results using MATLAB's built-in `fft()` and `ifft()` functions.
    *   **Features:** A comprehensive script that shows both manual computation and built-in function usage, plotting amplitude and phase spectra for both.
*   **`Experiment_5.m`**
    *   **Aim:** Execution of the Overlap-Add method for block convolution.
    *   **Features:** Uses `fftfilt()` to perform block filtering on an input sequence given a set of filter coefficients.
*   **`Lab_Fat_SP.m` & `Lab_Fat_Practice_Full.m`**
    *   **Aim:** Comprehensive practice scripts covering a wide range of topics for lab evaluations.
    *   **Features:** These files contain multiple sections (separated by `%%`) covering:
        1. Generation of Continuous-Time and Discrete-Time Elementary Signals (Sine, Cosine, Exponential, Unit Step, Impulse).
        2. Continuous-Time and Discrete-Time Linear Convolution.
        3. System Response (Cascaded and Parallel configurations).
        4. Circular Convolution.
        5. Direct Computation of DFT vs. FFT.
        6. Image Analysis (Frequency Response of an Image using 2D FFT - `fft2` and `fftshift`).
*   **`lab12sept2025.m` & `lab19sept2025part*.m`**
    *   **Aim:** Date-specific lab exercises.
    *   **Features:** E.g., `lab12sept2025.m` demonstrates continuous-time convolution approximation using numerical integration for exponential signals.

## Topics Covered

- **Signal Generation:** Continuous and Discrete (Unit step, Impulse, Sinusoidal, Exponential).
- **Convolution:** Linear Convolution, Circular Convolution, Block Convolution (Overlap-Add).
- **Transforms:** DFT, IDFT, FFT, IFFT.
- **System Analysis:** LTI Systems, Cascade and Parallel Responses.
- **Image Processing Basics:** 2D Fast Fourier Transform for frequency domain analysis of images.

## Prerequisites

To run these scripts, you will need:
- [MATLAB](https://www.mathworks.com/products/matlab.html) installed on your system.
- Basic understanding of MATLAB syntax and Signal Processing concepts.
- The Image Processing Toolbox (optional, but required for image analysis sections like `imread` and `imshow`).

## How to Run

1. Clone or download this repository to your local machine.
2. Open MATLAB and navigate to the directory containing the cloned files.
3. Open any script (e.g., `Lab_Fat_Practice_Full.m`) in the MATLAB editor.
4. Click the **Run** button or type the name of the script in the Command Window (e.g., `Lab_Fat_Practice_Full`).
5. For scripts containing sections (marked with `%%`), you can run individual sections using the **Run Section** button in the MATLAB editor.
6. Some scripts prompt for user input (e.g., `Enter the input sequence`). Provide sequences in vector format, like `[1 2 3 4]`.