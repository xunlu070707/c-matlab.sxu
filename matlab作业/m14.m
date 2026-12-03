clear;clc
x = -3:0.01:3;
y1 = sin(x);
y2 = cos(x);

plot(x,y1,'r-o')
hold on;
plot(x,y2,'b--s')

xlim([-3,3])
ylim([-2,2])
xlabel('x轴')
ylabel('y轴')
yticks(-2:0.1:2)
title('正弦与余弦函数图像')
hold off;
