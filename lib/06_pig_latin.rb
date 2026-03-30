# lib/06_pig_latin.rb

def translate(sentence)
  words = sentence.split

  words.map do |word|
    translate_word(word)
  end.join(" ")
end

def translate_word(word)
  vowels = %w[a e i o u]

  # Cas où le mot commence par une voyelle
  if vowels.include?(word[0])
    return word + "ay"
  end

  # Cas particuliers : "qu" et "sch"
  if word.start_with?("qu")
    return word[2..-1] + "quay"
  elsif word.start_with?("sch")
    return word[3..-1] + "schay"
  end

  # Cas où "qu" suit une consonne (ex: "square")
  if word[1..2] == "qu"
    return word[3..-1] + word[0..2] + "ay"
  end

  # Sinon, déplacer les consonnes initiales jusqu'à la première voyelle
  consonant_cluster = word[/\A[^aeiou]+/]
  word[consonant_cluster.length..-1] + consonant_cluster + "ay"
end
