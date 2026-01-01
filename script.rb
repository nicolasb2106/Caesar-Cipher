def caesar_cipher(string, shift_factor)
  norm_shift = shift_factor % 26
  ascii_values = string.bytes
  new_ascii_values = ascii_values.map do |value|
    if value >= 65 && value <= 90 && value + norm_shift > 90
      64 + value + norm_shift - 90
    elsif value >= 97 && value <= 122 && value + norm_shift > 122
      96 + value + norm_shift - 122
    elsif (value >= 65 && value <= 90) || (value >= 97 && value <= 122)
      value + norm_shift
    else
      value
    end
  end
  new_ascii_values.map {|value| value.chr}.join
end

# Ascii_dez_values: A = 65, Z = 90, a = 97, z = 122

p caesar_cipher("AZaz!", -2)