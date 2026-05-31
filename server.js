import dotenv from "dotenv"; //importing everything
dotenv.config();
import express from "express";
import cors from "cors";
import mysql from "mysql2/promise";

const app = express();

app.use(cors());
app.use(express.json());

//database connection
const dataBase = await mysql.createConnection({
    host: "localhost",
    user: "root",
    password: "",
    database: "biology"
});

//some basic responses for daily conversation $-$
const responses = [
    {
        keywords: ["hello", "hi", "hey"], //user inputs
        answers: ["Hello(>_<)", "Hi there!(^_^)", "Hey!"] //bot answers
    },
    {
        keywords: ["how are you"],
        answers: ["I'm fine(!_!)", "Doing great!", "All good(O-o)"]
    },
    {
        keywords: ["name", "who are you"],
        answers: ["I'm a bot ~(@-@)~"]
    }
];

app.post("/chat", async (req, res) => {
    let user = (req.body.message || "").toLowerCase().replace(/[?!]/g, "").trim();//we make user input more general
    console.log("User:", user);//it is to check errors
    for (let item of responses) {//comparing user input with ready responses keys
        if (item.keywords.some(k => user.includes(k))) {
            const reply =item.answers[Math.floor(Math.random() * item.answers.length)];
            return res.json({ reply });//bot answers if something matches
        }
    }

    try {//checking if everything with database query is fine
        const [rows] = await dataBase.query("SELECT termName, description FROM terms");

        for (let row of rows) {
            if (user.includes(row.termName.toLowerCase())) {
                return res.json({ reply: row.description });
            }
        }

        res.json({ reply: "I don't know this word ;(" });

    } catch (err) { //error will appear if database quaery didn't go well
        console.log("DB error:", err);
        res.json({ reply: "Database error" });
    }

});

app.listen(8041, () => {
    console.log("Server is running"); //just to check that server is working
});