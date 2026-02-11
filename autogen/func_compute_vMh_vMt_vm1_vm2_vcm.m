function [vMh,vMt,vm1,vm2,vcm]= func_compute_vMh_vMt_vm1_vm2_vcm(q,dq,param)
%%%%%%  func_compute_vMh_vMt_vm1_vm2_vcm.m
%%%%  02/10/26
%%%%
%%%%
%%%%
%Inputs
q1=q(1);
q2=q(2);
q3=q(3);
%%%%
%%%%
dq1=dq(1);
dq2=dq(2);
dq3=dq(3);
%%%%
%%%%
r=param(1);
m=param(2);
Mh=param(3);
Mt=param(4);
l=param(5);
g=param(6);
%%%%
%%%%
%%%%
%%%%
vMh=zeros(3,1);
vMh(1,1) = -dq1*r*sin(q1);
vMh(2,1) = dq1*r*cos(q1);
vMh(3,1) = 0;
%%%%
%%%%
vMt=zeros(3,1);
vMt(1,1) = dq1*(l*(cos(q1)*sin(q3) + cos(q3)*sin(q1)) - r*sin(q1)) + dq3*l*(cos(q1)*sin(q3) + cos(q3)*sin(q1));
vMt(2,1) = - dq1*(l*(cos(q1)*cos(q3) - sin(q1)*sin(q3)) - r*cos(q1)) - dq3*l*(cos(q1)*cos(q3) - sin(q1)*sin(q3));
vMt(3,1) = 0;
%%%%
%%%%
vm1=zeros(3,1);
vm1(1,1) = -(dq1*r*sin(q1))/2;
vm1(2,1) = (dq1*r*cos(q1))/2;
vm1(3,1) = 0;
%%%%
%%%%
vm2=zeros(3,1);
vm2(1,1) = dq1*((r*(cos(q1)*sin(q2) + cos(q2)*sin(q1)))/2 - r*sin(q1)) + (dq2*r*(cos(q1)*sin(q2) + cos(q2)*sin(q1)))/2;
vm2(2,1) = - dq1*((r*(cos(q1)*cos(q2) - sin(q1)*sin(q2)))/2 - r*cos(q1)) - (dq2*r*(cos(q1)*cos(q2) - sin(q1)*sin(q2)))/2;
vm2(3,1) = 0;
%%%%
%%%%
vcm=zeros(3,1);
vcm(1,1) = (dq1*(Mt*(l*(cos(q1)*sin(q3) + cos(q3)*sin(q1)) - r*sin(q1)) + m*((r*(cos(q1)*sin(q2) + cos(q2)*sin(q1)))/2 - r*sin(q1)) - Mh*r*sin(q1) - (m*r*sin(q1))/2))/(Mh + Mt + 2*m) + (Mt*dq3*l*(cos(q1)*sin(q3) + cos(q3)*sin(q1)))/(Mh + Mt + 2*m) + (dq2*m*r*(cos(q1)*sin(q2) + cos(q2)*sin(q1)))/(2*(Mh + Mt + 2*m));
vcm(2,1) = - (dq1*(Mt*(l*(cos(q1)*cos(q3) - sin(q1)*sin(q3)) - r*cos(q1)) + m*((r*(cos(q1)*cos(q2) - sin(q1)*sin(q2)))/2 - r*cos(q1)) - (m*r*cos(q1))/2 - Mh*r*cos(q1)))/(Mh + Mt + 2*m) - (Mt*dq3*l*(cos(q1)*cos(q3) - sin(q1)*sin(q3)))/(Mh + Mt + 2*m) - (dq2*m*r*(cos(q1)*cos(q2) - sin(q1)*sin(q2)))/(2*(Mh + Mt + 2*m));
vcm(3,1) = 0;
%%%%
%%%%
%%End of code