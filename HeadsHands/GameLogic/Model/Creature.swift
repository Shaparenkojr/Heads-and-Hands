//
//  Creature.swift
//  HeadsHands
//
//  Created by Тарас Шапаренко on 10.09.2025.
//

import Foundation

class Creatures {
    private(set) var attack: Int
    private(set) var deff: Int
    private(set) var health: Int
    private(set) var minDamage: Int
    private(set) var maxDamage: Int
    let maxHealth: Int
    
    init(attack: Int, deff: Int, health: Int, minDamage: Int, maxDamage: Int) {
        self.attack = max(1, min(30, attack))
        self.deff = max(1, min(30, deff))
        self.health = max(0, health)
        self.minDamage = min(minDamage, maxDamage)
        self.maxDamage = max(minDamage, maxDamage)
        self.maxHealth = health
    }
    
    func setHealth(_ value: Int) {
        health = max(0, min(value, maxHealth))
    }
    
    func isAlive() -> Bool {
        return health > 0
    }
    
    func attackTargetWithDamage(target: Creatures) -> Int {
        var modifier = attack - target.deff + 1 + Int.random(in: -1...1)
        if modifier < 1 { modifier = 1 }
        
        for _ in 1...modifier {
            let dice = Int.random(in: 1...6)
            if dice >= 5 {
                var damage = Int.random(in: minDamage...maxDamage)
                
                // Критический удар
                if dice == 6 {
                    damage *= 2
                }
                
                let safeDamage = max(damage, 0)
                target.setHealth(target.health - safeDamage)
                return safeDamage
            }
        }
        return 0
    }
}

class Player: Creatures {
    private var healingUses = 0
    private let maxHealingUses = 4
    
    func healAndReturnAmount() -> Int {
        guard healingUses < maxHealingUses else { return 0 }
        
        let percent = Int.random(in: 20...30)
        let amount = Int(Double(maxHealth) * Double(percent) / 100.0)
        setHealth(health + amount)
        healingUses += 1
        return amount
    }
    
    func resetHealingUses() {
        healingUses = 0
    }
    
    var remainingHeals: Int {
        maxHealingUses - healingUses
    }
}

class Monster: Creatures {
    func healIfNeeded() -> Int {
        guard health < maxHealth / 3 else { return 0 }
        
        let percent = Int.random(in: 15...25)
        let amount = Int(Double(maxHealth) * Double(percent) / 100.0)
        setHealth(health + amount)
        return amount
    }
}


