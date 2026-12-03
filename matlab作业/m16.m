clear;clc
I = imread(['lena.bmp']);
I15 = imrotate(I,15,'nearest');
I21 = imrotate(I,21,'nearest');
I15_big = imresize(I15,[768,768],'nearest');
I21_big = imresize(I21,[768,768],'nearest');
I15_small = imresize(I15_big,[32,32],'bilinear');
I21_small = imresize(I21_big,[32,32],'bilinear');
subplot(2,2,1);imshow(I15_big);title('旋转15°，放大768×768');
subplot(2,2,2);imshow(I21_big);title('旋转21°，放大768×768');
subplot(2,2,3);imshow(I15_small);title('15°图像缩小32×32');
subplot(2,2,4);imshow(I21_small);title('21°图像缩小32×32');
