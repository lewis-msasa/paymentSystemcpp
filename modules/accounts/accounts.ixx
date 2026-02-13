//
// Created by lmsas on 13/02/2026.
//

export module accounts;

import common.money;

export struct Account {
    int id;
    Money balance;
};

export Account create_account(int id);
export void deposit(Account &account, Money amount);