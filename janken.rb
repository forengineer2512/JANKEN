
def janken
  puts "じゃんけん..."
  puts "0(グー) 1(チョキ) 2(パー) 3(戦わない)"

  player_hand = gets.to_i
  cpu_hand = rand(3)

  if player_hand == 3
    puts "戦わない"
    return false #ゲーム終了
  end

  if player_hand > 3 || player_hand < 0
    puts "不正な値です"
    return true
  end

hands = ["グー", "チョキ", "パー"]
  puts "あなた : #{player_hand} (#{hands[player_hand]})"
  puts "相手 : #{cpu_hand} (#{hands[cpu_hand]})"

#勝ち負け
#あいこ
if  player_hand == cpu_hand
      puts "あいこ"
      return true #繰り返す
#勝ち
elsif  (player_hand == 0 && cpu_hand == 1) || ( player_hand == 1 && cpu_hand == 2) || (player_hand == 2 && cpu_hand == 0)
      puts "勝ち！あっち向いて"
      puts "---------------"
      return acchi_muite_hoi(true) #勝つと呼び出す

#あいこや勝ちでもないなら負け確定
else
  puts "負け！あっち向いて"
  puts "---------------"
  return acchi_muite_hoi(false) #負けだと呼び出す"
  end
end

#あっちむいてほい
def acchi_muite_hoi(player_win)
  puts "あっち向いて"
  puts "0(上) 1(下) 2(左) 3(右)"
  
  player_direction = gets.to_i

  if player_direction > 3 || player_direction < 0
    puts "不正な値です"
    return true # じゃんけんループに戻る
  end

  cpu_direction = rand(4)
  directions = ["上", "下", "左", "右"]
  puts "あなた : #{directions[player_direction]}"
  puts "相手 : #{directions[cpu_direction]}"
  
  #向きがそろった場合(決着)
  if player_direction == cpu_direction
    puts "ホイ！"
    
    if player_win == true
      puts "あなたの勝ちです！"
    else
      puts "あなたの負けです..."
    end
    
    return false #ゲーム終了

    #向きが揃わなかった場合
  else
    puts "ホイ！"
    puts "---------------"
    puts "外れ！じゃんけんへ戻ります"
    return true #じゃんけんへ戻る
  end
end

next_game = true

puts "最初はグー"

  while next_game do
    next_game = janken
  end
