/**
 * 学生信息类
 * 包含学生的基本信息和相关操作方法
 */
public class StudentInfo_jkl901 {
    // 私有属性
    private String studentId;
    private String name;
    private int age;
    private String major;
    private double gpa;
    
    // 无参构造函数
    public StudentInfo_jkl901() {
        this.studentId = "";
        this.name = "";
        this.age = 0;
        this.major = "";
        this.gpa = 0.0;
    }
    
    // 有参构造函数
    public StudentInfo_jkl901(String studentId, String name, int age, String major, double gpa) {
        this.studentId = studentId;
        this.name = name;
        this.age = age;
        this.major = major;
        this.gpa = gpa;
    }
    
    // Getter方法
    public String getStudentId() {
        return studentId;
    }
    
    public String getName() {
        return name;
    }
    
    public int getAge() {
        return age;
    }
    
    public String getMajor() {
        return major;
    }
    
    public double getGpa() {
        return gpa;
    }
    
    // Setter方法
    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }
    
    public void setName(String name) {
        this.name = name;
    }
    
    public void setAge(int age) {
        if (age > 0 && age < 150) { // 年龄合理性检查
            this.age = age;
        } else {
            System.out.println("输入的年龄不合理！");
        }
    }
    
    public void setMajor(String major) {
        this.major = major;
    }
    
    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) { // GPA合理性检查
            this.gpa = gpa;
        } else {
            System.out.println("GPA应在0.0-4.0之间！");
        }
    }
    
    // 显示学生信息的方法
    public void displayStudentInfo() {
        System.out.println("=== 学生信息 ===");
        System.out.println("学号: " + studentId);
        System.out.println("姓名: " + name);
        System.out.println("年龄: " + age);
        System.out.println("专业: " + major);
        System.out.println("GPA: " + gpa);
        System.out.println("===============");
    }
    
    // 计算成绩等级的方法
    public String getGradeLevel() {
        if (gpa >= 3.7) {
            return "A (优秀)";
        } else if (gpa >= 3.0) {
            return "B (良好)";
        } else if (gpa >= 2.0) {
            return "C (及格)";
        } else {
            return "D (不及格)";
        }
    }
    
    // 判断是否为优秀学生的方法
    public boolean isExcellentStudent() {
        return gpa >= 3.7;
    }
    
    // 主方法用于测试
    public static void main(String[] args) {
        // 创建学生对象
        StudentInfo_jkl901 student1 = new StudentInfo_jkl901("2023001", "张三", 20, "计算机科学", 3.8);
        StudentInfo_jkl901 student2 = new StudentInfo_jkl901();
        
        // 显示学生1信息
        student1.displayStudentInfo();
        System.out.println("成绩等级: " + student1.getGradeLevel());
        System.out.println("是否为优秀学生: " + student1.isExcellentStudent());
        
        // 设置学生2的信息
        student2.setStudentId("2023002");
        student2.setName("李四");
        student2.setAge(19);
        student2.setMajor("软件工程");
        student2.setGpa(3.2);
        
        // 显示学生2信息
        student2.displayStudentInfo();
        System.out.println("成绩等级: " + student2.getGradeLevel());
        System.out.println("是否为优秀学生: " + student2.isExcellentStudent());
    }
}