# Stage 2 — From frequency labels to measured amplitudes

**Start at Step 1.** Your frequency axis already passes the even- and odd-length checks. Open your own `Work/computeSpectrum.m` and set MATLAB’s Current Folder to `Work`. Add your calculations below your frequency-axis line and above the final `end`. Save after each change. The code blocks below are experiments to run in the **Command Window**; write the function body yourself.

**What you are building:** Given a single channel of samples and its sampling rate, return five outputs in this order: frequency labels `f`, one-sided peak amplitudes `amplitude`, spacing `df`, strongest nonzero frequency `peakHz`, and its height `peakAmplitude`. A frequency and its height occupy the same row in the two output vectors.

## 1. Make a tone with an answer you can predict

Run these lines together. Keep these variables for Steps 2–5.

```matlab
fs = 16;
t = (0:7)'/fs;
x = 0.5*sin(2*pi*4*t);
f = computeSpectrum(x,fs)
```

You generated eight samples of a **4 Hz sine with amplitude 0.5**. Your existing function should print five labels: 0, 2, 4, 6, 8 Hz. Predict which row should eventually have height 0.5. For now request only the first output; MATLAB raises an unassigned-output error if you request a result you haven’t written yet.

## 2. Understand why the raw peak height looks wrong

In the Command Window, inspect `abs(fft(x))`. Count the entries and locate the two largest values. Then inspect `abs(fft(x))/numel(x)`. The peaks should change from 2 to 0.25. Values extremely close to zero are normal.

```text
FFT bin                 0    1    2    3    4    5    6    7
Signed frequency (Hz)   0    2   +4    6   ±8   −6   −4   −2
Normalized magnitude    0    0   .25   0    0    0   .25   0
                                  └──── mirrored pair ─┘
```

**Why two peaks?** A real sine has matching positive- and negative-frequency magnitudes. A one-sided amplitude plot represents that pair with a single peak. Here its height should be 0.25 + 0.25 = **0.5**.

## 3. Build the one-sided amplitude vector

In your function, turn the input vector into a column so row and column inputs give the same output shape. Calculate the normalized FFT magnitudes you explored in Step 2. Keep the first `numel(f)` heights and assign them to `amplitude`. At this intermediate point, save and run:

```matlab
[f, amplitude] = computeSpectrum(x,fs);
disp([f amplitude])
```

You should see **4 Hz beside 0.25**. Now adjust the retained heights. Double each height whose mirror partner was discarded. Leave DC unchanged. For an even sample count, also leave the last height (Nyquist) unchanged. For an odd sample count, double the last height because it has a distinct partner. Use MATLAB’s local help for `mod` if you need a way to distinguish even from odd.

Run the same two lines again. The 4 Hz row should now read **0.5**, and the other heights should be approximately zero. This is one-sided *peak amplitude* with a rectangular window.

## 4. Find the strongest frequency above zero

Search the amplitude vector beginning at its second element, which excludes DC. MATLAB’s `max` can return both a height and its position in the part you searched. Use the height for `peakAmplitude`. Convert that position to a row of the full frequency vector and look up `peakHz`.

```text
Full row         1    2    3    4    5
Frequency (Hz)   0    2    4    6    8
Search position  —    1    2    3    4
```

For this tone the winning search position is 2. Trace that column upward to see which frequency to report. Save, then run:

```matlab
[f, amplitude, df, peakHz, peakAmplitude] = computeSpectrum(x,fs);
disp([df peakHz peakAmplitude])
```

Expected: **2, 4, 0.5**. A reported frequency of 2 Hz with the correct amplitude points to a missing index offset.

## 5. Handle a clip with no tone

A constant input has only DC. Decide how the function will recognize a constant sequence before reporting a winner. Set both peak outputs to `NaN` in that case while still returning the frequency axis and amplitudes. Silence is the same case with DC equal to zero.

```matlab
[~, a, ~, p, h] = computeSpectrum(0.25*ones(8,1),16);
disp([a(1) p h])
```

Expected: **0.25, NaN, NaN**. Repeat with zeros: the first result should become zero.

## 6. Check the endpoints and your project milestone

Run each test from the Command Window after saving. Each assertion is silent when it passes. Read the message if one fails.

```matlab
% Odd length: the highest retained bin still has a partner.
xOdd = 0.5*sin(2*pi*400*(0:8)/900);
[f,a,~,p,h] = computeSpectrum(xOdd,900);
assert(iscolumn(a) && isequal(size(a),size(f)), 'Check output orientation.')
assert(p==400 && abs(h-0.5)<1e-10, 'Check the last odd-length bin.')

% Even length: the Nyquist bin stands alone.
[~,~,~,p,h] = computeSpectrum(0.5*(-1).^(0:7),8000);
assert(p==4000 && abs(h-0.5)<1e-10, 'Check Nyquist scaling.')

% Project target: exactly one second at 8000 samples/s.
fs = 8000;
t = (0:fs-1)'/fs;
[f,a,df,p,h] = computeSpectrum(0.5*sin(2*pi*440*t),fs);
assert(df==1 && p==440 && abs(h-0.5)<1e-10, 'Check the 440 Hz measurement.')
stem(f,a,'.'); xlim([435 445]); xlabel('Frequency (Hz)'); ylabel('Peak amplitude');
disp('Stage 2 checks passed.')
```

**Done when:** you see one peak at 440 Hz with height 0.5, the checks pass, and you can explain why the 4 Hz example needed doubling while the Nyquist example did not. In Stage 3 you will save repeatable checks in your own `verifySpectrum.m`. If stuck, compare only the relevant step with `Answers/computeSpectrum.m` in your local flight pack.

