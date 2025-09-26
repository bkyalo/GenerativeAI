# score = input("Enter the score (0-100): ").to(float);
impl GradingSystem.init{
    self.grade = "N/A";
    self.grade_points = -1;
    self.description = "N/A";
}

impl GradingSystem.grade_score(score: float) {
    # Input validation (0 to 100)
    if not (0 <= score <= 100){
        self.grade = "Invalid";
        self.grade_points = -1;
        self.description = "Score must be between 0 and 100";
        # return;
    }

    # Grading logic
    elif (score >= 75) {
        self.grade = "A";
        self.grade_points = 4;
        self.description = "PASS";
    }
    elif score >= 65 {
        self.grade = "B";
        self.grade_points = 3;
        self.description = "PASS";
    }
    elif score >= 55 {
        self.grade = "C";
        self.grade_points = 2;
        self.description = "PASS";
    }
    elif score >= 50 {
        self.grade = "D";
        self.grade_points = 1;
        self.description = "PASS";
    }
    else {
        self.grade = "F";
        self.grade_points = 0;
        self.description = "FAIL";
    }
    print(f"{score}, {self.grade},{self.grade_points},{self.description}");
}