obj Game {
    has grade: string;
    has grade_points: int;
    has description: string;
}

obj GradingSystem(Game) {
    has score: float;
    def init;
    def grade_score(score: float);
}
# Example execution
# if __name__ == "__main__":
# Create grading system instance with example score (68.0)
with entry {
    grader = GradingSystem();
    grader.grade_score(score=-20);
    grader.grade_score(score=12);
    grader.grade_score(score=52);
    grader.grade_score(score=62);
    grader.grade_score(score=72);
    grader.grade_score(score=82);
    grader.grade_score(score=102);
}