// IMPORTS FROM PACKAGES
const express = require("express");
const mongoose = require("mongoose");
const adminRouter = require("./routes/admin");
// IMPORTS FROM OTHER FILES
const authRouter = require("./routes/auth");
const productRouter = require("./routes/product");
const userRouter = require("./routes/user");

const DB="mongodb+srv://Vaibhavnath:mongotiwari@amazonecluster.pclzb1s.mongodb.net/?retryWrites=true&w=majority&appName=Amazonecluster"
app=express();
app.listen(3000,function(){
    console.log("server started and changed ")
});

app.use(express.json());
app.use(authRouter);
app.use(adminRouter);
app.use(productRouter);
app.use(userRouter);

mongoose.connect(DB).then(()=>{
    console.log("Connection sucessfull");
}).catch((e)=>{
console.log(e);
});

