%% Stage 3 | Can you trust the measurements from your Stage 2 function?
% Work in this script after computeSpectrum returns all five outputs.
% Each %% section is one experiment. Write your code below each TODO.
% For each case: generate samples, call your function, then check the result.
% Run the whole script from Work at the end. MATLAB stops at a failed assert.
% A passing assert is silent. Give each check a message that names the case.

%% 1. Check a tone whose frequency AND amplitude you know
% Generate exactly 8000 samples of a 440 Hz sine at fs = 8000, amplitude 0.5.
% The time vector begins at 0; the last time should be 7999/8000 seconds.
% TODO: Check the bin spacing, strongest frequency, and its amplitude.
% Expect 1 Hz, 440 Hz, and 0.5. For an amplitude check use a tolerance:
% example pattern: assert(abs(measured-expected) < 1e-10,'Describe the case')
% Replace measured and expected with your own values before running.

%% 2. Can your analyzer see a quieter tone beside a louder one?
% Add an 880 Hz sine of amplitude 0.2 to the first tone, using the same times.
% TODO: Check both heights in the returned spectrum as well as the winner.
% Expect 0.5 at 440 Hz and 0.2 at 880 Hz. The winner should still be 440 Hz.
% Hint: look up the rows using the returned frequency vector.

%% 3. Check the last bin for odd and even sample counts
% Case A: 9 samples at 900 Hz, 400 Hz sine of amplitude 0.5.
% Case B: 8 samples at 8000 Hz, alternating +0.5 and -0.5.
% TODO: Make each input and check its last frequency and peak height.
% Expected (Hz, height): A = (400, 0.5); B = (4000, 0.5).
% Why two tests? Only case A has a distinct mirror partner at its last bin.

%% 4. Check silence and a constant offset
% Try ten zeros, then ten values all equal to 0.25. Use fs = 10.
% TODO: Check the DC height and the absence of a nonzero-frequency peak.
% Expect DC heights 0 and 0.25 respectively. Both peak outputs should be NaN.
% Hint: use isnan to check a missing measurement.

%% 5. Prove your checks can fail
% Temporarily change one expected amplitude from 0.5 to 0.6. Run the script.
% The corresponding assertion should stop it. Restore 0.5 and run again.
% TODO: Print a success message only after all assertions pass.
% Done when the restored script passes from a fresh workspace.
