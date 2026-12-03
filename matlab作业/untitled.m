I = imread(['lena.bmp']);

[M,N] = size(I);
hm = floor(M/2);
hn = floor(N/2);

I1 = I(1:hm,1:hn);
I2 = I(1:hm,hn+1:N);
I3 = I(hm+1:M,1:hn);
I4 = I(hm+1:M,hn+1:N);

I1 = imadd(I1,50);
I2 = imsubtract(I2,45);
I3 = imadd(I3,100);
I4 = imsubtract(I4,90);

subplot(2,2,1); imshow(I1); title('+50');
subplot(2,2,2); imshow(I2); title('-45');
subplot(2,2,3); imshow(I3); title('+100');
subplot(2,2,4); imshow(I4); title('-90');
