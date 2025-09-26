obj Game {
    # has score: float;
    has grade: string;
    has grade_points: int;
    has description: string;
}

obj GradingSystem(Game) {
    # has score: float;
    has grade: string = "N/A";
    has grade_points: int = -1;
    has description: string = "N/A";

    # score = input("Enter the score (0-100): ").to(float);

    def grade_score(score: float) -> string {
        # Input validation (0 to 100)
        if not (0 <= score <= 100){
            self.grade = "Invalid";
            self.grade_points = -1;
            self.description = "Score must be between 0 and 100";
            return;
        }

        # Grading logic
        if (score >= 75) {
            self.grade = "A";
            self.grade_point = 4;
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
        return f"{score}, {self.grade},{self.grade_points},{self.description}";
    }
}
# Example execution
# if __name__ == "__main__":
# Create grading system instance with example score (68.0)
with entry {
    grader = GradingSystem();
    # grader = GradingSystem(score=68);
    # result = grader.report();
    print(f"{grader.grade_score(score=72)}");
}