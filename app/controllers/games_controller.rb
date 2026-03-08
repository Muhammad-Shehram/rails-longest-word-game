require "open-uri"
require "json"

class GamesController < ApplicationController
  def new
    @letters = Array.new(10) { (("A".."Z").to_a).sample }
  end

  def score
    # 1. Get the data from the "envelope" (params)
    # @recipe = params[:recipe].upcase
    @word = params[:word]
    # @fridge_items = params[:fridge].split(" ") # Turning the string back into an array
    @letters = params[:letters].split(" ") # Turning the string back into an array


    # 2. Run the checks
    if !included?(@word, @letters)
      @message = "The word cannot be built out of the original grid ❌"
    elsif !english_word?(@word)
      @message = "The word is valid according to the grid, but is not a valid English word ❌"
    else
      @message = "The word is valid according to the grid and is an English word ✅"
    end
  end

  private

  # This method checks if the "Smoothie" can be made from "Fridge" items
  def included?(word, letters)
    # Logic: Convert recipe to an array of words/chars and check if they are in the fridge
    word.chars.all? { |letter| word.count(letter) <= letters.count(letter) }
  end

  def english_word?(word)
    url = "https://dictionary.lewagon.com/#{word}"
    response_serialized = URI.open(url).read
    response = JSON.parse(response_serialized)
    response["found"] # This looks for a true/false value in the API result
  end
end
