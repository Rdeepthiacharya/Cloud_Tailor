package dbconnection;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.sql.Connection;
import java.sql.DriverManager;

public class Dbconnection {

	public static Connection getConnection() {
		Connection con = null;
		try {
			Class.forName("com.mysql.jdbc.Driver");
			con = DriverManager.getConnection("jdbc:mysql://localhost:3306/CloudTailor", "root", "mysql");
		} catch (Exception ex) {
			ex.printStackTrace();
		}
		return con;
	}

	public static String GetSourcePath() {
		String base = System.getProperty("user.dir");
		java.io.File f = new java.io.File(base, "WebContent/images");
		if (f.exists()) {
			return f.getAbsolutePath() + java.io.File.separator;
		}
		f = new java.io.File(base, "Cloud_Tailor-main/WebContent/images");
		if (f.exists()) {
			return f.getAbsolutePath() + java.io.File.separator;
		}
		// Fallback to current dir plus standard path
		return base + java.io.File.separator + "WebContent" + java.io.File.separator + "images" + java.io.File.separator;
	}

	public static String GetProjectPath() {
		return GetSourcePath();
	}

	public void copy(File src, File dest) throws IOException {
		InputStream is = null;
		OutputStream os = null;
		try {
			is = new FileInputStream(src);
			os = new FileOutputStream(dest);

			// buffer size 1K
			byte[] buf = new byte[1024];

			int bytesRead;
			while ((bytesRead = is.read(buf)) > 0) {
				os.write(buf, 0, bytesRead);
			}
		} finally {
			is.close();
			os.close();
		}
	}
}
