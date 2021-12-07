#include <stdlib.h>
#include <stdio.h>

char readInt8(long ptr) { return *((char*) ptr); }
short readInt16(long ptr) { return *((short*) ptr); }
int readInt32(long ptr) { return *((int*) ptr); }
long readInt64(long ptr) { return *((long*) ptr); }
float readFloat32(long ptr) { return *((float*) ptr); }
double readFloat64(long ptr) { return *((double*) ptr); }

void writeInt8(long ptr, char data) { *((char*) ptr) = data; }
void writeInt16(long ptr, short data) { *((short*) ptr) = data; }
void writeInt32(long ptr, int data) { *((int*) ptr) = data; }
void writeInt64(long ptr, long data) { *((long*) ptr) = data; }
void writeFloat32(long ptr, float data) { *((float*) ptr) = data; }
void writeFloat64(long ptr, double data) { *((double*) ptr) = data; }
