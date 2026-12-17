%% Measure both channels over the two one-second intervals.
here = fileparts(mfilename('fullpath'));
[data,fs] = audioread(fullfile(here,'..','Resources','stereo-channel-test.wav'));
expectedHz = [440 880; 660 NaN];
expectedHeight = [0.5 0.35; 0.4 NaN];
figure('Name','Stereo recording');
tiledlayout(2,2);
for ch = 1:2
    for segment = 1:2
        startTime = segment-1;
        [t,clip,f,a,df,p,h] = analyzeClip(data,fs,ch,startTime,segment);
        assert(numel(clip)==fs && df==1 && t(1)==startTime);
        assert(isequaln(p,expectedHz(ch,segment)));
        if isnan(p)
            assert(isnan(h) && abs(a(1)-0.25)<1e-4);
            result = 'DC only';
        else
            assert(abs(h-expectedHeight(ch,segment))<1e-4);
            result = sprintf('%g Hz, amplitude %.4f',p,h);
        end
        fprintf('Channel %d, %d to %d s: %s, %d samples, %g Hz spacing\n', ...
            ch,startTime,segment,result,numel(clip),df);
        nexttile;
        plot(f,a);
        xlim([-10 1100]);
        ylim([0 0.55]);
        title(sprintf('Channel %d, %d to %d s: %s',ch,startTime,segment,result));
        xlabel('Frequency (Hz)');
        ylabel('Peak amplitude');
    end
end

%% Inspect the first 10 ms of the first channel.
figure('Name','First channel');
plot((0:80)/fs,data(1:81,1));
xlabel('Time (s)');
ylabel('Amplitude');
title('First 10 ms of channel 1');
