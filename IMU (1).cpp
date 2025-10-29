#include <stdio.h>
#include <iostream>
#include <string.h>
#include <math.h>
#define g 9.7936174
#define MAX_SIZE 9
#define BATCH_SIZE 200
#define _CRT_SECURE_NO_WARNINGS
#define pi 3.1415926535898


typedef struct Matrix
{
    double data[MAX_SIZE][MAX_SIZE]={};
    int rows=0;
    int cols=0;
} Matrix;

void matrixScalarMultiply(Matrix a, double scalar, Matrix &result) {
    result.rows = a.rows;
    result.cols = a.cols;

    for (int i = 0; i < a.rows; i++) {
        for (int j = 0; j < a.cols; j++) {
            result.data[i][j] = a.data[i][j] * scalar;
        }
    }
}

void matrixMultiply(Matrix a, Matrix b, Matrix &result)
{
    if(a.cols != b.rows)
    {
        printf("Matrix dimensions do not match for multiplication.\n");
        return;
    }
    result.rows = a.rows;
    result.cols = b.cols;

    for(int i=0; i < a.rows; i++) 
    {
        for(int j=0; j < b.cols; j++)
        {
            result.data[i][j] = 0;
            for(int k=0; k < a.cols; k++)
            {
                result.data[i][j] += a.data[i][k] * b.data[k][j];
            }
        }
    }
}

//矩阵转置
void matrixTranspose(Matrix a, Matrix &result)
{
    result.rows = a.cols;
    result.cols = a.rows;

    for (int i = 0; i < a.rows; i++) {
        for (int j = 0; j < a.cols; j++) {
            result.data[j][i] = a.data[i][j];
        }
    }
}

// 打印矩阵
void printMatrix(Matrix m) 
{
    for (int i = 0; i < m.rows; i++) 
    {
        for (int j = 0; j < m.cols; j++) 
        {
            printf("%e ", m.data[i][j]);
        }
        printf("\n");
    }
}

// 交换两行
void swapRows(Matrix &m, int row1, int row2, int cols) 
{
    for (int j = 0; j < cols; j++) 
    {
        double temp = m.data[row1][cols];
        m.data[row1][cols] = m.data[row2][cols];
        m.data[row2][cols] = temp;
    }
}

// 矩阵求逆及其重载
void inverseMatrix(Matrix A, int size, Matrix &result) {
    // 创建单位阵
    Matrix identity = {};
    identity.rows = identity.cols = size;
    for (int i = 0; i < size; i++) {
        for (int j = 0; j < size; j++) {
            if (i == j) 
            {
                identity.data[i][j] = 1.0;
            }
            else {
                identity.data[i][j] = 0.0;
            }
        }
    }

    // 复制原始矩阵
    Matrix copy = {};
    copy.rows = A.rows;
    copy.cols = A.cols;
    for (int i = 0; i < size; i++) 
    {
        for(int j = 0; j < size; j++)
        {
         copy.data[i][j] = A.data[i][j];   
        }
    }

    // 高斯-约旦消元法
    for (int i = 0; i < size; i++) {
        if (copy.data[i][i] == 0.0) {
            // 如果对角线元素为0，则交换行
            int j = i + 1;
            while (j < size && copy.data[j][i] == 0.0) {
                j++;
            }
            if (j == size) {
                printf("矩阵不可逆！\n");
            }
            swapRows(copy, i, j, size);
            swapRows(identity, i, j, size);
        }

        double pivot = copy.data[i][i];
        for(int j=0; j< size; j++){
            copy.data[i][j] /= pivot;
            identity.data[i][j] /= pivot;
        }
    
        for (int j = 0; j < size; j++) {
            if (j != i) {
                double factor = copy.data[j][i];
                for (int k = 0; k < size; k++) {
                    copy.data[j][k] -= factor * copy.data[i][k];
                    identity.data[j][k] -= factor * identity.data[i][k];
                }
            }
        }
    }
    for(int i = 0; i < size; i++)
    {
        for(int j = 0; j < size; j++)
        {
            result.data[i][j] = identity.data[i][j];
        }
    }
}

//求矩阵的行列式
double determinant(Matrix m, int n) {
    double det = 0;
    if (n == 1) {
        return m.data[0][0];
    }
    Matrix submatrix; 
    for (int x = 0; x < n; x++) {
        int subi = 0;
        for (int i = 1; i < n; i++) {
            int subj = 0;
            for (int j = 0; j < n; j++) {
                if (j == x) continue;
                submatrix.data[subi][subj] = m.data[i][j];
                subj++;
            }
            subi++;
        }
        det += (x % 2 == 0 ? 1 : -1) * m.data[0][x] * determinant(submatrix, n - 1);
    }
    return det;
}

void crossProduct(Matrix m1, Matrix m2, Matrix &result) {
    result.rows = 3;
    result.cols = 1;

    result.data[0][0] = m1.data[1][0] * m2.data[2][0] - m1.data[2][0] * m2.data[1][0];
    result.data[1][0] = m1.data[2][0] * m2.data[0][0] - m1.data[0][0] * m2.data[2][0];
    result.data[2][0] = m1.data[0][0] * m2.data[1][0] - m1.data[1][0] * m2.data[0][0];
}

void AttitudeAngle(double phi, double &Pitch, double &Roll, double &Yaw, double Gx, double Gy, double Gz, double Ax, double Ay, double Az)
{
    double we = 7.2921e-05;
    Matrix gn = {};
    gn.cols = 1; gn.rows = 3;
    gn.data[2][0] = g;
    double gn0 = sqrt(pow(gn.data[0][0],2) + pow(gn.data[1][0],2) + pow(gn.data[2][0],2));
    Matrix vg = {};
    vg.cols = 1; vg.rows = 3;
    matrixScalarMultiply(gn, 1/gn0, vg);

    Matrix gb = {};
    gb.cols = 1; gb.rows = 3;
    gb.data[0][0] = -Ax;
    gb.data[1][0] = -Ay;
    gb.data[2][0] = -Az;
    double gb0 = sqrt(pow(gb.data[0][0],2) + pow(gb.data[1][0],2) + pow(gb.data[2][0],2));
    Matrix wg = {};
    wg.cols = 1; wg.rows = 3;
    matrixScalarMultiply(gb, 1/gb0, wg);

    Matrix wie_n = {};
    wie_n.cols = 1; wie_n.rows = 3;
    wie_n.data[0][0] = we * cos(phi);
    wie_n.data[2][0] = -we * cos(phi);
    Matrix vw1 = {};
    vw1.cols = 1; vw1.rows = 3;
    crossProduct(gn, wie_n, vw1);
    double vw0 = sqrt(pow(vw1.data[0][0],2) + pow(vw1.data[1][0],2) + pow(vw1.data[2][0],2));
    Matrix vw = {};
    vw.cols = 1; vw.rows = 3;
    matrixScalarMultiply(vw1, 1/vw0, vw);
    Matrix vgw1 = {};
    vgw1.cols = 1; vgw1.rows = 3;
    crossProduct(vw, gn, vgw1);
    double vgw0 = sqrt(pow(vgw1.data[0][0],2) + pow(vgw1.data[1][0],2) + pow(vgw1.data[2][0],2));
    Matrix vgw = {};
    vgw.cols = 1; vgw.rows = 3;
    matrixScalarMultiply(vgw1,1/vgw0, vgw);

    Matrix wie_b = {};
    wie_b.cols = 1; wie_b.rows = 3;
    wie_b.data[0][0] = Gx;
    wie_b.data[1][0] = Gy;
    wie_b.data[2][0] = Gz;
    Matrix ww1 = {};
    ww1.cols = 1; ww1.rows = 3;
    crossProduct(gb, wie_b, ww1);
    double ww0 = sqrt(pow(ww1.data[0][0],2) + pow(ww1.data[1][0],2) + pow(ww1.data[2][0],2));
    Matrix ww = {};
    ww.cols = 1; ww.rows = 3;
    matrixScalarMultiply(ww1, 1/ww0, ww);
    Matrix wgw1 = {};
    wgw1.cols = 1; wgw1.rows = 3;
    crossProduct(ww, gb, wgw1);
    double wgw0 = sqrt(pow(wgw1.data[0][0],2) + pow(wgw1.data[1][0],2) + pow(wgw1.data[2][0],2));
    Matrix wgw = {};
    wgw.cols = 1; wgw.rows = 3;
    matrixScalarMultiply(wgw1,1/wgw0, wgw);
    
    Matrix v = {};
    v.cols = v.rows = 3;
    v.data[0][0] = vg.data[0][0]; v.data[1][0] = vg.data[1][0]; v.data[2][0] = vg.data[2][0];
    v.data[0][1] = vw.data[0][0]; v.data[1][1] = vw.data[1][0]; v.data[2][1] = vw.data[2][0];
    v.data[0][2] = vgw.data[0][0];v.data[1][2] = vgw.data[1][0];v.data[2][2] = vgw.data[2][0];
    Matrix w = {};
    w.cols = w.rows = 3;
    w.data[0][0] = wg.data[0][0]; w.data[0][1] = wg.data[1][0]; w.data[0][2] = wg.data[2][0];
    w.data[1][0] = ww.data[0][0]; w.data[1][1] = ww.data[1][0]; w.data[1][2] = ww.data[2][0];
    w.data[2][0] = wgw.data[0][0];w.data[2][1] = wgw.data[1][0];w.data[2][2] = wgw.data[2][0];
    Matrix cb_n = {};
    cb_n.cols = cb_n.rows = 3;
    matrixMultiply(v, w, cb_n);

    Pitch = atan(-cb_n.data[2][0]/sqrt(pow(cb_n.data[2][1],2)+pow(cb_n.data[2][2],2)))/pi*180;
    Roll = atan(cb_n.data[2][1]/cb_n.data[2][2])/pi*180;
    Yaw = atan(cb_n.data[1][0]/cb_n.data[0][0])/pi*180;
}

int main() {
    FILE *file = fopen("/Users/wuyunhan/Desktop/惯导实验/IMU静态粗对准/staticdata.txt", "r");
    if (file == NULL) {
        printf("无法打开文件\n");
        return 1;
    }
    double dt = 0.005;
    double timetip;
    double gyroX;
    double gyroY;
    double gyroZ;
    double AccX;
    double AccY;
    double AccZ;
    
    int count = 0;
    double sum[6] = {0};
    char line[256];
    while(fgets(line,sizeof(line),file)){
        int Column = 1;
        char *token = strtok(line," ");
        while(token != NULL)
        {
            if(Column >= 2 &&Column <= 7)
            {
                float value = atof(token);
                sum[Column-2] += value;
            }
            token = strtok(NULL," ");
            Column++;
        }
        count++;
    }
    if(count > 0)
    {
        for(int i = 0; i < 6; i++)
        {
            printf("第 %d 列的平均值： %e\n",i + 2,sum[i]/count/dt);
        }
    }
    else printf("文件格式不正确\n");

    double Gx = sum[0]/count/dt;
    double Gy = sum[1]/count/dt;
    double Gz = sum[2]/count/dt;
    double Ax = sum[3]/count/dt;
    double Ay = sum[4]/count/dt;
    double Az = sum[5]/count/dt;
    double seita; double phi; double posai;
    AttitudeAngle(51.2124539701, seita, phi, posai, Gx, Gy, Gz, Ax, Ay, Az);
    printf("Pitch angle is %lf.\nRoll angle is %lf.\nYaw angle is %lf.\n",seita,phi,posai);
    fclose(file);
    {//将整段静态数据平均后计算的姿态角写入文件
        FILE *output1_file = fopen("/Users/wuyunhan/Desktop/惯导实验/IMU静态粗对准/output.txt", "w");
        if (output1_file == NULL) {
            printf("无法打开文件！\n");
            return 1; 
        }
        fprintf(output1_file, "%lf %lf %lf\n\n", seita, phi, posai);

        fclose(output1_file);
    }
    
    {
    FILE *input_file = fopen("/Users/wuyunhan/Desktop/惯导实验/IMU静态粗对准/staticdata.txt", "r");
    if (input_file == NULL) {
        printf("无法打开文件\n");
        return 1;
    }
    char line[256];
    float sum[6] = {0}; 
    int count = 0; 
    int batch = 0; 
    double seita0; double phi0; double posai0;
    double Gxr; double Gyr; double Gzr; double Axr; double Ayr; double Azr;
    FILE *output2_file = fopen("/Users/wuyunhan/Desktop/惯导实验/IMU静态粗对准/output.txt", "a");
            if (output2_file == NULL) {
                printf("无法打开文件！\n");
                return 1; 
            }
    while (fgets(line, sizeof(line), input_file)) {
        int Column = 1;
        char *token = strtok(line, " "); 

        // 遍历每行的值，提取后六列（第2到第7列）
        while (token != NULL) {
            if (Column >= 2 && Column <= 7) {
                float value = atof(token);
                sum[Column - 2] += value; 
            }
            token = strtok(NULL, " "); 
            Column++;
        }
        count++; 

        // 每 200 行进行一次平均值计算
        if (count == 200) {
            batch++; 
            printf("处理第 %d 批次的平均值\n", batch);

            
            float avg[6];
            for (int i = 0; i < 6; i++) {
                avg[i] = sum[i] / 200;
                sum[i] = 0;
            }
            Gxr = avg[0]; Gyr = avg[1]; Gzr = avg[2];
            Axr = avg[3]; Ayr = avg[4]; Azr = avg[5];
            
            AttitudeAngle(51.2124539701,seita0,phi0,posai0,Gxr,Gyr,Gzr,Axr,Ayr,Azr);

            // 写入三个计算结果
            
            fprintf(output2_file, "%lf %lf %lf\n", seita0, phi0, posai0);

            // 重置行计数器
            count = 0;
        }
    }
    fprintf(output2_file,"\n");
    fclose(output2_file);
    fclose(input_file);

    }

    {
        FILE *all_file = fopen("/Users/wuyunhan/Desktop/惯导实验/IMU静态粗对准/staticdata.txt", "r");
        if (all_file == NULL) {
            printf("无法打开文件\n");
            return 1;
        }
        char line[256];
        float para[6] = {0};
        int count = 0;
        double seita1; double phi1; double posai1;
        double Gxf; double Gyf; double Gzf; double Axf; double Ayf; double Azf;

        while (fgets(line, sizeof(line), all_file)) {
        int Column = 1;
        char *token = strtok(line, " "); 

        // 遍历每行的值，提取后六列（第2到第7列）
        while (token != NULL) {
            if (Column >= 2 && Column <= 7) {
                para[Column-2] = atof(token);
            }
            token = strtok(NULL, " "); 
            Column++;
        } 
        Gxf = para[0]; Gyf = para[1]; Gzf = para[2];
        Axf = para[3]; Ayf = para[4]; Azf = para[5];
            
        AttitudeAngle(51.2124539701,seita1,phi1,posai1,Gxf,Gyf,Gzf,Axf,Ayf,Azf);

        // 写入三个计算结果
        FILE *output3_file = fopen("/Users/wuyunhan/Desktop/惯导实验/IMU静态粗对准/output.txt", "a");
        if (output3_file == NULL) {
            printf("无法打开文件！\n");
            return 1; 
        }
        fprintf(output3_file, "%lf %lf %lf\n", seita1, phi1, posai1);
        fclose(output3_file);
        }
        fclose(all_file);
    }

    return 0;
}