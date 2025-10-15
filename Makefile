CXX = g++
CXXFLAGS = -I. -Wall -std=c++17
SRC = main.cpp calculator.cpp
OBJ = $(SRC:.cpp=.o)
LIB = libcalc.a
TARGET = app

all: $(LIB) $(TARGET)

$(LIB): calculator.o
	ar rcs $(LIB) calculator.o

$(TARGET): main.o $(LIB)
	$(CXX) $(CXXFLAGS) -o $(TARGET) main.o -L. -lcalc

clean:
	rm -f *.o $(LIB) $(TARGET)
