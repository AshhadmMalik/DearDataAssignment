
// CLASS 1: OBSERVATION

class Observation {

  String date;
  int carCount;
  int observationIndex;

  // Constructor
  Observation(String d, int count, int index) {
    date = d;
    carCount = count;
    observationIndex = index;
  }

  // Horizontal position
  float getX() {
    int column = observationIndex % 20;
    return 75 + column * 71;
  }

  // Vertical position
  float getY() {
    int row = observationIndex / 20;
    return 225 + row * 150;
  }

  // Display observation box
  void display() {
    float x = getX();
    float y = getY();

    fill(255);
    stroke(220);
    strokeWeight(1);
    rect(x - 30, y - 15, 60, 140, 8);

    // Display date
    fill(70);
    textSize(12);
    textAlign(CENTER);

    String shortDate = date;

    // Remove year from date if present
    String[] dateParts = split(date, '/');

    if (dateParts.length == 3) {
      shortDate = dateParts[0] + "/" + dateParts[1];
    }

    text(shortDate, x, y + 116);
  }
}


// CLASS 2: CAR

class Car {

  String colour;
  String brand;
  String vehicleType;

  Observation observation;
  int positionInGroup;

  // Constructor
  Car(String c, String b, String v,
      Observation obs, int position) {
    colour = c;
    brand = b;
    vehicleType = v;
    observation = obs;
    positionInGroup = position;
  }

  // Circle size
  float getCircleSize() {
    if (vehicleType.equalsIgnoreCase("SUV")) {
      return 26;
    } else if (vehicleType.equalsIgnoreCase("Saloon")) {
      return 19;
    } else {
      return 12;
    }
  }

  // Car colour
  color getCarColour() {
    if (colour.equalsIgnoreCase("Black")) {
      return color(40, 40, 40);
    } else if (colour.equalsIgnoreCase("White")) {
      return color(255, 255, 255);
    } else if (colour.equalsIgnoreCase("Grey")) {
      return color(145, 145, 145);
    } else if (colour.equalsIgnoreCase("Blue")) {
      return color(55, 125, 210);
    } else if (colour.equalsIgnoreCase("Silver")) {
      return color(190, 195, 200);
    } else if (colour.equalsIgnoreCase("Red")) {
      return color(215, 55, 65);
    } else if (colour.equalsIgnoreCase("Green")) {
      return color(65, 155, 95);
    }

    return color(150);
  }

  // Horizontal position
  float getX() {
    return observation.getX();
  }

  // Vertical position
  float getY() {
    float spacing = 28;
    int groupCount = observation.carCount;

    if (groupCount > 4) {
      spacing = 84.0 / (groupCount - 1);
    }

    return observation.getY() + 45
      + (positionInGroup - (groupCount - 1) / 2.0)
      * spacing;
  }

  // Display car circle
  void display() {
    fill(getCarColour());
    stroke(75);
    strokeWeight(1);

    ellipse(
      getX(),
      getY(),
      getCircleSize(),
      getCircleSize()
    );
  }

  // Detect mouse position
  boolean isMouseOver() {
    float distance = dist(
      mouseX, mouseY, getX(), getY()
    );

    return distance < getCircleSize() / 2;
  }

  // Display car information
  void displayInformation() {
    float panelX = constrain(
      mouseX + 120, 120, width - 120
    );

    float panelY = constrain(
      mouseY, 120, height - 120
    );

    // Information panel
    fill(255);
    stroke(80);
    strokeWeight(2);
    ellipse(panelX, panelY, 215, 215);

    // Heading
    fill(35);
    textAlign(CENTER);
    textSize(16);
    text("CAR INFORMATION", panelX, panelY - 65);

    // Brand
    textSize(14);
    text(brand, panelX, panelY - 32);

    // Car details
    textSize(12);
    text("Colour: " + colour, panelX, panelY - 5);
    text("Type: " + vehicleType, panelX, panelY + 20);
    text("Date: " + observation.date, panelX, panelY + 45);
    text("Cars recorded: " + observation.carCount,
         panelX, panelY + 70);
  }
}
