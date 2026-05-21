function temp_wcf = WindChill(v_mph,temp_f)
% Computes the Temperature after windchill in degrees Farenheight
% v_mph = wind velocity in mph
% temp_f = temperature in Farenheight before windchill

temp_wcf = 35.7 + (0.6*temp_f) - 35.7*v_mph^0.16 + 0.43*temp_f*v_mph^0.16