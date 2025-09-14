//
//  GameView.swift
//  HeadsHands
//
//  Created by Тарас Шапаренко on 10.09.2025.
//



import SwiftUI

struct BattleView: View {
    @StateObject var viewModel = GameViewModel(
        player: Player(attack: 12, deff: 6, health: 60, minDamage: 5, maxDamage: 12),
        monster: Monster(attack: 10, deff: 5, health: 50, minDamage: 4, maxDamage: 10)
    )
    
    @State private var playerOffset: CGFloat = 0
    @State private var monsterOffset: CGFloat = 0

    var body: some View {
        VStack(spacing: 30) {
            Spacer()
            
            HStack {
                VStack {
                    Image(Constants.playerImage)
                        .resizable()
                        .frame(width: Constants.imageSize, height: Constants.imageSize)
                        .offset(x: playerOffset)
                        .animation(.easeInOut(duration: 0.2), value: playerOffset)
                    
                    Text("Игрок: \(viewModel.player.health)/\(viewModel.player.maxHealth) HP")
                    ProgressView(value: Double(viewModel.player.health), total: Double(viewModel.player.maxHealth))
                        .accentColor(.green)
                }
                
                VStack {
                    Image(Constants.monsterImage)
                        .resizable()
                        .frame(width: Constants.imageSize, height: Constants.imageSize)
                        .offset(x: monsterOffset)
                        .animation(.easeInOut(duration: 0.2), value: monsterOffset)
                    
                    Text("Монстр: \(viewModel.monster.health)/\(viewModel.monster.maxHealth) HP")
                    ProgressView(value: Double(viewModel.monster.health), total: Double(viewModel.monster.maxHealth))
                        .accentColor(.red)
                }
            }
            
            Text(viewModel.gameMessage)
                .padding()
                .multilineTextAlignment(.center)
            
            VStack(spacing: 15) {
                HStack(spacing: 20) {
                    Button("Атаковать") {
                        playerOffset = 20
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) { playerOffset = 0 }
                        viewModel.playerAttack()
                    }
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)

                    Button("Исцелить") {
                        viewModel.playerHeal()
                    }
                    .padding()
                    .background(Color.orange)
                    .foregroundColor(.white)
                    .cornerRadius(10)
                }
                .padding(.top, 300)
                
                Button("Перезапустить") {
                    viewModel.restartGame()
                }
                .padding()
                .background(Color.purple)
                .foregroundColor(.white)
                .cornerRadius(10)
            }
            
            Spacer()
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background()
    }
}

private enum Constants {
    static let backgroundColor = Color.gray.opacity(0.2)
    static let playerImage = "player"
    static let monsterImage = "monster"
    static let imageSize: CGFloat = 200
}

struct BattleView_Previews: PreviewProvider {
    static var previews: some View {
        BattleView()
    }
}
