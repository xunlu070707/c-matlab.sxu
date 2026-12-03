clear;clc
a = 1;       
num = 1;           
while num <= 6     
    a = a * num;  
    num = num + 0.01;         
end
disp('连乘结果 = ');
disp(a);