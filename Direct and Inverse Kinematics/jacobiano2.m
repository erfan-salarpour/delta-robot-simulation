function [J]=jacobiano2(x,y,z,T1,T2,T3)
    global wb ub wp up sb sp L1 L2
%     T1=deg2rad(T1);
%     T2=deg2rad(T2);
%     T3=deg2rad(T3);
    a=wb-up;
    b=sp/2-sqrt(3)*wb/2;
    c=wp-wb/2;
    
    JT=zeros(3);
    JT(1,1)=L1*((y+a)*sin(T1)-z*cos(T1));
    JT(2,2)=-L1*((sqrt(3)*(x+b)+y+c)*sin(T2)+2*z*cos(T2));
    JT(3,3)=L1*((sqrt(3)*(x-b)-y-c)*sin(T3)-2*z*cos(T3));
    
    Jp=zeros(3);
    Jp(1,1)=x;
    Jp(1,2)=y+a+L1*cos(T1);
    Jp(1,3)=z+L1*sin(T1);
    Jp(2,1)=2*(x+b)-sqrt(3)*L1*cos(T2);
    Jp(2,2)=2*(y+c)-L1*cos(T2);
    Jp(2,3)=2*(z+L1*sin(T2));
    Jp(3,1)=2*(x-b)+sqrt(3)*L1*cos(T3);
    Jp(3,2)=2*(y+c)-L1*cos(T3);
    Jp(3,3)=2*(z+L1*sin(T3));
    
    J=inv(Jp)*JT;
end