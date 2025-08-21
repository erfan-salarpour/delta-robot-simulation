clear all
close all
clc

% Parameter definition
global wb ub wp up sb sp L1 L2
sb=567;             % Base platform side length
sp=76;              % Moving platform side length
wb=sqrt(3)*sb/6;
ub=sqrt(3)*sb/3;
wp=sqrt(3)*sp/6;
up=sqrt(3)*sp/3;
L1=524;             % Upper arm length
L2=1244;            % Lower arm length


%% Workspace
n=200; % number of points in the meshgrid, the larger it is the smoother the graph will be
[x, y, z] = meshgrid(linspace(-1500,1500,n),linspace(-1500,1500,n),linspace(-2000,-200,n));

f=[];
for xp=1:n
    for yp=1:n
        for zp=1:n
            [Tit1,Tit2,Tit3]=finverse_K(x(xp,yp,zp),y(xp,yp,zp),z(yp,xp,zp));
            if or(or(real(Tit1)>pi()/2,or(real(Tit2)>pi()/2,real(Tit3)>pi()/2))...
                    ,or(or(real(Tit1)<-pi()/6,or(real(Tit2)<-pi()/6,real(Tit3)<-pi()/6)),...
                    or(imag(Tit1)~=0,or(imag(Tit2)~=0,imag(Tit3)~=0))))
                f(xp,yp,zp)=-1;
            else
                f(xp,yp,zp)=1;
            end
        end
    end
end


[faces,verts] = isosurface(x, y, z, f, 0);
p1=patch('Vertices', verts, 'Faces', faces, 'FaceColor','k','edgecolor','none', 'FaceAlpha', 0.2);
grid on
box on
view(3)

%% Manipulability Ellipses in the xy plane
z=-1200; % Height
% Points where we will compute the Jacobian
X=[0]; Y=[0];
for r=100:100:1500
    if r>=500
        a=15;
    elseif r==100
        a=45;
    else
        a=30;
    end
    for ang=0:a:360
        X(end+1)=r*cos(deg2rad(ang));
        Y(end+1)=r*sin(deg2rad(ang));
    end
end
N=length(X);
for i=1:N
    for j=1        
        [T1,T2,T3]=finverse_K(X(i),Y(i),z);
        if (isreal(T1)==1)&&(isreal(T2)==1)&&(isreal(T3)==1)
            J=jacobiano2(X(i),Y(i),z,T1,T2,T3);
            Jxy=J(1:2,:)*J(1:2,:)';
            %Jxy=inv(Jxy);               % Enable to compute force manipulability ellipses
            [V,D]=eig(Jxy);
            D=sqrt(D);
            D=50*D/max(D,[],'all');

            % draw ellipse
            Angle=atan2d(1*V(2,2)-0*V(1,2),1*V(1,2)+0*V(2,2));
            t = linspace(0,2*pi,100);
            theta = deg2rad(Angle);
            a=D(1,1);
            b=D(2,2);
            x0 = X(i);
            y0 = Y(i);
            x1 = x0 + a*cos(t)*cos(theta) - b*sin(t)*sin(theta);
            y1 = y0 + b*sin(t)*cos(theta) + a*cos(t)*sin(theta);        
            plot(x1,y1,'b');
            xlim([-1100,1100])
            ylim([-1100,1100])
            hold on
        end
    end
end

%% Manipulability Ellipses in the xz plane
y=0; 
for x=-1500:100:1500
    for z=-1800:100:-800        
        [T1,T2,T3]=finverse_K(x,y,z);
        if (isreal(T1)==1)&&(isreal(T2)==1)&&(isreal(T3)==1)
            J=jacobiano2(x,y,z,T1,T2,T3);
            Jxz=J([1 3],:)*J([1 3],:)';
            %Jxy=inv(Jxy);               % Enable to compute force manipulability ellipses
            [V,D]=eig(Jxz);
            D=sqrt(D);
            D=50*D/max(D,[],'all');

            % draw ellipse
            Angle=atan2d(1*V(2,2)-0*V(1,2),1*V(1,2)+0*V(2,2));
            t = linspace(0,2*pi,100);
            theta = deg2rad(Angle);
            a=D(1,1);
            b=D(2,2);
            x0 = x;
            y0 = z;
            x1 = x0 + a*cos(t)*cos(theta) - b*sin(t)*sin(theta);
            y1 = y0 + b*sin(t)*cos(theta) + a*cos(t)*sin(theta);        
            plot(x1,y1,'b');
            xlim([-1500,1500])
            ylim([-1800,-500])
            hold on
        end
    end
end