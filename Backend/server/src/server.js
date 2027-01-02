import 'dotenv/config'
import express from 'express'
import cors from 'cors'
import { pool } from './db.js'


const app = express()
app.use(cors({ origin: 'http://localhost:5173' }))
app.use(express.json())

app.get('/api/health', (req, res) => {
  res.json({ status: 'ok', app: 'Finova' })
})

app.get('/api/db-check', async(req,res) => {
  const result = await pool.query('SELECT COUNT(*) FROM companies')
  res.json({ count: result.rows[0].count })
})

const PORT = process.env.PORT || 5000
app.listen(PORT, () => console.log(`Server running on port ${PORT}`))