public class YangHuiTriangle {
    public static void main(String[] args) {
        int rows = 10;
        printYangHuiTriangle(rows);
    }

    /**
     * 打印指定行数的杨辉三角形。
     *
     * @param rows 杨辉三角的行数
     */
    public static void printYangHuiTriangle(int rows) {
        if (rows <= 0) {
            throw new IllegalArgumentException("行数必须大于 0");
        }

        long[][] triangle = new long[rows][rows];

        for (int i = 0; i < rows; i++) {
            triangle[i][0] = 1;
            triangle[i][i] = 1;

            for (int j = 1; j < i; j++) {
                triangle[i][j] = triangle[i - 1][j - 1] + triangle[i - 1][j];
            }
        }

        for (int i = 0; i < rows; i++) {
            for (int k = 0; k < rows - i - 1; k++) {
                System.out.print("   ");
            }

            for (int j = 0; j <= i; j++) {
                System.out.printf("%6d", triangle[i][j]);
            }

            System.out.println();
        }
    }
}
