# Gaussian Elimination with Partial Pivoting
# EE 342 Project 1

This program implements the Gaussian Elimination algorithm with partial pivoting to solve systems of linear equations in the form Ax = b.

## Compilation

Both programs can be compiled using g++ or Dev-C++:

g++ -o gaussian_elimination efe_olgun.cpp (human generated version)
g++ -o gaussian_elimination_ai efe_olgun_ai.cpp (AI generated version)

## Usage

Run either program with two command-line arguments:
1. The file containing matrix A
2. The file containing vector b

Example:
./efe_olgun A.txt b.txt

## Input

### A.txt: Matrix (nxn)
- Each line represents a row in the matrix
- Values within a row are separated by spaces
- The number of rows must be equal to the number of columns (square matrix)

### b.txt: Vector (nx1)
- Each line contains one value of the vector b
- The number of values must match the number of rows in matrix A

## Output

The program will:
1. Determine if the matrix is singular
2. Calculate condition numbers for 2×2 matrices
3. Solve the system using Gaussian elimination with partial pivoting
4. Print the solution vector to the console
5. Write the solution vector to a file named "solution.txt"

The project is complete and working according to the instructions.