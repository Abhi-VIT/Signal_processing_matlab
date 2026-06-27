% fftfilt and filter for short and Long Filters
rng("default")
N = 100;
s = 20;
l = 2000;
tfs = 0;
tls = 0;
tfl = 0;
tll = 0;

for kj = 1:N
    x = rand(1,1e6);

    bshrt = rand(1,s);

    tic
    sfs = fftfilt(bshrt, x);
    tfs = tfs+toc/N;

    tic
    sls = filter(bshrt, 1, x);
    tls = tls+toc/N;

    blong = rand(1,l);

    tic
    sfl = fftfilt(blong, x);
    tfl = tfl+toc/N;

    tic
    sll = filter(blong, 1, x);
    tll = tll+toc/N;
end

table(table(1000*[tfs;tls], 1000*[tfl;tll], ...
    RowNames = ["fftfilt" "filter"],VariableNames=[s;l]+"-tap"), ...
    VariableNames="Filter averages (milliseconds)")