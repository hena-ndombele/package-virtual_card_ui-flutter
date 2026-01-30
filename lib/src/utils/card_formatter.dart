String maskCardNumber(String pan) {
  if (pan.length < 4) return pan;
  return '**** **** **** ' + pan.substring(pan.length - 4);
}
