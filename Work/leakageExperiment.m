%% Compare a bin-centered reference with two intervals of the same WAV.
here = fileparts(mfilename('fullpath'));
[tone,fs] = audioread(fullfile(here,'..','Resources','spectral-leakage-440.5Hz.wav'));
reference = 0.5*sin(2*pi*440*(0:fs-1)'/fs);
signals = {reference, tone(1:fs), tone};
labels = {'440 Hz over 1 s','440.5 Hz over 1 s','440.5 Hz over 2 s'};
notes = {'440 whole cycles','Halfway between bins','881 whole cycles'};
fig = figure('Name','Spectral leakage','Position',[100 100 850 760],'Color','w');
theme(fig,'light');
layout = tiledlayout(fig,3,1);
title(layout,'How observation time changes the measured spectrum');
for trial = 1:3
    [f,a,df,p,h] = computeSpectrum(signals{trial},fs);
    fprintf('%s: spacing %g Hz, peak %g Hz, height %.5f\n',labels{trial},df,p,h);
    nexttile;
    nearby = f>=435 & f<=446;
    stem(f(nearby),a(nearby),'filled','LineWidth',1.4,'Color',[0.02 0.37 0.49]);
    axis([435 446 0 0.56]);
    grid on;
    title(sprintf('%s  |  %g Hz spacing',labels{trial},df));
    text(435.2,0.43,notes{trial});
    ylabel('Peak amplitude');
end
xlabel(layout,'Frequency (Hz)');
% A whole number of cycles places the tone on a bin. With 440.5 cycles,
% the finite record spreads the measured amplitude across neighboring bins.
exportgraphics(fig,fullfile(here,'leakage-comparison.png'),'Resolution',140);

