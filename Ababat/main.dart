import 'dart:io';

void main(){

    const double passingGradethreshold = 60.0;
    const double maximumScore = 100.0;
    const double assignmentWeight = 0.2;
    const double midtermWeight = 0.3;
    const double finalExamWeight = 0.5;

    stdout.write("Enter your name: ");
    String? name = (stdin.readLineSync()!);

    double assignmentScore, midtermScore, finalExamScore;

    try{
        stdout.write("Enter assignment score(0 - $maximumScore.)");
        assignmentScore = double.parse(stdin.readLineSync()!);
        if (assignmentScore < 0 || assignmentScore > maximumScore){
            throw FormatException("Score must be between 0 and $maximumScore.");
        }

        stdout.write("Enter midterm score(0 - $maximumScore.)");
        midtermScore = double.parse(stdin.readLineSync()!);
        if (midtermScore < 0 || midtermScore > maximumScore){
            throw FormatException("Score must be between 0 and $maximumScore.");
        }

        stdout.write("Enter finalexam score(0 - $maximumScore.)");
        finalexam = double.parse(stdin.readLineSync()!);
        if (finalexam < 0 || finalexam > maximumScore){
            throw FormatException("Score must be between 0 and $maximumScore.");
        }
    }catch(e);{
        print("Invalid input: $e");
        return;
    }

    double finalGrade = (assignmentScore * assignmentWeight) +
                        (midtermScore * midtermWeight) +
                        (finalExamScore * finalExamWeight);

    String status = finalGrade >= passingGradethreshold ? "Passed" : "Failed";

    print("\n===Student Grade Report ===");
    print("Name: $studentName");
    print("Assignment Score: ${assignmentScore.toStringAsFixed(1)}");
    print("Midterm Score: ${assignmentScore.toStringAsFixed(1)}");
    print("FinalExam Score: ${assignmentScore.toStringAsFixed(1)}");
    print("Final Grade: ${studentName.toStringAsFixed(status)}");
}
