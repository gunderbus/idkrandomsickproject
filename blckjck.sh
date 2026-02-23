#!/bin/bash

# Blackjack Hand Calculator & Strategy Advisor

calculate_score() {
    local cards=("$@")
    local score=0
    local aces=0

    for card in "${cards[@]}"; do
        if [[ "$card" =~ ^[0-9]+$ ]]; then
            score=$((score + card))
        elif [[ "$card" =~ ^[JQK]$ ]]; then
            score=$((score + 10))
        elif [[ "$card" == "A" ]]; then
            aces=$((aces + 1))
            score=$((score + 11))
        fi
    done

    # Adjust for Aces if score is over 21
    while [ $score -gt 21 ] && [ $aces -gt 0 ]; do
        score=$((score - 10))
        aces=$((aces - 1))
    done

    echo $score
}

get_strategy() {
    local player_score=$1
    local dealer_upcard=$2

    # Basic Strategy Logic (Simplified)
    if [ $player_score -ge 17 ]; then
        echo "STAY"
    elif [ $player_score -ge 13 ] && [ "$dealer_upcard" -le 6 ]; then
        echo "STAY"
    elif [ $player_score -eq 12 ] && [ "$dealer_upcard" -ge 4 ] && [ "$dealer_upcard" -le 6 ]; then
        echo "STAY"
    else
        echo "HIT"
    fi
}

echo "--- Blackjack Calculator ---"
read -p "Enter your cards (e.g., 8 10 A): " -a player_cards
read -p "Enter dealer's upcard (2-10 or J, Q, K, A): " dealer_raw

# Convert dealer face cards to numeric for logic
if [[ "$dealer_raw" =~ ^[JQK]$ ]]; then
    dealer_val=10
elif [[ "$dealer_raw" == "A" ]]; then
    dealer_val=11
else
    dealer_val=$dealer_raw
fi

score=$(calculate_score "${player_cards[@]}")
strategy=$(get_strategy $score $dealer_val)

echo "----------------------------"
echo "Your Total Score: $score"
if [ $score -gt 21 ]; then
    echo "Status: BUST"
elif [ $score -eq 21 ]; then
    echo "Status: BLACKJACK!"
else
    echo "Recommended Move: $strategy"
fi