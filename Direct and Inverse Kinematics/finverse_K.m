function [Tit1,Tit2,Tit3]=finverse_K(x,y,z)

global wb up sp wp L1 L2
a=wb-up;
b=sp/2-sqrt(3)/2*wb;
c=wp-1/2*wb;

E1=2*L1*(y+a);
F1=2*z*L1;
G1=x^2+y^2+z^2+a^2+L1^2+2*a*y-L2^2;

E2=-L1*(sqrt(3)*(x+b)+y+c);
F2=2*z*L1;
G2=x^2+y^2+z^2+b^2+c^2+L1^2+2*(x*b+y*c)-L2^2;

E3=L1*(sqrt(3)*(x-b)-y-c);
F3=2*z*L1;
G3=x^2+y^2+z^2+b^2+c^2+L1^2+2*(-x*b+y*c)-L2^2;

t1=(-F1-sqrt(E1^2+F1^2-G1^2))/(G1-E1);
t2=(-F2-sqrt(E2^2+F2^2-G2^2))/(G2-E2);
t3=(-F3-sqrt(E3^2+F3^2-G3^2))/(G3-E3);

Tit1=2*atan(t1);
Tit2=2*atan(t2);
Tit3=2*atan(t3);

end