//
// Created by lmsas on 13/02/2026.
//
module transactions;

void transfer(Account &from, Account &to, const Money &amount) {
    from.balance.amount -= amount.amount;
    to.balance.amount += amount.amount;
}
