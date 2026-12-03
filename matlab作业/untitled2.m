clear all;clc;
a = input('请输入长方形的长：');
b = input('请输入长方形的宽：');
c = input('请输入正方形的边长：');
if a>0 && b>0 && c>0
    s1=a*b;
    s2=c*c;
    s0=abs(s1-s2);
    fprintf('长方形的面积为 %d \n', s1);
    fprintf('正方形的面积为%d \n', s2);
    fprintf('面积之差为%d \n',s0);
else  fprintf('\n输入的边长不合法\n');
    return
end