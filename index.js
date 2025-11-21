const express=require("express");
const app=express();
const port=3000;

app.get("/",(req,res) =>{
res.send("Docker+Git integration")
});

app.listen(PORT,()=>{
console.log("server listening on https://localhost:3000");
});
