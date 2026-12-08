
Table carData;

Car[] cars;
Observation[] observations;

int totalObservations = 0;
int totalCars = 0;

// SETUP
void setup() {
  size(1500, 1000);
  smooth();
  textFont(createFont("Arial", 14));

  carData = loadTable("Cars.csv", "header");

  // Count observations and cars
  for (TableRow row : carData.rows()) {
    String day = row.getString(3);

    if (day == null || day.trim().equals("") ||
        day.trim().equalsIgnoreCase("Day")) {
      continue;
    }

    int count = row.getInt(0);

    if (count <= 0) {
      continue;
    }

    totalObservations++;
    totalCars += count;
  }

  // Create arrays
  cars = new Car[totalCars];
  observations = new Observation[totalObservations];

  int index = 0;
  int dateIndex = 0;

  // Read CSV data
  for (TableRow row : carData.rows()) {
    String date = row.getString(3);

    if (date == null || date.trim().equals("") ||
        date.trim().equalsIgnoreCase("Day")) {
      continue;
    }

    int count = row.getInt(0);

    if (count <= 0) {
      continue;
    }

    String colour = row.getString(1).trim();
    String brand = row.getString(2).trim();
    String vehicleType = row.getString(4).trim();

    // Create an observation object
    observations[dateIndex] = new Observation(
      date, count, dateIndex
    );

    // Create individual car objects
    for (int j = 0; j < count; j++) {
      cars[index] = new Car(
        colour, brand, vehicleType,
        observations[dateIndex], j
      );

      index++;
    }

    dateIndex++;
  }

  println("Total observations: " + totalObservations);
  println("Total cars: " + totalCars);
}

// DRAW
void draw() {
  background(248, 247, 243);

  // Main heading
  fill(35);
  textAlign(CENTER);
  textSize(34);
  text("My Observation of Cars", width/2, 45);

  // Subtitle
  textSize(15);
  fill(110);
  text("A visual exploration of cars observed over time",
       width/2, 75);

  // Display totals
  fill(35);
  textSize(17);
  text(totalObservations + " OBSERVATIONS", 550, 115);
  text(totalCars + " CARS RECORDED", 950, 115);

  // Display legend
  drawLegend();

  // Display observation boxes and dates
  for (int i = 0; i < observations.length; i++) {
    observations[i].display();
  }

  // Display car circles
  for (int i = 0; i < cars.length; i++) {
    cars[i].display();
  }

  // Display hover information
  for (int i = 0; i < cars.length; i++) {
    if (cars[i].isMouseOver()) {
      cars[i].displayInformation();
      break;
    }
  }
}

// LEGEND
void drawLegend() {
  fill(255);
  stroke(210);
  strokeWeight(1);
  rect(50, 135, 1400, 60, 10);

  textAlign(LEFT);
  textSize(13);

  // Colour examples
  drawColourKey("Black", color(40), 75);
  drawColourKey("White", color(255), 175);
  drawColourKey("Grey", color(145), 275);
  drawColourKey("Blue", color(55, 125, 210), 375);
  drawColourKey("Silver", color(190, 195, 200), 475);
  drawColourKey("Red", color(215, 55, 65), 575);
  drawColourKey("Green", color(65, 155, 95), 675);

  // Separator
  stroke(210);
  line(770, 147, 770, 183);

  // Hollow circles for vehicle types
  noFill();
  stroke(75);
  strokeWeight(1.5);

  ellipse(825, 165, 26, 26);
  ellipse(950, 165, 19, 19);
  ellipse(1090, 165, 12, 12);

  // Vehicle type labels
  fill(60);
  textSize(13);

  text("SUV", 845, 170);
  text("Saloon", 970, 170);
  text("Hatchback", 1110, 170);

  // Hover instructions
  fill(100);
  textSize(11);
  text("Hover over a car", 1270, 170);
}

// COLOUR KEY
void drawColourKey(String name, color c, float x) {
  fill(c);
  stroke(100);
  strokeWeight(1);
  ellipse(x, 165, 17, 17);

  fill(60);
  textSize(12);
  text(name, x + 15, 170);
}
