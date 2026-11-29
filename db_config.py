import mysql.connector

def get_database_connection():

    connection = mysql.connector.connect(
        host="gateway01.ap-southeast-1.prod.aws.tidbcloud.com ",
        user="t5z3ms73Wjh783N.root",
        password="0N4ebocZalyUZPHK",
        database="student_task_manager1",
        port=4000
    )

    return connection