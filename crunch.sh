#!/bin/bash
if [ "$#" -lt 2 ]; then
   echo "Usage: $0 [sum|avg|max|min] [number1] [number2] ..."
   exit 1	
fi	

OPERATION=$1
shift

NUMBERS=("$@")

case $OPERATION in 
   sum)
      result=0
      for num in "${NUMBERS[@]}"; do
          result=$((result + num))
      done
      echo "Sum: $result"
      ;;

   avg)
      sum=0
      count=0
      for num in "${NUMBERS[@]}"; do
       	  sum=$((sum + num))
          count=$((count + 1))
      done
      result=$(echo "scale=2; $sum / $count" | bc)
      echo "Average: $result"
      ;;

   max)
      result=${NUMBERS[0]}
      for num in "${NUMBERS[@]}"; do
          if [ "$num" -gt "$result" ]; then
            result=$num
          fi
      done
      echo "Maximum is: $result"
      ;;

   min)
      result=${NUMBERS[0]}
      for num in "${NUMBERS[@]}"; do
          if [ "$num" -lt "$result" ]; then
            result=$num   
          fi
      done   
      echo "Minimum is: $result"
      ;;

     *)
      echo "Error: '$OPERATION' is not supported. Only avg, sum, max, min."
      exit 1
      ;;
esac

exit 0 
