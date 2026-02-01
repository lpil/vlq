import gleeunit
import vlq

pub fn main() -> Nil {
  gleeunit.main()
}

pub fn roundtrip_0_test() {
  assert vlq.encode64([0]) == "A"
  assert vlq.decode64("A") == Ok([0])
}

pub fn roundtrip_1_test() {
  assert vlq.encode64([1]) == "C"
  assert vlq.decode64("C") == Ok([1])
}

pub fn roundtrip_neg1_test() {
  assert vlq.encode64([-1]) == "D"
  assert vlq.decode64("D") == Ok([-1])
}

pub fn roundtrip_3_test() {
  assert vlq.encode64([3]) == "G"
  assert vlq.decode64("G") == Ok([3])
}

pub fn roundtrip_123_test() {
  assert vlq.encode64([123]) == "2H"
  assert vlq.decode64("2H") == Ok([123])
}

pub fn roundtrip_123456789_test() {
  assert vlq.encode64([123_456_789]) == "qxmvrH"
  assert vlq.decode64("qxmvrH") == Ok([123_456_789])
}

pub fn roundtrip_0_0_0_0_test() {
  assert vlq.encode64([0, 0, 0, 0]) == "AAAA"
  assert vlq.decode64("AAAA") == Ok([0, 0, 0, 0])
}

pub fn roundtrip_0_0_16_1_test() {
  assert vlq.encode64([0, 0, 16, 1]) == "AAgBC"
  assert vlq.decode64("AAgBC") == Ok([0, 0, 16, 1])
}

pub fn roundtrip_3_0_0_0_test() {
  assert vlq.encode64([3, 0, 0, 0]) == "GAAA"
  assert vlq.decode64("GAAA") == Ok([3, 0, 0, 0])
}

pub fn roundtrip_123_456_789_test() {
  assert vlq.encode64([123, 456, 789]) == "2HwcqxB"
  assert vlq.decode64("2HwcqxB") == Ok([123, 456, 789])
}

pub fn roundtrip_8_0_4_16_test() {
  assert vlq.encode64([8, 0, 4, 16]) == "QAIgB"
  assert vlq.decode64("QAIgB") == Ok([8, 0, 4, 16])
}

pub fn roundtrip_min_int_test() {
  assert vlq.encode64([-2_147_483_648]) == "B"
  assert vlq.decode64("B") == Ok([-2_147_483_648])
}

pub fn roundtrip_max_int_test() {
  assert vlq.encode64([2_147_483_647]) == "+/////D"
  assert vlq.decode64("+/////D") == Ok([2_147_483_647])
}

pub fn decode_invalid_test() {
  assert vlq.decode64("!") == Error(Nil)
  assert vlq.decode64("A!A") == Error(Nil)
}
