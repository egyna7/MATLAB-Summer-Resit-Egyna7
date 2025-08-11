%Nabil Abozaima : egyna7@nottingham.ac.uk 
%% Q1
x = 1.5; 
n= cos(x); 
b= cos(x).^2;
c= 4*x^4 + 2*x^3 + x^2 + x; 
d= exp(sin(x)* cos(x)); 
e= (x+1)*(x-2)*(x^2 - 1)*(x^3)* sin(x);
f= n-b;
g= n-b/c-e;
fprintf('n =%.4f\nb =%.4f\nc =%.4f\nd =%.4f\ne =%.4f\nf =%.4f\ng =%.4f\n',n, b, c, d, e, f, g)  
%% Q2
x= linspace(-pi, pi, 50); 
a= cos(x);
b= sin(x);
c=tan(x); 
d= exp(2*x) - exp(-x) /4; 
for i = 1:50 
fprintf('a%2d =%8.4f b%2d =%8.4f c%2d =%8.4f d%2d =%8.4f\n',i,a(i),i,b(i),i,c(i),i,d(i)) 
end 
plot(x,a) 
plot(c,x) 
avg_a= mean(a);
std_d= std(a);
fprintf('Mean of a =%.4f\nStandard Devation of a =%.4f\n',avg_a,std_d) 
%% Q3a)b)When frequency is lower certain sounds of higher frequencies aren't heard.
y=load('whale.dat'); 
sound(y, 44100)
plot(y)
%% c)d)Based on graph, seems to be three distintive whale calls 
y=load('whale.dat');
Distress = y(512795:663091);
plot(Distress)
sound(Distress, 44100)
Distress_size=size(Distress)
%% f)
Distress = y(512795:663091);
remix = [Distress Distress Distress Distress Distress];
sound(remix,44100) 
%% g)
length = (663091-512795)*5/44100; 
fprintf('Length = %.4f',length)
%% Q5
a = [2 0 1;0 1 2;0 0 1]; 
b = [1 0 2;0 1 0;1 0 5]; 
fprintf('a=\n')
for i= 1:3 
    fprintf('%4d %4d %4d\n', a(i,1), a(i,2), a(i,3)) 
end
fprintf('b=\n')
for i= 1:3 
    fprintf('%4d %4d %4d\n', b(i,1), b(i,2), b(i,3)) 
end 
B = a+b;
C = b*7; 
D = a*b; 
E = a.*b; 
F = a+2.2;
fprintf('B=\n')
disp(B) 
fprintf('C=\n')
disp(C) 
fprintf('D=\n')
disp(D) 
fprintf('E=\n')
disp(E) 
fprintf('F=\n')
disp(F) 
%% Q6 a) 
Time=1100;
Temperature=20;
Humidity=64; 
UV=3;
Time2=1200;
Temperature2 =21;
Humidity2 =60;
UV2=3;
Time3=1300;
Temperature3=23;
Humidity3 =59;
UV3 =4; 
sprintf(['Data Logging Start -12/7/2023\nLocation-Edinburgh\n\nTime %13d\nTemperature %4d C\nHumidity %7d%% \nUV level%7d' ...
    '\n\n\nTime %13d\nTemperature %4d C\nHumidity %7d%%\nUV level%7d' ...
    '\n\n\nTime %13d C\nTemperature %4d\nHumidity %7d%% \nUV level%7d\n\nData logging end'] ...
    ,Time,Temperature,Humidity,UV,Time2,Temperature2,Humidity2,UV2,Time3,Temperature3,Humidity3,UV3) 
%% b)
Time=zeros(1,3);
Temperature=zeros(1,3);
Humidity=zeros(1,3); 
UV=zeros(1,3);
for  i = 1:3
 Time(i)=input(sprintf('Enter Time Reading %d(24hr clock form hrs only):',i));
 Temperature(i)=input(sprintf('Enter temperature reading %d (Celsius):',i));
 Humidity(i)=input(sprintf('Enter Humidity reading %d:',i));
 UV(i)=input(sprintf('Enter UV reading %d:',i));
end 
fprintf('\n\nData Logging Start -12/7/2023\nLocation-Edinburgh\n\n');
for i =1:3
sprintf('Time %11d\nTemperature %4d C\nHumidity %7d%% \nUV level%8d\n\n\n',Time(i),Temperature(i),Humidity(i),UV(i))
end
fprintf('\nData logging end')
%% c) Main limitation of script in current form is that it's not able to plot data such as trends that go along with the date or other variables, furthermore can only take very limited accuracy in terms of time, and temperature from other units e.g Kelvin, would have to be converted manually. Also data must be logged at the end of the day based on the model.  
%% Q7a): 
f0 = 0; 
f1 = 1; 
for i = 1:100
    fibonacci = f1 + f0;
    f0=f1;
    f1=fibonacci;
    disp(fibonacci);
end
%% b)
f0 = 0; 
f1 = 1; 
for i = 1:100
    fibonacci = f1 + f0;
    GoldR = fibonacci/f1;
    f0=f1;
    f1=fibonacci; 
    fibonacci=GoldR;
    disp(GoldR)
end 
%% c)
txtfile= fopen('Fibonacci.txt','w');
fprintf(txtfile, 'This file represents approximation of Golden Ratio based on converging 100xloop');
f0 = 0; 
f1 = 1; 
for i = 1:100
    fibonacci = f1 + f0;
    GoldR = fibonacci/f1;
    f0=f1;
    f1=fibonacci; 
    fibonacci=GoldR;
    disp(GoldR);
    fprintf(txtfile, '\n\n%d Golden Ratio = %.5f',i,GoldR);
end 
fprintf(txtfile, '\n\n Final Golden Ratio = %.5f',GoldR);
fclose(txtfile);
%% d)
txtfile= fopen('Fibonacci2.txt','w');
fprintf(txtfile, 'This file represents approximation of Golden Ratio based on converging 100xloop');
f0 = 0; 
f1 = 1; 
Gold_Ini = 0;
for i = 1:100
    fibonacci = f1 + f0;
    GoldR = fibonacci/f1;
    f0=f1;
    f1=fibonacci;
    if  abs(GoldR-Gold_Ini/Gold_Ini)<0.002
        fprintf(txtfile,'Fibonacci Converged Within 0.2%%, Golden Ratio = %.5f',GoldR);
        break
    else
    fprintf(txtfile, '\n\n%d Golden Ratio = %.5f',i,GoldR);
    end
    Gold_Ini = GoldR;
end 
fprintf(txtfile, '\n\n Final Golden Ratio = %.5f',GoldR);
fclose(txtfile);
%Wasn't able to get this done properly
%% Q8 a)
imread("aon.jpg");
%% b)
imread("aon.jpg");
imshow("aon.jpg") 
%% c) 
aon = imread("aon.jpg");
imshow("aon.jpg"); 
Light=aon(aon<120);
Dark=aon(aon>=120);
%% d)
aon = imread("aon.jpg");
imshow("aon.jpg"); 
[x_len,y_len] = size(aon); 
fprintf('Size of Light array = Rows %d   Columns %d',x_len,y_len)
%% e) 
aon = imread("aon.jpg");
imshow("aon.jpg"); 
[x_len,y_len] = size(aon);
for x_len = 1:size(aon,1)
    for y_len = size(aon,2)
        fprintf('The Brightness of Pixel at (%d,%d) = %d\n\n',x_len,y_len,aon(x_len,y_len))
    end
end
%% f)
aon = imread("aon.jpg");
imshow("aon.jpg"); 
[x_len,y_len] = size(aon);
for x_len = 1:size(aon,1)
    for y_len = 1:size(aon,2)
        fprintf('The Brightness of Pixel at (%d,%d) = %d\n\n',x_len,y_len,aon(x_len,y_len))
    end
end
%% Q9 a)
width = input('Width =   ');
height= input('Height =  '); 
length= input('Length =  '); 
    fprintf('Your box has dimensions: Width = %d, height = %d, length = %d',width,height,length)
    surface_area = (width*height+height*length+length*width)
%% b)     
width = input('Width =   ');
height= input('Height =  '); 
length= input('Length =  '); 
    fprintf('Your box has dimensions: Width = %d, height = %d, length = %d',width,height,length)
%% c)     
width = input('Width =   ');
height= input('Height =  '); 
length= input('Length =  '); 
    fprintf('Your box has dimensions: Width = %d, height = %d, length = %d',width,height,length)
   surface_area = sa(width,length,height); 
    fprintf('/n/nArea of Box = %d ',surface_area)
function surface_area = sa(width,length,height)  
    surface_area = 2*(width*length + length*height + height*width);
end

%% d) 
width = input('Width =   ');
height= input('Height =  '); 
length= input('Length =  '); 
    fprintf('Your box has dimensions: Width = %d, height = %d, length = %d',width,height,length)
   surface_area = sa(width,length,height); 
   volume = vol(width,length,height);
    fprintf('\n\nYour box has a total surface area %d and volume of %d',surface_area,volume)
function volume = vol(width,length,height)
volume = (width*length*height);
end
%% e)
units = input(sprintf('Unit of measurement?'),'s');
width = input('Width =   ');
height= input('Height =  '); 
length= input('Length =  '); 
    fprintf('Your box has dimensions: Width = %ds , height = %ds, length = %ds',width,height,length)
   surface_area = sa(width,length,height); 
   volume = vol(width,length,height);
    fprintf('\n\nYour box has a total surface area %d%s and volume of %d%s',surface_area,units,volume,units)
%% f)
units = input(sprintf('Unit of measurement?'),'s');
height = input('Height =   ');
width= input('Width =  '); 
length= input('Length =  ');
   if height ==12
       width =25;
       length=35;
       strcmp(units,'cm');
fprintf('It is a shoe box!');
   elseif (length == height)&&(width==length)
       fprintf('It is a nice looking cube!') 
   else 
       fprintf('It is just a boring random box :(')
   end
