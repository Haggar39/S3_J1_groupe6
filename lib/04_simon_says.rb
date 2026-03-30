# lib/04_simon_says.rb

def echo(word)
  word
end

def shout(words)
  words.upcase
end

def repeat(word, times = 2)
  ([word] * times).join(" ")
end

def start_of_word(word, n)
  word[0...n]
end

def first_word(sentence)
  sentence.split.first
end

def titleize(sentence)
  little_words = ["and", "the", "over"]
  words = sentence.split
  words.map!.with_index do |w, i|
    if i == 0 || !little_words.include?(w)
      w.capitalize
    else
      w
    end
  end
  words.join(" ")
end
