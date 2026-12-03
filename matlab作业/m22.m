clear; clc; close all;

I = imread('renwuzaosheng.jpg');
split_row = 640;

if ndims(I) == 3
    J = I;
    for k = 1:3
        ch = I(:,:,k);
        [m,n] = size(ch);
        split_row = min(split_row, m-1);
        top = ch(1:split_row,:);
        bottom = ch(split_row+1:end,:);
        top_den = medfilt2(top, [5 5], 'symmetric');
        bottom_den = imgaussfilt(bottom, 1.5);
        J(:,:,k) = [top_den; bottom_den];
    end
else
    I = I(:,:,1);
    [m,n] = size(I);
    split_row = min(split_row, m-1);
    top = I(1:split_row,:);
    bottom = I(split_row+1:end,:);
    top_den = medfilt2(top, [7 7], 'symmetric');
    bottom_den = imgaussfilt(bottom, 1.5);
    J = [top_den; bottom_den];
end

figure;
subplot(1,2,1);
imshow(I);
title('含噪图像');

subplot(1,2,2);
imshow(J);
title('分区域去噪拼接');