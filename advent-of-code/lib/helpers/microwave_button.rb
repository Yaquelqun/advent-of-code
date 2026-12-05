# frozen_string_literal: true

module Helpers
  # Helper class for the MicrowaveButtonPusher.
  # It represents one button
  class MicrowaveButton
    attr_reader :button_action

    def initialize(button:)
      @button_action = determine_button_action(button)
    end

    def push(input)
      button_action.call(input)
    end

    private

    def determine_button_action(button)
      case button
      when "[bksp]"
        -> { _1.to_s[0..-2].to_i }
      when "[oct]"
        -> { _1.to_s(8).to_i }
      when /\[(?<value_to_append>\d)\]/ # Basic button, appends a number
        value = Regexp.last_match(:value_to_append)
        -> { _1.to_s.concat(value).to_i }
      when /\[\*(?<value_to_multiply>\d)\]/
        value = Regexp.last_match(:value_to_multiply).to_i
        -> { _1.*(value) }
      when /\[\/(?<value_to_divide>\d)\]/ # rubocop:disable Style/RegexpLiteral
        value = Regexp.last_match(:value_to_divide).to_i
        -> { _1./(value) }
      when /\[(?<value_to_replace>\d)->(?<new_value>\d)\]/
        from = Regexp.last_match(:value_to_replace)
        to = Regexp.last_match(:new_value)
        -> { _1.to_s.gsub(from, to).to_i }
      end
    end
  end
end
