function [xcf,ycf,zcf]=fdirect_K(Tit1,Tit2,Tit3)

    global wb ub wp up sb sp L1 L2
    Tit1=deg2rad(Tit1);
    Tit2=deg2rad(Tit2);
    Tit3=deg2rad(Tit3);
    A1v=[0;
        (-wb -L1*cos(Tit1) +up);
        (-L1*sin(Tit1))];

    A2v=[sqrt(3)/2*(wb+L1*cos(Tit2))-sp/2;
         1/2*(wb+L1*cos(Tit2))-wp;
         -L1*sin(Tit2)];

    A3v=[-sqrt(3)/2*(wb+L1*cos(Tit3))+sp/2;
         1/2*(wb+L1*cos(Tit3))-wp;
         -L1*sin(Tit3)]; 


    [xc,yc,zc]=sph3_int2(A1v,A2v,A3v,L2);

    if zc(1)<0
        xcf=xc(1);
        ycf=yc(1);
        zcf=zc(1);
    else
        xcf=xc(2);
        ycf=yc(2);
        zcf=zc(2);
    end


end