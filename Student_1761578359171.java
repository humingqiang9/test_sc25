public class Student {
    // 私有成员变量
    private String name;
    private int age;
    private String studentId;
    private String major;
    private double gpa;

    // 无参构造函数
    public Student() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
        this.major = "";
        this.gpa = 0.0;
    }

    // 有参构造函数
    public Student(String name, int age, String studentId, String major, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.major = major;
        this.gpa = gpa;
    }

    // Getter方法
    public String getName() {
        return name;
    }

    public int getAge() {
        return age;
    }

    public String getStudentId() {
        return studentId;
    }

    public String getMajor() {
        return major;
    }

    public double getGpa() {
        return gpa;
    }

    // Setter方法
    public void setName(String name) {
        this.name = name;
    }

    public void setAge(int age) {
        if (age > 0) {
            this.age = age;
        }
    }

    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    public void setMajor(String major) {
        this.major = major;
    }

    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) {
            this.gpa = gpa;
        }
    }

    // 自定义方法
    public void displayInfo() {
        System.out.println("学生信息:");
        System.out.println("姓名: " + name);
        System.out.println("年龄: " + age);
        System.out.println("学号: " + studentId);
        System.out.println("专业: " + major);
        System.out.println("GPA: " + gpa);
    }

    public boolean isExcellent() {
        return gpa >= 3.5;
    }

    public int yearsToGraduate() {
        // 假设学生在22岁毕业
        if (age < 22) {
            return 22 - age;
        } else {
            return 0;
        }
    }

    @Override
    public String toString() {
        return "Student{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", major='" + major + '\'' +
                ", gpa=" + gpa +
                '}';
    }

    // 主方法用于测试
    public static void main(String[] args) {
        // 创建学生对象
        Student student1 = new Student("张三", 20, "2021001", "计算机科学", 3.8);
        Student student2 = new Student(); // 使用无参构造函数
        
        // 设置学生2的信息
        student2.setName("李四");
        student2.setAge(19);
        student2.setStudentId("2021002");
        student2.setMajor("软件工程");
        student2.setGpa(3.2);
        
        // 显示学生信息
        student1.displayInfo();
        System.out.println();
        student2.displayInfo();
        
        // 测试其他方法
        System.out.println("\n" + student1.getName() + "是否优秀学生: " + student1.isExcellent());
        System.out.println(student2.getName() + "是否优秀学生: " + student2.isExcellent());
        
        System.out.println("\n" + student1.getName() + "距离毕业还有: " + student1.yearsToGraduate() + " 年");
        System.out.println(student2.getName() + "距离毕业还有: " + student2.yearsToGraduate() + " 年");
        
        // 测试toString方法
        System.out.println("\n使用toString方法:");
        System.out.println(student1.toString());
        System.out.println(student2.toString());
    }
}