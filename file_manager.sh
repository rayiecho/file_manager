#!/bin/bash
echo "File manager is starting..."

mkdir -p company/hr company/engineering company/finance company/backup
echo "Directories created"

echo "Manager reports" > company/hr/manager.txt
echo "Secretary reports" > company/hr/secretary.txt
echo "Support reports" > company/hr/support.txt

echo "Budget report" > company/finance/budget.txt
echo "Invoice report" > company/finance/invoice.txt
echo "Account report" > company/finance/account.txt

echo "Code review" > company/engineering/code.txt
echo "System design" > company/engineering/design.txt
echo "Testing report" > company/engineering/testing.txt

echo "Files created with content"

cp company/hr/*.txt company/backup
echo "HR files copied to backup"

mv company/finance/*.txt company/engineering
rm -r company/finance
echo "Finance files moved to engineering and the finance folder deleted"

echo "=========================================="
echo "           COMPANY SUMMARY                "
echo "=========================================="
echo "HR:"
ls company/hr/
echo "Engineering:"
ls company/engineering/
echo "Backup:"
ls company/backup/
echo "Done!"

rm -rf company
