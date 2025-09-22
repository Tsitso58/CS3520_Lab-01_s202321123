#include <iostream>
using namespace std;

int main() {
    int litres;
    cout << "Enter quantity of grains in litres: ";
    cin >> litres;

    int makopokopo = litres / 20;   // number of full 20L containers
    int remaining  = litres % 20;   // leftover litres

    cout << "Full makopokopo (20L) = " << makopokopo << endl;
    cout << "Remaining litres = " << remaining << endl;

    return 0;
}