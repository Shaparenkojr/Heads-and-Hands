//
//  GameViewModel.swift
//  HeadsHands
//
//  Created by Тарас Шапаренко on 11.09.2025.
//
import Foundation

class GameViewModel: ObservableObject {
    @Published var player: Player
    @Published var monster: Monster
    @Published var gameMessage: String = ""
    
    init(player: Player, monster: Monster) {
        self.player = player
        self.monster = monster
    }
    
    func checkGameOver() -> Bool {
        if !player.isAlive() {
            gameMessage = "Монстр победил!"
            return true
        } else if !monster.isAlive() {
            gameMessage = "Игрок победил!"
            return true
        }
        return false
    }
    
    func playerAttack() {
        if checkGameOver() { return }
        
        let damage = player.attackTargetWithDamage(target: monster)
        gameMessage = "Игрок атаковал и нанес \(damage) урона!"
        
        if checkGameOver() { return }
        
        let monsterHeal = monster.healIfNeeded()
        if monsterHeal > 0 {
            gameMessage += "\nМонстр восстановил \(monsterHeal) HP!"
        }
        
        let monsterDamage = monster.attackTargetWithDamage(target: player)
        gameMessage += "\nМонстр атаковал и нанес \(monsterDamage) урона!"
        
        _ = checkGameOver()
    }
    
    func playerHeal() {
        if checkGameOver() { return }
        
        let healed = player.healAndReturnAmount()
        if healed > 0 {
            gameMessage = "Игрок восстановил \(healed) здоровья! Осталось лечений: \(player.remainingHeals)"
        } else {
            gameMessage = "Лечения закончились! Больше лечиться нельзя."
        }
        
        if checkGameOver() { return }
        
        let monsterHeal = monster.healIfNeeded()
        if monsterHeal > 0 {
            gameMessage += "\nМонстр восстановил \(monsterHeal) HP!"
        }
        
        let monsterDamage = monster.attackTargetWithDamage(target: player)
        gameMessage += "\nМонстр атаковал и нанес \(monsterDamage) урона!"
        
        _ = checkGameOver()
    }

    
    func restartGame() {
        player.setHealth(player.maxHealth)
        player.resetHealingUses()
        monster.setHealth(monster.maxHealth)
        gameMessage = "Игра началась заново!"
    }
}
