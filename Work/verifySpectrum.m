fs = 8000;
t = (0:fs-1)'/fs;
x = 0.5*sin(2*pi*440*t);
[f,a,df,p,h] = computeSpectrum(x,fs);
assert(df==1 && p==440 && abs(h-0.5)<1e-10);
[~,a,~,p,h] = computeSpectrum(x+0.2*sin(2*pi*880*t),fs);
assert(p==440 && abs(h-0.5)<1e-10 && abs(a(881)-0.2)<1e-10);
[~,~,~,p,h] = computeSpectrum(0.5*sin(2*pi*400*(0:8)'/900),900);
assert(p==400 && abs(h-0.5)<1e-10);
[~,~,~,p,h] = computeSpectrum(0.5*(-1).^(0:7),8000);
assert(p==4000 && abs(h-0.5)<1e-10);
for dc = [0,0.25]
    [~,a,~,p,~] = computeSpectrum(repmat(dc,10,1),10);
    assert(isnan(p) && abs(a(1)-dc)<1e-10);
end
disp("All tests have passed!");