fid = fopen('myfile.csv', 'w');

fprintf(fid, "x,x^2,x^3\n1,1,1\n2,4,8\n3,9,27\n4,16,64\n5,25,125");

fclose(fid);