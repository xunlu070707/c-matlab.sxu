clear; clc; close all;

I = imread('renwuzaosheng.jpg');
if ndims(I) == 3
    I = rgb2gray(I);
end
I = I(:,:,1);

figure;
imshow(I);
title('请用鼠标点击分界线附近');

[x, y] = ginput(1);
split_row = round(y);

fprintf('你点的位置：列 = %d，行 = %d\n', round(x), split_row);
fprintf('把 split_row 设成 %d 即可\n', split_row);

figure;
imshow(I);
hold on;
plot([1 size(I,2)], [split_row split_row], 'r-', 'LineWidth', 2);
hold off;
title(['红线位置 split\_row = ', num2str(split_row)]);


