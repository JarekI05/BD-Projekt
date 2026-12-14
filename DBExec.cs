using Npgsql;
using ProjIO.Model;
using System;
using System.Collections.Generic;
using System.Data;
using System.Security;
using System.Text;

namespace ProjIO.DB
{
    internal class DBExec
    {


        //INSERT
        public static void Insert(string ConString, string TableName, List<string> ParamList, List<string> ValueList)
        {
            StringBuilder ins = new StringBuilder();
            ins.Append("INSERT INTO ");
            ins.Append(TableName);
            ins.Append(" (");
            for (int i = 0; i < ParamList.Count; i++)
            {
                ins.Append("\"");
                ins.Append(ParamList[i]);
                ins.Append("\"");



                if (i != ParamList.Count - 1)
                {
                    ins.Append(", ");
                }
            }
            ins.Append(")");
            ins.Append(" VALUES ");
            ins.Append('(');
            for (int i = 0; i < ParamList.Count; i++)
            {
                int tmp = 0;

                if (int.TryParse(ValueList[i], out tmp))
                {
                    ins.Append(ValueList[i]);
                }
                else
                {
                    ins.Append("'");
                    ins.Append(ValueList[i]);
                    ins.Append("'");
                }
                if (i != ParamList.Count - 1)
                {
                    ins.Append(", ");
                }
            }
            ins.Append(')');
            Console.WriteLine(ins.ToString());


            using var conn = new NpgsqlConnection(ConString);
            conn.Open();

            using var cmd = new NpgsqlCommand(ins.ToString(), conn);
           cmd.ExecuteScalar();

            //return newId;
        }

        //UPDATE
        public static void Update(string ConString, string TableName, List<string> ParamList, List<string> ValueList, string Col, string Val)
        {
            StringBuilder upd = new StringBuilder();
            upd.Append("UPDATE ");
            upd.Append(TableName);
            upd.Append(" SET ");

            for (int i = 0; i < ParamList.Count; i++)
            {
                upd.Append("\"");
                upd.Append(ParamList[i]);
                upd.Append("\"");
                upd.Append(" = ");

                int tmp = 0;

                if (int.TryParse(ValueList[i], out tmp))
                {
                    upd.Append(ValueList[i]);
                }
                else
                {
                    upd.Append("'");
                    upd.Append(ValueList[i]);
                    upd.Append("'");
                }

                if (i != ParamList.Count - 1)
                {
                    upd.Append(", ");
                }
            }

            upd.Append(" WHERE ");
            upd.Append("\"");
            upd.Append(Col);
            upd.Append("\"");
            upd.Append(" = ");
            upd.Append("\'");
            upd.Append(Val);
            upd.Append("\'");


            //Console.WriteLine(upd.ToString());

            using var conn = new NpgsqlConnection(ConString);
            conn.OpenAsync();

            using var cmd = new NpgsqlCommand(upd.ToString(), conn);
            cmd.ExecuteNonQuery();

        }

        //UPDATE
        public static void UpdateLike(string ConString, string TableName, List<string> ParamList, List<string> ValueList, string Col1, string Val1, string Col2, string Val2)
        {
            StringBuilder updl = new StringBuilder();
            updl.Append("UPDATE ");
            updl.Append(TableName);
            updl.Append(" SET ");

            for (int i = 0; i < ParamList.Count; i++)
            {
                updl.Append("\"");
                updl.Append(ParamList[i]);
                updl.Append("\"");
                updl.Append(" = ");

                int tmp = 0;

                if (int.TryParse(ValueList[i], out tmp))
                {
                    updl.Append(ValueList[i]);
                }
                else
                {
                    updl.Append("'");
                    updl.Append(ValueList[i]);
                    updl.Append("'");
                }

                if (i != ParamList.Count - 1)
                {
                    updl.Append(", ");
                }
            }

            updl.Append(" WHERE ");
            updl.Append("\"");
            updl.Append(Col1);
            updl.Append("\"");
            updl.Append(" = ");
            updl.Append(Val1);
            updl.Append(" AND ");
            updl.Append("\"");
            updl.Append(Col2);
            updl.Append("\"");
            updl.Append(" = ");
            updl.Append(Val2);



            //Console.WriteLine(upd.ToString());

            using var conn = new NpgsqlConnection(ConString);
            conn.OpenAsync();

            using var cmd = new NpgsqlCommand(updl.ToString(), conn);
            cmd.ExecuteNonQuery();

        }

        // DELETE
        public static async Task<bool> DeleteAsync(string ConString, string TableName, int Id)
        {
            StringBuilder del = new StringBuilder();
            del.Append("DELETE FROM ");
            del.Append(TableName);
            del.Append(" WHERE ");
            del.Append("\"Id\"");
            del.Append(" = ");
            del.Append(Id);

            //Console.WriteLine(del.ToString());

            await using var conn = new NpgsqlConnection(ConString);
            await conn.OpenAsync();

            await using var cmd = new NpgsqlCommand(del.ToString(), conn);
            var newId = (int)await cmd.ExecuteScalarAsync();

            return false;
        }

        //SELECT
        public static DataSet SelectOneParam(string ConString, string TableName, List<string> ParamList, string SelectedParam, string Val)
        {

            StringBuilder sel = new StringBuilder();

            sel.Append("SELECT ");
            for (int i = 0; i < ParamList.Count(); i++)
            {
                sel.Append("\"");
                sel.Append(ParamList[i]);
                sel.Append("\"");

                if (i != ParamList.Count - 1)
                {
                    sel.Append(", ");
                }
            }
            if (ParamList.Count() == 0)
            { sel.Append(" * "); }

            sel.Append(" FROM ");
            sel.Append(TableName);
            sel.Append(" WHERE ");
            sel.Append("\"");
            sel.Append(SelectedParam);
            sel.Append("\"");
            sel.Append(" = ");
            sel.Append("'");
            sel.Append(Val);
            sel.Append("'");
            

            Console.WriteLine(sel.ToString());

            using var conn = new NpgsqlConnection(ConString);
            conn.Open();

            var ds = new DataSet();
            using (var da = new NpgsqlDataAdapter(sel.ToString(), conn))
            {
                da.Fill(ds);
            }

            //await using var cmd = new NpgsqlCommand(sel.ToString(), conn);
            //var newId = (int)await cmd.ExecuteScalarAsync();

            return ds;
        }
        

        //SELECT ALL

        public static DataSet SelectAll(string ConString, string TableName)
        {

            StringBuilder selall = new StringBuilder();

            selall.Append("SELECT ");
            selall.Append(" * ");
            selall.Append(" FROM ");
            selall.Append(TableName);
            

            Console.WriteLine(selall.ToString());

            using var conn = new NpgsqlConnection(ConString);
            conn.Open();

            var ds = new DataSet();
            using (var da = new NpgsqlDataAdapter(selall.ToString(), conn))
            {
                da.Fill(ds);
            }

            //await using var cmd = new NpgsqlCommand(sel.ToString(), conn);
            //var newId = (int)await cmd.ExecuteScalarAsync();

            return ds;
        }

        public static int SelectSum(string ConString, string TableName, string SelectedParam, string Val)
        {

            StringBuilder selsum = new StringBuilder();

            selsum.Append("SELECT ");
            selsum.Append(" SUM");
            selsum.Append("(\"IsLiked\")");
            selsum.Append(" FROM ");
            selsum.Append(TableName);
            selsum.Append(" WHERE ");
            selsum.Append(SelectedParam);
            selsum.Append(" = ");
            selsum.Append(Val);
            

            Console.WriteLine(selsum.ToString());

            using var conn = new NpgsqlConnection(ConString);
            conn.Open();

            using var cmd = new NpgsqlCommand(selsum.ToString(), conn);
            cmd.Parameters.AddWithValue("val", Val);

            object result = cmd.ExecuteScalar();

            if (result == DBNull.Value || result == null)
            {
                return 0;
            }
            else 
            {
                return Convert.ToInt32(result);
            }            
        }

        //SELECT EXIST
        public static bool SelectExistsTwoParam(string ConString, string Param, string TableName, string Col1, string Val1, string Col2, string Val2)
        {
            StringBuilder selex = new StringBuilder();

            selex.Append("SELECT ");
            selex.Append(Param);
            selex.Append(" FROM ");
            selex.Append(TableName);
            selex.Append(" WHERE ");
            selex.Append("\"");
            selex.Append(Col1);
            selex.Append("\"");
            selex.Append(" = ");
            selex.Append(Val1);
            selex.Append(" AND ");
            selex.Append("\"");
            selex.Append(Col2);
            selex.Append("\"");
            selex.Append(" = ");
            selex.Append(Val2);
            

            using var conn = new NpgsqlConnection(ConString);
            conn.Open();

            using var cmd = new NpgsqlCommand(selex.ToString(), conn);
            cmd.Parameters.AddWithValue("v1", Val1);
            cmd.Parameters.AddWithValue("v2", Val2);

            object result = cmd.ExecuteScalar();

            return result != null; // jeśli coś zwróciło → rekord istnieje
        }

        public static bool SelectExistsOneParam(string ConString, string Param, string TableName, string Col, string Val)
        {
            StringBuilder selex = new StringBuilder();

            selex.Append("SELECT ");
            selex.Append(Param);
            selex.Append(" FROM ");
            selex.Append(TableName);
            selex.Append(" WHERE ");
            selex.Append("\"");
            selex.Append(Col);
            selex.Append("\"");
            selex.Append(" = ");
            selex.Append(Val);
            

            using var conn = new NpgsqlConnection(ConString);
            conn.Open();

            using var cmd = new NpgsqlCommand(selex.ToString(), conn);
            cmd.Parameters.AddWithValue("v", Val);
            
            object result = cmd.ExecuteScalar();

            return result != null; // jeśli coś zwróciło → rekord istnieje
        }

        public static DataSet SelectTwoParam(string ConString, string TableName, List<string> ParamList, string SelectedParam1, string SelectedParam2, string Val1, string Val2)
        {

            StringBuilder sel = new StringBuilder();

            sel.Append("SELECT ");
            for (int i = 0; i < ParamList.Count(); i++)
            {
                sel.Append("\"");
                sel.Append(ParamList[i]);
                sel.Append("\"");

                if (i != ParamList.Count - 1)
                {
                    sel.Append(", ");
                }
            }
            if (ParamList.Count() == 0)
            { sel.Append(" * "); }

            sel.Append(" FROM ");
            sel.Append(TableName);
            sel.Append(" WHERE ");
            sel.Append("\"");
            sel.Append(SelectedParam1);
            sel.Append("\"");
            sel.Append(" = ");            
            sel.Append(Val1);
            sel.Append(" AND ");
            sel.Append("\"");
            sel.Append(SelectedParam2);
            sel.Append("\"");
            sel.Append(" = ");
            sel.Append(Val2);
            

            Console.WriteLine(sel.ToString());

            using var conn = new NpgsqlConnection(ConString);
            conn.Open();

            var ds = new DataSet();
            using (var da = new NpgsqlDataAdapter(sel.ToString(), conn))
            {
                da.Fill(ds);
            }

            

            return ds;
        }


        public static DataSet SelectJoin(string ConString,  string TName1, string shortcut1, string  TName2, string shortcut2, string TName3, string shortcut3, string TName1Col1, string TName2Col1, string TName2Col2, string TName3Col1, string TName3Col2, List<string> valueList)
        {
            var ds = new DataSet();
            if (valueList == null || valueList.Count == 0)
                return ds;

            List<string> quotedTags = valueList
            .Select(t => $"'{t}'")
            .ToList();
            string inList = string.Join(",", quotedTags);

            StringBuilder seljoin = new StringBuilder();

            seljoin.Append("SELECT ");
            seljoin.Append(shortcut1);
            seljoin.Append(".* ");
            seljoin.Append("FROM ");
            seljoin.Append(TName1);
            seljoin.Append(" ");
            seljoin.Append(shortcut1);

            seljoin.Append(" JOIN ");
            seljoin.Append(TName2);
            seljoin.Append(" ");
            seljoin.Append(shortcut2);
            seljoin.Append(" ON ");
            seljoin.Append(shortcut2);
            seljoin.Append(".");
            seljoin.Append("\"");
            seljoin.Append(TName2Col1);
            seljoin.Append("\"");
            seljoin.Append(" = ");
            seljoin.Append(shortcut1);
            seljoin.Append(".");
            seljoin.Append("\"");
            seljoin.Append(TName1Col1);
            seljoin.Append("\"");

            seljoin.Append(" JOIN ");
            seljoin.Append(TName3);
            seljoin.Append(" ");
            seljoin.Append(shortcut3);
            seljoin.Append(" ON ");
            seljoin.Append(shortcut3);
            seljoin.Append(".");
            seljoin.Append("\"");
            seljoin.Append(TName3Col1);
            seljoin.Append("\"");
            seljoin.Append(" = ");
            seljoin.Append(shortcut2);
            seljoin.Append(".");
            seljoin.Append("\"");
            seljoin.Append(TName2Col2);
            seljoin.Append("\"");

            seljoin.Append(" WHERE ");
            seljoin.Append(shortcut3);
            seljoin.Append(".");
            seljoin.Append("\"");
            seljoin.Append(TName3Col2);
            seljoin.Append("\"");
            seljoin.Append(" IN (");
            seljoin.Append(inList);
            seljoin.Append(") GROUP BY ");
            seljoin.Append(shortcut1);
            seljoin.Append(".");
            seljoin.Append("\"");
            seljoin.Append(TName1Col1);
            seljoin.Append("\"");
            seljoin.Append(" HAVING COUNT(DISTINCT ");
            seljoin.Append(shortcut3);
            seljoin.Append(".");
            seljoin.Append("\"");
            seljoin.Append(TName3Col2);
            seljoin.Append("\"");
            seljoin.Append(") = ");
            seljoin.Append(valueList.Count);
            seljoin.Append(";");

            Console.WriteLine(seljoin.ToString());

            using var conn = new NpgsqlConnection(ConString);
            conn.Open();

            
            using (var da = new NpgsqlDataAdapter(seljoin.ToString(), conn))
            {
                da.Fill(ds);
            }



            return ds;
        }
    }
}
