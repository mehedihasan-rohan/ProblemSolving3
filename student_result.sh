#!/bin/bash

pass=0
fail=0

echo "Enter number of students:"
read n

for ((i=1; i<=n; i++)); do
    echo "Enter Student ID:"
    read id

    echo "Enter marks of 3 subjects:"
    read m1 m2 m3

    total=$((m1+m2+m3))
    percentage=$((total*100/300))

    if [ $percentage -ge 40 ]; then
        grade="Pass"
        pass=$((pass+1))
    else
        grade="Fail"
        fail=$((fail+1))
    fi

    echo "--------------------------"
    echo "Student ID: $id"
    echo "Total Marks: $total"
    echo "Percentage: $percentage%"
    echo "Grade: $grade"
done

echo "====== FINAL SUMMARY ======"
echo "Total Pass Students: $pass"
echo "Total Fail Students: $fail"
