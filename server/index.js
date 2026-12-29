// Servidor principal: API e páginas públicas.
const express=require('express'), path=require('path');
const app=express();
if(!process.env.JWT_SECRET || !process.env.ADMIN_EMAIL || !process.env.ADMIN_PASSWORD) throw Error('Configure JWT_SECRET, ADMIN_EMAIL e ADMIN_PASSWORD no .env');
app.use(express.json({limit:'100kb'}));
app.use('/api',require('./routes'));
app.use('/admin',express.static(path.join(__dirname,'../admin')));
app.use(express.static(path.join(__dirname,'../public')));
app.use((err,req,res,next)=>{console.error(err.message);res.status(500).json({error:'Não foi possível concluir a operação.'});});
app.listen(process.env.PORT||3000,()=>console.log('Servidor iniciado.'));
