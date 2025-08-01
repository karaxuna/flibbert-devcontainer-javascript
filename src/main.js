// @import gpio.gpio_set_direction 2 1
// @import env.delay 1 0
// @import gpio.gpio_set_level 2 1

// Configure GPIO pin 2 as output (mode 2)
gpio_set_direction(2, 2);

// Blink LED forever
while (true) {
  gpio_set_level(2, 1); // Turn on LED
  delay(1000); // Wait 1 second
  gpio_set_level(2, 0); // Turn off LED
  delay(1000); // Wait 1 second
}
