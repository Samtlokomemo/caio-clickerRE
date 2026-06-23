image_alpha -= .02;
if(image_alpha <= 0){instance_destroy(id)};

// Movimento
y--;

// Vai e volta
x = x + sin(timer * .08) * .5;
timer++;
