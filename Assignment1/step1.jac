class GradingSystem {
    def init(self: GradingSystem, score: float){
        self.score = score;
        self.grade = "N/A";
        self.grade_points = -1;
        self.description = "N/A";
    }

    def grade_score(self: GradingSystem){
        # Input validation (0 to 100)
        if not (0 <= self.score <= 100){
            self.grade = "Invalid";
            self.grade_points = -1;
            self.description = "Score must be between 0 and 100";
            return;
        }

        # Grading logic
        if (self.score >= 75) {
            self.grade = "A";
            self.grade_point = 4;
            self.description = "PASS";
        }
        elif self.score >= 65 {
            self.grade = "B";
            self.grade_points = 3;
            self.description = "PASS";
        }
        elif self.score >= 55 {
            self.grade = "C";
            self.grade_points = 2;
            self.description = "PASS";
        }
        elif self.score >= 50 {
            self.grade = "D";
            self.grade_points = 1;
            self.description = "PASS";
        }
        else {
            self.grade = "F";
            self.grade_points = 0;
            self.description = "FAIL";
        }
    }

    def report(self: GradingSystem) -> dict{
        # Execute grading logic and return results
        self.grade_score();
        return f"{self.score}, {self.grade},{self.grade_points},{self.description}";
    }
}
# Example execution
# if __name__ == "__main__":
# Create grading system instance with example score (68.0)
with entry {
    grader = GradingSystem(score=68);
    result = grader.report();
    print(f"{result}");
}