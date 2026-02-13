//
// Created by lmsas on 13/02/2026.
//
module accounts;

Account create_account(const int id) {
    return {id, {0.0}};
}
void deposit(Account &account, const Money amount) {
    account.balance.amount += amount.amount;
}
