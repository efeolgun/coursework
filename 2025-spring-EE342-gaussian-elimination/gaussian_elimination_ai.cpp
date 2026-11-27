/*
 * Gaussian Elimination with Partial Pivoting - AI-Generated Version
 * EE 342 Numerical Methods for Electrical Engineering
 * 
 * This program implements Gaussian Elimination with partial pivoting
 * to solve a system of linear equations Ax = b.
 */

 #include <iostream>
 #include <fstream>
 #include <sstream>
 #include <cmath>
 #include <iomanip>
 #include <algorithm>
 #include <stdexcept>
 
 // Threshold for detecting singularity
 const double EPSILON = 1e-10;
 
 /**
  * @brief Class for handling linear system operations
  */
 class LinearSystem {
 private:
     double** A;     // Coefficient matrix
     double* b;      // Right-hand side vector
     double* x;      // Solution vector
     int n;          // Matrix size
     bool singular;  // Flag for singular matrix
 
 public:
     /**
      * @brief Constructor
      * @param size Matrix dimension
      */
     LinearSystem(int size) : n(size), singular(false) {
         // Allocate memory for matrix A
         A = new double*[n];
         for (int i = 0; i < n; i++) {
             A[i] = new double[n]();  // Initialize to zeros
         }
         
         // Allocate memory for vectors b and x
         b = new double[n]();
         x = new double[n]();
     }
     
     /**
      * @brief Destructor
      */
     ~LinearSystem() {
         for (int i = 0; i < n; i++) {
             delete[] A[i];
         }
         delete[] A;
         delete[] b;
         delete[] x;
     }
     
     /**
      * @brief Load matrix A from a file
      * @param filename Name of the input file
      * @return Success status
      */
     bool loadMatrix(const std::string& filename) {
         std::ifstream file(filename);
         if (!file.is_open()) {
             std::cerr << "Error: Could not open matrix file: " << filename << std::endl;
             return false;
         }
         
         std::string line;
         int row = 0;
         
         while (std::getline(file, line) && row < n) {
             std::istringstream iss(line);
             double value;
             int col = 0;
             
             while (iss >> value && col < n) {
                 A[row][col] = value;
                 col++;
             }
             
             if (col < n) {
                 std::cerr << "Error: Row " << row+1 << " in matrix file has insufficient values" << std::endl;
                 return false;
             }
             
             row++;
         }
         
         if (row < n) {
             std::cerr << "Error: Matrix file has insufficient rows" << std::endl;
             return false;
         }
         
         file.close();
         return true;
     }
     
     /**
      * @brief Load vector b from a file
      * @param filename Name of the input file
      * @return Success status
      */
     bool loadVector(const std::string& filename) {
         std::ifstream file(filename);
         if (!file.is_open()) {
             std::cerr << "Error: Could not open vector file: " << filename << std::endl;
             return false;
         }
         
         for (int i = 0; i < n; i++) {
             if (!(file >> b[i])) {
                 std::cerr << "Error: Vector file has insufficient values" << std::endl;
                 return false;
             }
         }
         
         file.close();
         return true;
     }
     
     /**
      * @brief Solve the system using Gaussian elimination with partial pivoting
      * @return Success status
      */
     bool solve() {
         // Create a working copy of A and b to preserve the originals
         double** workA = new double*[n];
         double* workB = new double[n];
         
         // Copy values
         for (int i = 0; i < n; i++) {
             workA[i] = new double[n];
             for (int j = 0; j < n; j++) {
                 workA[i][j] = A[i][j];
             }
             workB[i] = b[i];
         }
         
         // Forward elimination with partial pivoting
         for (int k = 0; k < n-1; k++) {
             // Find pivot row
             int pivotRow = k;
             double maxVal = std::fabs(workA[k][k]);
             
             for (int i = k+1; i < n; i++) {
                 if (std::fabs(workA[i][k]) > maxVal) {
                     maxVal = std::fabs(workA[i][k]);
                     pivotRow = i;
                 }
             }
             
             // Check if matrix is singular
             if (maxVal < EPSILON) {
                 singular = true;
                 
                 // Clean up
                 for (int i = 0; i < n; i++) {
                     delete[] workA[i];
                 }
                 delete[] workA;
                 delete[] workB;
                 
                 return false;
             }
             
             // Swap rows if necessary
             if (pivotRow != k) {
                 for (int j = k; j < n; j++) {
                     std::swap(workA[k][j], workA[pivotRow][j]);
                 }
                 std::swap(workB[k], workB[pivotRow]);
             }
             
             // Eliminate below the pivot
             for (int i = k+1; i < n; i++) {
                 double factor = workA[i][k] / workA[k][k];
                 workA[i][k] = 0.0;  // We know this becomes zero
                 
                 for (int j = k+1; j < n; j++) {
                     workA[i][j] -= factor * workA[k][j];
                 }
                 
                 workB[i] -= factor * workB[k];
             }
         }
         
         // Check if the last pivot is close to zero
         if (std::fabs(workA[n-1][n-1]) < EPSILON) {
             singular = true;
             
             // Clean up
             for (int i = 0; i < n; i++) {
                 delete[] workA[i];
             }
             delete[] workA;
             delete[] workB;
             
             return false;
         }
         
         // Backward substitution
         x[n-1] = workB[n-1] / workA[n-1][n-1];
         
         for (int i = n-2; i >= 0; i--) {
             double sum = 0.0;
             for (int j = i+1; j < n; j++) {
                 sum += workA[i][j] * x[j];
             }
             x[i] = (workB[i] - sum) / workA[i][i];
         }
         
         // Clean up
         for (int i = 0; i < n; i++) {
             delete[] workA[i];
         }
         delete[] workA;
         delete[] workB;
         
         return true;
     }
     
     /**
      * @brief Save the solution vector to a file
      * @param filename Output file name
      * @return Success status
      */
     bool saveSolution(const std::string& filename) {
         if (singular) {
             std::cerr << "Error: Cannot save solution for a singular matrix" << std::endl;
             return false;
         }
         
         std::ofstream file(filename);
         if (!file.is_open()) {
             std::cerr << "Error: Could not create output file: " << filename << std::endl;
             return false;
         }
         
         file << std::setprecision(10);
         for (int i = 0; i < n; i++) {
             file << x[i] << std::endl;
         }
         
         file.close();
         return true;
     }
     
     /**
      * @brief Check if matrix is singular
      * @return True if singular, false otherwise
      */
     bool isSingular() const {
         return singular;
     }
     
     /**
      * @brief Calculate condition numbers for 2x2 matrices
      * @param cond1 Reference to store 1-norm condition number
      * @param condInf Reference to store infinity-norm condition number
      * @return True if calculation was successful
      */
     bool calculateConditionNumbers(double& cond1, double& condInf) {
         if (n != 2) {
             return false;  // Only implemented for 2×2 matrices
         }
         
         // Calculate determinant
         double det = A[0][0] * A[1][1] - A[0][1] * A[1][0];
         
         // Check for singularity
         if (std::fabs(det) < EPSILON) {
             return false;
         }
         
         // Calculate inverse
         double inv[2][2];
         inv[0][0] = A[1][1] / det;
         inv[0][1] = -A[0][1] / det;
         inv[1][0] = -A[1][0] / det;
         inv[1][1] = A[0][0] / det;
         
         // Calculate 1-norm of A and inv
         double normA1 = std::max(std::fabs(A[0][0]) + std::fabs(A[1][0]), 
                                 std::fabs(A[0][1]) + std::fabs(A[1][1]));
         double normInv1 = std::max(std::fabs(inv[0][0]) + std::fabs(inv[1][0]), 
                                   std::fabs(inv[0][1]) + std::fabs(inv[1][1]));
         cond1 = normA1 * normInv1;
         
         // Calculate infinity-norm of A and inv
         double normAInf = std::max(std::fabs(A[0][0]) + std::fabs(A[0][1]), 
                                   std::fabs(A[1][0]) + std::fabs(A[1][1]));
         double normInvInf = std::max(std::fabs(inv[0][0]) + std::fabs(inv[0][1]), 
                                     std::fabs(inv[1][0]) + std::fabs(inv[1][1]));
         condInf = normAInf * normInvInf;
         
         return true;
     }
     
     /**
      * @brief Print the solution vector
      */
     void printSolution() const {
         if (singular) {
             std::cout << "Error: Cannot display solution for a singular matrix" << std::endl;
             return;
         }
         
         std::cout << "\nSolution vector:" << std::endl;
         std::cout << std::setprecision(10);
         for (int i = 0; i < n; i++) {
             std::cout << "x[" << i << "] = " << x[i] << std::endl;
         }
     }
 };
 
 /**
  * @brief Main function
  */
 int main(int argc, char* argv[]) {
     // Check command-line arguments
     if (argc != 3) {
         std::cerr << "Usage: " << argv[0] << " matrix_file vector_file" << std::endl;
         return 1;
     }
     
     // Determine matrix size by counting lines in the first file
     std::ifstream sizeCheck(argv[1]);
     if (!sizeCheck.is_open()) {
         std::cerr << "Error: Could not open matrix file to determine size" << std::endl;
         return 1;
     }
     
     int matrixSize = 0;
     std::string line;
     while (std::getline(sizeCheck, line)) {
         matrixSize++;
     }
     sizeCheck.close();
     
     std::cout << "Matrix size: " << matrixSize << "x" << matrixSize << std::endl;
     
     // Create linear system solver
     LinearSystem system(matrixSize);
     
     // Load data from files
     if (!system.loadMatrix(argv[1])) {
         std::cerr << "Failed to load matrix A" << std::endl;
         return 1;
     }
     
     if (!system.loadVector(argv[2])) {
         std::cerr << "Failed to load vector b" << std::endl;
         return 1;
     }
     
     // Calculate condition numbers for 2×2 matrices
     if (matrixSize == 2) {
         double cond1, condInf;
         if (system.calculateConditionNumbers(cond1, condInf)) {
             std::cout << "Condition number (1-norm): " << cond1 << std::endl;
             std::cout << "Condition number (infinity-norm): " << condInf << std::endl;
         } else {
             std::cout << "Cannot calculate condition numbers: matrix is singular" << std::endl;
         }
     }
     
     // Solve the system
     std::cout << "\nSolving system of equations..." << std::endl;
     if (!system.solve()) {
         std::cerr << "Error: Matrix is singular or nearly singular" << std::endl;
         return 1;
     }
     
     // Print the solution
     system.printSolution();
     
     // Write the solution to a file
     if (system.saveSolution("solution.txt")) {
         std::cout << "Solution written to solution.txt" << std::endl;
     } else {
         std::cerr << "Error: Failed to write solution to file" << std::endl;
         return 1;
     }
     
     return 0;
 }