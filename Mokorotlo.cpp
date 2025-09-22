#include <iostream>
using namespace std;

int main() {
    int n;
    cout << "Enter height of Mokorotlo: ";
    cin >> n;

    for (int i = 1; i <= n; i++) {
        // Print spaces
        for (int c = 0;  c< n - i; c++) {
            cout << " ";
        }
        // Print stars
        for (int j = 0; j < 2 * i - 1; j++) {
            cout << "*";
        }
        cout << endl;
    }

    return 0;
}
