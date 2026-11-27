#include <iostream>
#include <fstream>
#include <cmath>

using namespace std;

// Function to count rows in a file
int count_rows(const char* file_name) {
    ifstream file(file_name);
    if (!file.is_open()) {
        cout << "Cannot open file " << file_name << endl;
        return 0;
    }
    
    int rows = 0;
    string line;
    while (getline(file, line)) {
        rows++;
    }
    
    file.close();
    return rows;
}

// Function to read matrix A from file
double** readmatrix(const char* file_name, int size) {
    // Open file to read data
    ifstream file_data(file_name);
    if (!file_data.is_open()) {
        cout << "Cannot open matrix file " << file_name << endl;
        return nullptr;
    }
    
    // Create the matrix
    double** matrix = new double*[size];
    for (int i = 0; i < size; i++) {
        matrix[i] = new double[size];
    }
    
    // Read values
    for (int i = 0; i < size; i++) {
        for (int j = 0; j < size; j++) {
            file_data >> matrix[i][j];
        }
    }
    
    file_data.close();
    return matrix;
}

// Function to read vector b from file
double* readvector(const char* file_name, int size) {
    ifstream file(file_name);
    if (!file.is_open()) {
        cout << "Cannot open vector file " << file_name << endl;
        return nullptr;
    }
    
    // Create the vector
    double* vector = new double[size];
    
    // Read values
    for (int i = 0; i < size; i++) {
        file >> vector[i];
    }
    
    file.close();
    return vector;
}

// Function to perform Gaussian elimination with partial pivoting
void gauss_eliminate(double** matrix, double* vector, int size) {
    const double epsilon = 1e-10;  // Threshold for zero
    
    // Forward elimination with partial pivoting
    for (int k = 0; k < size-1; k++) {
        // Find row with largest value in column k
        int row_best = k;
        double pivot_max = fabs(matrix[k][k]);
        
        for (int i = k+1; i < size; i++) {
            if (fabs(matrix[i][k]) > pivot_max) {
                pivot_max = fabs(matrix[i][k]);
                row_best = i;
            }
        }
        
        // Check if matrix is singular (no good pivot found)
        if (pivot_max < epsilon) {
            cout << "Cannot solve: matrix is singular" << endl;
            return;
        }
        
        // Swap rows if needed
        if (row_best != k) {
            for (int j = k; j < size; j++) {
                double swap_val = matrix[k][j];
                matrix[k][j] = matrix[row_best][j];
                matrix[row_best][j] = swap_val;
            }
            
            double swap_val = vector[k];
            vector[k] = vector[row_best];
            vector[row_best] = swap_val;
        }
        
        // Eliminate below the pivot
        for (int i = k+1; i < size; i++) {
            double coeff = matrix[i][k] / matrix[k][k];
            
            // Update vector
            vector[i] -= coeff * vector[k];
            
            // Update matrix
            for (int j = k; j < size; j++) {
                matrix[i][j] -= coeff * matrix[k][j];
            }
        }
    }
    
    // Final singularity check (needed for the last pivot)
    if (fabs(matrix[size-1][size-1]) < epsilon) {
        cout << "Cannot solve: matrix is singular" << endl;
        return;
    }
}

// Function to solve for x after Gaussian elimination
double* back_sub(double** matrix, double* vector, int size) {
    double* solution = new double[size];
    
    // Solve for the last variable
    solution[size-1] = vector[size-1] / matrix[size-1][size-1];
    
    // Solve for the remaining variables
    for (int i = size-2; i >= 0; i--) {
        double sum = 0;
        for (int j = i+1; j < size; j++) {
            sum += matrix[i][j] * solution[j];
        }
        solution[i] = (vector[i] - sum) / matrix[i][i];
    }
    
    return solution;
}

// Function to calculate condition numbers for 2x2 matrices
void cond_number(double** matrix, int size) {
    if (size != 2) {
        return;  // Only for 2x2 matrices
    }
    
    // Calculate determinant
    double det = matrix[0][0] * matrix[1][1] - matrix[0][1] * matrix[1][0];
    
    if (fabs(det) < 1e-10) {
        cout << "Cannot calculate condition numbers: matrix is singular" << endl;
        return;
    }
    
    // Calculate inverse
    double inv[2][2];
    inv[0][0] = matrix[1][1] / det;
    inv[0][1] = -matrix[0][1] / det;
    inv[1][0] = -matrix[1][0] / det;
    inv[1][1] = matrix[0][0] / det;
    
    // Calculate 1-norm of matrix and inverse
    double norm1 = max(fabs(matrix[0][0]) + fabs(matrix[1][0]), 
                       fabs(matrix[0][1]) + fabs(matrix[1][1]));
    double normInv1 = max(fabs(inv[0][0]) + fabs(inv[1][0]), 
                          fabs(inv[0][1]) + fabs(inv[1][1]));
    double cond1 = norm1 * normInv1;
    
    // Calculate infinity-norm of matrix and inverse
    double normInf = max(fabs(matrix[0][0]) + fabs(matrix[0][1]), 
                         fabs(matrix[1][0]) + fabs(matrix[1][1]));
    double normInvInf = max(fabs(inv[0][0]) + fabs(inv[0][1]), 
                            fabs(inv[1][0]) + fabs(inv[1][1]));
    double condInf = normInf * normInvInf;
    
    cout << "Condition number (1-norm): " << cond1 << endl;
    cout << "Condition number (infinity-norm): " << condInf << endl;
}

// Main function
int main(int argc, char* argv[]) {
    // Check command-line arguments
    if (argc != 3) {
        cout << "Usage: " << argv[0] << " matrix_file vector_file" << endl;
        return 1;
    }
    
    // Count rows to determine matrix size
    int size = count_rows(argv[1]);
    if (size == 0) {
        cout << "Error determining matrix size" << endl;
        return 1;
    }
    
    // Read matrix A and vector b from files
    double** matrix = readmatrix(argv[1], size);
    if (matrix == nullptr) {
        return 1;
    }
    
    double* vector = readvector(argv[2], size);
    if (vector == nullptr) {
        // Free matrix memory
        for (int i = 0; i < size; i++) {
            delete[] matrix[i];
        }
        delete[] matrix;
        return 1;
    }
    
    // Calculate condition numbers for 2x2 matrices
    if (size == 2) {
        cond_number(matrix, size);
    }
    
    // Perform Gaussian elimination
    gauss_eliminate(matrix, vector, size);
    
    // Check for errors during elimination
    if (matrix[size-1][size-1] == 0) {
        cout << "Problem with the matrix - cannot solve" << endl;
        
        // Free memory
        for (int i = 0; i < size; i++) {
            delete[] matrix[i];
        }
        delete[] matrix;
        delete[] vector;
        return 1;
    }
    
    // Solve the system
    double* solution = back_sub(matrix, vector, size);
    
    // Print the solution
    cout << "Solution:" << endl;
    for (int i = 0; i < size; i++) {
        cout << solution[i] << endl;
    }
    
    // Save the solution to a file
    ofstream file_out("solution.txt");
    if (file_out.is_open()) {
        for (int i = 0; i < size; i++) {
            file_out << solution[i] << endl;
        }
        file_out.close();
        cout << "Saved to solution.txt" << endl;
    } else {
        cout << "Cannot create output file" << endl;
    }
    
    // Free memory
    for (int i = 0; i < size; i++) {
        delete[] matrix[i];
    }
    delete[] matrix;
    delete[] vector;
    delete[] solution;
    
    return 0;
}