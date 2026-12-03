I = imread(['lena.bmp' ]);
if ndims(I) == 3
    I = rgb2gray(I);
end
I = I(:,:,1);
[m,n] = size(I);
w = floor(n/3);
A = I(:,1:w);
B = I(:,w+1:2*w);
C = I(:,2*w+1:3*w);
B = fliplr(B);
C = flipud(C);
J = [A B C];
O = I(:,1:3*w);

figure;
subplot(1,2,1);
imshow(O);
title('原图');

subplot(1,2,2);
imshow(J);
title('处理后拼接图');