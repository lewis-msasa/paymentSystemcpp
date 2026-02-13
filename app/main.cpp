import accounts;
import common.money;
import transactions;

#include <iostream>

int main() {

    Account a = create_account(1);
    Account b = create_account(2);

    deposit(a, {1000});
    transfer(a,b, {250});

    std::cout << "A balance: " << a.balance.amount << std::endl;
    std::cout << "B balance: " << b.balance.amount << std::endl;
    std::cout << "Hello World!" << std::endl;
    return 0;
}