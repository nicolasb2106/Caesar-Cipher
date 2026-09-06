require_relative '../lib/script'

describe 'caesar_cipher' do
  it 'returns YXyx! for AZaz!, -2' do
    expect(caesar_cipher("AZaz!", -2)).to eq("YXyx!")
  end

  it 'works with a shift factor of 0' do
    expect(caesar_cipher("AZ", 0)).to eq("AZ")
  end

  it 'works with small positive shift factor' do
    expect(caesar_cipher("Zz", 5)).to eq("Ee")
  end

  it 'works with large positive shift factor' do
    expect(caesar_cipher("Zz", 83)).to eq("Ee")
  end
end