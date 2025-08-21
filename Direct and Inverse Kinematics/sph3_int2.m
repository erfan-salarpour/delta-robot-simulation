function [xc,yc,zc]=sph3_int2(A1v,A2v,A3v,r)
    a11=2*(A3v(1)-A1v(1));
    a12=2*(A3v(2)-A1v(2));
    if A3v(3)==A1v(3)
        A3v(3)=A3v(3)*1.00001;
    end
    a13=2*(A3v(3)-A1v(3));
    
    
    a21=2*(A3v(1)-A2v(1));
    a22=2*(A3v(2)-A2v(2));
    if A3v(3)==A2v(3)
        A3v(3)=A3v(3)*1.00001;
    end    
    a23=2*(A3v(3)-A2v(3));
  
    
    b1=-A1v(1)^2-A1v(2)^2-A1v(3)^2+A3v(1)^2+A3v(2)^2+A3v(3)^2;
    b2=-A2v(1)^2-A2v(2)^2-A2v(3)^2+A3v(1)^2+A3v(2)^2+A3v(3)^2;
    
    a1=a11/a13-a21/a23;
    a2=a12/a13-a22/a23;
    a3=b2/a23-b1/a13;
    
    a4=-a2/a1;
    a5=-a3/a1;
    
    a6=(-a21*a4-a22)/a23;
    a7=(b2-a21*a5)/a23;
    
    a=a4^2+1+a6^2;
    b=2*a4*(a5-A1v(1))-2*A1v(2)+2*a6*(a7-A1v(3));
    c=(a5-A1v(1))^2+A1v(2)^2+(a7-A1v(3))^2-r^2;
    
    yc1=(-b+sqrt(b^2-4*a*c))/(2*a);
    yc2=(-b-sqrt(b^2-4*a*c))/(2*a);
    
    xc1=a4*yc1+a5;
    xc2=a4*yc2+a5;
    
    zc1=a6*yc1+a7;
    zc2=a6*yc2+a7;
    
    xc=[xc1;xc2];
    yc=[yc1;yc2];
    zc=[zc1;zc2];
end