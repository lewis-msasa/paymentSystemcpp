//
// Created by lmsas on 13/02/2026.
//

export module transactions;

import accounts;
import common.money;

export void transfer(Account& from, Account& to, const Money& amount);
