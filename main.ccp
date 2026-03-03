#include <iostream>
#include <vector>
#include <fstream>
#include <sstream>
#include <limits>
#include <iomanip>

using namespace std;

const int MAX_STUDENTS = 100;
const int NUM_SUBJECTS = 10;
const string SUBJECTS[NUM_SUBJECTS] = {
    "Religion", "Sinhala", "Mathematics", "English", "Science",
    "History", "Geography", "Health Science", "Tamil", "Aesthetic"
};

struct Student {
    int id;
    string name;
    int marks[NUM_SUBJECTS];
    double average;
    char grade;
};

int studentCount = 0;
Student students[MAX_STUDENTS];

// Function to clear input buffer
void clearInputBuffer() {
    cin.clear();
    cin.ignore(numeric_limits<streamsize>::max(), '\n');
}

char getGrade(int mark) {
    if (mark > 100 || mark < 0) return 'I'; // Invalid
    if (mark >= 75) return 'A';
    if (mark >= 65) return 'B';
    if (mark >= 55) return 'C';
    if (mark >= 40) return 'S';
    return 'F';
}

char getAverageGrade(double average) {
    if (average > 100 || average < 0) return 'I';
    if (average >= 75) return 'A';
    if (average >= 65) return 'B';
    if (average >= 55) return 'C';
    if (average >= 40) return 'S';
    return 'F';
}

double calculateAverage(int grades[], int count) {
    if (count == 0) return 0;
    int sum = 0;
    for (int i = 0; i < count; ++i) {
        sum += grades[i];
    }
    return sum / (double)count;
}

bool isStudentIdExists(int id) {
    for (int i = 0; i < studentCount; ++i) {
        if (students[i].id == id) {
            return true;
        }
    }
    return false;
}

void addStudent() {
    if (studentCount >= MAX_STUDENTS) {
        cout << "Maximum student limit reached.\n";
        return;
    }

    Student student;
    
    // Input Student ID with validation
    cout << "Enter Student ID: ";
    while (!(cin >> student.id) || isStudentIdExists(student.id)) {
        if (!cin) {
            cout << "Invalid input. Please enter a number: ";
            clearInputBuffer();
        } else {
            cout << "Student ID already exists. Please enter a different ID: ";
        }
    }
    
    cout << "Enter Student Name: ";
    clearInputBuffer();
    getline(cin, student.name);

    for (int i = 0; i < NUM_SUBJECTS; ++i) {
        if (SUBJECTS[i] == "Religion") {
            int religionChoice;
            cout << "Choose Religion (1 for Catholic, 2 for Buddhist): ";
            cin >> religionChoice;
            while (religionChoice != 1 && religionChoice != 2) {
                cout << "Invalid choice. Enter 1 for Catholic or 2 for Buddhist: ";
                cin >> religionChoice;
            }
            cout << "Selected: " << (religionChoice == 1 ? "Catholic" : "Buddhist") << "\n";
            
            while (true) {
                cout << "Enter marks for Religion (0-100): ";
                if (cin >> student.marks[i] && student.marks[i] >= 0 && student.marks[i] <= 100) {
                    break;
                } else {
                    cout << "Invalid marks. Please enter a number between 0 and 100.\n";
                    clearInputBuffer();
                }
            }
        } else if (SUBJECTS[i] == "Aesthetic") {
            int aestheticChoice;
            cout << "Choose Aesthetic subject:\n";
            cout << "1. Music\n";
            cout << "2. Drama\n";
            cout << "3. Dancing\n";
            cout << "4. Art\n";
            cout << "Enter your choice (1-4): ";
            cin >> aestheticChoice;
            
            while (aestheticChoice < 1 || aestheticChoice > 4) {
                cout << "Invalid choice. Please enter a number between 1 and 4: ";
                cin >> aestheticChoice;
            }
            
            string selectedSubject;
            switch (aestheticChoice) {
                case 1: selectedSubject = "Music"; break;
                case 2: selectedSubject = "Drama"; break;
                case 3: selectedSubject = "Dancing"; break;
                case 4: selectedSubject = "Art"; break;
            }
            cout << "Selected: " << selectedSubject << "\n";
            
            while (true) {
                cout << "Enter marks for Aesthetic subject (0-100): ";
                if (cin >> student.marks[i] && student.marks[i] >= 0 && student.marks[i] <= 100) {
                    break;
                } else {
                    cout << "Invalid marks. Please enter a number between 0 and 100.\n";
                    clearInputBuffer();
                }
            }
        } else {
            while (true) {
                cout << "Enter marks for " << SUBJECTS[i] << " (0-100): ";
                if (cin >> student.marks[i] && student.marks[i] >= 0 && student.marks[i] <= 100) {
                    break;
                } else {
                    cout << "Invalid marks. Please enter a number between 0 and 100.\n";
                    clearInputBuffer();
                }
            }
        }
    }

    student.average = calculateAverage(student.marks, NUM_SUBJECTS);
    student.grade = getAverageGrade(student.average);
    students[studentCount++] = student;
    cout << "Student added successfully!\n";
}

void deleteStudent() {
    if (studentCount == 0) {
        cout << "No students to delete.\n";
        return;
    }
    
    int id;
    cout << "Enter Student ID to delete: ";
    cin >> id;

    for (int i = 0; i < studentCount; ++i) {
        if (students[i].id == id) {
            cout << "Student found:\n";
            cout << "Name: " << students[i].name << "\n";
            cout << "Confirm deletion? (y/n): ";
            char confirm;
            cin >> confirm;
            
            if (confirm == 'y' || confirm == 'Y') {
                for (int j = i; j < studentCount - 1; ++j) {
                    students[j] = students[j + 1];
                }
                studentCount--;
                cout << "Student with ID " << id << " deleted.\n";
            } else {
                cout << "Deletion cancelled.\n";
            }
            return;
        }
    }
    cout << "Student with ID " << id << " not found.\n";
}

void displayStudentInfo(int id) {
    for (int i = 0; i < studentCount; ++i) {
        if (students[i].id == id) {
            cout << "\n" << string(50, '=') << "\n";
            cout << "Student ID: " << id << "\n";
            cout << "Name: " << students[i].name << "\n";
            cout << string(50, '-') << "\n";
            
            for (int j = 0; j < NUM_SUBJECTS; ++j) {
                cout << left << setw(20) << SUBJECTS[j] << ": " 
                     << setw(3) << students[i].marks[j] 
                     << " (Grade: " << getGrade(students[i].marks[j]) << ")\n";
            }
            
            cout << string(50, '-') << "\n";
            cout << fixed << setprecision(2);
            cout << "Average Marks: " << students[i].average << "\n";
            cout << "Overall Grade: " << students[i].grade << "\n";
            cout << string(50, '=') << "\n";
            return;
        }
    }
    cout << "Student with ID " << id << " not found.\n";
}

void displayAllStudents() {
    if (studentCount == 0) {
        cout << "No students to display.\n";
        return;
    }

    for (int i = 0; i < studentCount; ++i) {
        displayStudentInfo(students[i].id);
    }
}

void searchStudent() {
    if (studentCount == 0) {
        cout << "No students to search.\n";
        return;
    }
    
    int id;
    cout << "Enter Student ID to search: ";
    cin >> id;
    displayStudentInfo(id);
}

void saveStudentsToFile() {
    ofstream file("students.txt");
    if (!file.is_open()) {
        cout << "Failed to open file for writing.\n";
        return;
    }

    for (int i = 0; i < studentCount; ++i) {
        file << students[i].id << "," << students[i].name << ",";
        for (int j = 0; j < NUM_SUBJECTS; ++j) {
            file << students[i].marks[j];
            if (j < NUM_SUBJECTS - 1) file << ",";
        }
        file << "," << students[i].average << "," << students[i].grade << "\n";
    }
    file.close();
    cout << "Students saved to file successfully!\n";
}

void loadStudentsFromFile() {
    ifstream file("students.txt");
    if (!file.is_open()) {
        cout << "No existing data file found. Starting with empty database.\n";
        return;
    }

    string line;
    studentCount = 0;
    
    while (getline(file, line) && studentCount < MAX_STUDENTS) {
        stringstream ss(line);
        string token;
        
        // Read ID
        getline(ss, token, ',');
        students[studentCount].id = stoi(token);
        
        // Read Name
        getline(ss, students[studentCount].name, ',');
        
        // Read marks
        for (int i = 0; i < NUM_SUBJECTS; ++i) {
            getline(ss, token, ',');
            students[studentCount].marks[i] = stoi(token);
        }
        
        // Read average
        getline(ss, token, ',');
        students[studentCount].average = stod(token);
        
        // Read grade
        getline(ss, token, ',');
        students[studentCount].grade = token[0];
        
        studentCount++;
    }
    file.close();
    cout << "Loaded " << studentCount << " students from file.\n";
}

void menu() {
    while (true) {
        int level;
        cout << "\nSelect Grade Level (6 to 9) or 0 to Exit: ";
        cin >> level;
        
        if (level == 0) {
            cout << "Exiting from the system.\n";
            cout << "Have a nice day! Goodbye!\n";
            return;
        }
        
        if (level < 6 || level > 9) {
            cout << "Invalid level. Please enter a level between 6 and 9.\n";
            continue;
        }

        cout << "\n=== Grade " << level << " Management System ===\n";
        
        while (true) {
            int choice;
            cout << "\n1. Add Student\n";
            cout << "2. Delete Student\n";
            cout << "3. Display All Students\n";
            cout << "4. Search Student by ID\n";
            cout << "5. Save Students to File\n";
            cout << "6. Back to Level Selection\n";
            cout << "7. Exit\n";
            cout << "Enter your choice: ";
            
            if (!(cin >> choice)) {
                cout << "Invalid input. Please enter a number.\n";
                clearInputBuffer();
                continue;
            }

            if (choice == 6) break;
            if (choice == 7) {
                cout << "Exiting from the system.\n";
                cout << "Have a nice day! Goodbye!\n";
                return;
            }

            switch (choice) {
                case 1:
                    addStudent();
                    break;
                case 2:
                    deleteStudent();
                    break;
                case 3:
                    displayAllStudents();
                    break;
                case 4:
                    searchStudent();
                    break;
                case 5:
                    saveStudentsToFile();
                    break;
                default:
                    cout << "Invalid choice. Please try again.\n";
                    break;
            }
        }
    }
}

int main() {
    cout << "\n" << string(60, '=') << "\n";
    cout << "     STUDENTS INFORMATION LIBRARY (Grade 6-9)     \n";
    cout << string(60, '=') << "\n\n";
    
    // Load existing data at startup
    loadStudentsFromFile();
    
    menu();
    return 0;
}
