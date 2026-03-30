using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

public class DBHelper
{
    private static string conStr = ConfigurationManager.ConnectionStrings["SerenaDB"].ConnectionString;

    public static SqlConnection GetConnection()
    {
        return new SqlConnection(conStr);
    }

    public static DataTable GetData(string query, params SqlParameter[] parameters)
    {
        using (SqlConnection con = GetConnection())
        {
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                if (parameters != null)
                    cmd.Parameters.AddRange(parameters);

                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    return dt;
                }
            }
        }
    }

    public static int Execute(string query, params SqlParameter[] parameters)
    {
        using (SqlConnection con = GetConnection())
        {
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                if (parameters != null)
                    cmd.Parameters.AddRange(parameters);

                con.Open();
                return cmd.ExecuteNonQuery();
            }
        }
    }

    public static object ExecuteScalar(string query, params SqlParameter[] parameters)
    {
        using (SqlConnection con = GetConnection())
        {
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                if (parameters != null)
                    cmd.Parameters.AddRange(parameters);

                con.Open();
                return cmd.ExecuteScalar();
            }
        }
    }
}